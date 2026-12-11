from modelo.conexion import conectar

def obtener_productos():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT * FROM carreras"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado