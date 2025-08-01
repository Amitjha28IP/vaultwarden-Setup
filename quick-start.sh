#!/bin/bash

# Vaultwarden Quick Start Script for TL
# This script helps TL quickly start and test the Vaultwarden setup

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Vaultwarden Quick Start Script${NC}"
echo "=================================="
echo ""

# Function to check if Docker is running
check_docker() {
    echo -e "${YELLOW}📦 Checking Docker...${NC}"
    if ! docker info > /dev/null 2>&1; then
        echo -e "${RED}❌ Docker is not running. Please start Docker first.${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ Docker is running${NC}"
    echo ""
}

# Function to check if required files exist
check_files() {
    echo -e "${YELLOW}📁 Checking required files...${NC}"
    
    required_files=("docker-compose.yml" "nginx.conf")
    optional_files=(".env" ".env.example")
    
    for file in "${required_files[@]}"; do
        if [ ! -f "$file" ]; then
            echo -e "${RED}❌ Missing required file: $file${NC}"
            exit 1
        fi
    done
    
    # Check for .env file
    if [ ! -f ".env" ]; then
        if [ -f ".env.example" ]; then
            echo -e "${YELLOW}⚠️  .env file not found. Please copy .env.example to .env and configure it.${NC}"
            echo -e "${BLUE}💡 Run: cp .env.example .env${NC}"
        else
            echo -e "${RED}❌ Missing .env file and .env.example not found${NC}"
        fi
    else
        echo -e "${GREEN}✅ .env file found${NC}"
    fi
    
    echo -e "${GREEN}✅ All required files found${NC}"
    echo ""
}

# Function to start services
start_services() {
    echo -e "${YELLOW}🚀 Starting Vaultwarden services...${NC}"
    
    # Stop any existing services
    docker-compose -f docker-compose.yml down > /dev/null 2>&1 || true
    
    # Start services
    docker-compose -f docker-compose.yml up -d
    
    echo -e "${GREEN}✅ Services started successfully${NC}"
    echo ""
}

# Function to check service status
check_status() {
    echo -e "${YELLOW}📊 Checking service status...${NC}"
    
    # Wait a moment for services to start
    sleep 5
    
    # Check container status
    docker-compose -f docker-compose.yml ps
    
    echo ""
}

# Function to test application access
test_access() {
    echo -e "${YELLOW}🌐 Testing application access...${NC}"
    
    # Test main application
    if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080 | grep -q "200"; then
        echo -e "${GREEN}✅ Main application accessible at http://localhost:8080${NC}"
    else
        echo -e "${RED}❌ Main application not accessible${NC}"
    fi
    
    # Test admin panel
    if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/admin | grep -q "200"; then
        echo -e "${GREEN}✅ Admin panel accessible at http://localhost:8080/admin${NC}"
    else
        echo -e "${RED}❌ Admin panel not accessible${NC}"
    fi
    
    echo ""
}

# Function to show next steps
show_next_steps() {
    echo -e "${BLUE}🎯 Next Steps for Testing:${NC}"
    echo "1. Open http://localhost:8080 in your browser"
    echo "2. Test admin panel at http://localhost:8080/admin"
    echo "3. Use admin token from .env file for admin access"
    echo "4. Try creating an account or logging in"
    echo "5. Test Google SSO if configured"
    echo "6. Test TOTP/2FA setup"
    echo "7. Test Bitwarden Send for file sharing"
    echo ""
    echo -e "${YELLOW}📋 Use TESTING_CHECKLIST.md for detailed testing${NC}"
    echo -e "${YELLOW}📖 Read SETUP_GUIDE.md for complete setup instructions${NC}"
    echo ""
}

# Function to show useful commands
show_commands() {
    echo -e "${BLUE}🔧 Useful Commands:${NC}"
    echo "Check status: docker-compose -f docker-compose.yml ps"
    echo "View logs: docker-compose -f docker-compose.yml logs"
    echo "Restart: docker-compose -f docker-compose.yml restart"
    echo "Stop: docker-compose -f docker-compose.yml down"
    echo ""
}

# Main execution
main() {
    echo -e "${GREEN}Starting Vaultwarden setup...${NC}"
    echo ""
    
    check_docker
    check_files
    start_services
    check_status
    test_access
    show_next_steps
    show_commands
    
    echo -e "${GREEN}🎉 Vaultwarden is ready for testing!${NC}"
    echo ""
    echo -e "${YELLOW}📖 Read SETUP_GUIDE.md for detailed instructions${NC}"
    echo -e "${YELLOW}🧪 Use TESTING_CHECKLIST.md for systematic testing${NC}"
}

# Run main function
main 