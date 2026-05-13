# Digital Chit Fund App - File Structure & Import Guide

## Project Overview
A React + TypeScript application for managing digital chit fund groups with Supabase backend integration.

---

## 📁 Directory Structure

### Core Files
```
src/
├── main.tsx                 # Application entry point
├── index.ts                 # Barrel file for all exports
├── index.html               # HTML template
├── styles/                  # Global styles
│   ├── globals.css
│   ├── index.css
│   ├── tailwind.css
│   ├── theme.css
│   └── fonts.css
└── app/                     # Main application code
```

---

## 🔧 App Structure

### Main Application (`src/app/`)

#### Core Files
- **App.tsx** - Main application component with routing logic and state management
  - Handles authentication flow
  - Manages chit groups state
  - Renders pages based on active navigation
  - Manages user session

- **LanguageContext.tsx** - Internationalization (i18n) context
  - Language selection provider
  - Translation hook (useLanguage)

#### Translations
- **i18n/translations.ts** - Multi-language support for UI text

---

## 📦 Components

### Main Components (`src/app/components/`)

#### Authentication
- **LoginPage.tsx**
  - Email & Phone login tabs
  - Admin/Member role selection
  - Authentication handling with Supabase

#### Layout
- **Sidebar.tsx**
  - Navigation menu
  - User profile section
  - Logout functionality
  - Page navigation

- **LanguageSelector.tsx**
  - Language switching component

#### Chit Management
- **ChitGroupCard.tsx**
  - Card component for displaying chit groups
  - Shows group details summary
  - Quick access to group actions

- **ChitGroupDetails.tsx**
  - Detailed view of a single chit group
  - Members list
  - Bid information
  - Payment history

- **CreateChitGroupDialog.tsx**
  - Dialog for creating new chit groups
  - Form with validation

#### Payment & Transactions
- **PaymentDialog.tsx**
  - Payment form for chit contributions
  - UPI integration
  - Amount & date selection

- **AddMemberDialog.tsx**
  - Add new members to chit groups
  - Member invitation system

#### Figma Components
- **figma/ImageWithFallback.tsx**
  - Image component with fallback rendering
  - Error handling for missing images

---

## 📄 Pages (`src/app/components/pages/`)

- **MyChitsPage.tsx**
  - User's chit groups overview
  - Group filtering and search
  - Quick actions (create, join, pay)

- **KycPage.tsx**
  - Know Your Customer verification
  - User identity verification form

- **PaymentsPage.tsx**
  - Payment history and records
  - Transaction details
  - Download receipts

- **PaymentStatusPage.tsx**
  - Status of pending/completed payments
  - Payment tracking

- **ProfilePage.tsx**
  - User profile information
  - Settings and preferences
  - Account management

---

## 🎨 UI Components (`src/app/components/ui/`)

### Shadow UI Components (Radix UI based)
- **button.tsx** - Base button component
- **card.tsx** - Card container
- **dialog.tsx** - Modal dialog
- **alert.tsx** - Alert messages
- **alert-dialog.tsx** - Confirmation dialogs
- **input.tsx** - Text input field
- **label.tsx** - Form label
- **select.tsx** - Dropdown select
- **tabs.tsx** - Tab navigation
- **table.tsx** - Data table
- **accordion.tsx** - Collapsible content
- **dropdown-menu.tsx** - Dropdown menus
- **sidebar.tsx** - Sidebar layout primitive
- And 20+ more UI primitives...

**Import Example:**
```typescript
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
```

---

## 🌍 Context (`src/app/contexts/`)

- **LanguageContext.tsx**
  - Provider component for language state
  - `useLanguage()` hook for translations

---

## 🔗 Supabase Integration (`utils/supabase/`)

- **client.tsx** - Supabase client initialization
- **info.tsx** - Project configuration and URLs

---

## 📦 Dependencies Structure

### Key Dependencies
- **React 18.3.1** - UI framework
- **TypeScript** - Type safety
- **Vite** - Build tool & dev server
- **Tailwind CSS** - Styling
- **Radix UI** - Unstyled UI components
- **Shadcn UI** - Component library
- **React Router** - Navigation (if implemented)
- **Supabase** - Backend & authentication
- **Lucide React** - Icons
- **React Hook Form** - Form management
- **Date FNS** - Date utilities
- **Recharts** - Charts & analytics

---

## 🚀 How to Import Components

### Using Barrel Files (Recommended)
```typescript
// Import from component barrel
import { 
  LoginPage, 
  ChitGroupCard, 
  PaymentDialog,
  MyChitsPage 
} from "@/app/components";

// Import from pages barrel
import { 
  KycPage, 
  PaymentStatusPage 
} from "@/app/components/pages";

// Import from contexts
import { useLanguage, LanguageProvider } from "@/app/contexts";
```

### Direct Imports
```typescript
import { LoginPage } from "@/app/components/LoginPage";
import { MyChitsPage } from "@/app/components/pages/MyChitsPage";
import { useLanguage } from "@/app/contexts/LanguageContext";
```

### UI Components
```typescript
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import { Dialog, DialogContent } from "@/components/ui/dialog";
```

---

## 📋 Page Routes/Navigation Keys

Used in App.tsx for navigation:
- `dashboard` - Main dashboard
- `chits` - All chits view
- `my-chits` - User's chits
- `kyc` - KYC verification
- `payments` - Payment history
- `payment-status` - Payment status tracking
- `profile` - User profile
- `create-group` - Create new group

---

## 🔐 Authentication Flow

1. **LoginPage** → Collects credentials (email/phone)
2. **Supabase Client** → Authenticates user
3. **App.tsx** → Stores token in localStorage
4. **Sidebar** → Shows user info, logout option
5. **Protected Pages** → Check token validity
6. **Logout** → Clears localStorage, returns to LoginPage

---

## 💾 Local Storage Keys

- `chitfund_user` - User object
- `chitfund_token` - JWT access token
- `chitfund_role` - User role (admin/member)

---

## 🛠️ Development Notes

### Adding New Components
1. Create `.tsx` file in appropriate folder
2. Add export in relevant `index.ts` barrel file
3. Import using barrel file path

### Adding New Pages
1. Create page in `src/app/components/pages/`
2. Add to pages `index.ts`
3. Add route case in `App.tsx` renderContent()
4. Add navigation in `Sidebar.tsx`

### Styling
- Use Tailwind CSS classes
- Import UI components from `@/components/ui/`
- Follow existing theme (see `theme.css`)

---

## 📱 Responsive Design
- Mobile-first approach with Tailwind
- Sidebar collapses on mobile
- Responsive grid layouts
- Touch-friendly UI elements

---

## 🔄 State Management
- React hooks (useState, useContext, useEffect)
- localStorage for persistence
- Supabase for backend state
- No external state management library (Redux, Zustand, etc.)

---

## 📚 Translation System

Access translations using:
```typescript
const { t } = useLanguage();
const label = t("key.name"); // e.g., t("nav.dashboard")
```

---

## 🎯 Next Steps / TODOs

- [ ] Implement React Router for proper SPA routing
- [ ] Add error boundary components
- [ ] Implement proper error handling UI
- [ ] Add loading skeletons
- [ ] Implement real-time updates with Supabase subscriptions
- [ ] Add unit tests
- [ ] Add E2E tests with Cypress/Playwright
- [ ] Optimize bundle size
- [ ] Add PWA capabilities
- [ ] Implement offline mode

---

## 📞 Support

For file structure questions, refer to this guide. All files are organized by functionality with clear separation of concerns.
