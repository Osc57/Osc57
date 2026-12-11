from PyQt6.QtWidgets import QApplication
from vista.ventanaCarreras import MainWindow
from controlador.carreras_controlador import Controller
from PyQt6.QtCore import QLocale


app = QApplication([])
QLocale.setDefault(QLocale(QLocale.Language.Spanish, QLocale.Country.Spain))
ventana = MainWindow()
controlador = Controller(ventana)
ventana.show()
app.exec()