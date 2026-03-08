# Expense Tracker - Software Engineering Intern Technical Assessment

A clean, modern mobile expense tracker built with **React Native (Expo)** and **Supabase**. This application allows users to securely manage their finances, track expenses across different categories, and view their spending habits in a native mobile environment.

## 🚀 Features

-   **User Authentication**: Secure sign-up and login powered by Supabase Auth with session persistence.
-   **Dashboard Overview**: Real-time summary of total spending (LKR) and quick access to recent transactions.
-   **Expense Tracking**: Add detailed expenses including amount, description, and intuitive category selection.
-   **Expense History**: View a chronological list of all expenses with detailed category filtering.
-   **Cross-Platform**: Designed for iOS and Android, fully functional on Web for easy assessment.
-   **Security**: Implemented **Row Level Security (RLS)** in PostgreSQL to ensure users can only access their own data.

## 🛠️ Tech Stack

-   **Frontend**: React Native + Expo (SDK 55)
-   **Navigation**: Expo Router (File-based routing)
-   **Backend**: Supabase (Auth & PostgreSQL)
-   **Icons**: Lucide React Native
-   **State Management**: Context API (Auth Provider)
-   **Styling**: React Native StyleSheet (Optimized for performance)

## 📦 Installation & Setup

### 1. Prerequisites
-   Node.js (v18 or higher)
-   npm or yarn
-   Expo Go app on your mobile device (for real device testing)

### 2. Clone and Install
```bash
git clone <repository-url>
cd "Expense Tracker 1"
npm install
```

### 3. Database Setup (Supabase)
1.  Create a new project on [Supabase](https://supabase.com).
2.  Go to the **SQL Editor** in your Supabase dashboard.
3.  Copy the content of the `supabase_setup.sql` file from this project and run it. This will create the `categories` and `expenses` tables and set up the necessary security policies.

### 4. Environment Variables
Create a `.env` file in the root directory:
```env
EXPO_PUBLIC_SUPABASE_URL=your_project_url
EXPO_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
```

### 5. Running the App
```bash
# Start the Expo development server
npx expo start

# Run specifically for web
npx expo start --web
```

## 🎥 Walkthrough
- [Screen Recording 1](https://drive.google.com/file/d/17FSTSfNWiQ4kcRhdCxNx6woY9p4aDUwH/view?usp=sharing)
- [Screen Recording 2](https://drive.google.com/file/d/1tMd3AFY4vuEpoZP0t04as8NlivN5xqt7/view?usp=drive_link)

## 📂 Project Structure
-   `app/`: Main application routes (Auth, Tabs, Modals).
-   `context/`: Authentication logic and session handling.
-   `lib/`: Supabase client configuration with SSR-safe storage.
-   `supabase_setup.sql`: Database schema and RLS policies.

---
*Developed for Agro Ventures Digital (Pvt) Ltd - Technical Assessment*
