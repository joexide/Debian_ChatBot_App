#!/bin/bash

echo "Content-type: text/html; charset=UTF-8"
echo ""


API_KEY="key"
MODEL="llama-3.3-70b-versatile"


QUERY=$(echo "$QUERY_STRING" | sed -n 's/^.q=\([^&]\).*$/\1/p' | sed 's/+/ /g' | sed 's/%20/ /g')


if [ ! -z "$QUERY" ]; then
    RAW_JSON=$(curl -k -s -X POST "https://api.groq.com/openai/v1/chat/completions" \
        -H "Authorization: Bearer $API_KEY" \
        -H "Content-Type: application/json" \
        -d "{
          \"model\": \"$MODE…
[9:43 AM, 1/11/2026] ‎: #!/bin/bash

echo "Content-type: text/html; charset=UTF-8"
echo ""

API_KEY="key"
MODEL="llama-3.3-70b-versatile"

QUERY=$(echo "$QUERY_STRING" | sed -n 's/^.q=\([^&]\).*$/\1/p' | sed 's/+/ /g;s/%\([0-9A-F][0-9A-F]\)/\\x\1/g' | xargs -0 printf %b)

if [ ! -z "$QUERY" ]; then

    RAW_JSON=$(curl -k -s -X POST "https://api.groq.com/openai/v1/chat/completions" \
        -H "Authorization: Bearer $API_KEY" \
        -H "Content-Type: application/json" \
        -d "{
          \"model\": \"$MODEL\",
          \"messages\": [
            { \"role\": \"system\", \"content\": \"You are a Linux Expert.\" },
            { \"role\": \"user\", \"content\": \"$QUERY\" }
          ]
        }")


    RESPONSE=$(echo "$RAW_JSON" | sed 's/."content":"\(.\)"},"logprobs".*/\1/' | sed 's/\\n/<br>/g' | sed 's/\\"/"/g')


    mariadb -u root -e "INSERT INTO ai_proiect.history (question) VALUES (\"$QUERY\");" > /dev/null 2>&1 &
else
    RESPONSE="Ready. Please enter a question."
fi

echo "<html>"
echo "<body>"
echo "  <h1>Linux Consultant</h1>"
echo "  <p>Response:</p>"
echo "  <p>$RESPONSE</p>"
echo "  <hr>"
echo "  <form method='GET'>"
echo "    <input type='text' name='q' placeholder='Enter question...'>"
echo "    <input type='submit' value='RUN'>"
echo "  </form>"
echo "  <p><small>Chat with Freyr.<small><p>"
echo "</body>"
echo "</html>"