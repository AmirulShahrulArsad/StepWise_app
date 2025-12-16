from django.urls import path
from . import views

urlpatterns = [
    path('test/', views.test_user_api, name='test_user_api'),
]
