import boto3
import os

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])

def testFunction(event, context):
    table.put_item(Item={"id": "1", "name": "rifat"})
    response = table.get_item(Key={"id": "1"})
    print(response["Item"])
