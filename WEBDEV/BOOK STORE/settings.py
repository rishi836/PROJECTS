# settings.py (Flask configuration)

import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

class Config:
    # Basic Flask settings
    SECRET_KEY = os.getenv('SECRET_KEY', 'dev-secret-key-123')
    DEBUG = os.getenv('FLASK_ENV') == 'development'
    
    # Static files configuration
    STATIC_FOLDER = 'static'  # Name of your static folder
    STATIC_URL_PATH = '/static'  # URL prefix for static files
    STATIC_ROOT = os.path.join('staticfiles')  # For production deployment
    
    # Where Flask will look for static files
    # (relative to your application root)
    STATIC_PATHS = [
        os.path.join(STATIC_FOLDER, 'css'),
        os.path.join(STATIC_FOLDER, 'js'),
        os.path.join(STATIC_FOLDER, 'images'),
        os.path.join(STATIC_FOLDER, 'fonts')
    ]
    
    # Cache control for static files
    SEND_FILE_MAX_AGE_DEFAULT = 3600  # 1 hour cache for static files
    
    # File upload settings
    MAX_CONTENT_LENGTH = 16 * 1024 * 1024  # 16MB upload limit
    UPLOAD_FOLDER = os.path.join(STATIC_FOLDER, 'uploads')
    ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg', 'gif', 'pdf'}
    
    # Template settings
    TEMPLATES_AUTO_RELOAD = True
    
    # Database settings
    SQLALCHEMY_DATABASE_URI = os.getenv('DATABASE_URL', 'sqlite:///site.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False

class ProductionConfig(Config):
    DEBUG = False
    SEND_FILE_MAX_AGE_DEFAULT = 86400  # 1 day cache for production
    STATIC_ROOT = os.path.join('staticfiles')  # For production deployment

class DevelopmentConfig(Config):
    DEBUG = True
    TEMPLATES_AUTO_RELOAD = True
    SEND_FILE_MAX_AGE_DEFAULT = 0  # No cache in development
