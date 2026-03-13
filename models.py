from flask_sqlalchemy import SQLAlchemy
import datetime

db = SQLAlchemy()

class Clientes(db.Model):
    __tablename__ = 'clientes'
    
    id = db.Column(db.Integer, primary_key=True)
    nombreCompleto = db.Column(db.String(100))
    direccion = db.Column(db.String(120))
    telefono = db.Column(db.String(20))
    fecha_registro = db.Column(
        db.DateTime,
        default=datetime.datetime.now
    )
    
    pedidos = db.relationship(
        'Pedidos',
        back_populates='cliente'
    )

class Pizzas(db.Model):
    __tablename__ = 'pizzas'
    
    id = db.Column(db.Integer, primary_key=True)
    tamanio = db.Column(db.String(20))
    ingredientes = db.Column(db.String(200))
    precio = db.Column(db.Numeric(8,2))
    
    detalles = db.relationship(
        'DetallePedido',
        back_populates='pizza'
    )

class Pedidos(db.Model):
    __tablename__ = 'pedidos'
    
    id = db.Column(db.Integer, primary_key=True)
    fecha = db.Column(db.Date, default=datetime.date.today)
    total = db.Column(db.Numeric(10,2))
    
    cliente_id = db.Column(
        db.Integer,
        db.ForeignKey('clientes.id'),
        nullable=False
    )
    
    cliente = db.relationship('Clientes', back_populates='pedidos')
    
    detalles = db.relationship(
        'DetallePedido',
        back_populates='pedido'
    )

class DetallePedido(db.Model):
    __tablename__ = 'detalle_pedido'
    
    id = db.Column(db.Integer, primary_key=True)
    cantidad = db.Column(db.Integer, nullable=False)
    subtotal = db.Column(db.Numeric(10,2), nullable=False)
    
    pedido_id = db.Column(
        db.Integer,
        db.ForeignKey('pedidos.id'),
        nullable=False
    )
    
    pizza_id = db.Column(
        db.Integer,
        db.ForeignKey('pizzas.id'),
        nullable=False
    )
    
    pedido = db.relationship('Pedidos', back_populates='detalles')
    pizza = db.relationship('Pizzas', back_populates='detalles')
    
    __table_args__ = (
        db.UniqueConstraint('pedido_id', 'pizza_id', name='uq_pedido_pizza'),
    )