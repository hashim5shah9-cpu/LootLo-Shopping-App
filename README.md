# LootLo - Modern E-Commerce App

A modern Flutter e-commerce application with features like deals, vouchers, rewards, and complete order management.

## Tech Stack

- Flutter 3.x
- Provider for state management
- GoRouter for navigation
- Hive for local storage
- Dio for networking

## Running Locally

```powershell
$env:Path = "D:\flutter\flutter setup\flutter setup\bin;" + $env:Path
Set-Location "D:\ModernCommerce"
flutter pub get
flutter run -d chrome
```

## Building for Web

```powershell
flutter build web --release
```

The built files will be in `build/web/`.

## Deploying to Vercel

### Option 1: Deploy via Vercel CLI

1. Install Vercel CLI:
```powershell
npm i -g vercel
```

2. Login to Vercel:
```powershell
vercel login
```

3. Deploy:
```powershell
vercel
```

### Option 2: Deploy via GitHub + Vercel Dashboard

1. Initialize git and push to GitHub:
```powershell
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/hashim5shah9-cpu/lootlo.git
git push -u origin main
```

2. Go to [vercel.com/new](https://vercel.com/new)
3. Import your GitHub repository `lootlo`
4. Vercel will auto-detect the `vercel.json` configuration
5. Click **Deploy**

### Option 3: Deploy build folder directly

1. Build the web app:
```powershell
flutter build web --release
```

2. Drag and drop the `build/web` folder to [vercel.com/new](https://vercel.com/new)

## Project Structure

```
lib/
  app/                    # App configuration and routing
  core/                   # Core utilities, theme, database, widgets
  data/mock/              # Mock data
  features/
    auth/                 # Authentication
    cart/                 # Shopping cart
    catalog/              # Product catalog
    checkout/             # Checkout and orders
    home/                 # Home screen, deals, banners
    info/                 # About, contact, legal pages
    profile/              # User profile
    rewards/              # Daily coin rewards
    splash/               # Splash screen
    vouchers/             # Voucher/coupon system
    wishlist/             # Wishlist
  shell/                  # Main shell layout
```

## Features

- Product catalog with search and filters
- Shopping cart and wishlist
- Voucher/coupon system
- Daily coin collection rewards
- Deals and discounts (active + past)
- Complete order management
- Multiple payment methods
- Address management
- Dark mode support
- Responsive design (mobile, tablet, desktop)

## Environment

- Flutter SDK: ^3.11.0
- Dart SDK: ^3.11.0
