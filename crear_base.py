from pathlib import Path
import sqlite3

def crear_base(ruta='.'):
    p = Path(ruta)
    with sqlite3.connect(p/'seguridad.db') as con:
        con.executescript((p/'crear.sql').read_text())
        con.executescript((p/'insertar.sql').read_text())
        assert not con.execute('PRAGMA foreign_key_check').fetchall()

if __name__ == '__main__':
    crear_base()
