import os
import psycopg2
from psycopg2.extras import RealDictCursor
from contextlib import contextmanager

def get_connection():
    return psycopg2.connect(
        host='localhost',
        port=5432,
        dbname='nextech',
        user='postgres',
        password='Lyonnel@2003',
        cursor_factory=RealDictCursor
    )
@contextmanager
def get_db():
    conn = get_connection()
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()

def query_one(sql, params=None):
    with get_db() as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            return cur.fetchone()

def query_all(sql, params=None):
    with get_db() as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            return cur.fetchall()

def execute(sql, params=None):
    with get_db() as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            if cur.description:
                return cur.fetchone()
            return None

def init_db():
    """Initialise la base de données depuis schema.sql et data.sql"""
    base_dir = os.path.dirname(os.path.abspath(__file__))
    with get_db() as conn:
        with conn.cursor() as cur:
            with open(os.path.join(base_dir, 'schema.sql'), 'r') as f:
                cur.execute(f.read())
            with open(os.path.join(base_dir, 'data.sql'), 'r') as f:
                cur.execute(f.read())
    print("Base de données initialisée avec succès.")
