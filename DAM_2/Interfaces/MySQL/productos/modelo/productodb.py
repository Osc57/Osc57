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

def insertar_registros(producto, precio, ventas, categoria, marca, wifi, bluetooth, nfc, cinco_g, estado):
    con = conectar()
    cursor = con.cursor()
    sql = "INSERT INTO productos (Producto, Precio, Ventas, Categoria, Marca, Wifi, Bluetooth, NFC, `5G`, Estado) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"
    datos = (producto, precio, ventas, categoria, marca, wifi, bluetooth, nfc, cinco_g, estado)

    cursor.execute(sql, datos)
    con.commit()
    
    cursor.close()
    con.close()


