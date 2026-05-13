# VS Code - Automatic Run Guide

## ⚡ Run the App in 2 Clicks!

### Method 1: Using Tasks (Easiest) ⭐

#### Step 1: Open Terminal in VS Code
```
Press: Ctrl + `
OR
View → Terminal
```

#### Step 2: Run Task
```
Press: Ctrl + Shift + P
Type: "Tasks: Run Task"
Select: "📦 Full Setup & Run (Install + Dev)"
Press: Enter
```

**That's it!** The app will:
- ✅ Install dependencies
- ✅ Start dev server
- ✅ Run on http://localhost:5173/

---

### Method 2: Direct Terminal Commands

```powershell
# One by one:
npm install          # Install dependencies
npm run dev          # Start server
```

Or as one command:
```powershell
npm install && npm run dev
```

---

## 📋 Available Tasks

### 1. 🚀 Install Dependencies
```
Installs npm packages
Run when: First time setup
Time: 2-3 minutes
```

### 2. ▶️ Start Dev Server (Run App)
```
Starts Vite development server
Run when: You want to develop
Time: 1-2 seconds
URL: http://localhost:5173/
```

### 3. 📦 Full Setup & Run (Install + Dev) ⭐
```
Installs dependencies + starts dev server
Run when: First time or after update
Best for: Complete setup in one click
```

### 4. 🔨 Build for Production
```
Creates optimized build for deployment
Run when: Ready to deploy
Output: dist/ folder
```

### 5. 🧹 Clean & Reinstall
```
Removes node_modules and reinstalls everything
Run when: Encountering issues
Time: 2-3 minutes
```

---

## 🎯 Quick Run - Step by Step

### First Time Setup
```
1. Open VS Code
   ↓
2. Press Ctrl + Shift + P
   ↓
3. Type "Tasks: Run Task"
   ↓
4. Select "📦 Full Setup & Run"
   ↓
5. Press Enter
   ↓
6. Wait for terminal to show "ready in XXX ms"
   ↓
7. Open browser: http://localhost:5173/
   ↓
✅ App is running!
```

### Next Time (Just Run)
```
1. Press Ctrl + Shift + P
   ↓
2. Type "Tasks: Run Task"
   ↓
3. Select "▶️ Start Dev Server (Run App)"
   ↓
4. Press Enter
   ↓
5. Browser opens automatically (if configured)
   ↓
✅ App is running!
```

---

## 🖥️ How Tasks Work

### Task Configuration
Created in `.vscode/tasks.json`:
- Defines all available tasks
- Sets up auto-run behavior
- Configures terminal output
- Enables background processes

### Running Tasks
```
Keyboard: Ctrl + Shift + P → "Run Task"
Menu:     Terminal → Run Task
Or:       Direct terminal command
```

### Output Display
- New terminal panel opens
- Shows all npm output
- Auto-scrolls to show progress
- Can click links in output

---

## 🚀 Debug with Browser

### Chrome Debugging
```
Press: F5
Select: "🌐 Chrome - Localhost"
Press: Enter
```

This will:
- ✅ Start dev server
- ✅ Open Chrome automatically
- ✅ Enable debugging tools
- ✅ Set breakpoints in code

### Firefox Debugging
```
Press: F5
Select: "🦊 Firefox - Localhost"
Press: Enter
```

### Edge Debugging
```
Press: F5
Select: "🔍 Edge - Localhost"
Press: Enter
```

---

## 📁 What Was Created

### New Files
```
.vscode/
├── tasks.json          ← Task definitions
├── launch.json         ← Debug configurations
├── settings.json       ← Project settings
└── extensions.json     ← Recommended extensions
```

### These Enable
- ✅ One-click app launch
- ✅ Debugging in browsers
- ✅ Auto-formatting
- ✅ Code linting
- ✅ Smart editor features

---

## ⌨️ Keyboard Shortcuts

| Action | Shortcut |
|--------|----------|
| **Run Task** | Ctrl + Shift + P, then "Run Task" |
| **Debug App** | F5 |
| **Open Terminal** | Ctrl + ` |
| **Build** | Ctrl + Shift + P, then "Build" |
| **Save File** | Ctrl + S |
| **Format Code** | Shift + Alt + F |

---

## 🎮 Development Workflow

