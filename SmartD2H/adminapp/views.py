from django.shortcuts import render,redirect
from django.http import HttpResponse,JsonResponse
from adminapp.models import Tbl_district,Tbl_package,Tbl_channel,Tbl_location,Tbl_packagechannel
from customerapp.models import Tbl_payment,Tbl_complaint,Tbl_recharge
from guestapp.models import Tbl_customer
from datetime import datetime
from django.db.models import Count 
import xlwt
from django.views.generic import View
from django.views.decorators.cache import cache_control
from django.contrib.auth.decorators import login_required
import smtplib
from email.message import EmailMessage

from collections import defaultdict
from django.shortcuts import render
from django.db.models import Count

def adminhome(request):
    # Line Chart Data: Monthly Payments
    payments = Tbl_payment.objects.filter(status="Completed").select_related(
        'rechargeid__packageid'
    )
    payment_data = defaultdict(lambda: defaultdict(int))  # Nested dictionary for line chart data
    for payment in payments:
        package = payment.rechargeid.packageid.packagename
        month = payment.paydate.strftime('%Y-%m')  # Format date as 'YYYY-MM'
        payment_data[package][month] += payment.amount

    all_months = sorted({month for package_data in payment_data.values() for month in package_data})
    formatted_payment_data = {
        package: [payment_data[package].get(month, 0) for month in all_months]
        for package in payment_data
    }

    # Pie Chart Data: Recharge Distribution
    labels = []
    recharge_data = []
    recharge_queryset = Tbl_recharge.objects.values('packageid__packagename').annotate(total_recharges=Count('rechargeid'))
    for item in recharge_queryset:
        labels.append(item['packageid__packagename'])
        recharge_data.append(item['total_recharges'])

    # Pass both datasets to the template
    return render(request, 'admin/index.html', {
        'months': all_months,
        'formatted_data': formatted_payment_data,
        'labels': labels,
        'recharge_data': recharge_data,
    })


def district(request):
    return render(request,'admin/district.html')

def district_process(request):
    if request.method == 'POST':
         dname=request.POST.get("txtdistrict")
         districtobj=Tbl_district()
         districtobj.districtname=dname
         districtobj.save()
         return HttpResponse("<script>alert ('inserted');window.location='/admin/district';</script>") 

def package(request):
    return render(request,'admin/package.html') 

from django.shortcuts import render

def package_process(request):
    if request.method == 'POST':
        pname = request.POST.get("txtpackage")
        amt = request.POST.get("txtamount")
        day = request.POST.get("txtdays")
        packageobj = Tbl_package()
        packageobj.packagename = pname
        packageobj.amount = amt
        packageobj.days = day
        packageobj.save()
        return HttpResponse("<script>alert('Package inserted successfully');window.location='/admin/viewpackage';</script>") 


def channel(request):
    return render(request,'admin/channel.html')      
    
def channel_process(request):
    if request.method == 'POST':
        cname=request.POST.get("txtchannel")
        lan=request.POST.get("txtlanguage")
        channelobj=Tbl_channel()
        channelobj.channelname=cname
        channelobj.language=lan
        if len(request.FILES)!=0:
            cphoto=request.FILES['txtlogo']
        else:
            cphoto='images/default.jpeg'
        channelobj.logo=cphoto
        channelobj.save()
        return HttpResponse("<script>;window.location='/admin/viewchannel';</script>") 

def location(request):
    districts=Tbl_district.objects.all()
    return render(request,'admin/location.html',{'districts':districts})   

def location_process(request):
    if request.method =="POST":
        districtid=request.POST.get("districtid")
        lname=request.POST.get("locationname")
        lob = Tbl_location()
        lob.locationname=lname
        lob.districtid = Tbl_district.objects.get(districtid=districtid)
        if Tbl_location.objects.filter(locationname=lname,districtid=districtid).exists():
            return HttpResponse("<script>alert('Alredy Exists..');window.location='/admin/location';</script>")
        else:
            lob.save() # insert query
            return HttpResponse("<script>alert('Sucessfuly inserted');window.location='/admin/location';</script>")

def viewdistrict(request):
    district=Tbl_district.objects.all()
    return render(request,'admin/viewdistrict.html',{'district':district})   

def viewpackage(request):
    package=Tbl_package.objects.all()
    return render(request,'admin/viewpackage.html',{'package':package})

def viewchannel(request):
    channel=Tbl_channel.objects.all()
    return render(request,'admin/viewchannel.html',{'channel':channel})    

def deletechannel(request,channelid):
    dcobj=Tbl_channel.objects.get(channelid=channelid)
    dcobj.delete()
    return HttpResponse("<script>alert('Channel Deleted Sucessfuly');window.location='/admin/viewchannel';</script>")  

