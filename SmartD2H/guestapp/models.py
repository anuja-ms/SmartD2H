from django.db import models
from adminapp.models import Tbl_location

# Create your models here.
class Tbl_login(models.Model):
    loginid=models.AutoField(primary_key=True)
    username=models.CharField(max_length=25)
    password=models.CharField(max_length=25)
    role=models.CharField(max_length=25)

class Tbl_customer(models.Model):
    customerid=models.AutoField(primary_key=True)
    loginid=models.ForeignKey(Tbl_login,on_delete=models.CASCADE)
    customername=models.CharField(max_length=25)
    email=models.CharField(max_length=50)
    contactnumber=models.BigIntegerField()
    aadharnumber=models.BigIntegerField()
    smartcardnumber=models.BigIntegerField()
    status=models.CharField(max_length=25)
    packenddate=models.DateField(null=True)
