from flask import Flask, request, jsonify
import pymysql.cursors 
import jwt
import datetime
from functools import wraps
from flask_cors import CORS 

app = Flask(__name__)
# CORS permite que el navegador (Frontend) consuma esta API
CORS(app)  

# ==============================================================================
# CONFIGURACIÓN DEL ENTORNO
# ==============================================================================
app.config['MYSQL_HOST'] = 'bnhb7zibhomqtjcy0q4j-mysql.services.clever-cloud.com'
app.config['MYSQL_USER'] = 'undo00jxtmerdosi' 
app.config['MYSQL_PASSWORD'] = 'dCxvI9uR5wdFc8NHVuVD' 
app.config['MYSQL_DATABASE'] = 'bnhb7zibhomqtjcy0q4j'
app.config['SECRET_KEY'] = 'clave_maestra_2025' 

# ==============================================================================
# HELPER: GESTIÓN DE BASE DE DATOS
# ==============================================================================
def get_db_connection():
    return pymysql.connect(
        host=app.config['MYSQL_HOST'],
        user=app.config['MYSQL_USER'],
        password=app.config['MYSQL_PASSWORD'],
        database=app.config['MYSQL_DATABASE'],
        cursorclass=pymysql.cursors.DictCursor
    )

# ==============================================================================
# MIDDLEWARE: SEGURIDAD (DECORADOR)
# ==============================================================================
def token_required(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        token = request.headers.get('X-Access-Token')
        if not token: return jsonify({'message': 'Falta Token de autenticación'}), 401
        try:
            data = jwt.decode(token, app.config['SECRET_KEY'], algorithms=["HS256"])
            current_user_id = data['user_id']
        except: return jsonify({'message': 'Token inválido o expirado'}), 401
        return f(current_user_id, *args, **kwargs)
    return decorated

# ==============================================================================
# MÓDULO 1: AUTENTICACIÓN (LOGIN/REGISTRO)
# ==============================================================================

@app.route('/api/login', methods=['POST'])
def login():
    data = request.get_json()
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT id, username FROM usuario WHERE username=%s AND password=%s", (data.get('username'), data.get('password')))
    user = cursor.fetchone()
    conn.close()
    
    if not user: return jsonify({'message': 'Credenciales incorrectas'}), 401
    
    token = jwt.encode({'user_id': user['id'], 'exp': datetime.datetime.utcnow() + datetime.timedelta(hours=24)}, app.config['SECRET_KEY'], algorithm="HS256")
    return jsonify({'token': token, 'username': user['username']})

@app.route('/api/register', methods=['POST'])
def register():
    data = request.get_json()
    conn = get_db_connection()
    cursor = conn.cursor()
    try:
        cursor.execute("INSERT INTO usuario (username, password, rol_id_fk) VALUES (%s, %s, 2)", (data.get('username'), data.get('password')))
        conn.commit()
        return jsonify({'message': 'Usuario creado exitosamente'}), 201
    except: return jsonify({'message': 'Error: El usuario ya existe o datos inválidos'}), 500
    finally: conn.close()

# ==============================================================================
# MÓDULO 2: GESTIÓN ESPACIAL (PARCELAS)
# ==============================================================================

@app.route('/api/terrenos', methods=['GET'])
@token_required
def get_terrenos(current_user_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    # Agregamos 'axis-order=long-lat' para que nos devuelva las coordenadas bien ordenadas
    cursor.execute("SELECT id, nombre, descripcion, ST_AsText(geometry, 'axis-order=long-lat') as wkt FROM terrenos WHERE usuario_id_fk=%s", (current_user_id,))
    rows = cursor.fetchall()
    conn.close()
    return jsonify({'terrenos': rows})

@app.route('/api/terrenos', methods=['POST'])
@token_required
def create_terreno(current_user_id):
    """
    Guarda nueva parcela con corrección axis-order para MySQL 8.
    """
    data = request.get_json()
    conn = get_db_connection()
    cursor = conn.cursor()
    desc = data.get('descripcion', '') 
    
    # CORRECCIÓN IMPORTANTE AQUÍ: axis-order=long-lat
    cursor.execute("INSERT INTO terrenos (nombre, descripcion, geometry, usuario_id_fk) VALUES (%s, %s, ST_GeomFromText(%s, 4326, 'axis-order=long-lat'), %s)", 
                   (data['nombre'], desc, data['wkt_polygon'], current_user_id))
    
    conn.commit()
    new_id = cursor.lastrowid
    conn.close()
    return jsonify({'id': new_id}), 201

@app.route('/api/terrenos/<int:id>', methods=['PUT'])
@token_required
def update_terreno(current_user_id, id):
    data = request.get_json()
    conn = get_db_connection()
    cursor = conn.cursor()
    
    if 'wkt_polygon' in data: 
        # CORRECCIÓN IMPORTANTE AQUÍ TAMBIÉN
        cursor.execute("UPDATE terrenos SET geometry=ST_GeomFromText(%s, 4326, 'axis-order=long-lat') WHERE id=%s AND usuario_id_fk=%s", (data['wkt_polygon'], id, current_user_id))
    
    if 'nombre' in data:
        cursor.execute("UPDATE terrenos SET nombre=%s WHERE id=%s AND usuario_id_fk=%s", (data['nombre'], id, current_user_id))
        
    if 'descripcion' in data: 
        cursor.execute("UPDATE terrenos SET descripcion=%s WHERE id=%s AND usuario_id_fk=%s", (data['descripcion'], id, current_user_id))
        
    conn.commit()
    conn.close()
    return jsonify({'message': 'Actualizado'})

@app.route('/api/terrenos/<int:id>', methods=['DELETE'])
@token_required
def delete_terreno(current_user_id, id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM terrenos WHERE id=%s AND usuario_id_fk=%s", (id, current_user_id))
    conn.commit()
    conn.close()
    return jsonify({'message': 'Eliminado'})

# ==============================================================================
# MÓDULO 3: INCIDENCIAS (SISTEMA DE REPORTES)
# ==============================================================================

@app.route('/api/incidencias', methods=['POST'])
@token_required
def create_incidencia(current_user_id):
    data = request.get_json()
    conn = get_db_connection()
    cursor = conn.cursor()
    try:
        cursor.execute("INSERT INTO incidencia (titulo, usuario_reporta_fk, tipo_id_fk, estado_id_fk) VALUES (%s, %s, %s, 1)", 
                       (data['titulo'], current_user_id, data['tipo_id']))
        inc_id = cursor.lastrowid
        cursor.execute("INSERT INTO terreno_incidencia (terreno_id_fk, incidencia_id_fk) VALUES (%s, %s)", 
                       (data['terreno_id'], inc_id))
        conn.commit()
        return jsonify({'message': 'Reporte guardado'}), 201
    except Exception as e:
        return jsonify({'message': str(e)}), 500
    finally:
        conn.close()

@app.route('/api/incidencias', methods=['GET'])
@token_required
def get_incidencias(current_user_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    sql = """
        SELECT i.id, i.titulo, ti.terreno_id_fk 
        FROM incidencia i
        JOIN terreno_incidencia ti ON i.id = ti.incidencia_id_fk
        WHERE i.usuario_reporta_fk = %s
    """
    cursor.execute(sql, (current_user_id,))
    rows = cursor.fetchall()
    conn.close()
    return jsonify({'incidencias': rows})

@app.route('/api/incidencias/<int:id>', methods=['DELETE'])
@token_required
def delete_incidencia(current_user_id, id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM incidencia WHERE id=%s AND usuario_reporta_fk=%s", (id, current_user_id))
    conn.commit()
    conn.close()
    return jsonify({'message': 'Resuelto'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0')