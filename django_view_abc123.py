from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative example with a more complex view
def detail_view(request, item_id):
    """
    A sample Django view with parameters that renders a template.
    """
    # In a real application, you would fetch data from the database
    item_data = {
        'id': item_id,
        'name': f'Item {item_id}',
        'description': f'Description for item {item_id}'
    }
    
    context = {
        'item': item_data,
        'title': f'Item {item_id} Detail'
    }
    return render(request, 'detail_template.html', context)