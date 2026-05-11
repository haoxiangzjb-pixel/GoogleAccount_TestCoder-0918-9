import os
import random
import string
from django.shortcuts import render


def generate_random_filename(length=10):
    """Generate a random filename with .py extension."""
    characters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(characters) for _ in range(length))
    return f"{random_name}.py"


def render_template_view(request):
    """
    A Django view that renders a template and saves the code to a randomly named .py file.
    
    This view demonstrates:
    1. Rendering a Django template with context data
    2. Generating a random filename
    3. Saving content to that file
    """
    # Context data to pass to the template
    context = {
        'title': 'Welcome to My Django App',
        'message': 'This is a sample message from the view.',
        'items': ['Item 1', 'Item 2', 'Item 3'],
    }
    
    # Render the template
    response = render(request, 'my_template.html', context)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the directory where this views.py file is located
    current_dir = os.path.dirname(os.path.abspath(__file__))
    file_path = os.path.join(current_dir, random_filename)
    
    # Content to save (the view code itself as an example)
    content_to_save = '''# Auto-generated Django view file
# Filename: {}

from django.shortcuts import render


def dynamic_view(request):
    """A dynamically generated view."""
    context = {{
        'title': 'Dynamic View',
        'generated_file': '{}',
    }}
    return render(request, 'dynamic_template.html', context)
'''.format(random_filename, random_filename)
    
    # Save the content to the randomly named file
    with open(file_path, 'w') as f:
        f.write(content_to_save)
    
    # Add a message about the saved file to the context
    context['saved_filename'] = random_filename
    context['saved_filepath'] = file_path
    
    # Re-render with updated context including the filename info
    return render(request, 'my_template.html', context)
