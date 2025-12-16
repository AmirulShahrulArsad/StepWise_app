from django.http import JsonResponse

def test_user_api(request):
    return JsonResponse({
        "status": "ok",
        "message": "Users API is working"
    })
