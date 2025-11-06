# 🔗 SmartLink - Secure URL Shortener

A modern, secure URL shortening service with 3-step verification process, optimized for GitHub and Vercel deployment.

## 🚀 Live Demo

Visit: [https://smartlink.vercel.app](https://smartlink.vercel.app)

## ✨ Features

- **🔒 3-Step Security Process**: Enhanced security with countdown timers and manual verification
- **📊 Click Analytics**: Track clicks and monitor link performance
- **💾 Local Storage**: Client-side data persistence
- **📱 Responsive Design**: Works perfectly on desktop and mobile devices
- **🎨 Modern UI**: Clean, gradient-based design with smooth animations
- **⚡ Fast Deployment**: Optimized for Vercel with proper routing

## 📁 Project Structure

### Pages Structure
- `/` - Homepage with URL shortener and dashboard
- `/u/:shortId` - Step 1 verification page
- `/go/:shortId` - Step 2 verification page

## 💾 Data Storage

All data is stored in the browser's localStorage with the following structure:

```javascript
{
  shortId: "xyZ89",
  originalUrl: "https://youtube.com/watch?v=abcd123",
  clickCount: 5,
  createdAt: "2024-01-01T12:00:00.000Z",
  createdDate: "1/1/2024"
}
```

## 🛠️ Technical Details

- **Frontend**: Pure HTML5, CSS3, JavaScript (ES6+)
- **Backend**: Node.js with Express (for routing)
- **Storage**: Browser localStorage
- **Styling**: Custom CSS with gradients and animations
- **Responsive**: Mobile-friendly design

## 📱 Browser Compatibility

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## 🔧 Customization

### Changing Countdown Duration
Edit the countdown values in `script.js`:
```javascript
this.startCountdown(10, callback); // Change 10 to desired seconds
```

### Modifying Short ID Length
Edit the `generateShortId()` function:
```javascript
for (let i = 0; i < 6; i++) { // Change 6 to desired length
```

### Styling
All styles are in `styles.css`. The design uses CSS custom properties for easy theming.

## 🚀 Deployment

### Local Development
```bash
npm start
```

### Production Deployment
1. Upload all files to your web server
2. Ensure your server supports client-side routing
3. Configure your server to serve `index.html` for all routes

### Static Hosting (Netlify, Vercel, etc.)
Add a `_redirects` file for Netlify:
```
/*    /index.html   200
```

Or `vercel.json` for Vercel:
```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

## 📊 Analytics

The dashboard shows:
- Original URL (truncated for display)
- Short link
- Click count
- Creation date
- Copy functionality

## 🔒 Security Features

- **2-Step Verification**: Double confirmation before redirect
- **Countdown Timers**: Prevents automated clicking
- **Scroll Requirement**: Ensures user interaction
- **Local Storage**: No external database vulnerabilities
- **URL Validation**: Ensures only valid URLs are shortened

## 🎨 UI Features

- **Gradient Backgrounds**: Modern purple-blue gradients
- **Glowing Effects**: Subtle animations and hover effects
- **Responsive Design**: Works on all device sizes
- **Loading States**: Visual feedback during operations
- **Copy Confirmation**: Visual feedback when copying links

## 📝 License

MIT License - feel free to use this project for personal or commercial purposes.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📞 Support

If you encounter any issues or have questions, please check the browser console for error messages and ensure JavaScript is enabled.

---

**Made with ❤️ by SmartLink Team**
