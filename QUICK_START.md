# Quick Start: Using the Imports System

## 🎯 For Developers

This guide explains how to use all the imported files and components in your project.

---

## 1. Main App Entry

The main application is in [App.tsx](src/app/App.tsx):

```typescript
// App.tsx is your main component
import App from "@/app/App";

// In main.tsx, it's already imported:
import App from "./app/App";
```

### What App.tsx does:
- ✅ Manages user authentication
- ✅ Handles navigation between pages
- ✅ Manages chit groups state
- ✅ Provides payment dialogs
- ✅ Manages user session

---

## 2. Using Main Components

### Example: LoginPage
```typescript
import { LoginPage } from "@/app/components";

// In App.tsx:
if (!user) {
  return <LoginPage onLoginSuccess={handleAuthSuccess} />;
}
```

### Example: ChitGroupCard
```typescript
import { ChitGroupCard } from "@/app/components";

// Use in a list
<div className="grid grid-cols-1 md:grid-cols-2 gap-4">
  {chitGroups.map(group => (
    <ChitGroupCard 
      key={group.id} 
      group={group}
      onClick={() => setSelectedGroupId(group.id)}
    />
  ))}
</div>
```

### Example: PaymentDialog
```typescript
import { PaymentDialog } from "@/app/components";

// Use with state
const [showPayment, setShowPayment] = useState(false);
const [paymentData, setPaymentData] = useState(null);

<PaymentDialog 
  isOpen={showPayment}
  onClose={() => setShowPayment(false)}
  paymentData={paymentData}
/>
```

---

## 3. Using Page Components

### Navigate to Pages
```typescript
import { MyChitsPage, KycPage, ProfilePage } from "@/app/components/pages";

// In your routing/navigation:
switch (activePage) {
  case "my-chits":
    return <MyChitsPage {...props} />;
  case "kyc":
    return <KycPage />;
  case "profile":
    return <ProfilePage user={user} accessToken={token} />;
}
```

### Example: MyChitsPage
```typescript
<MyChitsPage
  accessToken={accessToken}
  onViewDetails={setSelectedGroupId}
  onCreateGroup={() => setShowCreateDialog(true)}
  onSessionExpired={handleLogout}
  onPayNow={handlePayNow}
/>
```

---

## 4. Using UI Components

### Basic Button
```typescript
import { Button } from "@/components/ui/button";

<Button onClick={handleClick}>Click Me</Button>
<Button variant="outline">Outline Button</Button>
<Button variant="ghost">Ghost Button</Button>
```

### Card Container
```typescript
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card";

<Card>
  <CardHeader>
    <CardTitle>Card Title</CardTitle>
  </CardHeader>
  <CardContent>
    Card content goes here
  </CardContent>
</Card>
```

### Dialog/Modal
```typescript
import {
  Dialog,
  DialogTrigger,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
} from "@/components/ui/dialog";

<Dialog open={isOpen} onOpenChange={setIsOpen}>
  <DialogContent>
    <DialogHeader>
      <DialogTitle>Dialog Title</DialogTitle>
      <DialogDescription>Dialog description</DialogDescription>
    </DialogHeader>
    {/* Dialog content */}
  </DialogContent>
</Dialog>
```

### Form Elements
```typescript
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";

<div className="space-y-2">
  <Label htmlFor="email">Email</Label>
  <Input 
    id="email"
    type="email"
    placeholder="your@email.com"
  />
</div>

<Select value={role} onValueChange={setRole}>
  <SelectTrigger>
    <SelectValue placeholder="Select role" />
  </SelectTrigger>
  <SelectContent>
    <SelectItem value="admin">Admin</SelectItem>
    <SelectItem value="member">Member</SelectItem>
  </SelectContent>
</Select>
```

### Table
```typescript
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";

<Table>
  <TableHeader>
    <TableRow>
      <TableHead>Group Name</TableHead>
      <TableHead>Amount</TableHead>
      <TableHead>Status</TableHead>
    </TableRow>
  </TableHeader>
  <TableBody>
    {groups.map(group => (
      <TableRow key={group.id}>
        <TableCell>{group.name}</TableCell>
        <TableCell>₹{group.totalAmount}</TableCell>
        <TableCell>{group.status}</TableCell>
      </TableRow>
    ))}
  </TableBody>
</Table>
```

### Tabs
```typescript
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";

<Tabs defaultValue="email" className="w-full">
  <TabsList>
    <TabsTrigger value="email">Email</TabsTrigger>
    <TabsTrigger value="phone">Phone</TabsTrigger>
  </TabsList>
  <TabsContent value="email">
    {/* Email login form */}
  </TabsContent>
  <TabsContent value="phone">
    {/* Phone login form */}
  </TabsContent>
</Tabs>
```

---

## 5. Using Context (Language)

