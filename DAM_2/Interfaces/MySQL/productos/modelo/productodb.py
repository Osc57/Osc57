from modelo.conexion import conectar

def obtener_productos():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT id, producto, precio, ventas, (precio * ventas) AS importe, ROUND((precio * ventas) * 1.21, 2) AS importe_iva, categoria, marca, wifi, bluetooth, nfc, 5g, estado FROM productos"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado

def obtener_marcas():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT * FROM marcas"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado

def obtener_categorias():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT * FROM categorias"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado
