def lambda_handler(event, context):
    """
    AWS Lambda function handler.
    """
    return {
        'statusCode': 200,
        'body': 'Hello from Lambda! The function executed successfully.'
    }
