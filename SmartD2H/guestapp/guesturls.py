from django.urls import path
from guestapp import views
urlpatterns = [
    path('login/',views.login,name='login'),
    path('login_process/',views.login_process,name="login_process"),
    path('',views.guesthome,name='guesthome'),
    path('customer/',views.customer,name='customer'),
    path('customer_process/',views.customer_process,name="customer_process"),
    path('packages/',views.packages,name="packages"),
]