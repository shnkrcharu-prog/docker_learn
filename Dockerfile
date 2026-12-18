#start from a box that already has python 3.9
FROM python:3.9

#work inside a folder called /app in the box
WORKDIR /app

#import the libraries first
COPY requirements.txt 
RUN pip install --NO-cache-dir -r requirements.txt

#copy the rest of the code
COPY . .

#Start the game
CMD gunicorn --bind 0.0.0.0:8000 app:app
