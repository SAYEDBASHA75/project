# How to Run the Digital Chit Fund App

## 🚀 Quick Start

### Prerequisites
- Node.js v16 or higher installed
- npm or pnpm package manager
- VS Code (recommended)
- Git (optional)

### Step 1: Open Project in VS Code

```
File → Open Folder → Select "Digital Chit Fund App (1)"
```

Or via terminal:
```powershell
cd "C:\Users\sayed\Downloads\Digital Chit Fund App (1)"
code .
```

---

## ▶️ Running the Development Server

### Method 1: Using Terminal in VS Code (Recommended)

**Step 1:** Open integrated terminal in VS Code
```
View → Terminal
or
Ctrl + `
```

**Step 2:** Install dependencies (first time only)
```powershell
npm install
```
or
```powershell
pnpm install
```

**Step 3:** Start the dev server
```powershell
npm run dev
```
or
```powershell
pnpm dev
```

**Output you'll see:**
```
> @figma/my-make-file@0.0.1 dev
> vite

  VITE v6.3.5  ready in 1043 ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
  ➜  press h + enter to show help
```

---

### Method 2: Using PowerShell Terminal

Open PowerShell and run:

```powershell
cd "C:\Users\sayed\Downloads\Digital Chit Fund App (1)"
npm install
npm run dev
```

---

## 🌐 Accessing the App

### In Your Browser

Once the server is running, open your browser and go to:

**Local Development:**
- **URL**: `http://localhost:5173/`
- **Available from**: Your computer only

**Network Access:**
- Use `--host` flag to expose to network:
  ```powershell
  npm run dev -- --host
  ```
- Then access from other devices using your IP address

### Auto Reload

✅ **Hot Module Reload (HMR) Enabled**
- When you save files, browser auto-reloads
- No need to manually refresh
- Keeps your state in some cases

---

## 📁 Project Structure for Running

```
Digital Chit Fund App (1)/
├── package.json           ← Scripts defined here
├── vite.config.ts         ← Build configuration
├── .env.local             ← Environment variables
├── index.html             ← Entry HTML
├── src/
│   ├── main.tsx           ← App entry point
│   └── app/
│       └── App.tsx        ← Main component
└── ... other files
```

### Key Files for Running:
- **package.json** - Contains `npm run dev` and `npm run build` scripts
- **vite.config.ts** - Vite configuration
- **.env.local** - Supabase credentials (created earlier)
- **index.html** - HTML template

---

## 🛠️ Available Commands

### Development
```powershell
npm run dev
# Starts development server with hot reload
# Access at: http://localhost:5173
```

### Production Build
```powershell
npm run build
# Creates optimized production build
# Output in: dist/ folder
```

### Preview Production Build
```powershell
npm run preview
# Preview the production build locally
# (if script exists in package.json)
```

---

## 🔄 Workflow: Edit → View → Run

### Step-by-Step Workflow

1. **Open Project**
   ```powershell
   cd "C:\Users\sayed\Downloads\Digital Chit Fund App (1)"
   code .
   ```

2. **Install Dependencies** (first time)
   ```powershell
   npm install
   ```

3. **Start Dev Server**
   ```powershell
   npm run dev
   ```

4. **Open in Browser**
   - Click link in terminal: `http://localhost:5173/`
   - Or manually type in address bar

5. **Edit Code**
   - Make changes in VS Code
   - Save file (Ctrl + S)
   - Browser auto-refreshes

6. **Stop Server**
   - Press `Ctrl + C` in terminal
   - Terminal will stop running

---

## 📱 App Features Once Running

### Login Page (Default)
- **Role Selection**: Admin or Member
- **Login Methods**: Email/Phone
- **Sign Up**: Create Account link

### After Login (Admin/Member Dashboard)
- **Sidebar**: Navigation menu
- **Dashboard**: Main content area
- **Actions**: Create groups, pay, view details

### Available Pages
- Dashboard (default)
- My Chits
- KYC Verification
- Payments
- Payment Status
- Profile
- Create Group

---

## 🖥️ System Requirements to Run

| Requirement | Minimum | Recommended |
|-------------|---------|------------|
| **CPU** | 2 cores | 4 cores |
| **RAM** | 4 GB | 8 GB |
| **Disk Space** | 500 MB | 2 GB |
| **Node.js** | v14 | v18+ |
| **npm** | v6 | v9+ |
| **Browser** | Chrome 90+ | Latest |

---

## 🌍 Where Can You Run It?

### 1. Local Development (Your Computer)
```
http://localhost:5173/
Access: Only your computer
Use: Development & testing
```

### 2. Network Access (Other Devices)
```
npm run dev -- --host
Access: Your IP address:5173
Use: Team testing, mobile testing
```

### 3. Production Server
```
npm run build
# Deploy 'dist' folder to:
- Vercel
- Netlify
- AWS
- Google Cloud
- Heroku
- Any static host
```

