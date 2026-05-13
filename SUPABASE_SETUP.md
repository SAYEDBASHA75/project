# Supabase Backend Setup Guide

## ✅ What's Been Configured

Your app is now connected to Supabase with the following setup:

### Environment Variables
- **Project ID**: `suyazakfpyhwethhvszg`
- **Supabase URL**: `https://suyazakfpyhwethhvszg.supabase.co`
- **Anon Key**: Configured in `.env.local`

### Files Created
1. **`.env.local`** - Environment configuration
2. **`utils/supabase/client.ts`** - Supabase client initialization
3. **`utils/supabase/auth.ts`** - Authentication functions
4. **`utils/supabase/api.ts`** - API/Database functions
5. **`utils/supabase/index.ts`** - Barrel exports

---

## 🔐 Authentication Features Available

### Email/Password Authentication
```typescript
import { signInWithEmail, signUpWithEmail } from "@/utils/supabase";

// Sign up
const result = await signUpWithEmail({
  email: "user@example.com",
  password: "password123",
  name: "User Name",
  role: "member"
});

// Sign in
const result = await signInWithEmail({
  email: "user@example.com",
  password: "password123",
  role: "member"
});
```

### Phone OTP Authentication
```typescript
import { signInWithPhone, verifyOTP } from "@/utils/supabase";

// Request OTP
const result = await signInWithPhone("+919876543210", "member");

// Verify OTP
const verified = await verifyOTP("+919876543210", "123456");
```

### Session Management
```typescript
import { 
  signOut, 
  getCurrentSession, 
  refreshToken 
} from "@/utils/supabase";

// Logout
await signOut();

// Get current session
const session = await getCurrentSession();

// Refresh token
const newSession = await refreshToken(refreshToken);
```

### Password Management
```typescript
import { resetPassword, updatePassword } from "@/utils/supabase";

// Reset password
await resetPassword("user@example.com");

// Update password
await updatePassword("newPassword123");
```

---

## 💾 Database Operations

### Chit Groups Management
```typescript
import {
  fetchChitGroups,
  createChitGroup,
  updateChitGroup,
  deleteChitGroup,
} from "@/utils/supabase";

// Fetch all groups
const { data: groups, error } = await fetchChitGroups(token);

// Create new group
const { data: newGroup, error } = await createChitGroup({
  name: "Office Chit",
  totalAmount: 100000,
  monthlyContribution: 10000,
  duration: 10,
  organizerName: "John Doe",
  organizerUpiId: "john@upi"
}, token);

// Update group
const { data: updated } = await updateChitGroup(
  groupId,
  { status: "active" },
  token
);

// Delete group
const { error } = await deleteChitGroup(groupId, token);
```

### Member Management
```typescript
import {
  getGroupMembers,
  addGroupMember,
  joinChitGroup,
  leaveChitGroup,
} from "@/utils/supabase";

// Get members
const { data: members } = await getGroupMembers(groupId, token);

// Add member
const { data } = await addGroupMember(groupId, {
  name: "New Member",
  email: "member@example.com",
  phone: "+919876543210",
  upiId: "member@upi"
}, token);

// Join group
const { data } = await joinChitGroup(groupId, userId, token);

// Leave group
const { data } = await leaveChitGroup(groupId, userId, token);
```

### Payment Processing
```typescript
import {
  processPayment,
  getPaymentHistory,
  getUserPaymentHistory,
} from "@/utils/supabase";

// Process payment
const { data } = await processPayment(groupId, {
  memberId: userId,
  memberName: "User Name",
  amount: 10000,
  month: 1,
  upiId: "user@upi",
  paymentMethod: "upi",
  transactionId: "TXN123456"
}, token);

// Get group payment history
const { data: payments } = await getPaymentHistory(groupId, token);

// Get user payment history
const { data: userPayments } = await getUserPaymentHistory(userId, token);
```

