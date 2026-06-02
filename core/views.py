from django.http import HttpResponse

def teacher_dashboard(request):
    return HttpResponse("Teacher Dashboard Live")

def parent_dashboard(request):
    return HttpResponse("Parent Dashboard Live")
