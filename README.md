# Vaultwarden Setup

A complete Vaultwarden (Bitwarden-compatible) password manager setup with Docker, featuring Google SSO, secure file sharing, and comprehensive security features.

## 🎯 Requirements Fulfilled

✅ **Google Login Available** - OAuth/OIDC integration with auto-user creation  
✅ **General Username/Password** - Standard registration and login  
✅ **TOTP as Add-on** - Optional 2FA with authenticator apps  
✅ **Direct Credential Sharing** - Bitwarden Send for secure file sharing  

## 🚀 Quick Start

```bash
# 1. Clone or download this repository
# 2. Copy environment template
cp .env.example .env

# 3. Edit .env file with your configuration
nano .env

# 4. Make script executable and run
chmod +x quick-start.sh
./quick-start.sh
```

## 📁 Project Structure

```
vaultwarden-Setup/
├── docker-compose.yml      # Main Docker configuration
├── nginx.conf             # Nginx reverse proxy setup
├── quick-start.sh         # Automated setup script
├── .env.example          # Environment variables template
├── SETUP_GUIDE.md        # Detailed setup instructions
├── TESTING_CHECKLIST.md   # Comprehensive testing guide
└── README.md             # This file
```

## 🔧 Features

### Authentication Methods
- **Google OAuth SSO** - Login with Google accounts
- **Username/Password** - Traditional registration and login
- **TOTP/2FA** - Optional two-factor authentication

### File Sharing (Bitwarden Send)
- **Secure File Uploads** - Up to 100MB per file
- **User Storage Limits** - 1GB per user
- **Automatic Expiration** - Configurable file deletion
- **Access Controls** - Password protection and access limits
- **Direct Sharing** - Generate shareable links

### Security Features
- **Admin Panel** - Complete management interface
- **Emergency Access** - Account recovery options
- **Invitations System** - Controlled user registration
- **Extended Logging** - Comprehensive audit trails
- **Security Headers** - Protection against common attacks

## 🌐 Access Points

- **Main Application**: http://localhost:8080
- **Admin Panel**: http://localhost:8080/admin

## 📋 Environment Variables

Required variables in `.env` file:

```bash
# Database
DB_PASSWORD=your_secure_db_password

# Admin Access
ADMIN_TOKEN=your_secure_admin_token

# Email (for notifications)
SMTP_HOST=smtp.gmail.com
SMTP_FROM=your-email@gmail.com
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password

# Google OAuth
GOOGLE_CLIENT_ID=your_google_client_id
GOOGLE_CLIENT_SECRET=your_google_client_secret
```

## 🔐 Google OAuth Setup

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable Google+ API
4. Create OAuth 2.0 credentials
5. Add redirect URI: `http://localhost:8080/identity/connect/oidc-signin`
6. Copy credentials to `.env` file

## 🧪 Testing

Use the comprehensive testing checklist:

```bash
# Follow the testing guide
cat TESTING_CHECKLIST.md
```

## 📚 Documentation

- **[SETUP_GUIDE.md](SETUP_GUIDE.md)** - Complete setup instructions
- **[TESTING_CHECKLIST.md](TESTING_CHECKLIST.md)** - Systematic testing guide

## 🛠️ Management Commands

```bash
# Check service status
docker-compose ps

# View logs
docker-compose logs vaultwarden

# Restart services
docker-compose restart

# Stop all services
docker-compose down

# Update to latest version
docker-compose pull
docker-compose up -d
```

## 🔒 Security Notes

- Change default passwords in `.env` file
- Use strong admin token
- Configure proper SMTP for production
- Set up SSL/TLS for production use
- Regularly backup database volume
- Monitor logs for security events

## 🐛 Troubleshooting

### Common Issues

1. **Port 8080 already in use**
   - Change port in `docker-compose.yml`

2. **Google OAuth not working**
   - Check redirect URI and credentials
   - Verify Google Cloud Console settings

3. **Email not sending**
   - Verify SMTP settings in `.env`
   - Check app password for Gmail

4. **Database connection issues**
   - Check `DB_PASSWORD` in `.env`
   - Restart containers: `docker-compose restart`

## 📄 License

This project is open source and available under the MIT License.

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

---

**Note**: This setup is for development/testing. For production use, ensure proper SSL/TLS configuration and security hardening.