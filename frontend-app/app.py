from flask import Flask, request, render_template_string
import mysql.connector

app = Flask(__name__)

form_html = """
<html>
  <body>
    <h2>User Info Form</h2>
    <form method="POST">
      Name: <input type="text" name="name"><br><br>
      Email: <input type="text" name="email"><br><br>
      <input type="submit" value="Submit">
    </form>
    {% if name and email %}
      <p>Submitted: {{ name }} ({{ email }})</p>
    {% endif %}
  </body>
</html>
"""

@app.route('/', methods=['GET', 'POST'])
def index():
    name = email = ''
    if request.method == 'POST':
        name = request.form.get('name')
        email = request.form.get('email')

        # Connect to MySQL backend
        db = mysql.connector.connect(
            host="10.0.2.131",  # Replace with your backend private IP
            user="root",
            password="rootpassword",  # Match backend.sh password
            database="sampledb"
        )

        cursor = db.cursor()
        cursor.execute("CREATE TABLE IF NOT EXISTS users (name VARCHAR(100), email VARCHAR(100))")
        cursor.execute("INSERT INTO users (name, email) VALUES (%s, %s)", (name, email))
        db.commit()
        cursor.close()
        db.close()

    return render_template_string(form_html, name=name, email=email)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)
