from modelo.productodb import (
    obtener_productos,
    obtener_marcas,
    obtener_categorias,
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
        self.v.precioText.setValidator(QDoubleValidator(0.01, 99999.99, 2))
        
        #Lo mismo para enteros
        self.v.ventasText.setValidator(QIntValidator(0, 99999))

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

    def borrar_registros(self):
        #Limpiar campos
        self.v.idText.clear()
        self.v.idText.setDisabled(True)
        self.v.productoText.clear()
        self.v.precioText.clear()
        self.v.ventasText.clear()
        self.v.importeText.clear()
        self.v.importeIvaText.clear()

        self.v.importeText.setDisabled(True)
        self.v.importeIvaText.setDisabled(True)

        self.v.comboBoxCategoria.setCurrentIndex(0)
        self.v.comboBoxMarca.setCurrentIndex(0)
        self.v.checkBoxWifi.setChecked(False)
        self.v.checkBoxBlue.setChecked(False)

        #Dejar vacios radioNuevo y radioReacondicionado
        self.v.radioNuevo.setAutoExclusive(False)
        self.v.radioReacondicionado.setAutoExclusive(False)
        self.v.radioNuevo.setChecked(False)
        self.v.radioReacondicionado.setChecked(False)
        self.v.radioNuevo.setAutoExclusive(True)
        self.v.radioReacondicionado.setAutoExclusive(True)

        #Habilitar el btn de Guardar 
        self.v.btnGuardar.setDisabled(False)

    def guardar_registros(self):
        producto = self.v.productoText.text()

        if(self.v.precioText.hasAcceptableInput()):
            #Meter double en formato guiri
            precio_mysql = float(self.v.precioText.text().replace(".", "").replace(",", "."))
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()
            return

        if self.v.ventasText.hasAcceptableInput():
            ventas = int(self.v.ventasText.text())
        else:
            msg=QMessageBox()
            msg.setWindowTitle("Aviso")
            msg.setText("Número fuera de los limites")
            msg.exec()
            return

        categoria = (self.v.comboBoxCategoria.currentIndex() + 1)
        marca = (self.v.comboBoxMarca.currentIndex() + 1)
        wifi = int(self.v.checkBoxWifi.isChecked())
        bluetooth = int(self.v.checkBoxBlue.isChecked())
        nfc = 0
        cinco_g = 0

        if self.v.radioNuevo.isChecked():
            estado = 1
        elif self.v.radioReacondicionado.isChecked():
            estado = 0
        else:
            estado = None

        insertar_registros(producto, precio_mysql, ventas, categoria, marca, wifi, bluetooth, nfc, cinco_g, estado)

        self.cargar_datos_db()

        self.v.importeText.setDisabled(False)
        self.v.importeIvaText.setDisabled(False)
        
        self.v.btnGuardar.setDisabled(True)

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
        self.v.radioNuevo.setAutoExclusive(False)
        self.v.radioReacondicionado.setAutoExclusive(False)

        if self.resultado[self.indice][12] is None:
            self.v.radioNuevo.setChecked(False)
            self.v.radioReacondicionado.setChecked(False)
        else:
            self.v.radioNuevo.setChecked(bool(self.resultado[self.indice][12]))
            self.v.radioReacondicionado.setChecked(not bool(self.resultado[self.indice][12]))

        self.v.radioNuevo.setAutoExclusive(True)
        self.v.radioReacondicionado.setAutoExclusive(True)
