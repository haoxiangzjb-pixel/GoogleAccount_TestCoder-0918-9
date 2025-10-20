import json

def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message
    """
    # Prepare the response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json',
            'Access-Control-Allow-Origin': '*'
        },
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        })
    }
    
    return response

# Example usage (this would normally be handled by AWS Lambda)
if __name__ == '__main__':
    print(lambda_handler({}, {}))
