from wtforms import Form
from wtforms import IntegerField, StringField, SelectField, RadioField, SelectMultipleField
from wtforms import validators


class ClienteForm(Form):

    nombreCompleto = StringField("Nombre Completo", [
        validators.DataRequired(message="El nombre es requerido")
    ])

    direccion = StringField("Direccion", [
        validators.DataRequired(message="La direccion es requerida")
    ])

    telefono = StringField("Telefono", [
        validators.DataRequired(message="El telefono es requerido")
    ])


class PizzaForm(Form):

    tamano = RadioField("Tamaño",
        choices=[
            ('Chica','Chica'),
            ('Mediana','Mediana'),
            ('Grande','Grande')
        ],
        validators=[
            validators.InputRequired(message="Selecciona un tamaño de pizza")
        ]
    )

    # CAMBIO IMPORTANTE
    ingredientes = SelectMultipleField("Ingredientes",
        choices=[
            ('Jamon','Jamon'),
            ('Piña','Piña'),
            ('Champiñones','Champiñones')
        ]
    )

    cantidad = IntegerField("Numero de Pizzas", [
        validators.DataRequired(message="La cantidad es requerida"),
        validators.NumberRange(min=1, message="La cantidad debe ser mayor a 0")
    ])


class ConsultaDiaForm(Form):
    dia = SelectField("Dia de la semana", 
        choices=[
            ('Monday', 'Lunes'), 
            ('Tuesday', 'Martes'), 
            ('Wednesday', 'Miercoles'),
            ('Thursday', 'Jueves'), 
            ('Friday', 'Viernes'), 
            ('Saturday', 'Sabado'), 
            ('Sunday', 'Domingo')
        ],
        validators=[validators.DataRequired(message="Selecciona un dia")]
    )


class ConsultaMesForm(Form):
    mes = SelectField("Mes", 
        choices=[
            (1, 'Enero'), (2, 'Febrero'), (3, 'Marzo'), 
            (4, 'Abril'), (5, 'Mayo'), (6, 'Junio'),
            (7, 'Julio'), (8, 'Agosto'), (9, 'Septiembre'),
            (10, 'Octubre'), (11, 'Noviembre'), (12, 'Diciembre')
        ],
        validators=[validators.DataRequired(message="Selecciona un mes")]
    )