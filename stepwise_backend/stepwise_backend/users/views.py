from django.http import JsonResponse

def test_user_api(request):
    return JsonResponse({"message": "Users API working"})
