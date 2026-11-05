# 💰 LifeLedger – Personal Finance Management Platform

**Track your money. Manage your goals. Build a better financial future.**

LifeLedger is a smart personal finance management application to track expenses, manage transactions, monitor income, and manage digital wallets. It combines a **Flutter** app with a **Django REST Framework** backend and a **PostgreSQL (Supabase)** database.

🌐 **Live Demo:** [lifeledger-29015.web.app](https://lifeledger-29015.web.app/)

> This repository (`Lifeledger_app`) contains the app, the backend, and a full automated testing suite.

---

## ✨ Features

### 💳 Financial Management
- Expense and income tracking
- Transaction management
- Digital wallet management
- Budget planning and monitoring
- Financial goals and net worth tracking

### 📊 Analytics and Insights
- Financial analytics, reports and summaries
- Financial predictions
- AI-assisted financial guidance

### 🧭 Financial Planning
- Debt payoff planning
- Wealth simulation
- Tax-saving insights
- Financial habit tracking

### ✅ Productivity
- Task management
- Habit and mood tracking
- Achievements and streaks
- LifeScore

---

## 🛠️ Tech Stack

| Layer            | Technology                                |
|------------------|-------------------------------------------|
| Frontend         | Flutter, Dart                             |
| Backend          | Python, Django, Django REST Framework     |
| Database         | PostgreSQL (Supabase)                     |
| Authentication   | Firebase                                  |
| Hosting          | Render (backend), Firebase Hosting (web)  |
| Monitoring       | UptimeRobot                               |
| CI/CD            | GitHub Actions                            |
| Testing          | Selenium, Appium, API, Load, Validation   |

---

## 🏗️ Architecture

```
        Flutter App (Mobile / Web)
                   │
               REST APIs
                   │
     Django + Django REST Framework
                   │
          PostgreSQL (Supabase)
```

The Flutter app talks to the Django backend over REST APIs. The backend handles business logic, validation and database operations.

---

## 📂 Repository Structure

```
Lifeledger_app/
├── lifeledger_app/          # Flutter application
├── lifeledger_backend/      # Django REST backend
├── api-tests/               # API test suite
├── selenium-tests/          # Web UI automation tests
├── appium-tests/            # Mobile app automation tests
├── load-tests/              # Performance / load tests
├── validation-tests/        # Input and data validation tests
├── deployment-tests/        # Post-deployment checks
├── shared-utils/            # Shared helpers for the test suites
├── master-reporter/         # Combines results from all test suites
├── master-test-results/     # Generated test reports
├── .github/workflows/       # GitHub Actions CI pipelines
├── package.json             # Node dependencies for tooling
├── vercel.json              # Vercel configuration
└── vercel-build.sh          # Build script
```

> The backend folder may be a Git submodule, so clone with `--recurse-submodules`.

---

## ⚙️ Getting Started

### Prerequisites
- Flutter SDK and Dart SDK
- Python 3
- Node.js
- Git
- PostgreSQL (or a Supabase project)
- Android Studio or VS Code

### 1. Clone the repository

```bash
git clone --recurse-submodules https://github.com/parthasarathit5/Lifeledger_app.git
cd Lifeledger_app
```

If you already cloned without submodules:

```bash
git submodule update --init --recursive
```

### 2. Run the Flutter app

```bash
cd lifeledger_app
flutter pub get
flutter run
```

### 3. Run the Django backend

```bash
cd lifeledger_backend
python -m venv venv

# Windows
venv\Scripts\activate
# macOS / Linux
source venv/bin/activate

pip install -r requirements.txt
```

Create a `.env` file with your own values:

```env
SECRET_KEY=your-django-secret-key
DEBUG=True
DATABASE_URL=your-supabase-postgres-url
```

Then run:

```bash
python manage.py migrate
python manage.py runserver
```

---

## 🧪 Testing

This repository includes automated tests across multiple layers:

| Test Type    | Folder              | Purpose                                  |
|--------------|---------------------|------------------------------------------|
| API          | `api-tests/`        | Verify backend endpoints and responses   |
| Web UI       | `selenium-tests/`   | Browser-based user workflow tests        |
| Mobile       | `appium-tests/`     | Mobile app automation                    |
| Load         | `load-tests/`       | Performance under traffic                |
| Validation   | `validation-tests/` | Input and data validation                |
| Deployment   | `deployment-tests/` | Post-deployment health checks            |

Results from all suites are collected by `master-reporter/` and saved in `master-test-results/`. The suites also run automatically through GitHub Actions (see `.github/workflows/`).

---

## 🔐 Security

- Keep secrets in environment variables.
- Never commit passwords, API keys, database credentials, or Firebase private keys.
- Backend-side input validation and secure API authentication.

---

## 🔮 Future Enhancements

- Advanced AI-powered financial recommendations
- Improved forecasting and data visualization
- Additional security mechanisms
- Expanded automated test coverage

---

## 👨‍💻 Developer

**Partha Sarathi Talapala**
B.Tech – Computer Science and Engineering, Saveetha School of Engineering
GitHub: [@parthasarathit5](https://github.com/parthasarathit5)


