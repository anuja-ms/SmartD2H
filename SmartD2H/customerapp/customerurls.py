from django.urls import path
from customerapp import views
urlpatterns = [ 
    path('customerhome/',views.customerhome,name="customerhome"),
    path('viewpackagechannel/<id>',views.viewpackagechannel,name="viewpackagechannel"),
    path('recharge/<id>',views.recharge,name="recharge"),
    path('payment/<id>', views.payment, name="payment"),
    path('complaint/', views.complaint, name="complaint"),
    path('complaintprocess/', views.complaintprocess, name="complaintprocess"),
    path('paymentsuccess',views.paymentsuccess,name='paymentsuccess'),
    path('bill/<id>',views.bill,name="bill"),
    path('billview/',views.billview,name="billview"),
    path('myprofile/',views.myprofile,name="myprofile"),
    path('customeredit/<id>',views.customeredit,name="customeredit"),
    path('logout',views.logout,name='logout'),
]