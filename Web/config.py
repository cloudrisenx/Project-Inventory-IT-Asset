import os
from datetime import timedelta
from dotenv import load_dotenv

load_dotenv()

class Config:
    # Keamanan
    SECRET_KEY = os.environ['SECRET_KEY']
    PERMANENT_SESSION_LIFETIME = timedelta(minutes=30)
    SESSION_COOKIE_SAMESITE = 'Lax'
    
    # Konfigurasi Database
    DB_HOST = os.environ.get('DB_HOST', '127.0.0.1')
    DB_PORT = os.environ.get('DB_PORT', '5432')
    DB_NAME = os.environ.get('DB_NAME', 'inventory_db')
    DB_USER = os.environ.get('DB_USER', 'inventory_admin')
    DB_PASSWORD = os.environ['DB_PASSWORD']
    
    # Konfigurasi Connection Pool
    DB_POOL_MINCONN = int(os.environ.get('DB_POOL_MINCONN', 1))
    DB_POOL_MAXCONN = int(os.environ.get('DB_POOL_MAXCONN', 20))
