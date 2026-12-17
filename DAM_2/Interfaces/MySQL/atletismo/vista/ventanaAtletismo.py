from PyQt6.QtWidgets import QCheckBox, QComboBox, QLabel, QLineEdit, QMainWindow, QHBoxLayout, QPushButton, QRadioButton, QVBoxLayout, QWidget

class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()

        self.resize(450, 150)

        # Configuración de la interfaz
        globalHolder = QVBoxLayout()

        #Botones de acción
        botonesHolder = QHBoxLayout()
        self.btnCarreras = QPushButton("Carreras")
        self.btnClubes = QPushButton("Clubes")
        self.btnCorredores = QPushButton("Corredores")
        self.btnInscripciones = QPushButton("Inscripciones")

        botonesHolder.addWidget(self.btnCarreras)
        botonesHolder.addWidget(self.btnClubes)
        botonesHolder.addWidget(self.btnCorredores)
        botonesHolder.addWidget(self.btnInscripciones)

        #Botón Salir
        self.btnSalir = QPushButton("Salir")

        globalHolder.addLayout(botonesHolder)
        globalHolder.addWidget(self.btnSalir)
        
        widget = QWidget()
        widget.setLayout(globalHolder)
        self.setCentralWidget(widget)