def deletedistrict(request,districtid):
    dobj=Tbl_district.objects.get(districtid=districtid)
    dobj.delete()
    return HttpResponse("<script>alert('Sucessfuly Deleted');window.location='/admin/viewdistrict';</script>")  

def deletepackage(request,packageid):
    pobj=Tbl_package.objects.get(packageid=packageid)
    pobj.delete()
    return HttpResponse("<script>alert('Package Deleted Sucessfuly');window.location='/admin/viewpackage';</script>")
def viewlocation(request):
    districts=Tbl_district.objects.all()
    return render(request,'admin/viewlocation.html',{'districts':districts})     

def filllocation(request):
    did= int(request.POST.get("did"))
    location=Tbl_location.objects.filter(districtid=did).values()
    return JsonResponse(list(location), safe=False)  

def deletelocation(request,locationid):
    pobj=Tbl_location.objects.get(locationid=locationid)
    pobj.delete()
    return HttpResponse("<script>alert('Sucessfuly Deleted');window.location='/admin/viewlocation';</script>")
            
def packagechannel(request):
    pack=Tbl_package.objects.all()
    channel=Tbl_channel.objects.all()
    return render(request,'admin/packagechannel.html',{'pack':pack,'channel':channel})

def packagechannel_process(request):
    if request.method == "POST":
        packageid = request.POST.get("packageid")  # Get the selected package ID
        channelids = request.POST.getlist("channelid")  # Get all selected channel IDs (as a list)
        
        # Ensure a package is selected
        if not packageid:
            return HttpResponse("<script>alert('Please select a package.');window.location='/admin/packagechannel';</script>")
        
        # Ensure at least one channel is selected
        if not channelids:
            return HttpResponse("<script>alert('Please select at least one channel.');window.location='/admin/packagechannel';</script>")
        
        package = Tbl_package.objects.get(packageid=packageid)  # Get the package object
        
        # Insert or skip each selected channel
        for channelid in channelids:
            channel = Tbl_channel.objects.get(channelid=channelid)  # Get the channel object
            if not Tbl_packagechannel.objects.filter(packageid=package, channelid=channel).exists():
                # Create and save a new record if it doesn't exist
                Tbl_packagechannel.objects.create(packageid=package, channelid=channel)
        
        # Redirect or show success message
        return HttpResponse("<script>window.location='/admin/viewpackagechannel';</script>")
def viewpackagechannel(request):
    pack=Tbl_packagechannel.objects.all()
    return render(request,'admin/viewpackagechannel.html',{'pack':pack})

def deletepackagechannel(request,packagechannelid):
    pobj=Tbl_packagechannel.objects.get(packagechannelid=packagechannelid)
    pobj.delete()
    return HttpResponse("<script>alert('A channel is successfully deleted from the package');window.location='/admin/viewpackagechannel';</script>")


from datetime import datetime

def paymentview(request):
    payments = Tbl_payment.objects.all()  # Fetch all payments initially

    # Get start and end dates from the request
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')

    if start_date and end_date:
        try:
            # Parse the dates and filter the queryset
            start_date = datetime.strptime(start_date, '%Y-%m-%d')
            end_date = datetime.strptime(end_date, '%Y-%m-%d')
            payments = payments.filter(paydate__range=[start_date, end_date])
        except ValueError:
            # Handle invalid date formats gracefully
            pass

    # Sort the payments to show latest first
    payments = payments.order_by('-paydate')

    context = {
        'payment': payments,
    }
    return render(request, 'admin/paymentview.html', context)

def complaintview(request):
    complaint=Tbl_complaint.objects.filter(status="requested").order_by('complaintdate') 
    return render(request,'admin/complaintview.html',{'complaint':complaint}) 

def editpackage(request,id):
     if request.method=='POST':
        packagename=request.POST.get('txtpackage')
        amount=request.POST.get('txtamount')
        days=request.POST.get('txtdays')
        package=Tbl_package.objects.get(packageid=id)
        package.packagename=packagename
        package.amount=amount
        package.days=days
        package.save()
        return HttpResponse("<script>;window.location='/admin/viewpackage';</script>")
     else:
        package=Tbl_package.objects.get(packageid=id)
        return render(request,"admin/editpackage.html",{'package':package})

def editchannel(request,id):
     if request.method=='POST':
        channelname=request.POST.get('txtchannel')
        language=request.POST.get('txtlanguage')
        logo=request.POST.get('oldimage')
        channel=Tbl_channel.objects.get(channelid=id)
        if len(request.FILES) > 0:
            channel.logo = request.FILES['txtlogo']
        else:
            channel.logo = request.POST.get('oldimage')
            channel.channelname=channelname
            channel.language=language
            channel.save()
        return HttpResponse("<script>;window.location='/admin/viewchannel';</script>")

     else:
        channel=Tbl_channel.objects.get(channelid=id)
        return render(request,"admin/editchannel.html",{'channel':channel})

