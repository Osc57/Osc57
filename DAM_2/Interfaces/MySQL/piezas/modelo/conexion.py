import mysql.connector

import mysql.connector

def conectar():
    try:
        conexion = mysql.connector.connect(
            host="localhost",
            port=3306,
            user="root",
            password="1234",
            database="piezas"
        )
        return conexion
    except mysql.connector.Error as error:
        print(error)
