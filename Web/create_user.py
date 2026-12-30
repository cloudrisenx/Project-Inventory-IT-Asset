"""Create a user, or reset the password and role of an existing one.

Usage: python create_user.py USERNAME [admin|user|guest]
"""
import sys
from getpass import getpass

from werkzeug.security import generate_password_hash

from database.db import get_db

ROLES = ('admin', 'user', 'guest')


def save_user(username, password, role):
    with get_db() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """INSERT INTO users (username, password, nama_lengkap, role) VALUES (%s, %s, %s, %s)
                   ON CONFLICT (username) DO UPDATE SET password = EXCLUDED.password, role = EXCLUDED.role""",
                (username, generate_password_hash(password), username, role),
            )
        conn.commit()


if __name__ == '__main__':
    role = sys.argv[2] if len(sys.argv) == 3 else 'admin'
    if len(sys.argv) not in (2, 3) or role not in ROLES:
        sys.exit(__doc__)
    password = getpass('Password: ')
    if len(password) < 8:
        sys.exit('Use at least 8 characters.')
    if password != getpass('Repeat password: '):
        sys.exit('The passwords do not match.')
    save_user(sys.argv[1], password, role)
    print(f'Saved {sys.argv[1]} ({role}).')
