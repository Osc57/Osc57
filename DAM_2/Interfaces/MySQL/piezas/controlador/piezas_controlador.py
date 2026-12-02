from modelo.piezasdb import(
    obtener_piezas,
    obtener_tipos
)
from PyQt6.QtWidgets import QMessageBox

class Controller:
    def __init__(self, ventana):

        self.v = ventana

        #Conectar botones
        ventana.botonPrimero.clicked.connect(self.primero)
        ventana.botonAnterior.clicked.connect(self.anterior)
        ventana.botonSiguente.clicked.connect(self.sig)
        ventana.botonUltimo.clicked.connect(self.ultimo)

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
        self.indice = 0
        self.mostrar_registros()
        
    def anterior(self):
        if self.indice > 0:
            self.indice -= 1
            self.mostrar_registros()
        
    def sig(self):
        if self.indice < len(self.resultado) - 1:
            self.indice += 1
            self.mostrar_registros()
        
    def ultimo(self):
        self.indice = len(self.resultado) - 1
        self.mostrar_registros()
        
        
    def mostrar_registros(self):
        self.registro = self.resultado[self.indice]
        self.v.idText.setText(str(self.registro[0])) 
        self.v.nombreText.setText(self.registro[1]) 
        self.v.precioText.setText(str(self.registro[2])) 
        self.v.unidadesText.setText(str(self.registro[3])) 
        
        index = self.v.comboBox.findData(self.registro[4])
        self.v.comboBox.setCurrentIndex(index)