### In a Component
```typescript
import { useLanguage } from "@/app/contexts";

function MyComponent() {
  const { t, language, setLanguage } = useLanguage();

  return (
    <div>
      <h1>{t("nav.dashboard")}</h1>
      <p>{t("dash.title")}</p>
      <button onClick={() => setLanguage("hi")}>
        हिंदी
      </button>
    </div>
  );
}
```

### Using LanguageProvider
```typescript
import { LanguageProvider } from "@/app/contexts";

export default function App() {
  return (
    <LanguageProvider>
      <AppInner />
    </LanguageProvider>
  );
}
```

---

## 6. Using Icons

```typescript
import { Plus, IndianRupee, Users, Edit, Trash2 } from "lucide-react";

// In JSX
<button>
  <Plus className="w-4 h-4" />
  Add Group
</button>

<span>
  <IndianRupee className="inline w-5 h-5" />
  1,00,000
</span>
```

### Common Icons for Chit App
- `Plus` - Add/Create
- `IndianRupee` - Money/Payments
- `Users` - Members/Groups
- `TrendingUp` - Growth/Stats
- `Shield` - Security/KYC
- `Edit` - Edit actions
- `Trash2` - Delete actions
- `Check` - Confirm/Success
- `X` - Close/Cancel
- `Eye` / `EyeOff` - Show/Hide
- `Download` - Download receipts
- `Share2` - Share

---

## 7. Supabase Integration

```typescript
import { projectId } from "@/utils/supabase/info";

// Make API calls
const response = await fetch(
  `https://${projectId}.supabase.co/functions/v1/make-server-ca64c5bf/groups`,
  {
    method: "GET",
    headers: {
      Authorization: `Bearer ${accessToken}`
    }
  }
);
```

---

## 8. Common Patterns

### Protected Component (Check Auth)
```typescript
function ProtectedPage() {
  const { t } = useLanguage();
  const [loading, setLoading] = useState(true);
  const [user, setUser] = useState(null);

  useEffect(() => {
    const storedUser = localStorage.getItem("chitfund_user");
    if (storedUser) {
      setUser(JSON.parse(storedUser));
    }
    setLoading(false);
  }, []);

  if (loading) return <div>Loading...</div>;
  if (!user) return <LoginPage />;

  return <div>{t("welcome.message")}</div>;
}
```

### API Call with Error Handling
```typescript
async function fetchData() {
  try {
    setLoading(true);
    const response = await fetch(apiUrl, {
      headers: { Authorization: `Bearer ${token}` }
    });
    
    if (response.status === 401) {
      handleLogout();
      return;
    }
    
    if (!response.ok) {
      throw new Error("API Error");
    }
    
    const data = await response.json();
    setData(data);
  } catch (error) {
    console.error("Error:", error);
    // Show error toast/alert
  } finally {
    setLoading(false);
  }
}
```

### State Management Pattern
```typescript
function MyComponent() {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchData();
  }, []);

  if (loading) return <Skeleton />;
  if (error) return <Alert>{error}</Alert>;
  if (!data) return <div>No data</div>;

  return <div>{/* Render data */}</div>;
}
```

---

## 9. Component Props Reference

### LoginPage Props
```typescript
interface LoginPageProps {
  onLoginSuccess: (user: any, token: string, role: UserRole) => void;
}
```

### ChitGroupCard Props
```typescript
interface ChitGroupCardProps {
  group: ChitGroup;
  onClick?: () => void;
  onDelete?: () => void;
}
```

### ChitGroupDetails Props
```typescript
interface ChitGroupDetailsProps {
  group: ChitGroup;
  accessToken: string;
  userId: string;
  userRole: UserRole;
  onBack: () => void;
  onPayNow: (group: ChitGroup) => void;
  onGroupDeleted: (groupId: string) => void;
}
```

### PaymentDialog Props
```typescript
interface PaymentDialogProps {
  isOpen: boolean;
  onClose: () => void;
  paymentTarget: PaymentTarget | null;
  onSuccess?: () => void;
}
```

---

## 10. Styling with Tailwind

All components use Tailwind CSS classes:

```typescript
// Spacing
<div className="p-4 m-2">

// Colors
<div className="bg-blue-500 text-white">

// Responsive
<div className="w-full md:w-1/2 lg:w-1/3">

// Flexbox
<div className="flex items-center justify-between gap-4">

// Grid
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">

// Hover/States
<button className="hover:bg-blue-600 active:bg-blue-700 disabled:opacity-50">
```

---

## ✅ Checklist for New Components

When creating a new component:
- [ ] Create file in appropriate folder
- [ ] Export from barrel file (`index.ts`)
- [ ] Use TypeScript types
- [ ] Import UI components from `@/components/ui/`
- [ ] Use Tailwind for styling
- [ ] Add proper JSDoc comments
- [ ] Handle loading/error states
- [ ] Make it responsive

---

## 🚀 Ready to Code?

You now have access to:
- ✅ 50+ UI components
- ✅ 9+ main feature components
- ✅ 5 page layouts
- ✅ Multi-language support
- ✅ Supabase backend integration
- ✅ 400+ icons (Lucide)

Start building! 🎉
