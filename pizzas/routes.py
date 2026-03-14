from . import pizzas
from flask import render_template, request, redirect, url_for, flash, session
from models import db, Pizzas, Clientes, Pedidos, DetallePedido
from datetime import date, datetime
from sqlalchemy import func, extract
from forms import ClienteForm, PizzaForm


@pizzas.route('/', methods=['GET','POST'])
def index():

    cliente_form = ClienteForm(request.form)
    pizza_form = PizzaForm(request.form)

    if 'carrito' not in session:
        session['carrito'] = []

    cliente_temp = session.get('cliente_temp', {})

    hoy = date.today()

    filtro_dia = request.args.get('dia', '')
    filtro_mes = request.args.get('mes', '')

    ventas_query = db.session.query(Pedidos, Clientes).join(
        Clientes, Pedidos.cliente_id == Clientes.id
    )

    if filtro_dia:
        fecha_filtro = datetime.strptime(filtro_dia, '%Y-%m-%d').date()
        ventas_query = ventas_query.filter(Pedidos.fecha == fecha_filtro)

    elif filtro_mes:
        año, mes = map(int, filtro_mes.split('-'))
        ventas_query = ventas_query.filter(
            extract('year', Pedidos.fecha) == año,
            extract('month', Pedidos.fecha) == mes
        )
    else:
        ventas_query = ventas_query.filter(Pedidos.fecha == hoy)

    ventas_hoy = ventas_query.all()

    total_query = db.session.query(func.sum(Pedidos.total))

    if filtro_dia:
        fecha_filtro = datetime.strptime(filtro_dia, '%Y-%m-%d').date()
        total_query = total_query.filter(Pedidos.fecha == fecha_filtro)

    elif filtro_mes:
        año, mes = map(int, filtro_mes.split('-'))
        total_query = total_query.filter(
            extract('year', Pedidos.fecha) == año,
            extract('month', Pedidos.fecha) == mes
        )
    else:
        total_query = total_query.filter(Pedidos.fecha == hoy)

    total_ventas_hoy = total_query.scalar() or 0

    return render_template(
        'pizzeria/index.html',
        carrito=session['carrito'],
        ventas_hoy=ventas_hoy,
        total_ventas_hoy=total_ventas_hoy,
        hoy=hoy,
        cliente_temp=cliente_temp,
        filtro_dia=filtro_dia,
        filtro_mes=filtro_mes,
        cliente_form=cliente_form,
        pizza_form=pizza_form
    )


@pizzas.route('/agregar', methods=['POST'])
def agregar():

    cliente_form = ClienteForm(request.form)
    pizza_form = PizzaForm(request.form)

    carrito = session.get('carrito', [])

    if not cliente_form.validate():
        flash("Datos del cliente incorrectos")
        return redirect(url_for('pizzas.index'))

    if not pizza_form.validate():
        flash("Datos de pizza incorrectos")
        return redirect(url_for('pizzas.index'))

    nombre = cliente_form.nombreCompleto.data
    direccion = cliente_form.direccion.data
    telefono = cliente_form.telefono.data

    session['cliente_temp'] = {
        'nombre': nombre,
        'direccion': direccion,
        'telefono': telefono
    }

    tamano = pizza_form.tamano.data
    ingredientes = request.form.getlist('ingredientes')
    cantidad = pizza_form.cantidad.data

    precios = {
        'Chica': 40,
        'Mediana': 80,
        'Grande': 120
    }

    precio_base = precios[tamano]
    precio_ingredientes = len(ingredientes) * 10
    precio_unitario = precio_base + precio_ingredientes
    subtotal = precio_unitario * cantidad

    pizza_item = {
        'tamano': tamano,
        'ingredientes': ', '.join(ingredientes),
        'cantidad': cantidad,
        'precio_unitario': precio_unitario,
        'subtotal': subtotal
    }

    carrito.append(pizza_item)

    session['carrito'] = carrito
    session.modified = True

    flash('Pizza agregada')

    return redirect(url_for('pizzas.index'))


@pizzas.route('/quitar/<int:index>', methods=['POST'])
def quitar(index):

    carrito = session.get('carrito', [])

    if 0 <= index < len(carrito):
        carrito.pop(index)

        session['carrito'] = carrito
        session.modified = True

    return redirect(url_for('pizzas.index'))


@pizzas.route('/terminar', methods=['POST'])
def terminar():

    cliente_form = ClienteForm(request.form)

    carrito = session.get('carrito', [])

    if not carrito:
        flash('No hay pizzas en el carrito')
        return redirect(url_for('pizzas.index'))

    nombre = cliente_form.nombreCompleto.data
    direccion = cliente_form.direccion.data
    telefono = cliente_form.telefono.data

    cliente = Clientes(
        nombreCompleto=nombre,
        direccion=direccion,
        telefono=telefono
    )

    db.session.add(cliente)
    db.session.commit()

    total = sum(p['subtotal'] for p in carrito)

    fecha_form = request.form.get('fecha')

    if not fecha_form:
        flash("Debes seleccionar una fecha")
        return redirect(url_for('pizzas.index'))

    fecha = datetime.strptime(fecha_form, "%Y-%m-%d").date()

    pedido = Pedidos(
        cliente_id=cliente.id,
        fecha=fecha,
        total=total
    )

    db.session.add(pedido)
    db.session.commit()

    for pizza in carrito:

        nueva_pizza = Pizzas(
            tamanio=pizza['tamano'],
            ingredientes=pizza['ingredientes'],
            precio=pizza['precio_unitario']
        )

        db.session.add(nueva_pizza)
        db.session.flush()

        detalle = DetallePedido(
            pedido_id=pedido.id,
            pizza_id=nueva_pizza.id,
            cantidad=pizza['cantidad'],
            subtotal=pizza['subtotal']
        )

        db.session.add(detalle)

    db.session.commit()

    session['carrito'] = []
    session['cliente_temp'] = {}
    session.modified = True

    return redirect(url_for('pizzas.detalle_pedido', pedido_id=pedido.id))


@pizzas.route('/detalle_pedido/<int:pedido_id>')
def detalle_pedido(pedido_id):

    pedido = Pedidos.query.get_or_404(pedido_id)

    cliente = Clientes.query.get(pedido.cliente_id)

    detalles = DetallePedido.query.filter_by(
        pedido_id=pedido_id
    ).all()

    for d in detalles:
        d.pizza = Pizzas.query.get(d.pizza_id)

    return render_template(
        'pizzeria/detalles.html',
        pedido=pedido,
        cliente=cliente,
        detalles=detalles,
        total=pedido.total
    )