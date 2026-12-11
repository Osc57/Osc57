from PyQt6.QtWidgets import QCheckBox, QComboBox, QLabel, QLineEdit, QMainWindow, QHBoxLayout, QPushButton, QRadioButton, QVBoxLayout, QWidget

class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()

        self.resize(450, 150)

        # Configuración de la interfaz
        globalHolder = QVBoxLayout()

        #Botones de acción
        botonesHolder = QHBoxLayout()
        btnCarreras = QPushButton("Carreras")
        btnClubes = QPushButton("Clubes")
        btnCorredores = QPushButton("Corredores")
        btnInscripciones = QPushButton("Inscripciones")

        botonesHolder.addWidget(btnCarreras)
        botonesHolder.addWidget(btnClubes)
        botonesHolder.addWidget(btnCorredores)
        botonesHolder.addWidget(btnInscripciones)

        #Botón Salir
        btnSalir = QPushButton("Salir")

        globalHolder.addLayout(botonesHolder)
        globalHolder.addWidget(btnSalir)
        
        widget = QWidget()
        widget.setLayout(globalHolder)
        self.setCentralWidget(widget)