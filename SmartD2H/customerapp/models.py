from django.db import models
from adminapp.models import Tbl_package
from guestapp.models import Tbl_customer
# Create your models here.

class Tbl_recharge(models.Model):
    rechargeid=models.AutoField(primary_key=True)
    customerid=models.ForeignKey(Tbl_customer,on_delete=models.CASCADE)
    packageid=models.ForeignKey(Tbl_package,on_delete=models.CASCADE)
    startdate=models.DateField(auto_now_add=True)
    enddate=models.DateField()
    amount=models.IntegerField()  

class Tbl_payment(models.Model):
    paymentid=models.AutoField(primary_key=True)
    rechargeid=models.ForeignKey(Tbl_recharge,on_delete=models.CASCADE)
    paydate=models.DateField(auto_now_add=True)
    amount=models.IntegerField()
    status=models.CharField(max_length=25)

class Tbl_complaint(models.Model):
    complaintid=models.AutoField(primary_key=True)
    customerid=models.ForeignKey(Tbl_customer,on_delete=models.CASCADE)
    complaintdate=models.DateField(auto_now_add=True)
    complaint=models.CharField(max_length=100)
    status=models.CharField(max_length=100,null=True)