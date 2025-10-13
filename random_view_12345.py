from django.shortcuts import render

def my_random_view(request):
    # Example context data
    context = {
        'title': 'Random View Page',
        'message': 'This is content from a randomly named view!'
    }
    # Renders the template 'my_template.html'
    return render(request, 'my_template.html', context)