python
import pandas as pd
import psycopg2

def import_students():
    df = pd.read_csv('database/data/students.csv')

    print("Студенты импортированы")

def import_grades():
    df = pd.read_csv('database/data/academic_grades.csv')
    
    print("Оценки импортированы")

if name == "__main__":
    import_students()
    import_grades()