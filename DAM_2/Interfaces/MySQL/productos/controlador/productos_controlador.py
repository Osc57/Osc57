from modelo.productodb import (
    obtener_productos,
    obtener_marcas,
    obtener_categorias
)
from PyQt6.QtWidgets import QMessageBox
from PyQt6.QtCore import QLocale
from PyQt6.QtGui import QDoubleValidator, QIntValidator

class Controller:

    def __init__(self, ventana):

        self.v = ventana #dentro de def __init__ utilizo ventana. 

        #Y creo self.v para poder acceder a esta misma ventana desde el resto de funciones
        self.indice = 0

        # Conectar botones
        ventana.botonPrimero.clicked.connect(self.primero)
        ventana.botonAnterior.clicked.connect(self.ant)
        ventana.botonSiguente.clicked.connect(self.sig)
        ventana.botonUltimo.clicked.connect(self.ult)


        self.cargar_combobox_marcas()
        self.cargar_combobox_categorias()
        self.cargar_datos_db()

    def cargar_combobox_marcas(self):

        tipos = obtener_marcas()

        for tipo in tipos:
            self.v.comboBoxMarca.addItem(tipo[1], tipo[0])

    def cargar_combobox_categorias(self):
    
        tipos = obtener_categorias()
    
        for tipo in tipos:
            self.v.comboBoxCategoria.addItem(tipo[1], tipo[0])
    

    def cargar_datos_db(self):
        self.resultado = obtener_productos()

        if self.resultado:
            self.indice = 0
            self.mostrar_registros()

    def primero(self):
        if self.resultado:
            self.indice = 0
            self.mostrar_registros()

    def ant(self):
        if self.indice > 0:
            self.indice -= 1
            self.mostrar_registros()
        else:
            QMessageBox.information(self.v, "Aviso", "Ya estás en el primer registro")

    def sig(self):
        if self.indice < len(self.resultado) - 1:
            self.indice += 1
            self.mostrar_registros()
        else:
            QMessageBox.information(self.v, "Aviso", "Ya no hay más registros")


    def ult(self):
        if self.resultado:
            self.indice = len(self.resultado) - 1
            self.mostrar_registros()


    def mostrar_registros(self):

        #Obtener Text
        self.v.idText.setText(str(self.resultado[self.indice][0]))
        self.v.productoText.setText(self.resultado[self.indice][1])
        self.v.precioText.setText(QLocale().toString(self.resultado[self.indice][2]))
        self.v.ventasText.setText(str(self.resultado[self.indice][3]))

        #Obtener en BBDD el IVA y el importe
        self.v.importeText.setText(QLocale().toString(self.resultado[self.indice][4]))
        self.v.importeIvaText.setText(QLocale().toString(self.resultado[self.indice][5]))

        #ComboBoxes, CheckBoxes y RadioButtons
        self.v.comboBoxCategoria.setCurrentIndex(self.resultado[self.indice][6]-1)
        self.v.comboBoxMarca.setCurrentIndex(self.resultado[self.indice][7]-1)
        self.v.checkBoxWifi.setChecked(bool(self.resultado[self.indice][8]))
        self.v.checkBoxBlue.setChecked(bool(self.resultado[self.indice][9]))
        
        # [10] es nfc y [11] es 5g
        self.v.radioNuevo.setChecked(bool(self.resultado[self.indice][12]))
        self.v.radioReacondicionado.setChecked(not bool(self.resultado[self.indice][12]))
