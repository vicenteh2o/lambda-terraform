import json

def lambda_handler(event, context):
    
    if 'key1' not in event:
        return {
            'statusCode': 400,
            'body': json.dumps('Missing key1 in event')
        }
    
    print(f'value: {event["key1"]}')

    return {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps(f'Value from Lambda: {event["key1"]}')
    }