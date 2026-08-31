# Render.com Deployment Configuration for Lumera by Teleserv
# This file contains settings for deploying on Render.com

## For API Service (teleserv-api)

### Build Command:
```
yarn install && yarn bootstrap && yarn run build:api:prod
```

### Start Command:
```
node dist/apps/api/main.js
```

### Environment Variables:
See `.env.render` file

---

## For WebUI Service (teleserv-webui)

### Build Command:
```
yarn install && yarn bootstrap && yarn run build:prod
```

### Start Command:
```
node apps/gauzy/app.js
```

Or if using a server wrapper:
```
node dist/apps/gauzy/main.js
```

### Environment Variables:
See `.env.render` file

---

## Deployment Steps

### 1. Create GitHub Repository
```bash
cd D:\Tel Main\api-webui
git init
git add .
git commit -m "Initial deployment"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/teleserv-gauzy.git
git push -u origin main
```

### 2. Create Render.com Services

**Service 1 - API:**
- Type: Web Service
- GitHub Repo: teleserv-gauzy
- Name: teleserv-api
- Environment: Node
- Build Command: `yarn install && yarn bootstrap && yarn run build:api:prod`
- Start Command: `node dist/apps/api/main.js`
- Plan: Free
- Environment Variables: Use .env.render (replace DB credentials)

**Service 2 - WebUI:**
- Type: Web Service
- GitHub Repo: teleserv-gauzy
- Name: teleserv-webui
- Environment: Node
- Build Command: `yarn install && yarn bootstrap && yarn run build:prod`
- Start Command: `node apps/gauzy/app.js`
- Plan: Free
- Environment Variables: Use .env.render

**Database:**
- Type: PostgreSQL
- Name: teleserv-db
- Plan: Free
- Copy credentials from dashboard to .env.render

### 3. Update Desktop Timer Configuration

After deployment, update employee machines:
- API Endpoint: `https://teleserv-api.onrender.com/api`
- Use HTTPS (not HTTP)

### 4. First Launch

- First API request takes ~30 seconds (service waking up)
- After that, responses are normal
- If inactive for 15 minutes, service sleeps again

---

## Troubleshooting

### Build Fails
Check Render Logs for specific error:
- `yarn not found` - Add `npm install -g yarn` before yarn bootstrap
- `Module not found` - Ensure yarn.lock is committed
- Timeout - May need paid tier if build > 30 minutes

### API Won't Start
```bash
Test endpoint: https://teleserv-api.onrender.com/api/health
```

### Database Connection Refused
- Verify DB credentials in environment variables
- Check PostgreSQL service is running on Render
- Verify IP whitelist (should allow all from Render)

### WebUI Blank
- Check browser console (F12)
- Verify API_BASE_URL in environment variables
- Check WebUI logs in Render dashboard

---

## Performance Notes

- Free tier has 512MB memory total for Node process
- Limit concurrent database connections: `DB_POOL_SIZE=10`
- Disable optional features (Sentry, PostHog, etc)
- First wake-up: ~30 seconds, then normal

---

## Future Migration to Hostinger

When ready to move:

1. Export database from Render PostgreSQL
2. Deploy same code to Hostinger VPS with Docker
3. Update environment variables pointing to Hostinger database
4. Update Desktop Timer endpoint configuration

No code changes needed - just environment configuration!
