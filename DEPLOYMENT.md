# 🚀 SmartLink Deployment Guide

Complete guide for deploying SmartLink to GitHub and Vercel.

## 📋 Pre-Deployment Checklist

✅ All files are ready:
- `index.html` (main homepage)
- `step1.html`, `step2.html`, `step3.html` (verification steps)
- `styles.css` (stylesheet)
- `vercel.json` (Vercel configuration)
- `package.json` (project metadata)
- `.gitignore` (Git ignore rules)
- All policy pages (about, privacy, terms, contact, disclaimer)

## 🔧 Step 1: Prepare for GitHub

1. **Initialize Git Repository**:
   ```bash
   cd "C:\Users\ankit\OneDrive\Desktop\new project"
   git init
   git add .
   git commit -m "Initial commit: SmartLink URL Shortener"
   ```

2. **Create GitHub Repository**:
   - Go to [github.com](https://github.com)
   - Click "New repository"
   - Repository name: `smartlink-shortener`
   - Description: `Secure 3-step URL shortening service`
   - Make it Public
   - Don't initialize with README (we already have one)
   - Click "Create repository"

3. **Push to GitHub**:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/smartlink-shortener.git
   git branch -M main
   git push -u origin main
   ```

## 🚀 Step 2: Deploy to Vercel

### Method 1: Vercel Dashboard (Recommended)

1. **Go to Vercel**:
   - Visit [vercel.com](https://vercel.com)
   - Sign in with GitHub

2. **Import Project**:
   - Click "New Project"
   - Find your `smartlink-shortener` repository
   - Click "Import"

3. **Configure Project**:
   - **Project Name**: `smartlink-shortener`
   - **Framework Preset**: Other
   - **Root Directory**: `./` (default)
   - **Build Command**: Leave empty
   - **Output Directory**: Leave empty
   - **Install Command**: Leave empty

4. **Environment Variables**: None needed

5. **Deploy**:
   - Click "Deploy"
   - Wait for deployment to complete
   - Your site will be live at: `https://smartlink-shortener.vercel.app`

### Method 2: Vercel CLI

1. **Install Vercel CLI**:
   ```bash
   npm i -g vercel
   ```

2. **Login to Vercel**:
   ```bash
   vercel login
   ```

3. **Deploy**:
   ```bash
   cd "C:\Users\ankit\OneDrive\Desktop\new project"
   vercel
   ```

4. **Follow prompts**:
   - Set up and deploy? `Y`
   - Which scope? Choose your account
   - Link to existing project? `N`
   - Project name? `smartlink-shortener`
   - In which directory? `./`

## 🔗 Step 3: Configure Custom Domain (Optional)

1. **In Vercel Dashboard**:
   - Go to your project
   - Click "Domains" tab
   - Add your custom domain
   - Follow DNS configuration instructions

2. **Update URLs in code**:
   - Replace `window.location.origin` with your domain
   - Update any hardcoded URLs

## 🧪 Step 4: Test Deployment

1. **Test Homepage**:
   - Visit your Vercel URL
   - Try shortening a URL
   - Verify result appears

2. **Test Short URL Routing**:
   - Create a short URL
   - Visit `https://your-domain.vercel.app/u/SHORTID`
   - Should redirect to Step 1

3. **Test Full Process**:
   - Go through all 3 steps
   - Verify final redirect works

## 🔧 Troubleshooting

### Common Issues:

**1. "Page Not Found" for short URLs**:
- Check `vercel.json` is in root directory
- Verify routing configuration
- Redeploy if needed

**2. CSS not loading**:
- Check file paths are relative
- Ensure `styles.css` is in root directory

**3. JavaScript errors**:
- Check browser console for errors
- Verify all script files are included

**4. Short URLs not working**:
- Test routing: `/u/test123` should go to `step1.html?id=test123`
- Check Vercel function logs

### Debug Commands:

```bash
# Check deployment status
vercel ls

# View deployment logs
vercel logs

# Redeploy
vercel --prod
```

## 📊 Step 5: Monitor and Maintain

1. **Analytics**:
   - Add Google Analytics (optional)
   - Monitor Vercel analytics
   - Track user engagement

2. **Updates**:
   ```bash
   # Make changes
   git add .
   git commit -m "Update: description of changes"
   git push origin main
   # Vercel auto-deploys from GitHub
   ```

3. **Performance**:
   - Monitor loading times
   - Check mobile responsiveness
   - Test on different browsers

## 🎯 Success Checklist

After deployment, verify:

- ✅ Homepage loads correctly
- ✅ URL shortening works
- ✅ Short URLs redirect to Step 1
- ✅ All 3 steps work properly
- ✅ Final redirect to original URL works
- ✅ Copy buttons work
- ✅ Dashboard shows shortened URLs
- ✅ All policy pages accessible
- ✅ Mobile responsive design
- ✅ No console errors

## 🆘 Support

If you encounter issues:

1. Check Vercel deployment logs
2. Test locally first
3. Verify all files are committed to GitHub
4. Check browser developer console
5. Review `vercel.json` configuration

## 🎉 Congratulations!

Your SmartLink URL shortener is now live and ready to use! 

Share your deployment URL and start shortening URLs securely with the 3-step verification process.
