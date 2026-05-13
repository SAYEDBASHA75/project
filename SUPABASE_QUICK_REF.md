# Supabase Functions - Quick Reference

## ⚡ Quick Copy-Paste Imports

```typescript
// All authentication functions
import {
  signUpWithEmail,
  signInWithEmail,
  signInWithPhone,
  verifyOTP,
  signOut,
  getCurrentSession,
  refreshToken,
  resetPassword,
  updatePassword,
  getUserProfile,
  updateUserProfile,
} from "@/utils/supabase";

// All API functions
import {
  fetchChitGroups,
  fetchChitGroupDetails,
  createChitGroup,
  updateChitGroup,
  deleteChitGroup,
  joinChitGroup,
  leaveChitGroup,
  getGroupMembers,
  addGroupMember,
  processPayment,
  getPaymentHistory,
  getUserPaymentHistory,
  placeBid,
  getBidHistory,
  submitKYC,
  getKYCStatus,
  getDashboardStats,
  getNotifications,
  markNotificationAsRead,
} from "@/utils/supabase";

// Or import everything
import * as supabase from "@/utils/supabase";
```

---

## 🔐 Authentication Functions

### Sign Up
```typescript
const { user, session, error } = await signUpWithEmail({
  email: "user@example.com",
  password: "password123",
  name: "User Name",
  phone: "+919876543210",
  role: "member"
});
```

### Sign In with Email
```typescript
const { user, session, error } = await signInWithEmail({
  email: "user@example.com",
  password: "password123",
  role: "member"
});

// Store token
if (session?.access_token) {
  localStorage.setItem("chitfund_token", session.access_token);
}
```

### Sign In with Phone
```typescript
// Step 1: Request OTP
const { user, error } = await signInWithPhone("+919876543210", "member");

// Step 2: Verify OTP (after user receives code)
const { user: verifiedUser, session, error } = await verifyOTP(
  "+919876543210",
  "123456" // OTP code
);
```

### Sign Out
```typescript
const { error } = await signOut();
// Automatically clears localStorage
```

### Get Current Session
```typescript
const session = await getCurrentSession();
const token = session?.access_token;
const user = session?.user;
```

### Refresh Token
```typescript
const newSession = await refreshToken(oldRefreshToken);
if (newSession?.access_token) {
  localStorage.setItem("chitfund_token", newSession.access_token);
}
```

### Reset Password
```typescript
const { error } = await resetPassword("user@example.com");
// User receives email with reset link
```

### Update Password
```typescript
const { error } = await updatePassword("newPassword123");
```

### Get User Profile
```typescript
const profile = await getUserProfile(userId);
console.log(profile.name, profile.email);
```

### Update User Profile
```typescript
const { error } = await updateUserProfile(userId, {
  name: "New Name",
  upi_id: "user@upi",
  phone: "+919876543210"
});
```

---

## 💰 Chit Group Functions

### Fetch All Groups
```typescript
const token = localStorage.getItem("chitfund_token");
const { data: groups, error } = await fetchChitGroups(token);

// data = [ChitGroup, ChitGroup, ...]
groups?.forEach(group => {
  console.log(group.name, group.status);
});
```

### Fetch Single Group
```typescript
const { data: group, error } = await fetchChitGroupDetails(groupId, token);
console.log(group.name, group.totalMembers);
```

### Create Group
```typescript
const { data: newGroup, error } = await createChitGroup({
  name: "Office Chit",
  totalAmount: 100000,
  monthlyContribution: 10000,
  duration: 10,
  organizerName: "John Doe",
  organizerUpiId: "john@upi"
}, token);
```

### Update Group
```typescript
const { data: updated, error } = await updateChitGroup(
  groupId,
  {
    name: "Updated Name",
    status: "active"
  },
  token
);
```

### Delete Group
```typescript
const { data, error } = await deleteChitGroup(groupId, token);
```

### Join Group
```typescript
const { data, error } = await joinChitGroup(groupId, userId, token);
```

### Leave Group
```typescript
const { data, error } = await leaveChitGroup(groupId, userId, token);
```

---

## 👥 Member Functions

### Get Group Members
```typescript
const { data: members, error } = await getGroupMembers(groupId, token);

members?.forEach(member => {
  console.log(member.name, member.upi_id);
});
```

### Add Member
```typescript
const { data, error } = await addGroupMember(
  groupId,
  {
    name: "New Member",
    email: "member@example.com",
    phone: "+919876543210",
    upiId: "member@upi"
  },
  token
);
```

---

## 💳 Payment Functions

### Process Payment
```typescript
const { data, error } = await processPayment(
  groupId,
  {
    memberId: userId,
    memberName: "User Name",
    amount: 10000,
    month: 1,
    upiId: "user@upi",
    paymentMethod: "upi",
    transactionId: "TXN123456"
  },
  token
);
```

### Get Payment History (Group)
```typescript
const { data: payments, error } = await getPaymentHistory(groupId, token);

payments?.forEach(payment => {
  console.log(`₹${payment.amount} on ${payment.created_at}`);
});
```

### Get User Payment History
```typescript
const { data: userPayments, error } = await getUserPaymentHistory(userId, token);
```

