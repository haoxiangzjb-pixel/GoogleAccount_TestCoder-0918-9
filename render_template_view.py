import os
import random
import string
from django.shortcuts import render


def render_and_save_template(request):
    """
    A Django view that renders a template and saves the rendered content
    to a randomly named .py file.
    """
    # Context data to pass to the template
    context = {
        'title': 'Rendered Template',
        'message': 'This template was rendered and saved to a file.',
    }
    
    # Render the template with the context
    response = render(request, 'my_template.html', context)
    
    # Get the rendered content
    rendered_content = response.content.decode('utf-8')
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"rendered_output_{random_suffix}.py"
    
    # Save the rendered content to the file
    with open(filename, 'w', encoding='utf-8') as f:
        # Write as a Python string variable
        f.write(f"# Rendered template output\n")
        f.write(f"template_content = '''\n{rendered_content}\n'''")
    
    # Return the original rendered response
    return response