### Bidding System
```typescript
import {
  placeBid,
  getBidHistory,
} from "@/utils/supabase";

// Place bid
const { data } = await placeBid(groupId, 8000, userId, token);

// Get bid history
const { data: bids } = await getBidHistory(groupId, token);
```

### KYC Verification
```typescript
import {
  submitKYC,
  getKYCStatus,
} from "@/utils/supabase";

// Submit KYC
const { data } = await submitKYC(userId, {
  aadharNumber: "123456789012",
  panNumber: "ABCDE1234F",
  bankAccountNumber: "1234567890123456",
  ifscCode: "IFSC0001234"
}, token);

// Check KYC status
const { data: kycStatus } = await getKYCStatus(userId, token);
```

### Dashboard & Notifications
```typescript
import {
  getDashboardStats,
  getNotifications,
  markNotificationAsRead,
} from "@/utils/supabase";

// Get stats
const { data: stats } = await getDashboardStats(userId, token);

// Get notifications
const { data: notifications } = await getNotifications(userId, token);

// Mark as read
const { data } = await markNotificationAsRead(notificationId, token);
```

---

## 🔑 Key Implementation Details

### How It Works

1. **User authenticates** via `signInWithEmail()` or `signInWithPhone()`
2. **Token stored** in `localStorage` as `chitfund_token`
3. **Token included** in all API calls for authorization
4. **Session expires** → token removed, user logged out
5. **Token refresh** → Use `refreshToken()` to get new token

### Storage Keys
```
localStorage.getItem("chitfund_user")    // User object
localStorage.getItem("chitfund_token")   // JWT access token
localStorage.getItem("chitfund_role")    // "admin" | "member"
```

### API Response Format
```typescript
interface APIResponse<T> {
  data?: T;        // Response data (if successful)
  error?: string;  // Error message (if failed)
  status?: number; // HTTP status code
}

// Usage
const { data, error } = await fetchChitGroups(token);
if (error) {
  console.error("Error:", error);
} else {
  console.log("Groups:", data);
}
```

---

## 📱 Integration in LoginPage Component

Here's how the LoginPage already uses Supabase:

```typescript
import { signInWithEmail, signInWithPhone, verifyOTP } from "@/utils/supabase";

function LoginPage({ onLoginSuccess }) {
  const handleEmailLogin = async (email, password, role) => {
    const result = await signInWithEmail({
      email,
      password,
      role
    });

    if (result.error) {
      // Show error to user
      console.error(result.error);
    } else {
      // Call parent callback
      onLoginSuccess(result.user, result.session.access_token, role);
    }
  };

  // Similar for phone login
}
```

---

## 🚀 Next Steps

### 1. Set Up Database Tables
You need to create these tables in Supabase:

#### users table
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR UNIQUE,
  phone VARCHAR UNIQUE,
  name VARCHAR,
  avatar_url VARCHAR,
  upi_id VARCHAR,
  role VARCHAR (admin/member),
  kyc_status VARCHAR (pending/approved/rejected),
  kyc_details JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### chit_groups table
```sql
CREATE TABLE chit_groups (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR NOT NULL,
  description TEXT,
  total_amount DECIMAL NOT NULL,
  monthly_contribution DECIMAL NOT NULL,
  duration INTEGER NOT NULL,
  current_month INTEGER DEFAULT 1,
  status VARCHAR (active/upcoming/completed),
  organizer_id UUID REFERENCES users(id),
  organizer_name VARCHAR,
  organizer_upi_id VARCHAR,
  next_bid_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### members table
```sql
CREATE TABLE members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id UUID REFERENCES chit_groups(id),
  user_id UUID REFERENCES users(id),
  upi_id VARCHAR,
  status VARCHAR (active/inactive),
  joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### payments table