---

## 🏆 Bidding Functions

### Place Bid
```typescript
const { data, error } = await placeBid(
  groupId,
  8000,    // bid amount
  userId,
  token
);
```

### Get Bid History
```typescript
const { data: bids, error } = await getBidHistory(groupId, token);

bids?.forEach(bid => {
  console.log(`Bid: ₹${bid.bidAmount}`);
});
```

---

## ✅ KYC Verification

### Submit KYC
```typescript
const { data, error } = await submitKYC(
  userId,
  {
    aadharNumber: "123456789012",
    panNumber: "ABCDE1234F",
    bankAccountNumber: "1234567890123456",
    ifscCode: "IFSC0001234"
  },
  token
);
```

### Get KYC Status
```typescript
const { data: kycStatus, error } = await getKYCStatus(userId, token);

console.log(kycStatus.status); // pending, approved, rejected
```

---

## 📊 Dashboard & Notifications

### Get Dashboard Stats
```typescript
const { data: stats, error } = await getDashboardStats(userId, token);

console.log({
  activeGroups: stats.activeGroups,
  totalInvested: stats.totalInvested,
  totalMembers: stats.totalMembers
});
```

### Get Notifications
```typescript
const { data: notifications, error } = await getNotifications(userId, token);

notifications?.forEach(notif => {
  console.log(notif.message);
});
```

### Mark Notification as Read
```typescript
const { data, error } = await markNotificationAsRead(notificationId, token);
```

---

## 🔧 Error Handling Pattern

### Standard Pattern
```typescript
const handleAction = async () => {
  try {
    const token = localStorage.getItem("chitfund_token");
    
    const { data, error } = await fetchChitGroups(token);
    
    if (error) {
      console.error("Failed:", error);
      // Show error toast
      return;
    }
    
    // Use data
    console.log("Success:", data);
  } catch (err) {
    console.error("Exception:", err);
  }
};
```

### With Loading State
```typescript
const [loading, setLoading] = useState(false);
const [error, setError] = useState<string | null>(null);

const handleAction = async () => {
  setLoading(true);
  setError(null);
  
  try {
    const token = localStorage.getItem("chitfund_token");
    const { data, error: apiError } = await fetchChitGroups(token);
    
    if (apiError) {
      setError(apiError);
      return;
    }
    
    // Use data
  } catch (err: any) {
    setError(err.message);
  } finally {
    setLoading(false);
  }
};
```

---

## 📋 Complete Example: Login & Fetch Groups

```typescript
import React, { useState } from "react";
import { 
  signInWithEmail, 
  fetchChitGroups 
} from "@/utils/supabase";

export function Example() {
  const [groups, setGroups] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleLogin = async () => {
    setLoading(true);
    setError(null);

    // Sign in
    const loginResult = await signInWithEmail({
      email: "user@example.com",
      password: "password123",
      role: "member"
    });

    if (loginResult.error) {
      setError(loginResult.error);
      setLoading(false);
      return;
    }

    const token = loginResult.session?.access_token;
    if (!token) {
      setError("No access token received");
      setLoading(false);
      return;
    }

    // Fetch groups
    const groupsResult = await fetchChitGroups(token);

    if (groupsResult.error) {
      setError(groupsResult.error);
    } else {
      setGroups(groupsResult.data || []);
    }

    setLoading(false);
  };

  if (error) return <div className="text-red-500">{error}</div>;
  if (loading) return <div>Loading...</div>;

  return (
    <div>
      <button onClick={handleLogin}>Login</button>
      <ul>
        {groups.map(group => (
          <li key={group.id}>{group.name}</li>
        ))}
      </ul>
    </div>
  );
}
```

---

## 🚀 Pro Tips

### 1. Store Token After Login
```typescript
const { session } = await signInWithEmail({...});
if (session?.access_token) {
  localStorage.setItem("chitfund_token", session.access_token);
}
```

### 2. Always Check Error
```typescript
const { data, error } = await someFunction(token);
if (error) {
  // Handle error
}
```

### 3. Use Custom Hook for Auth
```typescript
function useAuth() {
  const [user, setUser] = useState(null);
  
  useEffect(() => {
    const storedUser = localStorage.getItem("chitfund_user");
    if (storedUser) {
      setUser(JSON.parse(storedUser));
    }
  }, []);
  
  return user;
}
```

### 4. Create API Helper Hook
```typescript
function useFetchGroups(token: string) {
  const [groups, setGroups] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchChitGroups(token).then(result => {
      if (result.error) setError(result.error);
      else setGroups(result.data || []);
      setLoading(false);
    });
  }, [token]);

  return { groups, loading, error };
}
```

---

## ✅ Checklist Before Deploying

- [ ] All env variables set in `.env.local`
- [ ] Authentication tested (sign up, sign in)
- [ ] Fetch groups works
- [ ] Create group works
- [ ] Payment processing works
- [ ] Error handling implemented
- [ ] Token refresh working
- [ ] Logout clears localStorage
- [ ] Mobile responsive
- [ ] All edge cases handled

---

**Ready to build? Start with authentication, then move to group management!** 💪
