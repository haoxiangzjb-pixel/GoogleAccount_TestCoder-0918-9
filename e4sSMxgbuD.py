from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example of a Django view with more complex logic.
    """
    if request.method == 'GET':
        # Process GET request
        context = {
            'page_title': 'Dynamic Page',
            'data': {'user': 'John Doe', 'role': 'Developer'}
        }
        return render(request, 'another_template.html', context)
    else:
        # Handle other HTTP methods
        return HttpResponse('Method not allowed', status=405)