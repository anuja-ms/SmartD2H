from django.db import models

# Create your models here.
class Tbl_district(models.Model):
    districtid=models.AutoField(primary_key=True)
    districtname=models.CharField(max_length=25)   

class Tbl_package(models.Model):
    packageid=models.AutoField(primary_key=True)
    packagename=models.CharField(max_length=25)
    amount=models.BigIntegerField()
    days=models.BigIntegerField()    

class Tbl_channel(models.Model):
    channelid=models.AutoField(primary_key=True)
    channelname=models.CharField(max_length=25)
    language=models.CharField(max_length=25)
    logo=models.ImageField()    

class Tbl_location(models.Model):
    locationid=models.AutoField(primary_key=True)
    locationname=models.CharField(max_length=25)  
    districtid=models.ForeignKey(Tbl_district,on_delete=models.CASCADE) 

class Tbl_packagechannel(models.Model):
    packagechannelid=models.AutoField(primary_key=True)
    packageid=models.ForeignKey(Tbl_package,on_delete=models.CASCADE)
    channelid=models.ForeignKey(Tbl_channel,on_delete=models.CASCADE)   