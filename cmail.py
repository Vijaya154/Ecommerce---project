import smtplib
from email.message import EmailMessage
def send_mail(to,body,subject):
    server=smtplib.SMTP_SSL('smtp.gmail.com',465)#SSL for to secure the data
    server.login('jampanavijaya154@gmail.com','ebvb udzx ailc floe')
    msg=EmailMessage()#create a obj for EmailMessage format
    msg['FROM']='jampanavijaya154@gmail.com'
    msg['TO']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    server.close()