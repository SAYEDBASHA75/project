# All Importable Files & Components Reference

## Quick Import Guide

### Components (Use barrel files)
```typescript
// Main components
import {
  Sidebar,
  LoginPage,
  CreateChitGroupDialog,
  PaymentDialog,
  AddMemberDialog,
  ChitGroupCard,
  ChitGroupDetails,
  LanguageSelector,
  ImageWithFallback
} from "@/app/components";

// Page components
import {
  MyChitsPage,
  KycPage,
  PaymentStatusPage,
  PaymentsPage,
  ProfilePage
} from "@/app/components/pages";

// Contexts
import { LanguageProvider, useLanguage } from "@/app/contexts";

// Translations
import translations from "@/app/i18n/translations";

// Main app
import App from "@/app/App";
```

---

## UI Components Reference

### Common UI Components
```typescript
// Buttons & Actions
import { Button } from "@/components/ui/button";
import { buttonVariants } from "@/components/ui/button";

// Container Components
import {
  Card,
  CardHeader,
  CardFooter,
  CardTitle,
  CardDescription,
  CardContent,
} from "@/components/ui/card";

// Form Components
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { Checkbox } from "@/components/ui/checkbox";
import { RadioGroup, RadioGroupItem } from "@/components/ui/radio-group";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";

// Dialog & Modals
import {
  Dialog,
  DialogTrigger,
  DialogContent,
  DialogHeader,
  DialogFooter,
  DialogTitle,
  DialogDescription,
} from "@/components/ui/dialog";

import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogTitle,
  AlertDialogTrigger,
} from "@/components/ui/alert-dialog";

// Popover & Menus
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import {
  DropdownMenu,
  DropdownMenuCheckboxItem,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuRadioGroup,
  DropdownMenuRadioItem,
  DropdownMenuSeparator,
  DropdownMenuShortcut,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";

// Navigation
import {
  NavigationMenu,
  NavigationMenuContent,
  NavigationMenuItem,
  NavigationMenuLink,
  NavigationMenuList,
  NavigationMenuTrigger,
  navigationMenuTriggerStyle,
} from "@/components/ui/navigation-menu";

import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarHeader,
  SidebarInset,
  SidebarMenu,
  SidebarMenuAction,
  SidebarMenuButton,
  SidebarMenuItem,
  SidebarMenuSub,
  SidebarMenuSubButton,
  SidebarMenuSubItem,
  SidebarProvider,
  SidebarRail,
  SidebarSeparator,
  SidebarTrigger,
  useSidebar,
} from "@/components/ui/sidebar";

// Tabs & Accordion
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";

// Data Display
import {
  Table,
  TableBody,
  TableCaption,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";

// Progress & Status
import { Progress } from "@/components/ui/progress";
import { Badge } from "@/components/ui/badge";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";

// Alerts
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert";

// Toggle
import { Toggle } from "@/components/ui/toggle";
import { ToggleGroup, ToggleGroupItem } from "@/components/ui/toggle-group";

// Switch
import { Switch } from "@/components/ui/switch";

// Slider
import { Slider } from "@/components/ui/slider";

// Pagination
import {
  Pagination,
  PaginationContent,
  PaginationEllipsis,
  PaginationItem,
  PaginationLink,
  PaginationNext,
  PaginationPrevious,
} from "@/components/ui/pagination";

// Breadcrumb
import {
  Breadcrumb,
  BreadcrumbItem,
  BreadcrumbLink,
  BreadcrumbList,
  BreadcrumbPage,
  BreadcrumbSeparator,
} from "@/components/ui/breadcrumb";

// Other Components
import { Skeleton } from "@/components/ui/skeleton";
import { Separator } from "@/components/ui/separator";
import { ScrollArea } from "@/components/ui/scroll-area";
import { Collapsible, CollapsibleContent, CollapsibleTrigger } from "@/components/ui/collapsible";
```

---

## Icons (Lucide React)
```typescript
import {
  Plus,
  IndianRupee,
  Users,
  TrendingUp,
  Shield,
  // ... and 400+ more icons
} from "lucide-react";
```

---

## Supabase Integration
```typescript
import { projectId } from "@/utils/supabase/info";
import { supabase } from "@/utils/supabase/client";
```

---

## File Locations Quick Reference

### Components Location
- Main components: `src/app/components/*.tsx`
- Page components: `src/app/components/pages/*.tsx`
- UI primitives: `src/app/components/ui/*.tsx`
- Figma components: `src/app/components/figma/*.tsx`

### Contexts & Hooks
- Language context: `src/app/contexts/LanguageContext.tsx`

### Utilities
- Supabase client: `utils/supabase/client.tsx`
- Supabase info: `utils/supabase/info.tsx`

### Styles & Assets
- Global styles: `src/styles/*.css`
- Tailwind config: `tailwind.config.ts` (if exists)
- Fonts: `src/styles/fonts.css`

### Translations
- Language files: `src/app/i18n/translations.ts`

---

## Type Definitions

