#!/bin/bash
# Railway Deployment Helper Script

set -e

echo "🚂 Railway Deployment Helper for EC-CUBE"
echo "=========================================="
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI is not installed."
    echo "📦 Install it with:"
    echo "   npm install -g @railway/cli"
    echo "   or"
    echo "   brew install railway"
    exit 1
fi

# Check if logged in
if ! railway whoami &> /dev/null; then
    echo "🔐 Please login to Railway first:"
    railway login
fi

echo "✅ Railway CLI is ready!"
echo ""

# Menu
echo "What would you like to do?"
echo "1. Initialize new Railway project"
echo "2. Add PostgreSQL database"
echo "3. Set environment variables"
echo "4. Deploy to Railway"
echo "5. View logs"
echo "6. Open Railway dashboard"
echo "7. Complete setup (all of the above)"
echo ""
read -p "Enter your choice (1-7): " choice

case $choice in
    1)
        echo "🚀 Initializing Railway project..."
        railway init
        ;;
    2)
        echo "🗄️  Adding PostgreSQL database..."
        railway add
        ;;
    3)
        echo "⚙️  Setting environment variables..."
        
        # Generate random secret
        if command -v openssl &> /dev/null; then
            SECRET=$(openssl rand -hex 32)
        else
            SECRET="change-this-to-random-32-character-string"
        fi
        
        railway variables \
            --set "APP_ENV=prod" \
            --set "APP_DEBUG=0" \
            --set "DATABASE_SERVER_VERSION=14" \
            --set "DATABASE_CHARSET=utf8" \
            --set "ECCUBE_ADMIN_ROUTE=admin" \
            --set "ECCUBE_FORCE_SSL=false" \
            --set "ECCUBE_LOCALE=ja" \
            --set "ECCUBE_TIMEZONE=Asia/Tokyo" \
            --set "ECCUBE_CURRENCY=JPY" \
            --set "TRUSTED_HOSTS=^.+\.railway\.app$" \
            --set "ECCUBE_AUTH_MAGIC=$SECRET"
        
        echo "✅ Generated random ECCUBE_AUTH_MAGIC"
        echo ""
        echo "⚠️  IMPORTANT: Set admin credentials:"
        echo '   railway variables --set "ECCUBE_ADMIN_USER=your_username" --set "ECCUBE_ADMIN_PASS=your_password"'
        ;;
    4)
        echo "🚀 Deploying to Railway..."
        railway up
        ;;
    5)
        echo "📋 Viewing logs..."
        railway logs
        ;;
    6)
        echo "🌐 Opening Railway dashboard..."
        railway open
        ;;
    7)
        echo "🎯 Running complete setup..."
        echo ""
        echo "Step 1/5: Initializing project..."
        railway init
        
        echo ""
        echo "Step 2/5: Adding PostgreSQL..."
        railway add
        
        echo ""
        echo "Step 3/5: Setting environment variables..."
        
        if command -v openssl &> /dev/null; then
            SECRET=$(openssl rand -hex 32)
        else
            SECRET="change-this-to-random-32-character-string"
        fi
        
        railway variables \
            --set "APP_ENV=prod" \
            --set "APP_DEBUG=0" \
            --set "DATABASE_SERVER_VERSION=14" \
            --set "DATABASE_CHARSET=utf8" \
            --set "ECCUBE_ADMIN_ROUTE=admin" \
            --set "ECCUBE_FORCE_SSL=false" \
            --set "ECCUBE_LOCALE=ja" \
            --set "ECCUBE_TIMEZONE=Asia/Tokyo" \
            --set "ECCUBE_CURRENCY=JPY" \
            --set "TRUSTED_HOSTS=^.+\.railway\.app$" \
            --set "ECCUBE_AUTH_MAGIC=$SECRET"
        
        echo "✅ Generated random ECCUBE_AUTH_MAGIC"
        
        echo ""
        echo "⚠️  Before deploying, please set admin credentials:"
        read -p "Enter admin username (default: admin): " admin_user
        admin_user=${admin_user:-admin}
        
        read -sp "Enter admin password: " admin_pass
        echo ""
        if [ -n "$admin_pass" ]; then
            railway variables --set "ECCUBE_ADMIN_USER=$admin_user" --set "ECCUBE_ADMIN_PASS=$admin_pass"
        else
            railway variables --set "ECCUBE_ADMIN_USER=$admin_user"
        fi
        
        echo ""
        echo "Step 4/5: Deploying application..."
        railway up
        
        echo ""
        echo "Step 5/5: Opening dashboard..."
        railway open
        
        echo ""
        echo "✅ Deployment complete!"
        echo ""
        echo "📝 Next steps:"
        echo "1. Wait for deployment to complete (check Railway dashboard)"
        echo "2. Access your app at the provided Railway URL"
        echo "3. Login to admin panel at: https://your-app.railway.app/admin"
        echo "4. Configure payment gateways and other settings"
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "✨ Done!"

