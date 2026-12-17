from PyQt6.QtWidgets import QMessageBox

class ControllerCarreras:

    def __init__(self, ventana):

        self.v = ventana


        # Conectar botones
        ventana.botonPrimero.clicked.connect(self.primero)
        ventana.botonAnterior.clicked.connect(self.ant)
        ventana.botonSiguente.clicked.connect(self.sig)
        ventana.botonUltimo.clicked.connect(self.ult)
        
        #Deshabilitar btnGuardar para evitar que el user meta datos ya metidos
        ventana.btnGuardar.setDisabled(True)
        
        #Borrar registros
        #ventana.btnAgregarRegistro.clicked.connect(self.borrar_registros)
        
        #ventana.btnGuardar.clicked.connect(self.guardar_registros)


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
    

    def abrir_carreras(self):
        
        msg = QMessageBox()
        msg.setWindowTitle("Aviso")
        msg.setText("Abriendo ventana de Carreras")
        msg.exec()

    def abrir_clubes(self):
        msg = QMessageBox()
        msg.setWindowTitle("Aviso")
        msg.setText("Abriendo ventana de Clubes")
        msg.exec()

    def abrir_corredores(self):
        msg = QMessageBox()
        msg.setWindowTitle("Aviso")
        msg.setText("Abriendo ventana de Corredores")
        msg.exec()

    def abrir_inscripciones(self):
        msg = QMessageBox()
        msg.setWindowTitle("Aviso")
        msg.setText("Abriendo ventana de Inscripciones")
        msg.exec()

    def salir(self):
        self.v.close()
