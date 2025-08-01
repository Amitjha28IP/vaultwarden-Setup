# Vaultwarden Setup Guide

## Requirements Fulfilled ✅

### 1. Google Login Available
- ✅ Google OAuth/OIDC integration configured
- ✅ Auto-create users from Google OAuth enabled
- ✅ SSO enabled but not mandatory (users can still use username/password)

### 2. General Username/Password Available
- ✅ User registration enabled (`SIGNUPS_ALLOWED: true`)
- ✅ Standard Bitwarden authentication available
- ✅ Users can create accounts with email/password

### 3. TOTP as Add-on
- ✅ TOTP/2FA available but not mandatory
- ✅ Email 2FA fallback enabled
- ✅ Users can enable TOTP for additional security

### 4. Direct Credential Sharing and Secure File Sending
- ✅ Bitwarden Send enabled (`SENDS_ALLOWED: true`)
- ✅ File upload limits configured (100MB per file, 1GB per user)
- ✅ Secure file sharing with expiration dates
- ✅ Access count limits for shared files

## Quick Setup

### 1. Environment Configuration
```bash
# Copy the example environment file
cp .env.example .env

# Edit the .env file with your values
nano .env
```

### 2. Required Environment Variables

#### Database
- `DB_PASSWORD`: Secure password for PostgreSQL database

#### Admin Access
- `ADMIN_TOKEN`: Secure token for admin panel access

#### Email (for notifications and invites)
- `SMTP_HOST`: SMTP server (e.g., smtp.gmail.com)
- `SMTP_FROM`: From email address
- `SMTP_USERNAME`: SMTP username
- `SMTP_PASSWORD`: SMTP password or app password

#### Google OAuth (for SSO)
- `GOOGLE_CLIENT_ID`: From Google Cloud Console
- `GOOGLE_CLIENT_SECRET`: From Google Cloud Console

### 3. Google OAuth Setup

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable Google+ API
4. Create OAuth 2.0 credentials
5. Add authorized redirect URI: `http://localhost:8080/identity/connect/oidc-signin`
6. Copy Client ID and Client Secret to `.env` file

### 4. Start Services
```bash
# Make the quick start script executable
chmod +x quick-start.sh

# Run the setup
./quick-start.sh
```

## Access Points

- **Main Application**: http://localhost:8080
- **Admin Panel**: http://localhost:8080/admin
- **Admin Token**: Use the token from your `.env` file

## Features Available

### Authentication Methods
- ✅ Google OAuth SSO
- ✅ Username/Password registration
- ✅ TOTP/2FA (optional)

### File Sharing (Bitwarden Send)
- ✅ Secure file uploads (up to 100MB per file)
- ✅ User storage limits (1GB per user)
- ✅ Automatic file expiration
- ✅ Access count limits
- ✅ Password-protected shares

### Security Features
- ✅ Admin panel for management
- ✅ Emergency access allowed
- ✅ Invitations system
- ✅ Extended logging
- ✅ Security headers

## Testing Checklist

### Basic Functionality
- [ ] Access main application at http://localhost:8080
- [ ] Create account with email/password
- [ ] Login with created account
- [ ] Access admin panel with admin token

### Google SSO
- [ ] Configure Google OAuth credentials
- [ ] Test Google login button
- [ ] Verify auto-user creation
- [ ] Test login with Google account

### TOTP/2FA
- [ ] Enable TOTP in user settings
- [ ] Test TOTP authentication
- [ ] Test backup codes

### File Sharing
- [ ] Create a Send (file share)
- [ ] Upload file (test with different sizes)
- [ ] Set expiration date
- [ ] Set access count limit
- [ ] Share link with password
- [ ] Test file download

## Troubleshooting

### Common Issues
1. **Port 8080 already in use**: Change port in docker-compose.yml
2. **Google OAuth not working**: Check redirect URI and credentials
3. **Email not sending**: Verify SMTP settings
4. **Database connection issues**: Check DB_PASSWORD in .env

### Useful Commands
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

## Security Notes

- Change default passwords in `.env` file
- Use strong admin token
- Configure proper SMTP for production
- Set up SSL/TLS for production use
- Regularly backup database volume
- Monitor logs for security events