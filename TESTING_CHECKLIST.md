# Vaultwarden Testing Checklist

## Pre-Testing Setup ✅

### Environment Check
- [ ] Docker is running
- [ ] `.env` file is configured with all required variables
- [ ] All required files exist (docker-compose.yml, nginx.conf, quick-start.sh)
- [ ] Services are running (`docker-compose ps`)

### Access Verification
- [ ] Main application accessible at http://localhost:8080
- [ ] Admin panel accessible at http://localhost:8080/admin
- [ ] No error messages in browser console

## Authentication Testing

### 1. Username/Password Registration
- [ ] Navigate to http://localhost:8080
- [ ] Click "Create Account" or "Sign Up"
- [ ] Fill in email address
- [ ] Fill in master password
- [ ] Fill in confirm password
- [ ] Submit registration form
- [ ] Verify account creation success
- [ ] Check if verification email is received (if SMTP configured)

### 2. Username/Password Login
- [ ] Navigate to http://localhost:8080
- [ ] Enter registered email address
- [ ] Enter master password
- [ ] Click "Log In"
- [ ] Verify successful login
- [ ] Verify access to vault

### 3. Google OAuth SSO (if configured)
- [ ] Navigate to http://localhost:8080
- [ ] Look for "Sign in with Google" or similar button
- [ ] Click Google login button
- [ ] Complete Google OAuth flow
- [ ] Verify successful login with Google account
- [ ] Verify user account was auto-created
- [ ] Test login with same Google account again

### 4. Admin Panel Access
- [ ] Navigate to http://localhost:8080/admin
- [ ] Enter admin token from `.env` file
- [ ] Verify admin panel access
- [ ] Check admin panel features (user management, etc.)

## Security Features Testing

### 5. TOTP/2FA Setup
- [ ] Login to vault
- [ ] Go to Settings → Security
- [ ] Enable Two-Factor Authentication
- [ ] Scan QR code with authenticator app
- [ ] Enter TOTP code to verify
- [ ] Save 2FA settings
- [ ] Logout and login again
- [ ] Verify TOTP code is required
- [ ] Test with incorrect TOTP code (should fail)
- [ ] Test with correct TOTP code (should succeed)

### 6. Password Policy Testing
- [ ] Try to create account with weak password
- [ ] Verify password strength requirements
- [ ] Test master password change functionality
- [ ] Verify password history enforcement

## File Sharing (Bitwarden Send) Testing

### 7. Create a Send
- [ ] Login to vault
- [ ] Navigate to "Send" section
- [ ] Click "New Send"
- [ ] Choose "File" type
- [ ] Upload a test file (small size first)
- [ ] Set a password for the Send
- [ ] Set expiration date (e.g., 7 days)
- [ ] Set access count limit (e.g., 5 times)
- [ ] Save the Send
- [ ] Verify Send is created successfully

### 8. Share and Access Send
- [ ] Copy the Send link
- [ ] Open link in incognito/private browser
- [ ] Enter the password for the Send
- [ ] Download the file
- [ ] Verify file integrity (compare with original)
- [ ] Test access count tracking
- [ ] Test expiration functionality

### 9. Send Management
- [ ] Login to vault
- [ ] Go to "Send" section
- [ ] View list of created Sends
- [ ] Edit an existing Send
- [ ] Delete a Send
- [ ] Verify Send is removed

### 10. File Size Limits
- [ ] Try to upload file larger than 100MB
- [ ] Verify upload is rejected or limited
- [ ] Test with files of various sizes (1MB, 10MB, 50MB, 100MB)
- [ ] Check user storage limits (1GB per user)

## Vault Management Testing

### 11. Password Entry Management
- [ ] Create a new login entry
- [ ] Fill in website URL, username, password
- [ ] Save the entry
- [ ] Edit the entry
- [ ] Delete the entry
- [ ] Search for entries
- [ ] Test password generator

### 12. Secure Notes
- [ ] Create a secure note
- [ ] Add text content
- [ ] Save the note
- [ ] Edit the note
- [ ] Delete the note

### 13. Folder Organization
- [ ] Create a new folder
- [ ] Move entries to folder
- [ ] Rename folder
- [ ] Delete folder
- [ ] Verify folder structure

## Performance and Reliability Testing

### 14. Concurrent Access
- [ ] Open multiple browser tabs
- [ ] Login to same account in different tabs
- [ ] Make changes in one tab
- [ ] Verify changes appear in other tabs
- [ ] Test logout in one tab affects others

### 15. Data Persistence
- [ ] Create test entries
- [ ] Restart Docker containers (`docker-compose restart`)
- [ ] Verify data is preserved
- [ ] Test login after restart

### 16. Error Handling
- [ ] Test with invalid login credentials
- [ ] Test with expired Send links
- [ ] Test with incorrect TOTP codes
- [ ] Verify appropriate error messages

## Browser Compatibility Testing

### 17. Cross-Browser Testing
- [ ] Test in Chrome
- [ ] Test in Firefox
- [ ] Test in Safari
- [ ] Test in Edge
- [ ] Test on mobile browsers

## Integration Testing

### 18. Email Notifications (if SMTP configured)
- [ ] Create account with email
- [ ] Verify welcome email is sent
- [ ] Test password reset functionality
- [ ] Test email verification

### 19. Google SSO Integration
- [ ] Test Google login with different Google accounts
- [ ] Verify user accounts are created automatically
- [ ] Test login with existing Google-linked account
- [ ] Test logout and re-login

## Security Testing

### 20. Session Management
- [ ] Login to vault
- [ ] Close browser without logout
- [ ] Reopen browser and navigate to vault
- [ ] Verify session timeout/security

### 21. Data Encryption
- [ ] Verify data is encrypted at rest
- [ ] Test data export functionality
- [ ] Verify exported data is properly formatted

## Final Verification

### 22. Complete Workflow Test
- [ ] Create new account
- [ ] Setup 2FA
- [ ] Create several password entries
- [ ] Create a Send with file
- [ ] Share Send with another user
- [ ] Test all features end-to-end

### 23. Cleanup
- [ ] Remove test accounts
- [ ] Delete test Sends
- [ ] Verify no test data remains

## Notes

- ✅ = Test completed successfully
- ❌ = Test failed (note the issue)
- ⚠️ = Test partially successful (note the issue)
- N/A = Test not applicable (e.g., SMTP not configured)

## Issues Found

Document any issues found during testing:

1. **Issue**: [Description]
   - **Severity**: High/Medium/Low
   - **Steps to reproduce**: [Steps]
   - **Expected behavior**: [Expected]
   - **Actual behavior**: [Actual]
   - **Status**: Open/Resolved