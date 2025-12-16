from django.urls import path
from .views import MaterialUploadView, MaterialListView
from .views import material_list
from .views import upload_material

urlpatterns = [
    path('upload/', MaterialUploadView.as_view()),
    path('list/', MaterialListView.as_view()),
     path('', material_list, name='material-list'),
     path('upload/', upload_material, name='upload_material'),
]
