import json
import boto3
import os

# Initialize DynamoDB client (boto3 is the AWS SDK for Python)
dynamodb = boto3.resource('dynamodb')
table_name = os.environ.get('TABLE_NAME', 'ProcessedDataTable')
table = dynamodb.Table(table_name)

def lambda_handler(event, context):
    try:
        # Simulate processing an S3 event
        for record in event['Records']:
            bucket = record['s3']['bucket']['name']
            file_key = record['s3']['object']['key']
            
            print(f"Processing file {file_key} from bucket {bucket}")
            
            # Simulated data processing and DB insertion
            item = {
                'FileId': file_key,
                'Status': 'Processed',
                'BucketSource': bucket
            }
            table.put_item(Item=item)
            
        return {
            'statusCode': 200,
            'body': json.dumps('Data processed successfully!')
        }
    except Exception as e:
        print(f"Error: {str(e)}")
        raise e