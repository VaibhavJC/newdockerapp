# BNSF Quote Automation System — POC

A complete frontend-only Proof-of-Concept web application for quote automation, built with React, TypeScript, and Tailwind CSS.

## Features

### Core Features
- **Authentication**: Simulated BNSF Active Directory login with mock AD adapter
- **Dashboard**: KPI cards and charts (Quotes by Lane, Quarterly Trend, Status Distribution, Value Distribution)
- **Quote Management**: Create, edit, submit, and track quotes through their lifecycle
- **Admin Review**: Approve or reject submitted quotes
- **Proposal Generation**: Generate branded proposals with versioning
- **PDF Export**: Export proposals as PDF documents
- **Version Comparison**: Compare different proposal versions with diff highlighting
- **Boilerplate Management**: CRUD operations for assumptions and terms

### Admin Features
- **User Management**: Full CRUD operations for users with role assignment
- **Role Management**: Create, edit, and manage roles with assignment tracking
- **Audit Logs**: Complete immutable audit trail with filtering and search
- **Role-Based Access Control**: Enforced at route and component levels
- **AD Integration**: Mock Active Directory adapter with clear hooks for real AD integration
- **Settings Module** (Feature-Flagged): Connectors Manager and Data Mapping Console
  - Manage data connectors (Snowflake, Salesforce, Workfront, CSV, SFTP)
  - Map source data to canonical schema
  - View sync jobs and mapping history
  - Control feature flags for gradual rollout

### Security & Compliance
- **Immutable Audit Logs**: All create/edit/activate/deactivate operations are logged
- **Role-Based Enforcement**: Admin menu and routes are protected, not just hidden
- **Delete Guards**: Prevents deletion of roles assigned to users
- **Accessibility**: Focus states, ARIA labels, and keyboard navigation support

## Tech Stack

- **React 18** with TypeScript (strict mode)
- **Vite** for bundling and dev server
- **Tailwind CSS** for styling with custom BNSF brand colors
- **Chart.js** for data visualization
- **html2pdf.js** for client-side PDF generation
- **jsdiff** for version comparison
- **Jest** for unit testing
- **Playwright** for E2E testing
- **React Router** for navigation

## Getting Started

### Prerequisites

- Node.js 18+ and npm

### Installation

1. Clone or extract the project
2. Install dependencies:

```bash
npm install
```

### Development

Start the development server:

```bash
npm run dev
```

The app will be available at `http://localhost:5173`

### Build

Build for production:

```bash
npm run build
```

The built files will be in the `dist` directory.

### Preview Production Build

Preview the production build locally:

```bash
npm run preview
```

## Running Tests

### Unit Tests

Run unit tests with Jest:

```bash
npm run test
```

Run in watch mode:

```bash
npm run test:watch
```

### E2E Tests

Run Playwright E2E tests:

```bash
npm run e2e
```

Run with UI:

```bash
npm run e2e:ui
```

## Mock Data & Reset

All data is stored in browser `localStorage` under the key `bnsf_data`. The app includes realistic mock data:

- **5 Customers**: Walmart, Amazon, Target, FedEx, Home Depot
- **6 Opportunities**: Various shipping lanes
- **10 Boilerplates**: Assumptions and terms templates
- **28 Sample Quotes**: Across all statuses (Draft, Submitted, Approved, Proposal Generated, Proposal Sent, Rejected)
- **Multiple Users**: Demo users with different roles
- **Default Roles**: Admin, Creator, Viewer roles with permissions

### Data Versioning

The app uses a data versioning system. When the mock data structure changes, the app automatically clears old data and loads fresh mock data. The current version is stored in `localStorage` under `bnsf_data_version`.

### Resetting Data

To reset to initial mock data:

1. Open browser DevTools (F12)
2. Go to Application/Storage tab
3. Clear `localStorage` for the site
4. Refresh the page

Or programmatically in the browser console:

```javascript
localStorage.removeItem('bnsf_data')
location.reload()
```

## Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── KPI.tsx
│   ├── Layout.tsx
│   ├── MonthlyTrendChart.tsx
│   ├── ProposalPreview.tsx
│   ├── QuoteEditor.tsx
│   ├── QuoteTable.tsx
│   ├── QuoteViewModal.tsx
│   ├── QuotesByLaneChart.tsx
│   ├── SideNav.tsx
│   ├── Topbar.tsx
│   ├── VersionCompare.tsx
│   └── settings/       # Settings module components
│       ├── ConnectorsTab.tsx
│       ├── DataMappingTab.tsx
│       ├── HistoryTab.tsx
│       └── FeatureFlagsTab.tsx
├── pages/              # Page components
│   ├── Admin.tsx
│   ├── Dashboard.tsx
│   ├── Login.tsx
│   ├── Quotes.tsx
│   └── Settings.tsx     # Settings module (Connectors & Data Mapping)
├── services/           # Business logic services
│   ├── adAdapter.ts    # Active Directory adapter (mock with real AD hooks)
│   ├── audit.ts        # Audit logging
│   ├── featureFlags.ts # Feature flag management
│   ├── idGen.ts        # ID generation
│   ├── mockData.ts     # Initial mock data
│   ├── permissions.ts  # Role-based access control
│   ├── settingsApi.ts  # Settings module API (mock, replace with real API)
│   └── storage.ts      # localStorage management
├── styles/             # Global styles
│   └── global.css
├── tests/              # Unit tests
│   ├── idGen.test.ts
│   ├── quoteCalculations.test.ts
│   ├── setup.ts
│   └── storage.test.ts
└── types/              # TypeScript type definitions
    └── index.ts
```

## Brand Colors

The app uses the following BNSF brand colors (defined in `tailwind.config.js`):

- **Primary Teal**: `#0e9aa7` (primary-500)
- **Primary Teal Dark**: `#0997a5` (primary-600)
- **Dark Green**: `#0b6b63`
- **Accent Green**: `#7dbb6b`
- **Footer Navy**: `#0b3650`
- **Muted**: `#6b6f76`

## Fonts

- **Headings**: Montserrat (600, 700)
- **Body**: Inter (400, 500, 600)

Fonts are loaded from Google Fonts in `index.html`.

## Demo Scripts

See `demo-script.md` for detailed 2-minute and 10-minute demo flows.

## Key Workflows

### Quote Lifecycle

1. **Create** → Quote status: `Draft`
2. **Submit for Review** → Status: `Submitted`
3. **Admin Approve** → Status: `Approved`
4. **Generate Proposal** → Status: `Proposal Generated`
5. **Send Proposal** → Status: `Proposal Sent`
6. **Award** (manual) → Status: `Awarded`

### Proposal Versioning

- Each proposal generation creates a new version
- Last 20 versions are kept per quote
- Version comparison shows additions (green) and removals (red)

### Audit Logging

All important actions are logged immutably:
- **User Operations**: Create, Update, Activate, Deactivate
- **Quote Operations**: Create, Update, Submit, Approve, Reject, Delete
- **Proposal Operations**: Generate, Send
- **Role Operations**: Create, Update, Delete
- **System Operations**: Status changes, role assignments

Audit logs are visible in the Admin → Audit Logs tab with filtering by entity type, action, and search functionality.

### Active Directory Integration

The app includes a mock AD adapter (`src/services/adAdapter.ts`) that simulates:
- User authentication
- Group membership lookup
- User provisioning
- User synchronization

**To integrate with real AD:**
1. Set `AD_CONFIG.enabled = true` in `adAdapter.ts`
2. Replace mock functions with real LDAP/AD API calls
3. Configure environment variables: `AD_SERVER`, `AD_BASE_DN`, `AD_USERNAME`, `AD_PASSWORD`
4. Implement the TODO sections in each function

### Role-Based Access Control

The app enforces permissions at multiple levels:
- **Route Protection**: Admin routes require admin role
- **Component Protection**: Admin menu only visible to admins
- **Action Protection**: Buttons/actions hidden based on permissions
- **Backend Validation**: All operations check permissions before execution

**Roles:**
- **Admin**: Full access to all features
- **Creator**: Can create and edit quotes, generate proposals
- **Viewer**: Read-only access

## Default User

- **Name**: John Smith
- **Email**: john.smith@bnsf.com
- **Role**: Admin (can be toggled in Admin → Role Management)

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)

## License

This is a Proof-of-Concept application for demonstration purposes.

## Settings Module

The Settings module provides connector management and data mapping capabilities. It is feature-flagged and only accessible to Admin users.

### Features

- **Connectors Manager**: Create and manage data connectors (Snowflake, Salesforce, Workfront, CSV, SFTP)
- **Data Mapping Console**: Map source data fields to canonical schema
- **History**: View sync jobs and mapping run history
- **Feature Flags**: Control module visibility and canonical feed enablement

### Enabling Settings Module

1. Navigate to Admin → Settings (if visible) or directly to `/settings`
2. Go to Feature Flags tab
3. Toggle "Settings Module" to ON
4. Refresh the page

See `SETTINGS_MODULE_README.md` for detailed documentation on:
- Adding new connector adapters
- API endpoints (backend implementation)
- Database schema
- Testing guidelines
- Rollout plan

## Notes

- All data persists in `localStorage` (survives page refresh)
- No external API calls (fully frontend-only)
- PDF export uses client-side generation (html2pdf.js)
- Email sending is simulated (no actual SMTP)
- Settings module is feature-flagged OFF by default (enable in Feature Flags tab)