```sql
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id UUID REFERENCES chit_groups(id),
  member_id UUID REFERENCES users(id),
  amount DECIMAL NOT NULL,
  month INTEGER NOT NULL,
  payment_method VARCHAR (upi/bank/cash),
  transaction_id VARCHAR,
  status VARCHAR (pending/completed/failed),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 2. Set Up Supabase Functions
Create serverless functions for complex operations:
- `make-server-ca64c5bf/groups` - Group CRUD operations
- `make-server-ca64c5bf/payments` - Payment processing
- `make-server-ca64c5bf/bids` - Bid placement
- `make-server-ca64c5bf/kyc` - KYC verification

### 3. Enable Authentication Providers
In Supabase dashboard:
- [ ] Enable Email authentication
- [ ] Enable Phone authentication with Twilio
- [ ] Configure redirect URLs
- [ ] Set up email templates

### 4. Set Row Level Security (RLS)
Create policies for each table to ensure:
- Users can only see their own data
- Admins can manage their groups
- Members can only view shared information

Example:
```sql
CREATE POLICY "Users can view own profile"
  ON users FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON users FOR UPDATE
  USING (auth.uid() = id);
```

### 5. Set Up Real-time Subscriptions (Optional)
```typescript
import { supabase } from "@/utils/supabase";

// Subscribe to group changes
const subscription = supabase
  .from('chit_groups')
  .on('*', payload => {
    console.log('Change received!', payload)
  })
  .subscribe();

// Clean up
subscription.unsubscribe();
```

---

## 🧪 Testing the Connection

### Test Authentication
```typescript
import { signInWithEmail } from "@/utils/supabase";

async function testAuth() {
  const result = await signInWithEmail({
    email: "test@example.com",
    password: "test123",
    role: "member"
  });

  if (result.error) {
    console.error("Auth failed:", result.error);
  } else {
    console.log("Auth successful:", result.user);
  }
}
```

### Test API Call
```typescript
import { fetchChitGroups } from "@/utils/supabase";

async function testAPI(token) {
  const { data, error } = await fetchChitGroups(token);
  
  if (error) {
    console.error("API failed:", error);
  } else {
    console.log("API successful:", data);
  }
}
```

### Check in Browser Console
```javascript
// After login
const user = JSON.parse(localStorage.getItem("chitfund_user"));
const token = localStorage.getItem("chitfund_token");
console.log("User:", user);
console.log("Token:", token);
```

---

## 🐛 Troubleshooting

### Missing Environment Variables
**Error**: `Missing Supabase environment variables`
**Solution**: 
- Check `.env.local` file exists
- Verify `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` are set
- Restart dev server

### 401 Unauthorized
**Error**: `Unauthorized - Session expired`
**Solution**:
- Token expired → Call `refreshToken()`
- User logged out → Redirect to login
- Invalid token → Clear localStorage, logout

### 404 API Endpoint Not Found
**Error**: `404 Not Found`
**Solution**:
- Check Supabase function exists and is deployed
- Verify function name is correct
- Check function is public or authenticated

### CORS Errors
**Error**: `CORS policy: No 'Access-Control-Allow-Origin' header`
**Solution**:
- Update Supabase CORS settings
- Add your domain to allowed origins
- Use correct API endpoint format

---

## 📚 Useful Resources

- [Supabase Docs](https://supabase.com/docs)
- [Auth Documentation](https://supabase.com/docs/guides/auth)
- [Database Documentation](https://supabase.com/docs/guides/database)
- [Functions Documentation](https://supabase.com/docs/guides/functions)
- [Row Level Security](https://supabase.com/docs/guides/auth/row-level-security)

---

## ✅ Checklist

- [x] Environment variables configured
- [x] Supabase client initialized
- [x] Authentication functions ready
- [x] API functions ready
- [ ] Database tables created
- [ ] Supabase functions deployed
- [ ] Authentication providers enabled
- [ ] Row Level Security policies set up
- [ ] Real-time subscriptions configured (optional)
- [ ] Testing completed

---

**You're all set! Start building your Chit Fund App with Supabase backend integration.** 🚀