```
Start of Day:
  1. Open VS Code
  2. Ctrl + Shift + P → "Run Task" → "Full Setup & Run"
  3. App starts automatically
  4. Open http://localhost:5173/ in browser

Development:
  5. Edit files in VS Code
  6. Save file (Ctrl + S)
  7. Browser auto-reloads
  8. See changes instantly

End of Day:
  9. Ctrl + C in terminal to stop
  10. Close VS Code
```

---

## 🔧 Customizing Tasks

### Want Different Port?
Edit `.vscode/tasks.json`:
```json
"args": ["run", "dev", "--", "--port", "3000"]
```

### Want to Open Browser Automatically?
Edit `.vscode/tasks.json`:
```json
"runOptions": {
  "runOn": "folderOpen"
}
```

### Want Terminal in Specific Location?
Edit `.vscode/tasks.json`:
```json
"presentation": {
  "panel": "new",  // or "shared" or "dedicated"
  "focus": true,   // Focus on terminal
  "reveal": "always"  // Always show output
}
```

---

## 🐛 Troubleshooting

### Task Not Appearing
**Solution:**
- Reload VS Code: Ctrl + Shift + P → "Reload Window"
- Check `.vscode/tasks.json` syntax

### npm Command Not Found
**Solution:**
- Install Node.js from nodejs.org
- Restart VS Code
- Check PATH environment variable

### Port Already in Use
**Solution:**
Edit task in `.vscode/tasks.json`:
```json
"args": ["run", "dev", "--", "--port", "3000"]
```

### Terminal Not Opening
**Solution:**
- Check terminal settings in `.vscode/settings.json`
- Try View → Terminal manually
- Restart VS Code

---

## 💡 Pro Tips

### Tip 1: Customize Terminal
```
Ctrl + Shift + P → Preferences: Open Settings
Search: terminal
Customize colors, fonts, size
```

### Tip 2: Use Multiple Terminals
```
Click + icon in terminal panel
Now have 2 terminals running
One for dev server, one for git commands
```

### Tip 3: Watch File System
```
Vite watches all files automatically
No need to restart on save
Just save and refresh browser
```

### Tip 4: Use Debug Breakpoints
```
F5 to debug
Click line number to set breakpoint
App pauses at that line
Step through with F10/F11
Check variables in Debug panel
```

### Tip 5: Hot Module Replacement
```
Save file → Browser reloads
Component state preserved
Much faster development
```

---

## ✨ Features Enabled

### By Tasks
- ✅ One-click run
- ✅ Auto-install dependencies
- ✅ Sequential task execution
- ✅ Multiple run configurations
- ✅ Build automation

### By Settings
- ✅ Auto-format on save
- ✅ Code linting
- ✅ Tailwind CSS support
- ✅ TypeScript support
- ✅ File organization

### By Extensions
- ✅ Debugging tools
- ✅ Live reload
- ✅ Accessibility checking
- ✅ Spell checking
- ✅ Icon themes

---

## 📊 Recommended Workflow

```
Morning:
  1. Open project in VS Code
  2. Ctrl + Shift + P → "Full Setup & Run"
  3. Continue development

Work:
  4. Edit → Save → Browser reloads
  5. Debug with F5 if needed
  6. Test features

End:
  7. Ctrl + C to stop
  8. npm run build for production
  9. Deploy dist/ folder
```

---

## 🎯 Your New Development Setup

✅ **Tasks configured** - Run with one click
✅ **Debug ready** - F5 to debug in browser
✅ **Auto-format** - Saves nicely formatted
✅ **Extensions** - Recommended in project
✅ **Settings** - Project-specific config

---

## 🚀 You're All Set!

### To Run Right Now:
```
1. Ctrl + Shift + P
2. Type "Tasks: Run Task"
3. Select "📦 Full Setup & Run"
4. Press Enter
```

**App will start automatically in seconds!** 🎉

---

## 📚 Quick Reference

| Need | Do This |
|------|---------|
| **Run app** | Ctrl+Shift+P → "Run Task" → Full Setup |
| **Debug** | F5 |
| **Stop app** | Ctrl+C in terminal |
| **Format code** | Shift+Alt+F |
| **Build** | Ctrl+Shift+P → Build |
| **Clean install** | Run Task → Clean & Reinstall |

---

## 💬 Next Steps

1. **Try it now:**
   ```
   Press: Ctrl + Shift + P
   Type: Tasks: Run Task
   Select: 📦 Full Setup & Run
   ```

2. **App will start in terminal**

3. **Open http://localhost:5173/ in browser**

4. **Start developing!** 🎨

---

**Enjoy your automated development setup!** 🚀
