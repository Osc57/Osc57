from PyQt6.QtWidgets import QCheckBox, QComboBox, QLabel, QLineEdit, QMainWindow, QHBoxLayout, QPushButton, QRadioButton, QVBoxLayout, QWidget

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

        # Fila Producto
        productoHolder = QHBoxLayout()
        producto = QLabel("Producto:")
        self.productoText = QLineEdit()
        productoHolder.addWidget(producto)
        productoHolder.addWidget(self.productoText)

        # Fila Precio 
        precioHolder = QHBoxLayout()
        precio = QLabel("Precio:")
        self.precioText = QLineEdit()
        precioHolder.addWidget(precio)
        precioHolder.addWidget(self.precioText)

        #Fila Ventas
        ventasHolder = QHBoxLayout()
        ventas = QLabel("Ventas:")
        self.ventasText = QLineEdit()
        ventasHolder.addWidget(ventas)
        ventasHolder.addWidget(self.ventasText)

        #Fila Importe
        importeHolder = QHBoxLayout()
        importe = QLabel("Importe:")
        self.importeText = QLineEdit()
        importeHolder.addWidget(importe)
        importeHolder.addWidget(self.importeText)

        #Fila Importe IVA
        importeIvaHolder = QHBoxLayout()
        importeIva = QLabel("Importe con IVA:")
        self.importeIvaText = QLineEdit()
        importeIvaHolder.addWidget(importeIva)
        importeIvaHolder.addWidget(self.importeIvaText)

        #Fila ComboBox Categoria
        comboBoxCategoriaHolder = QHBoxLayout()
        labelCat = QLabel("Categoria: ")
        self.comboBoxCategoria = QComboBox()

        comboBoxCategoriaHolder.addWidget(labelCat)
        comboBoxCategoriaHolder.addWidget(self.comboBoxCategoria)
        
        #Fila ComboBox Marca
        comboBoxMarcaHolder = QHBoxLayout()
        labelMarc = QLabel("Marca: ")
        self.comboBoxMarca = QComboBox()
        
        comboBoxMarcaHolder.addWidget(labelMarc)
        comboBoxMarcaHolder.addWidget(self.comboBoxMarca)

        #Fila Opciones
        checkBoxHolder = QHBoxLayout()
        labelOp = QLabel("Opciones: ")
        self.checkBoxWifi = QCheckBox("Wifi")
        self.checkBoxBlue = QCheckBox("Bluethoot")

        checkBoxHolder.addWidget(labelOp)
        checkBoxHolder.addWidget(self.checkBoxWifi)
        checkBoxHolder.addWidget(self.checkBoxBlue)
        
        #Fila Estado
        radioButtonHolder = QHBoxLayout()
        labelEstado = QLabel("Estado: ")

        self.radioNuevo = QRadioButton("Nuevo")
        self.radioReacondicionado = QRadioButton("Reacondicionado")

        radioButtonHolder.addWidget(labelEstado)
        radioButtonHolder.addWidget(self.radioNuevo)
        radioButtonHolder.addWidget(self.radioReacondicionado)

        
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

        # Añadir filas al layout principal
        globalHolder.addLayout(idHolder)
        globalHolder.addLayout(productoHolder)
        globalHolder.addLayout(precioHolder)
        globalHolder.addLayout(ventasHolder)
        globalHolder.addLayout(importeHolder)
        globalHolder.addLayout(importeIvaHolder)
        globalHolder.addLayout(comboBoxCategoriaHolder)
        globalHolder.addLayout(comboBoxMarcaHolder)
        globalHolder.addLayout(checkBoxHolder)
        globalHolder.addLayout(radioButtonHolder)
        globalHolder.addLayout(botonesSkipHolder)
        globalHolder.addLayout(botonesHolder)

        widget = QWidget()
        widget.setLayout(globalHolder)
        self.setCentralWidget(widget)

