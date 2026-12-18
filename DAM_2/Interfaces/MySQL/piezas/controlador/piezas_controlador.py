from modelo.piezasdb import (
    actualizar_registros,
    eliminar_registros,
    obtener_piezas,
    obtener_tipos,
    insertar_registros
)
from PyQt6.QtWidgets import QMessageBox
from PyQt6.QtCore import QLocale
from PyQt6.QtGui import QDoubleValidator, QIntValidator

class Controller:

    def __init__(self, ventana):

        self.v = ventana #dentro de def __init__ utilizo ventana. 

        #Y creo self.v para poder acceder a esta misma ventana desde el resto de funciones
        self.indice = 0

        #Dar valor min y max para saber si el user metio dato bueno
        self.v.precioText.setValidator(QDoubleValidator(0.01, 99.99, 2))
        
        #Lo mismo para enteros
        self.v.unidadesText.setValidator(QIntValidator(1, 9999))

        # Conectar botones
        ventana.botonPrimero.clicked.connect(self.primero)
        ventana.botonAnterior.clicked.connect(self.ant)
        ventana.botonSiguente.clicked.connect(self.sig)
        ventana.botonUltimo.clicked.connect(self.ult)

        #Deshabilitar btnGuardar para evitar que el user meta datos ya metidos
        ventana.btnGuardar.setDisabled(True)

        #Borrar registros
        ventana.btnAgregarRegistro.clicked.connect(self.borrar_registros)

        ventana.btnGuardar.clicked.connect(self.guardar_registros)

        ventana.btnActualizar.clicked.connect(self.modificar_registros)

        ventana.btnEliminar.clicked.connect(self.borrar_registro)


        self.cargar_combobox()
        self.cargar_datos_db()

    def cargar_combobox(self):

        tipos = obtener_tipos()

        for tipo in tipos:
            self.v.comboBox.addItem(tipo[1], tipo[0])

    def cargar_datos_db(self):
        self.resultado = obtener_piezas()

        if self.resultado:
            self.indice = 0
            self.mostrar_registros()

    def primero(self):
        self.indice=0
        self.mostrar_registros()

    def ant(self):
        self.indice-=1
        if self.indice>0:
            self.mostrar_registros()
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Ya no hay más registros")
            msg.exec()

    def sig(self):
        self.indice+=1
        if self.indice<len(self.resultado):
            self.mostrar_registros()
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Ya no hay más registros")
            msg.exec()

    def ult(self):
        self.indice=(len(self.resultado)-1)
        self.mostrar_registros()


    def borrar_registros(self):
        #Limpiar campos
        self.v.idText.clear()
        self.v.idText.setDisabled(True)
        self.v.nombreText.clear()
        self.v.precioText.clear()
        self.v.unidadesText.clear()

        # Deshabilitar botones de skip para que el user no pueda meter datos 
        # self.v.botonPrimero.setDisabled(True)
        # self.v.botonAnterior.setDisabled(True)
        # self.v.botonSiguente.setDisabled(True)
        # self.v.botonUltimo.setDisabled(True)

        #Habilitar el btn de Guardar 
        self.v.btnGuardar.setDisabled(False)

    def guardar_registros(self):
        nombre = self.v.nombreText.text()

        if(self.v.precioText.hasAcceptableInput()):
            #Meter double en formato guiri
            precio_mysql = float(self.v.precioText.text().replace(".", "").replace(",", "."))

        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()

            return

        if self.v.unidadesText.hasAcceptableInput():
            unidades = int(self.v.unidadesText.text())
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()
        
            return

        tipo = (self.v.comboBox.currentIndex() + 1)

        insertar_registros(nombre, precio_mysql, unidades, tipo)

        self.cargar_datos_db()

        self.v.btnGuardar.setDisabled(True)

    def modificar_registros(self):
        id = self.v.idText.text()
        nombre = self.v.nombreText.text()

        if(self.v.precioText.hasAcceptableInput()):
                    #Meter double en formato guiri
                    precio_mysql = float(self.v.precioText.text().replace(".", "").replace(",", "."))
        
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()
        
            return

        if self.v.unidadesText.hasAcceptableInput():
            unidades = int(self.v.unidadesText.text())
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()
                
            return
        
        tipo = (self.v.comboBox.currentIndex() + 1)

        actualizar_registros(id,nombre,precio_mysql,unidades,tipo)

        self.cargar_datos_db()
        

    def borrar_registro(self):
        msg=QMessageBox()
        msg.setStandardButtons(QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No)
        msg.setText("Esta seguro de que quiere eliminar este registro?")

        if(msg.exec() == QMessageBox.StandardButton.Yes):
            id = self.v.idText.text()
            eliminar_registros(id)

            self.cargar_datos_db()


    def mostrar_registros(self):
        self.v.idText.setText(str(self.resultado[self.indice][0]))
        self.v.nombreText.setText(self.resultado[self.indice][1])
        self.v.precioText.setText(QLocale().toString(self.resultado[self.indice][2])) #QLocale obligatorio para cambio de . a , 
        self.v.unidadesText.setText(str(self.resultado[self.indice][3]))
        self.v.comboBox.setCurrentIndex(self.resultado[self.indice][4]-1)