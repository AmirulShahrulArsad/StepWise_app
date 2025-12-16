from rest_framework import serializers
from .models import DanceMaterial

class DanceMaterialSerializer(serializers.ModelSerializer):
    class Meta:
        model = DanceMaterial
        fields = '__all__'
