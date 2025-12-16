from django.db import models
from django.conf import settings

class DanceMaterial(models.Model):
    title = models.CharField(max_length=255)
    video = models.FileField(upload_to='dance_videos/')
    uploaded_by = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE
    )
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.title
