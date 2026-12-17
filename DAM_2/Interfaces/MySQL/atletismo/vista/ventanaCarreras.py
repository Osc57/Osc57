from PyQt6.QtWidgets import QCheckBox, QComboBox, QDateEdit, QLabel, QLineEdit, QMainWindow, QHBoxLayout, QPushButton, QRadioButton, QVBoxLayout, QWidget
from PyQt6.QtCore import QDate

class VentanaCarreras(QMainWindow):
    def __init__(self):
        super().__init__()

        self.resize(450, 150)

        # Configuración de la interfaz
        globalHolder = QVBoxLayout()

        #ID
        idHolder = QHBoxLayout()
        id = QLabel("Id: ")
        self.idText = QLineEdit();

        idHolder.addWidget(id)
        idHolder.addWidget(self.idText)

        #Carrera
        carreraHolder = QHBoxLayout()
        carrera = QLabel("Carrera: ")
        self.carreraText = QLineEdit()

        carreraHolder.addWidget(carrera)
        carreraHolder.addWidget(self.carreraText)
        
        #Distancia
        distanciaHolder = QHBoxLayout()
        distancia = QLabel("Distancia: ")
        self.distanciaText = QLineEdit()

        distanciaHolder.addWidget(distancia)
        distanciaHolder.addWidget(self.distanciaText)

        #Fecha
        #self.v.Fecha.setDisplayFormat("dd/MM/yyyy")
        fechaHolder = QHBoxLayout()
        fecha = QLabel("Fecha: ")
        self.fechaDate = QDateEdit()

        fechaHolder.addWidget(fecha)
        fechaHolder.addWidget(self.fechaDate)

        #Importe
        importeHolder = QHBoxLayout()
        importe = QLabel("Importe: ")
        self.importeText = QLineEdit()

        importeHolder.addWidget(importe)
        importeHolder.addWidget(self.importeText)

        #Fila botones para saltar registros
        botonesSkipHolder = QHBoxLayout()
        self.botonPrimero = QPushButton("<<")
        self.botonAnterior = QPushButton("<")
        self.botonSiguente = QPushButton(">")
        self.botonUltimo = QPushButton(">>")
        
        botonesSkipHolder.addWidget(self.botonPrimero)
        botonesSkipHolder.addWidget(self.botonAnterior)
        botonesSkipHolder.addWidget(self.botonSiguente)
        botonesSkipHolder.addWidget(self.botonUltimo)

        #Fila botones
        botonesHolder = QHBoxLayout()
        self.btnAgregarRegistro = QPushButton("Agregar nuevo registro")
        self.btnGuardar = QPushButton("Guardar")
        
        botonesHolder.addWidget(self.btnAgregarRegistro)
        botonesHolder.addWidget(self.btnGuardar)


        globalHolder.addLayout(idHolder)
        globalHolder.addLayout(carreraHolder) 
        globalHolder.addLayout(distanciaHolder)
        globalHolder.addLayout(fechaHolder)
        globalHolder.addLayout(importeHolder)
        globalHolder.addLayout(botonesSkipHolder)
        globalHolder.addLayout(botonesHolder)

        
        widget = QWidget()
        widget.setLayout(globalHolder)
        self.setCentralWidget(widget)