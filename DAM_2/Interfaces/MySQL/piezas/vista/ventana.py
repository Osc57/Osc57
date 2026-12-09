from PyQt6.QtWidgets import QComboBox, QLabel, QLineEdit, QMainWindow, QHBoxLayout, QPushButton, QVBoxLayout, QWidget

class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()

        self.resize(450, 150)

        # Configuración de la interfaz
        globalHolder = QVBoxLayout()

        # Fila Id
        idHolder = QHBoxLayout()
        id = QLabel("Id:")
        self.idText = QLineEdit()
        idHolder.addWidget(id)
        idHolder.addWidget(self.idText)

        # Fila Nombre
        nombreHolder = QHBoxLayout()
        nombre = QLabel("Nombre:")
        self.nombreText = QLineEdit()
        nombreHolder.addWidget(nombre)
        nombreHolder.addWidget(self.nombreText)

        # Fila Precio 
        precioHolder = QHBoxLayout()
        precio = QLabel("Precio:")
        self.precioText = QLineEdit()
        precioHolder.addWidget(precio)
        precioHolder.addWidget(self.precioText)

        #Fila Unidades
        unidadesHolder = QHBoxLayout()
        unidades = QLabel("Unidades:")
        self.unidadesText = QLineEdit()
        unidadesHolder.addWidget(unidades)
        unidadesHolder.addWidget(self.unidadesText)

        #Fila ComboBox
        comboBoxHolder = QHBoxLayout()
        label = QLabel("Tipo: ")
        self.comboBox = QComboBox()

        comboBoxHolder.addWidget(label)
        comboBoxHolder.addWidget(self.comboBox)

        #Fila botones para saltar registros
        botonesHolder = QHBoxLayout()
        self.botonPrimero = QPushButton("<<")
        self.botonAnterior = QPushButton("<")
        self.botonSiguente = QPushButton(">")
        self.botonUltimo = QPushButton(">>")

        botonesHolder.addWidget(self.botonPrimero)
        botonesHolder.addWidget(self.botonAnterior)
        botonesHolder.addWidget(self.botonSiguente)
        botonesHolder.addWidget(self.botonUltimo)

        # Añadir filas al layout principal
        globalHolder.addLayout(idHolder)
        globalHolder.addLayout(nombreHolder)
        globalHolder.addLayout(precioHolder)
        globalHolder.addLayout(unidadesHolder)
        globalHolder.addLayout(comboBoxHolder)
        globalHolder.addLayout(botonesHolder)

        widget = QWidget()
        widget.setLayout(globalHolder)
        self.setCentralWidget(widget)

