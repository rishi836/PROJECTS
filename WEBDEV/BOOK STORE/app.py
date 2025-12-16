# app.py

from flask import Flask
from settings import Config

app = Flask(__name__, static_folder=Config.STATIC, static_url_path=Config.STATIC_URL_PATH)
app.config.from_object(Config)

# Example route serving static files
@app.route('/')
def home():
    return app.send_static_file('index.html')

if __name__ == '__main__':
    app.run()
# settings.py (Flask configuration)