### 4. Docker Container (Advanced)
```dockerfile
FROM node:18
WORKDIR /app
COPY . .
RUN npm install
CMD ["npm", "run", "dev"]
```

---

## 🐛 Troubleshooting

### Issue: Command Not Found - "npm"
**Solution:**
- Install Node.js from https://nodejs.org/
- Restart VS Code
- Run `node --version` to verify

### Issue: Port 5173 Already in Use
**Solution:**
```powershell
# Find what's using port 5173
netstat -ano | findstr :5173

# Kill the process
taskkill /PID <PID> /F

# Or use different port
npm run dev -- --port 3000
```

### Issue: Dependencies Error
**Solution:**
```powershell
# Clear cache
npm cache clean --force

# Delete node_modules
rmdir node_modules -Recurse -Force

# Reinstall
npm install
```

### Issue: .env.local Not Found
**Solution:**
- File should be in root directory
- Check it exists: `C:\Users\sayed\Downloads\Digital Chit Fund App (1)\.env.local`
- If missing, create it with Supabase credentials

### Issue: Blank Page or Loading Spinner
**Solution:**
- Open browser console (F12)
- Check for errors
- Verify `.env.local` has correct values
- Try hard refresh (Ctrl + Shift + R)

---

## 📊 Terminal Output Explained

When you run `npm run dev`, you'll see:

```
  VITE v6.3.5  ready in 1043 ms
```
✅ Vite build tool is ready

```
  ➜  Local:   http://localhost:5173/
```
✅ Local URL for your computer

```
  ➜  Network: use --host to expose
```
ℹ️ Need network access? Use `--host` flag

```
  ➜  press h + enter to show help
```
ℹ️ Type 'h' + Enter in terminal for help

---

## ⏰ Performance Tips

### Make Dev Server Faster

**Tip 1:** Use pnpm instead of npm
```powershell
npm install -g pnpm
pnpm install
pnpm dev
```

**Tip 2:** Close unnecessary browser tabs
- Reduces memory usage
- Faster reload times

**Tip 3:** Use modern browser
- Chrome/Edge: Best performance
- Firefox: Good support
- Safari: Limited support

**Tip 4:** Keep dependencies updated
```powershell
npm update
```

---

## 🔐 Security Notes

### When Running Locally
- ✅ Safe to use with real test data
- ✅ Only accessible from your computer
- ✅ Supabase credentials protected in `.env.local`

### When Sharing Network
- ⚠️ Be careful sharing IP with others
- ⚠️ Don't expose production data
- ⚠️ Use `.env.local` (not .env) to keep secrets

### For Production
- ❌ Never use `npm run dev`
- ✅ Build and deploy using `npm run build`
- ✅ Set environment variables on server

---

## 📚 Complete Startup Guide

### First Time Setup

```powershell
# 1. Navigate to project
cd "C:\Users\sayed\Downloads\Digital Chit Fund App (1)"

# 2. Open in VS Code
code .

# 3. Open terminal in VS Code (Ctrl + `)

# 4. Install all dependencies
npm install

# 5. Start development server
npm run dev

# 6. Open browser and go to http://localhost:5173/
```

### Repeat Startup (After First Time)

```powershell
# Just need to run:
cd "C:\Users\sayed\Downloads\Digital Chit Fund App (1)"
npm run dev

# Then open http://localhost:5173/ in browser
```

### Stop the App

```
Press Ctrl + C in the terminal
```

---

## ✅ Checklist to Run Successfully

- [ ] Node.js installed (check: `node --version`)
- [ ] Project folder opened in VS Code
- [ ] Terminal opened in VS Code (Ctrl + `)
- [ ] Ran `npm install` (first time only)
- [ ] Ran `npm run dev`
- [ ] Browser shows login page at `http://localhost:5173/`
- [ ] Can interact with the app
- [ ] Console (F12) shows no major errors

---

## 🎯 Next Steps After Running

### Test the App
1. Open `http://localhost:5173/`
2. Try signing up with email
3. Create a chit group
4. Invite members
5. Test payment flow

### Monitor Logs
- Terminal: Shows build logs
- Browser Console (F12): Shows app errors
- Network Tab (F12): Shows API calls

### Make Changes
- Edit components in `src/app/components/`
- Save file (Ctrl + S)
- See changes auto-refresh in browser

### Deploy When Ready
```powershell
npm run build
# Then deploy 'dist' folder to hosting
```

---

## 💡 Pro Tips

### Keep Terminal Visible
- Drag terminal panel larger
- See logs while coding
- Easy to restart

### Use Multiple Terminals
- VS Code supports multiple terminals
- Keep dev server in one, git in another

### Use Debug Mode
- F12 in browser for DevTools
- Set breakpoints in code
- Step through execution

### Use Extensions
- Install Vite extension for better support
- Install ES7+ React/Redux snippets
- Install Prettier for formatting

---

## 🚀 You're Ready!

Your app is fully configured to run. Follow the steps above and you'll have it running in seconds!

**Most Common Command:**
```powershell
npm run dev
```

**That's it!** 🎉

