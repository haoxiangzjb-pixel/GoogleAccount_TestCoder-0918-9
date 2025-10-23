from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example view with more complex logic.
    """
    # You can add business logic here
    import datetime
    current_time = datetime.datetime.now()
    
    context = {
        'current_time': current_time,
        'page_title': 'Home Page'
    }
    
    return render(request, 'home.html', context)