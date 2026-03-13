from flask import Flask, render_template
from flask_migrate import Migrate  
from flask import Flask
from config import DevelopmentConfig
from models import db
from pizzas import pizzas
import os


app = Flask(__name__)
app.config.from_object(DevelopmentConfig)
db.init_app(app)
app.register_blueprint(pizzas ) 
migrate = Migrate(app, db) 



@app.route("/")
def index():
    return render_template("pizzeria/index.html")

if __name__ == '__main__':
    with app.app_context():
        db.create_all()
app.run()