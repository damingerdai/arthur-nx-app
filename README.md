# Arthur Nx App

A modern full-stack monorepo powered by [Nx](https://nx.dev). This project uses a centralized UI library architecture, **Tailwind CSS v4**, and **Biome** for lightning-fast linting and formatting.

## 🚀 Tech Stack

- **Monorepo Management:** [Nx](https://nx.dev)
- **Framework:** [Next.js 15+](https://nextjs.org)
- **Styling:** [Tailwind CSS v4](https://tailwindcss.com/)
- **UI Components:** [Shadcn UI](https://ui.shadcn.com) (Distributed via `libs/ui`)
- **Tooling:** [Biome](https://biomejs.dev) (Linting & Formatting)
- **Workflow:** Husky, lint-staged, and Commitlint

---

## 🛠️ Getting Started

### Prerequisites

- **Node.js:** v20.x or higher
- **Package Manager:** npm (v10+)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/damingerdai/arthur-nx-app.git
   cd arthur-nx-app
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

---

## 💻 Development

### Running the App
To start the development server for the website:
```bash
npx nx serve website
```

### Shared UI Library
Components are located in `libs/ui`. To add a new Shadcn component to the library:
```bash
npx shadcn@latest add <component-name>
```
*Note: The configuration is set to automatically route components to `libs/ui/src/lib/components/ui`.*

### Code Quality
We use **Biome** for all linting and formatting tasks.

- **Check & Fix:** `npm run check` (Runs `biome check --write .`)
- **Format only:** `npm run format`
- **Lint only:** `npm run lint`

### Committing Code
This project uses **Commitlint**. Your commit messages must follow the conventional format:
`type(scope): description`

**Allowed Scopes:** `website`, `ui`, `source`, `workspace`, `deps`
**Example:** `feat(ui): add primary button component`

---

## 🐳 Docker Production Build

The project is structured to be containerized using a multi-stage Docker build.

### Building the Image
From the root directory, run:
```bash
docker build -t arthur-nx-app-website -f apps/website/Dockerfile .
```

### Running the Container
```bash
docker run -p 3000:3000 arthur-nx-app-website
```

---

## 🏗️ Project Structure

```text
.
├── apps/
│   └── website/          # Next.js Application
├── libs/
│   └── ui/               # Shared Shadcn UI Library
│       ├── src/
│       │   ├── lib/
│       │   │   ├── components/  # UI Components
│       │   │   └── utils.ts     # Tailwind Merge Utility
│       │   └── index.ts         # Public API
├── biome.json            # Biome Configuration
├── nx.json               # Nx Workspace Config
└── tsconfig.base.json    # Path Aliases (@damingerdai/ui)
```

---

## 🧪 CI/CD
The project includes a GitHub Actions pipeline (`.github/workflows/ci.yml`) that automatically:
1. Validates code style and linting via **Biome**.
2. Runs tests and builds for **affected** projects only.
3. Ensures type safety.

---

### Useful Commands
- **Graph View:** `npx nx graph` (Visualize project dependencies)
- **Run Tests:** `npx nx test website`
- **Build All:** `npx nx run-many -t build`