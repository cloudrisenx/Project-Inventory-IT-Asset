"""Needs a database loaded with db/schema.sql. Run: python -m unittest"""
import unittest
from uuid import uuid4

from app import create_app, status_class
from create_user import save_user
from database.db import get_db
from routes.api import barcode_tail


class AuthTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.app = create_app()

    def setUp(self):
        self.client = self.app.test_client()
        self.name = f'test-{uuid4().hex[:12]}'

    def tearDown(self):
        with get_db() as conn, conn.cursor() as cur:
            cur.execute('DELETE FROM assets WHERE barcode LIKE %s', (f'{self.name}%',))
            cur.execute('DELETE FROM users WHERE username = %s', (self.name,))
            conn.commit()

    def login(self, password):
        self.client.post('/inventory/login', data={'username': self.name, 'password': password})
        return self.client.get('/inventory/').status_code

    def test_login_and_password_reset(self):
        save_user(self.name, 'first-password', 'admin')
        self.assertEqual(self.login('wrong'), 302)
        save_user(self.name, 'second-password', 'admin')
        self.assertEqual(self.login('first-password'), 302)
        self.assertEqual(self.login('second-password'), 200)

    def test_guest_login_gets_only_the_guest_role(self):
        save_user(self.name, 'unused-password', 'guest')
        self.client.post('/inventory/login-guest')
        self.assertEqual(self.client.get('/inventory/').status_code, 200)
        self.assertEqual(self.client.get('/inventory/tambah-user').status_code, 302)
        self.assertEqual(self.client.get('/inventory/tambah-data').status_code, 302)

    def assets(self):
        with get_db() as conn, conn.cursor() as cur:
            cur.execute('SELECT asset_id, product_name FROM assets WHERE barcode = %s', (self.name,))
            return cur.fetchall()

    def test_user_role_can_add_but_not_edit_assets(self):
        save_user(self.name, 'password', 'user')
        self.login('password')
        form = {'product_name': 'Laptop', 'barcode': self.name, 'qty': '1'}
        self.assertIn('action="/inventory/simpan-data"', self.client.get('/inventory/tambah-data').text)
        page = self.client.post('/inventory/simpan-data', data=form, follow_redirects=True)
        self.assertIn('berhasil disimpan', page.text)
        [(asset_id, name)] = self.assets()
        self.assertEqual(name, 'Laptop')
        self.client.post('/inventory/update-data', data={**form, 'asset_id': asset_id, 'product_name': 'Changed'})
        self.client.post(f'/inventory/hapus-data/{asset_id}')
        self.assertEqual(self.assets(), [(asset_id, 'Laptop')])

    def test_guest_role_cannot_add_assets(self):
        save_user(self.name, 'password', 'guest')
        self.login('password')
        self.client.post('/inventory/simpan-data', data={'product_name': 'Laptop', 'barcode': self.name})
        self.assertEqual(self.assets(), [])


class StatusClassTest(unittest.TestCase):
    def test_seeded_and_indonesian_names(self):
        for name, css in (('In Use', 'bg-success'), ('Broken', 'bg-danger'), ('Services', 'bg-warning'),
                          ('Available', 'bg-neutral'), ('Rusak', 'bg-danger'), (None, 'bg-neutral')):
            self.assertEqual(status_class(name), css)


class BarcodeTest(unittest.TestCase):
    def test_regenerating_keeps_the_organization_code_and_unit_number(self):
        self.assertEqual(barcode_tail('IT/LAP-T14/STG/2026-01/ACME-007'), 'ACME-007')
        for unusable in (None, '', 'ACME-007', 'IT/LAP-T14/STG/2026-01/ACME'):
            self.assertEqual(barcode_tail(unusable), 'ORG-001')


if __name__ == '__main__':
    unittest.main()
