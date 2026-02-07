from django.views.decorators.cache import cache_control
from django.shortcuts import render,redirect
from django.http import HttpResponse
from adminapp.models import Tbl_package,Tbl_packagechannel
from guestapp.models import Tbl_customer
from customerapp.models import Tbl_recharge,Tbl_payment,Tbl_complaint
from django.utils import timezone
from datetime import timedelta
from django.db.models import Count
from django.contrib.auth.decorators import login_required


# Create your views here.
@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def customerhome(request):
    logid=request.session.get('loginid')
    if logid:
        cus = Tbl_customer.objects.get(loginid=request.session['loginid'])
        package=Tbl_package.objects.all()
        return render(request,'customer/index.html',{'cus':cus,'package':package})  
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")

@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def viewpackagechannel(request,id):
    logid=request.session.get('loginid')
    if logid:
        request.session['packageid']=id
        pack=Tbl_packagechannel.objects.filter(packageid=id)
        return render(request,'customer/viewpackagechannel.html',{'pack':pack})  
        return render(request,'customer/recharge.html',{'pack':pack}) 
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def recharge(request, id):
    logid=request.session.get('loginid')
    if logid:
        cus = Tbl_customer.objects.get(loginid=request.session['loginid'])
        request.session['packageid'] = id
        package = Tbl_package.objects.get(packageid=id)

        # Calculate the end date based on the current date and package days
        start_date = timezone.now().date()  # Current date as the start date
        end_date = start_date + timedelta(days=package.days)  # Add days from package

        # Store the calculated enddate in the session
        request.session['enddate'] = end_date.strftime('%Y-%m-%d')

        return render(request, 'customer/recharge.html', {'cus': cus, 'package': package, 'enddate': end_date})
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def payment(request, id):
    logid=request.session.get('loginid')
    if logid:
        if request.method == 'POST':
            # Get the customer and package details
            customer = Tbl_customer.objects.get(loginid=request.session['loginid'])
            package = Tbl_package.objects.get(packageid=request.session['packageid'])

            # Retrieve payment details from the form
            card_number = request.POST.get('card_number')
            expire_date = request.POST.get('expire_date')
            cvv = request.POST.get('cvv')
            amount = package.amount
            enddate = request.POST.get('enddate')  # Retrieve the enddate from the form

            # Create a new recharge record
            recharge = Tbl_recharge.objects.create(
                customerid=customer,
                packageid=package,
                startdate=timezone.now(),
                enddate=enddate,  # Use the enddate from the form
                amount=amount
            )

            # Create a new payment record
            payment = Tbl_payment.objects.create(
                rechargeid=recharge,
                paydate=timezone.now(),
                amount=amount,
                status='Completed',
            )

            # Update the customer's packenddate
            customer.packenddate = enddate  # Update the customer's packenddate
            customer.save()  # Save the updated customer object

            return redirect('paymentsuccess')

        else:
            # If GET request, render the payment form and pass the enddate from session
            customer = Tbl_customer.objects.get(loginid=request.session['loginid'])
            package = Tbl_package.objects.get(packageid=id)

            # Retrieve the enddate from the session
            enddate = request.session.get('enddate', None)  # Get enddate from session

            return render(request, 'customer/payment.html', {'package': package, 'enddate': enddate})
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def complaint(request):
    logid=request.session.get('loginid')
    if logid:
        cus = Tbl_customer.objects.get(loginid=request.session['loginid'])
        return render(request, 'customer/complaint.html', {'cus': cus})
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def complaintprocess(request):
    logid=request.session.get('loginid')
    if logid:
        if request.method =="POST":
            customer = Tbl_customer.objects.get(loginid=request.session['loginid'])
            complaint=request.POST.get("complaint")
            cob = Tbl_complaint()
            cob.customerid=customer
            cob.complaint=complaint
            cob.status="requested"
            cob.save() # insert query
        return HttpResponse("<script>alert('Sucessfuly inserted');window.location='/customer/customerhome';</script>")
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def paymentsuccess(request):
    logid=request.session.get('loginid')
    if logid:
        return render(request,'customer/paymentsuccess.html')   
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def billview(request):
    logid=request.session.get('loginid')
    if logid:
        customer = Tbl_customer.objects.get(loginid=request.session['loginid'])
        payment=Tbl_payment.objects.filter(rechargeid__customerid=customer)
        return render(request,'customer/billview.html',{'payment':payment}) 
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")
   

@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def bill(request,id):
    logid=request.session.get('loginid')
    if logid:
        payment=Tbl_payment.objects.get(paymentid=id)
        return render(request,'customer/bill.html',{'payment':payment}) 
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")
 

@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def myprofile(request):
    logid=request.session.get('loginid')
    if logid:
        customerid = Tbl_customer.objects.get(loginid=request.session['loginid']).customerid
        customer = Tbl_customer.objects.get(customerid=customerid)
        return render(request, "customer/myprofile.html", {'customer': customer})
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")


@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def customeredit(request,id):
    logid=request.session.get('loginid')
    if logid:
        if request.method=='POST':
            customername=request.POST.get('txtcustomer')
            email=request.POST.get('txtemail')
            contactnumber=request.POST.get('txtcontact')
            aadharnumber=request.POST.get('txtaadhar')
            smartcardnumber=request.POST.get('txtsmartcard')
            customer=Tbl_customer.objects.get(customerid=id)
            customer.customername=customername
            customer.email=email
            customer.contactnumber=contactnumber
            customer.aadharnumber=aadharnumber
            customer.smartcardnumber=smartcardnumber
            customer.save()
            return HttpResponse("<script>alert('Updated successfully');window.location='/customer/myprofile';</script>")

        else:
            customer=Tbl_customer.objects.get(customerid=id)
            return render(request,"customer/customeredit.html",{'customer':customer})
    else:
        return HttpResponse("<script>alert('Authentication required. Please login first');window.location='/login';</script>")



@cache_control(no_cache=True,must_revalidate=True,no_store=True)
def logout(request):
    
    request.session.clear()
    return redirect('/')