Common types used:
```typescript
// From LoginPage
type UserRole = "admin" | "member";

// From App.tsx
type PageKey = 
  | "dashboard"
  | "chits"
  | "my-chits"
  | "kyc"
  | "payments"
  | "payment-status"
  | "profile"
  | "create-group";

// Chit Group
interface ChitGroup {
  id: string;
  name: string;
  totalAmount: number;
  monthlyContribution: number;
  duration: number;
  currentMonth: number;
  totalMembers: number;
  status: "active" | "upcoming" | "completed";
  nextBidDate: string;
  organizerUpiId?: string;
  organizerName?: string;
  createdBy?: string;
}

// Payment Target (from PaymentDialog)
type PaymentTarget = {
  groupId: string;
  groupName: string;
  defaultAmount: number;
  month: number;
  memberName: string;
  recipientUpiId: string;
  recipientName: string;
};
```

---

## Environment & Configuration

### Vite Config
- File: `vite.config.ts`
- Supports TypeScript, React, CSS modules

### Package Manager
- Uses `pnpm` (from `pnpm-workspace.yaml`)
- Install: `pnpm install`
- Dev: `pnpm dev`
- Build: `pnpm build`

### PostCSS & Tailwind
- PostCSS config: `postcss.config.mjs`
- Tailwind configured for utility-first styling

---

## Development Workflow

### Import Best Practices

✅ **DO:**
```typescript
// Use barrel files
import { LoginPage, PaymentDialog } from "@/app/components";
import { useLanguage } from "@/app/contexts";
import { Button, Card } from "@/components/ui";
```

❌ **DON'T:**
```typescript
// Avoid deep imports
import LoginPage from "@/app/components/LoginPage";
import LanguageContext from "@/app/contexts/LanguageContext";
```

### Path Aliases
Available path aliases:
- `@/` → root of `src/`
- Can be used in all imports

---

## Complete File Tree

```
src/
├── main.tsx
├── index.ts (barrel)
├── index.html
├── app/
│   ├── App.tsx
│   ├── components/
│   │   ├── index.ts (barrel)
│   │   ├── LoginPage.tsx
│   │   ├── Sidebar.tsx
│   │   ├── ChitGroupCard.tsx
│   │   ├── ChitGroupDetails.tsx
│   │   ├── CreateChitGroupDialog.tsx
│   │   ├── PaymentDialog.tsx
│   │   ├── AddMemberDialog.tsx
│   │   ├── LanguageSelector.tsx
│   │   ├── figma/
│   │   │   └── ImageWithFallback.tsx
│   │   ├── pages/
│   │   │   ├── index.ts (barrel)
│   │   │   ├── MyChitsPage.tsx
│   │   │   ├── KycPage.tsx
│   │   │   ├── PaymentStatusPage.tsx
│   │   │   ├── PaymentsPage.tsx
│   │   │   └── ProfilePage.tsx
│   │   └── ui/
│   │       ├── accordion.tsx
│   │       ├── alert.tsx
│   │       ├── alert-dialog.tsx
│   │       ├── avatar.tsx
│   │       ├── badge.tsx
│   │       ├── breadcrumb.tsx
│   │       ├── button.tsx
│   │       ├── calendar.tsx
│   │       ├── card.tsx
│   │       ├── carousel.tsx
│   │       ├── checkbox.tsx
│   │       ├── collapsible.tsx
│   │       ├── command.tsx
│   │       ├── context-menu.tsx
│   │       ├── dialog.tsx
│   │       ├── drawer.tsx
│   │       ├── dropdown-menu.tsx
│   │       ├── form.tsx
│   │       ├── hover-card.tsx
│   │       ├── input.tsx
│   │       ├── input-otp.tsx
│   │       ├── label.tsx
│   │       ├── menubar.tsx
│   │       ├── navigation-menu.tsx
│   │       ├── pagination.tsx
│   │       ├── popover.tsx
│   │       ├── progress.tsx
│   │       ├── radio-group.tsx
│   │       ├── resizable.tsx
│   │       ├── scroll-area.tsx
│   │       ├── select.tsx
│   │       ├── separator.tsx
│   │       ├── sheet.tsx
│   │       ├── sidebar.tsx
│   │       ├── skeleton.tsx
│   │       ├── slider.tsx
│   │       ├── sonner.tsx
│   │       ├── switch.tsx
│   │       ├── table.tsx
│   │       ├── tabs.tsx
│   │       ├── textarea.tsx
│   │       ├── toggle.tsx
│   │       ├── toggle-group.tsx
│   │       ├── tooltip.tsx
│   │       ├── use-mobile.ts
│   │       └── utils.ts
│   ├── contexts/
│   │   ├── index.ts (barrel)
│   │   └── LanguageContext.tsx
│   ├── i18n/
│   │   └── translations.ts
│   └── styles/
│       ├── fonts.css
│       ├── globals.css
│       ├── index.css
│       ├── tailwind.css
│       └── theme.css
├── styles/
│   ├── fonts.css
│   ├── globals.css
│   ├── index.css
│   ├── tailwind.css
│   └── theme.css
└── utils/
    └── supabase/
        ├── client.tsx
        └── info.tsx
```

---

## Notes

- All components use TypeScript for type safety
- React 18+ hooks (useState, useEffect, useContext, etc.)
- Tailwind CSS for styling
- Radix UI primitives for accessibility
- Supabase for backend & authentication
- Lucide React for icons
- Form validation with React Hook Form
