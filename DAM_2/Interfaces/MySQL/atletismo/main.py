from PyQt6.QtWidgets import QApplication
from controlador.carreras_atletismo import Controller
from vista.ventanaAtletismo import MainWindow
from PyQt6.QtCore import QLocale

app = QApplication([])
QLocale.setDefault(QLocale(QLocale.Language.Spanish, QLocale.Country.Spain))
ventana = MainWindow()
controlador = Controller(ventana)
ventana.show()
app.exec()
