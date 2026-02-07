from django.shortcuts import render,redirect
from django.http import HttpResponse,JsonResponse
from guestapp.models import Tbl_login,Tbl_customer
from adminapp.models import Tbl_district,Tbl_location,Tbl_package
import smtplib
from email.message import EmailMessage

# Create your views here.

def login(request):
    return render(request,'guest/login.html')
def login_process(request):
    if request.method == 'POST':
        username=request.POST.get("username")
        password=request.POST.get("password")
        if Tbl_login.objects.filter(username=username,password=password).exists():
           logindata=Tbl_login.objects.get(username=username,password=password)
           request.session['loginid']=logindata.loginid
           role=logindata.role
           if role == "admin":
               return redirect('/admin/adminhome')
           elif role == "customer":    
                return redirect('/customer/customerhome')
        else:
            context={"error":"Incorrect username or password"}
            return render(request, "guest/login.html",context)

def guesthome(request):
    package=Tbl_package.objects.all
    return render(request,'guest/index.html',{'package':package})     

def customer(request):
    return render(request,'guest/customer.html')    

def customer_process(request):
    if request.method == "POST":
        # Save login details
        lob = Tbl_login()
        lob.username = request.POST.get("username")
        lob.password = request.POST.get("password")
        lob.role = "customer"
        lob.save()

        # Save customer details
        rob = Tbl_customer()
        rob.status = "active"
        rob.customername = request.POST.get("customername")
        rob.email = request.POST.get("email")
        rob.contactnumber = request.POST.get("contactnumber")
        rob.aadharnumber = request.POST.get("aadharnumber")
        rob.smartcardnumber = request.POST.get("smartcardnumber")
        rob.loginid = lob
        rob.save()

        # Email sending logic
        email = request.POST.get('email')  # Recipient's email
        try:
            msg = EmailMessage()
            msg.set_content('You are successfully registered in SmartD2H,the D2H Recharging Portal')
            msg['Subject'] = "Registration Completed"
            msg['From'] = 'meeraaziz963@gmail.com'
            msg['To'] = email

            with smtplib.SMTP_SSL('smtp.gmail.com', 465) as smtp:
                smtp.login('meeraaziz963@gmail.com', 'mfoo bnte ozkm zqzk')
                smtp.send_message(msg)

        except smtplib.SMTPException as e:
            return HttpResponse(f"<script>alert('Email sending failed: {e}');""window.location='/';</script>")

        return HttpResponse("<script>alert('Successfully registered');""window.location='/';</script>")

def packages(request):
    package=Tbl_package.objects.all()
    return render(request,'guest/packages.html',{'package':package}) 