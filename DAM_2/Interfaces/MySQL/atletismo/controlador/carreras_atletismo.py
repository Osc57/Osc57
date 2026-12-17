from PyQt6.QtWidgets import QMessageBox
from controlador.controlador_carreras import ControllerCarreras
from vista.ventanaCarreras import VentanaCarreras



class Controller:

    def __init__(self, ventana):

        self.v = ventana


        # Conectar botones
        ventana.btnCarreras.clicked.connect(self.abrir_carreras)
        ventana.btnClubes.clicked.connect(self.abrir_clubes)
        ventana.btnCorredores.clicked.connect(self.abrir_corredores)
        ventana.btnInscripciones.clicked.connect(self.abrir_inscripciones)
        ventana.btnSalir.clicked.connect(self.salir)


    def abrir_carreras(self):
        
        self.ventanaCarreras = VentanaCarreras()

        self.controlador_carreras = ControllerCarreras(self.ventanaCarreras)

        self.ventanaCarreras.show()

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
