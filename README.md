# Mock Email & SMS Server

A lightweight mock server for testing email and SMS functionality in your applications. Perfect for development and testing environments where you need to capture and view outgoing emails and SMS messages without actually sending them.

## 🚀 Features

- **SMTP Server** - Captures emails sent via SMTP protocol
- **SMS API Endpoint** - Mock SMS sending capability
- **Real-time WebSocket Updates** - Messages appear instantly in the UI
- **Modern Web Interface** - Beautiful, interactive dashboard to view all messages
- **Filter & Search** - Easily filter between emails and SMS messages
- **Zero Configuration** - Works out of the box with sensible defaults

## 📋 Prerequisites

- Node.js (v12 or higher)
- npm or yarn

## 🛠️ Installation

1. **Install dependencies:**
```bash
npm install or yarn install
```

2. **Project Structure:**
```
your-project/
├── server.js          # Main server file
├── index.html         # Web UI
└── package.json
```

## ▶️ Running the Server

### Basic Usage

```bash
npm start
```

This will start:
- **SMTP Server** on `localhost:8025`
- **HTTP/Web UI Server** on `http://localhost:8080`
- **WebSocket Server** on `localhost:8081`

### Custom Configuration

Use environment variables to customize ports and settings:

```bash
SMTP_SERVER_PORT=2525 \
SERVER_PORT=3000 \
WS_SERVER_PORT=3001 \
SERVER_HOST=0.0.0.0 \
npm start
```

## 📧 Sending Test Emails

### Using Command Line (with curl)

```bash
# Simple email
echo "Subject: Test Email
From: sender@example.com
To: recipient@example.com

This is a test email body." | curl smtp://localhost:8025 --mail-from sender@example.com --mail-rcpt recipient@example.com -T -
```

### Using Node.js (nodemailer)

```javascript
const nodemailer = require('nodemailer');

const transporter = nodemailer.createTransport({
  host: 'localhost',
  port: 8025,
  secure: false,
  tls: {
    rejectUnauthorized: false
  }
});

const mailOptions = {
  from: 'sender@example.com',
  to: 'recipient@example.com',
  subject: 'Test Email',
  text: 'This is a test email',
  html: '<h1>This is a test email</h1><p>With HTML content!</p>'
};

transporter.sendMail(mailOptions, (error, info) => {
  if (error) {
    console.log('Error:', error);
  } else {
    console.log('Email sent:', info.response);
  }
});
```

### Using Python (smtplib)

```python
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

# Create message
msg = MIMEMultipart()
msg['From'] = 'sender@example.com'
msg['To'] = 'recipient@example.com'
msg['Subject'] = 'Test Email'

body = 'This is a test email'
msg.attach(MIMEText(body, 'plain'))

# Send email
server = smtplib.SMTP('localhost', 8025)
server.send_message(msg)
server.quit()
```

## 📱 Sending Test SMS

### Using curl

```bash
curl -X POST http://localhost:8080/api/sms/send \
  -H "Content-Type: application/json" \
  -d '{
    "from": "+1234567890",
    "to": "+9876543210",
    "content": "This is a test SMS message"
  }'
```

### Using JavaScript (fetch)

```javascript
fetch('http://localhost:8080/api/sms/send', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    from: '+1234567890',
    to: '+9876543210',
    content: 'This is a test SMS message'
  })
})
.then(response => response.json())
.then(data => console.log('Success:', data))
.catch(error => console.error('Error:', error));
```

### SMS API Response

**Success Response (200):**
```json
{
  "status": "success",
  "message_id": "1731852960123abc456def",
  "from": "+1234567890",
  "to": "+9876543210",
  "timestamp": "2025-11-17T12:30:00.123Z"
}
```

**Error Response (400):**
```json
{
  "status": "error",
  "error_code": "MISSING_FROM",
  "message": "Sender ID (from) is required"
}
```

## 🖥️ Using the Web Interface

1. **Access the UI:**
   Open your browser and navigate to `http://localhost:8080`

2. **View Messages:**
   - All captured emails and SMS messages appear in real-time
   - Click on any message card to expand and view full content

3. **Filter Messages:**
   - Click the **Total Messages** card to show all messages
   - Click the **Emails** card to show only emails
   - Click the **SMS Messages** card to show only SMS

4. **Actions:**
   - **Reload** - Refresh the page
   - **Clear** - Remove all messages from the display

## 🔧 Configuration Options

| Environment Variable | Default | Description |
|---------------------|---------|-------------|
| `SMTP_SERVER_PORT` | 8025 | Port for SMTP server |
| `SERVER_PORT` | 8080 | Port for HTTP/Web UI server |
| `WS_SERVER_PORT` | 8081 | Port for WebSocket server |
| `SERVER_HOST` | localhost | Host to bind servers to |
| `WS_PROTOCOL` | ws | WebSocket protocol (ws/wss) |
| `WS_EX_PROTOCOL` | ws | External WebSocket protocol |
| `WS_EX_SERVER_PORT` | 8081 | External WebSocket port |
| `WS_EX_BASE_PATH` | "" | Base path for WebSocket |
| `HTTP_PROTOCOL` | http | HTTP protocol (http/https) |

## 🐳 Docker Usage (Optional)

Create a `Dockerfile`:

```dockerfile
FROM node:16-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 8025 8080 8081

CMD ["node", "server.js"]
```

Build and run:

```bash
docker build -t mock-server .
docker run -p 8025:8025 -p 8080:8080 -p 8081:8081 mock-server
```

## 🧪 Testing Your Application

### Configure Your App for Testing

**Development Environment:**
```javascript
const emailConfig = {
  host: process.env.NODE_ENV === 'development' ? 'localhost' : 'smtp.gmail.com',
  port: process.env.NODE_ENV === 'development' ? 8025 : 587,
  secure: process.env.NODE_ENV !== 'development'
};

const smsConfig = {
  endpoint: process.env.NODE_ENV === 'development' 
    ? 'http://localhost:8080/api/sms/send'
    : 'https://api.twilio.com/sms/send'
};
```

## 📝 Common Issues & Solutions

### Port Already in Use

```bash
# Find and kill process using port 8025
lsof -ti:8025 | xargs kill -9

# Or use a different port
SMTP_SERVER_PORT=2525 node server.js
```

### WebSocket Connection Failed

- Check if all three servers are running
- Verify firewall isn't blocking ports
- Check browser console for specific error messages

### Messages Not Appearing

- Verify WebSocket connection status (green indicator in UI)
- Check browser console for errors
- Try reloading the page

## 🔒 Security Notes

⚠️ **Important:** This is a mock server intended for **development and testing only**. 

- No authentication or encryption
- Do not use in production environments
- Do not expose to public internet
- Do not send sensitive information

## 📚 Use Cases

- **Local Development** - Test email/SMS features without real services
- **Integration Testing** - Verify email/SMS logic in CI/CD pipelines
- **UI/UX Testing** - Preview how messages look before sending
- **Debugging** - Inspect message content and headers
- **Demo Environments** - Show functionality without real notifications

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

## 📄 License

MIT License - feel free to use this in your projects.

---

**Happy Testing! 🎉**