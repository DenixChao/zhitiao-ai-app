# Deployment Guide

## Overview

This guide covers deploying the Zhitiao API Stub to Vercel (recommended) or any Node.js hosting platform.

---

## Option 1: Vercel (Recommended)

### Prerequisites

- Vercel account (free tier available)
- Vercel CLI installed: `npm install -g vercel`

### Steps

1. **Login to Vercel**

```bash
vercel login
```

2. **Deploy from Project Root**

```bash
cd zhitiao-api-stub
vercel
```

3. **Follow Interactive Prompts**

```
? Set up and deploy "~/zhitiao-api-stub"? [Y/n] Y
? Which scope do you want to deploy to? [Your Account]
? Link to existing project? [y/N] N
? What's your project's name? zhitiao-api-stub
? In which directory is your code located? ./
```

4. **Deployment Configuration**

The `vercel.json` file is already configured:
- Runtime: Node.js (@vercel/node)
- Routes: All `/api/*` requests routed to `server.js`

5. **Production Deployment**

```bash
vercel --prod
```

6. **Get Production URL**

After deployment, you'll receive a URL like:
```
https://zhitiao-api-stub-xxxxx.vercel.app
```

7. **Test Deployment**

```bash
curl https://your-app.vercel.app/api/v1/health
```

### Environment Variables (Optional)

If you need environment variables:

```bash
vercel env add NODE_ENV
# Enter: production

vercel env add PORT
# Enter: 3000
```

---

## Option 2: Railway

1. **Install Railway CLI**

```bash
npm install -g @railway/cli
```

2. **Login and Initialize**

```bash
railway login
railway init
```

3. **Deploy**

```bash
railway up
```

4. **Set Domain**

```bash
railway domain
```

---

## Option 3: Heroku

1. **Install Heroku CLI**

```bash
brew install heroku/brew/heroku  # macOS
```

2. **Login and Create App**

```bash
heroku login
heroku create zhitiao-api-stub
```

3. **Add Procfile**

```bash
echo "web: node server.js" > Procfile
```

4. **Deploy**

```bash
git init
git add .
git commit -m "Initial commit"
heroku git:remote -a zhitiao-api-stub
git push heroku main
```

---

## Option 4: Self-Hosted (VPS)

### Using PM2 on Ubuntu/Debian

1. **Install Node.js**

```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

2. **Install PM2**

```bash
sudo npm install -g pm2
```

3. **Clone Repository**

```bash
cd /var/www
git clone <your-repo-url> zhitiao-api-stub
cd zhitiao-api-stub
npm install --production
```

4. **Start with PM2**

```bash
pm2 start server.js --name zhitiao-api-stub
pm2 save
pm2 startup
```

5. **Configure Nginx (Optional)**

```nginx
server {
    listen 80;
    server_name api.zhitiao.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

---

## Post-Deployment Checklist

- [ ] Health check endpoint responding: `/api/v1/health`
- [ ] CORS enabled for your frontend domain
- [ ] All 6 API endpoints working:
  - `GET /api/v1/quotes`
  - `GET /api/v1/quotes/:id`
  - `POST /api/v1/ai/generate-directions`
  - `POST /api/v1/ai/generate-paragraph`
  - `POST /api/v1/practice/score`
  - `GET /api/v1/health`
- [ ] Response times acceptable (< 3s for generation)
- [ ] Error handling working correctly

---

## Monitoring

### Vercel

- View logs: `vercel logs`
- View dashboard: https://vercel.com/dashboard

### PM2

```bash
pm2 status
pm2 logs zhitiao-api-stub
pm2 monit
```

---

## Updating Deployment

### Vercel

```bash
git add .
git commit -m "Update API"
vercel --prod
```

### Railway/Heroku

```bash
git add .
git commit -m "Update API"
git push heroku main  # or railway push
```

### PM2

```bash
cd /var/www/zhitiao-api-stub
git pull
npm install
pm2 restart zhitiao-api-stub
```

---

## Troubleshooting

### "Module not found" errors

```bash
rm -rf node_modules package-lock.json
npm install
```

### Port already in use

```bash
# Find process using port 3000
lsof -ti:3000 | xargs kill -9
```

### Vercel timeout errors

- Generation endpoint has 2.5s max delay (within Vercel's 10s limit for Hobby plan)
- If needed, reduce `randomDelay` in `server.js`

### CORS errors

- Ensure `cors()` middleware is enabled in `server.js`
- For specific domains, update: `app.use(cors({ origin: 'https://your-frontend.com' }))`

---

## Cost Estimates

| Platform | Free Tier | Paid Tier |
|----------|-----------|-----------|
| **Vercel** | ✅ Unlimited requests, 100GB bandwidth/month | $20/month (Pro) |
| **Railway** | ✅ $5 free credit/month | $0.000463/GB-hour |
| **Heroku** | ❌ (Deprecated) | $7/month (Eco) |
| **VPS (DigitalOcean)** | - | $6/month (1GB RAM) |

**Recommendation**: Use Vercel free tier for development and staging. Migrate to paid tier or VPS for production if needed.

---

## Security Notes

- This is a **stub API** with mock data, not production-ready
- No authentication/authorization implemented
- Rate limiting not implemented
- HTTPS enabled by default on Vercel/Railway
- For production, implement:
  - API keys
  - Rate limiting (e.g., express-rate-limit)
  - Request validation (e.g., joi, zod)
  - HTTPS enforcement
  - CORS whitelist

---

## Next Steps

After deployment:

1. Update iOS app with production API URL
2. Test all features end-to-end
3. Monitor error logs for issues
4. Plan migration to real backend (V1.1)

For questions or issues, refer to main project documentation.

