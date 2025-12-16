from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework import status
from rest_framework import generics
from django.http import JsonResponse
from .models import DanceMaterial
from .serializers import DanceMaterialSerializer

class MaterialUploadView(generics.CreateAPIView):
    queryset = DanceMaterial.objects.all()
    serializer_class = DanceMaterialSerializer

class MaterialListView(generics.ListAPIView):
    queryset = DanceMaterial.objects.all().order_by('-created_at')
    serializer_class = DanceMaterialSerializer

def material_list(request):
    materials = DanceMaterial.objects.all().values(
        'id',
        'title',
        'video',
        'created_at'
    )
    return JsonResponse(list(materials), safe=False)

@api_view(['POST'])
@permission_classes([IsAuthenticated])
def upload_material(request):
    title = request.data.get('title')
    video = request.FILES.get('video')

    if not title or not video:
        return Response(
            {"error": "Title and video are required"},
            status=status.HTTP_400_BAD_REQUEST
        )

    material = DanceMaterial.objects.create(
        title=title,
        video=video,
        uploaded_by=request.user
    )

    return Response({
        "message": "Video uploaded successfully",
        "id": material.id,
        "title": material.title,
        "video": material.video.url
    }, status=status.HTTP_201_CREATED)