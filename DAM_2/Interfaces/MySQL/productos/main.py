from PyQt6.QtWidgets import QApplication
from vista.ventana import MainWindow
from controlador.productos_controlador import Controller
from PyQt6.QtCore import QLocale


app = QApplication([])
QLocale.setDefault(QLocale(QLocale.Language.Spanish, QLocale.Country.Spain))
ventana = MainWindow()
controlador = Controller(ventana)
ventana.show()
app.exec()

#Con QTDesigner
# app = QApplication([])
# ventana = MainWindow()
# ui = Ui_MainWindow()
# ui.setupUI(ventana)
# controlador = Controller(ui)
# ventana.show()
# app.exec()