def deleteviewpack(request,channelid):
    channel=Tbl_channel.objects.get(channelid=channelid)
    channel.delete()
    return HttpResponse("<script>alert('Sucessfuly Deleted');window.location='';</script>")

from django.shortcuts import render
from .models import Tbl_packagechannel, Tbl_package

def viewpackagechannel(request):
    # Get the selected package ID from the GET request
    selected_package_id = request.GET.get('packageid')

    # If a package ID is selected, filter the package channels based on the selected package
    if selected_package_id:
        pack = Tbl_packagechannel.objects.filter(packageid__packageid=selected_package_id)
    else:
        # If no package is selected, display all package channels
        pack = Tbl_packagechannel.objects.all()

    # Retrieve all packages for the dropdown filter
    packages = Tbl_package.objects.all()

    # Pass the filtered data and package options to the template
    return render(request, 'admin/viewpackagechannel.html', {
        'pack': pack,  # List of filtered package channels
        'packages': packages,  # List of all packages for the dropdown
        'selected_package_id': selected_package_id  # Selected package ID for dropdown
    })

def deletepackagechannel(request,packagechannelid):
    pobj=Tbl_packagechannel.objects.get(packagechannelid=packagechannelid)
    pobj.delete()
    return HttpResponse("<script>alert('Sucessfuly Deleted');window.location='/admin/viewpackagechannel';</script>")

def report1(request):
    labels = []
    data = []

    queryset = Tbl_recharge.objects.values('packageid__packagename').annotate(total_recharges=Count('rechargeid'))
    for s in queryset:
        labels.append(s['packageid__packagename'])
        data.append(s['total_recharges'])

    return render(request, 'admin/reportrechargeperpackage.html', {
        'labels': labels,
        'data': data,
    })
        
class ExportExcelPayment(View):
    def get(self, request):
        response = HttpResponse(content_type='application/ms-excel')
        response['Content-Disposition'] = 'attachment; filename="rechargelist.xls"'

        wb = xlwt.Workbook(encoding='utf-8')
        ws = wb.add_sheet('Sheet1')

        # Define the column headings
        row_num = 0
        columns = ['customername','packagename','amount','days', 'startdate' , 'enddate']
        for col_num, column_title in enumerate(columns):
            ws.write(row_num, col_num, column_title)

        # Query the data from your model, and write it to the worksheet
        queryset = Tbl_payment.objects.select_related('rechargeid').values_list('rechargeid__customerid__customername', 'rechargeid__packageid__packagename',  'amount', 'rechargeid__packageid__days', 'rechargeid__startdate', 'rechargeid__enddate')
        # return HttpResponse(queryset)
        for row in queryset:
            row_num += 1
            for col_num, cell_value in enumerate(row):
                ws.write(row_num, col_num, cell_value)

        wb.save(response)
        return response

def logout(request):
    request.session.clear()
    return redirect('/')

def complaintresponse(request,id):
    eob = Tbl_complaint.objects.get(complaintid=id)
    eob.status="Responded"
    mail=Tbl_customer.objects.get(customerid=eob.customerid_id).email
    customername=Tbl_customer.objects.get(customerid=eob.customerid_id).customername
    eob.save()

    msg = EmailMessage()
    msg.set_content('We will take necessary actions towards your complaint')

    msg['Subject'] = "Complaint Response"
    msg['from'] = 'meeraaziz963@gmail.com'
    msg['To'] = {mail}

    with smtplib.SMTP_SSL('smtp.gmail.com', 465) as smtp:
        smtp.login('meeraaziz963@gmail.com', 'mfoo bnte ozkm zqzk')
        smtp.send_message(msg)
    return HttpResponse("<script>alert('You have responded to one complaint.');window.location='/admin/complaintview';</script>")




from django.db.models import Sum
from datetime import datetime
from collections import defaultdict
from django.shortcuts import render

def monthly_package_payments(request):
    # Query the payments data
    payments = Tbl_payment.objects.filter(status="Completed").select_related(
        'rechargeid__packageid'
    )

    # Aggregate data manually
    data = defaultdict(lambda: defaultdict(int))  # Nested dictionary to hold package and month data
    for payment in payments:
        package = payment.rechargeid.packageid.packagename
        month = payment.paydate.strftime('%Y-%m')  # Format as 'YYYY-MM'
        data[package][month] += payment.amount

    # Get all unique months and packages
    all_months = sorted({month for package_data in data.values() for month in package_data})
    formatted_data = {package: [data[package].get(month, 0) for month in all_months] for package in data}

    # Pass the data to the template
    return render(request, 'admin/monthly_payments.html', {
        'packages': list(data.keys()),
        'months': all_months,
        'formatted_data': formatted_data,
    })

