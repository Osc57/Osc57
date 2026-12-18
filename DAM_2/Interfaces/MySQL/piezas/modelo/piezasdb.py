from modelo.conexion import conectar

def obtener_piezas():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT * FROM piezas JOIN tipo ON tipo.Id=piezas.tipo"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado

def obtener_tipos():
    con = conectar()
    cursor = con.cursor()
    sql = "SELECT * FROM tipo"
    cursor.execute(sql)
    resultado = cursor.fetchall()

    return resultado

def insertar_registros(nombre, precio, unidades, tipo):
    con = conectar()
    cursor = con.cursor()
    sql = "INSERT INTO piezas (nombre,precio,unidades,tipo) VALUES (%s,%s,%s,%s)"
    datos = (nombre,precio,unidades,tipo)
    cursor.execute(sql, datos)

    #Importante (Linea de comando que efectua los cambios en la BBDD)
    con.commit()

def actualizar_registros(id, nombre, precio, unidades, tipo):
    con = conectar()
    cursor = con.cursor()
    sql = "UPDATE piezas SET nombre = %s, precio = %s, unidades= %s, tipo = %s WHERE id = %s"
    datos = (nombre,precio,unidades,tipo, id)
    cursor.execute(sql, datos)
    
    #Importante (Linea de comando que efectua los cambios en la BBDD)
    con.commit()

def eliminar_registros(id):
    con = conectar()
    cursor = con.cursor()
    sql = "DELETE FROM piezas WHERE id = %s"
    datos = (id,)
    cursor.execute(sql, datos)
        
    #Importante (Linea de comando que efectua los cambios en la BBDD)
    con.commit()
    

