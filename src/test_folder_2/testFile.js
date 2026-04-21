const { DynamoDBClient, PutItemCommand, GetItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({});
const TABLE_NAME = process.env.TABLE_NAME;

const testFunction = async (event, context) => {
    await client.send(new PutItemCommand({
        TableName: TABLE_NAME,
        Item: { id: { S: "2" }, name: { S: "rifat" } }
    }));

    const response = await client.send(new GetItemCommand({
        TableName: TABLE_NAME,
        Key: { id: { S: "2" } }
    }));

    console.log(response.Item);
};

module.exports = { testFunction };
