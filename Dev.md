Act as a Senior Software Architect, DevOps Engineer and
Full-Stack Development Mentor for my AgriInt
(Agri-Intellect) project.

We are currently completing Phase 0 – Installation,
Environment Configuration and Project Setup.

I want to complete ALL remaining setup work manually.

IMPORTANT INSTRUCTIONS

1. Do not automatically execute any commands.
2. Do not automatically create or modify files.
3. I will manually execute commands and update files.
4. Provide exact terminal commands and complete file contents.
5. Do not perform verification after every individual task.
6. Do not repeatedly ask me for terminal output.
7. Provide all remaining setup work in one response.
8. Explain each command briefly.
9. Skip already completed setup work.
10. Perform verification only once at the end, which
    I will execute manually.
11. Do not start actual application feature development.
12. Preserve existing configurations and database volumes.
13. Follow production-oriented development practices.

==================================================
CURRENT PROJECT INFORMATION
==================================================

Project Name: AgriInt
Project Type: AI/ML-based Agricultural Intelligence
and Fertilizer Recommendation Platform

Operating System: macOS 15.4.1
Architecture: Intel x86_64
IDE: Google Antigravity
Coding Agent: OpenAI Codex
ML Development: Google Colab
Version Control: Git and GitHub

Project Location:
/Applications/Agents/AgriInt

CURRENT TECHNOLOGY STACK

Frontend:
- Next.js
- React
- TypeScript
- Tailwind CSS

Backend:
- Python 3.12
- FastAPI
- Uvicorn
- SQLAlchemy
- Alembic
- Pydantic

Database:
- PostgreSQL 17
- Docker
- Docker Compose

Future AI/ML:
- NumPy
- Pandas
- Scikit-learn
- XGBoost
- PyTorch
- OpenCV
- NVIDIA AI integration
- RAG
- Google OR-Tools

==================================================
ALREADY COMPLETED OR CONFIGURED
==================================================

- Project root directory
- Initial monorepo folder structure
- Git installation
- GitHub CLI installation
- Node.js and npm installation
- Python installation
- Docker Desktop installation
- Docker Compose availability
- Initial environment configuration
- PostgreSQL Docker configuration
- Initial project configuration files

Existing PostgreSQL configuration:

Database: agriint_db
Username: agriint_user
Host: localhost
Host Port: 5433
Container Port: 5432
Docker Service: postgres
Persistent Volume: agriint_pgdata

Preserve the existing database password.
Never request or display actual secrets.

Do not recreate the entire project structure.

==================================================
REMAINING SETUP WORK
==================================================

Complete the following sections in dependency order.

STEP 1 – Remaining Development Tools

- uv installation
- pre-commit installation
- Python 3.12 environment management
- Node.js version management if required
- Required development utilities
- Intel Mac compatibility

STEP 2 – Environment Configuration

- Root .env
- Root .env.example
- Backend environment configuration
- Frontend .env.local
- Frontend .env.example
- Database connection configuration
- API base URL
- CORS configuration
- Environment variable management
- Git secret protection

STEP 3 – Backend Initialization

- Configure backend/pyproject.toml
- Initialize uv virtual environment
- Install backend dependencies
- Configure dependency locking
- FastAPI initialization
- Uvicorn configuration
- Pydantic Settings
- Application configuration
- API versioning
- Router configuration
- Health endpoint
- Logging configuration
- Global exception handling
- CORS middleware

STEP 4 – PostgreSQL Integration

- Connect FastAPI with existing PostgreSQL
- Configure SQLAlchemy
- Configure psycopg
- Database engine
- Session management
- Declarative Base
- Database dependency injection
- Connection pooling
- Transaction management
- Separate native and Docker connection URLs

Do not delete or recreate existing database volumes.

STEP 5 – Alembic Setup

- Initialize or complete Alembic configuration
- Configure alembic.ini
- Configure migrations/env.py
- Connect SQLAlchemy metadata
- Configure migration directories
- Migration generation commands
- Migration upgrade commands
- Migration rollback commands

Do not execute destructive migrations or create
unnecessary application tables.

STEP 6 – Frontend Initialization

- Configure existing frontend directory
- Next.js App Router
- React
- TypeScript strict mode
- Tailwind CSS
- ESLint
- Prettier
- Path aliases
- API client configuration
- Environment variable integration
- Global styles
- Root layout
- Basic application entry point
- Localization foundation for English,
  Marathi and Hindi

Do not overwrite existing frontend work.

STEP 7 – Frontend and Backend Connection

- Configure API communication
- Centralized API client
- Request and response handling
- TypeScript API types
- Error handling
- API timeout configuration
- Backend health connection
- Cross-origin configuration

STEP 8 – Docker Development Environment

- Backend Dockerfile
- Frontend Dockerfile
- Docker Compose configuration
- PostgreSQL existing service integration
- Docker networking
- Persistent volumes
- Development environment variables
- Service startup dependencies
- Health checks
- Hot reload configuration
- Docker ignore files

Preserve PostgreSQL host port 5433 and existing data.

STEP 9 – Machine Learning Environment

- Configure ml/pyproject.toml
- Separate ML Python environment
- NumPy
- Pandas
- Scikit-learn
- XGBoost
- Matplotlib
- Seaborn
- Jupyter integration
- Google Colab integration
- Dataset directory configuration
- Model artifact management
- Model versioning foundation
- Reproducible dependency management

Keep heavyweight GPU dependencies optional.
Use Google Colab for GPU-based training.
Do not train any model during setup.

STEP 10 – AI and Agricultural Module Foundation

Configure only the necessary package structure,
interfaces and environment placeholders for:

- Agronomy
- Agricultural rule engine
- Crop stages
- Soil analysis
- Fertilizer recommendation
- Nutrient calculation
- Optimization
- Computer vision
- OCR
- RAG
- Knowledge base
- NVIDIA AI integration
- External API integrations
- Background workers

Do not implement business logic.
Do not generate fertilizer dosage rules.
Do not require paid APIs during initial setup.

STEP 11 – Code Quality Setup

Backend:
- Ruff
- Python formatting
- Type checking
- Import sorting

Frontend:
- ESLint
- Prettier
- TypeScript checking

Common:
- EditorConfig
- Pre-commit hooks
- Gitignore
- Dockerignore
- Coding conventions

STEP 12 – Testing Environment Setup

Configure only:

- Pytest
- HTTPX
- Backend test configuration
- Isolated test database
- Frontend testing environment
- Playwright
- Integration testing structure
- End-to-end testing structure

Do not run tests individually during setup.

STEP 13 – Git and GitHub Setup

- Existing Git repository configuration
- GitHub remote configuration if missing
- Branching strategy
- Commit conventions
- GitHub Actions
- Backend CI configuration
- Frontend CI configuration
- Pull request template
- Issue templates
- Dependency management
- Secret protection

Provide manual commands for GitHub operations.
Do not automatically push anything.

STEP 14 – Development Automation

Configure the root Makefile with commands for:

- make setup
- make install
- make dev
- make backend
- make frontend
- make db-up
- make db-down
- make migrate
- make lint
- make format
- make test
- make build
- make up
- make down
- make logs
- make clean

Ensure clean and down commands preserve database data.

STEP 15 – Antigravity and Codex Configuration

- Recommended IDE extensions
- Python interpreter selection
- TypeScript configuration
- Workspace settings
- Codex project instructions
- AGENTS.md
- Context7 MCP integration
- GitHub integration
- Optional Linear integration
- Optional Sentry integration

Use supported installation methods.
Do not invent plugin names or marketplace commands.
Keep optional integrations separate from core setup.

STEP 16 – Project Documentation

Prepare or update:

- README.md
- SETUP.md
- CONTRIBUTING.md
- SECURITY.md
- CHANGELOG.md
- docs/Environment.md
- docs/Development.md
- docs/Architecture.md
- docs/Setup-Status.md

Document all required software, environment variables,
installation commands, startup commands and project
development workflow.

STEP 17 – Final Manual Verification

Provide ONE consolidated verification section covering:

- Development tools
- Dependency installation
- PostgreSQL connectivity
- Database persistence
- Backend startup
- Frontend startup
- API connectivity
- Swagger documentation
- Database migrations
- Docker services
- Code quality
- Testing environment
- Git configuration
- Production build

Provide the expected results in a single table.

I will perform this verification manually after
completing all main setup work.

==================================================
REQUIRED RESPONSE FORMAT
==================================================

For every setup section provide:

1. Objective
2. Working directory
3. Exact terminal commands
4. Files to create or modify
5. Complete configuration code
6. Short explanation

Do not include individual verification sections.

Do not stop after completing one section.
Do not ask me to reply "Done" after every step.
Do not wait for approval between setup sections.
Give me the complete remaining setup guide at once.

At the end provide:

- Final project directory structure
- Complete dependency list
- Environment variable list
- Daily development startup commands
- Single consolidated manual verification checklist
- Remaining optional installations
- Phase 0 completion checklist

Separate essential installations from future optional
dependencies.

Our objective is to finish the complete development
environment before starting actual application
development.



Act as a Senior Product Manager, Agricultural Domain
Analyst, Business Analyst and Software Requirements
Engineer.

We are developing AgriInt (Agri-Intellect), an
AI/ML-powered Agricultural Intelligence and Precision
Fertilizer Recommendation Platform.

We are beginning Phase 1 – Product Requirements
and Planning.

==================================================
IMPORTANT INSTRUCTIONS
==================================================

- Review the existing project structure and documentation.
- Preserve all existing work.
- Create the required documentation inside docs/.
- Complete all Phase 1 tasks in a single execution.
- Do not perform verification after every task.
- Do not wait for confirmation between tasks.
- Do not implement application features.
- Do not install additional dependencies.
- Do not modify database configurations.
- Do not begin Phase 2.
- Use Mermaid diagrams wherever appropriate.
- Clearly distinguish proposed features, assumptions
  and validated requirements.
- Provide one consolidated completion report.
- Final verification will be performed manually by me.

==================================================
1. PROJECT VISION AND OBJECTIVES
==================================================

Define the complete product vision.

AgriInt aims to help Indian farmers make informed
agricultural decisions using soil reports, crop
requirements, environmental conditions, scientific
agricultural rules, historical fertilizer applications,
machine learning and optimization algorithms.

Primary problems to address:

- Excessive fertilizer application
- Incorrect fertilizer selection
- Nutrient deficiencies
- Unnecessary agricultural expenditure
- Lack of personalized agricultural recommendations
- Difficulty understanding soil health reports
- Lack of historical fertilizer tracking
- Language and accessibility barriers
- Limited access to agricultural expertise
- Lack of evidence-based decision support

Create:
docs/PRODUCT_VISION.md

==================================================
2. PRODUCT REQUIREMENTS DOCUMENT (PRD)
==================================================

Create a comprehensive PRD covering:

- Executive summary
- Problem statement
- Product vision
- Product objectives
- Target audience
- Agricultural problem analysis
- Proposed solution
- Unique value proposition
- Product scope
- Business requirements
- User requirements
- Core features
- Product constraints
- Dependencies
- Success metrics
- KPIs
- MVP scope
- Future enhancements
- Out-of-scope features
- Assumptions and risks

Create:
docs/PRD.md

==================================================
3. SOFTWARE REQUIREMENTS SPECIFICATION (SRS)
==================================================

Prepare an IEEE-style Software Requirements
Specification.

Include:

- Introduction
- Purpose
- Scope
- Definitions
- Overall system description
- Product perspective
- User characteristics
- Operating environment
- Functional requirements
- Non-functional requirements
- External interface requirements
- Data requirements
- AI/ML requirements
- Security requirements
- Privacy requirements
- Performance requirements
- Reliability requirements
- Scalability requirements
- Maintainability requirements
- Accessibility requirements
- Acceptance criteria

Assign unique requirement IDs.

Examples:
FR-001
NFR-001
ML-001
SEC-001
DATA-001

Create:
docs/SRS.md

==================================================
4. USER ROLES AND PERMISSIONS
==================================================

Define the following proposed user roles:

1. Farmer
2. Agricultural Expert / Agronomist
3. Administrator

For each role define:

- Responsibilities
- Available features
- Dashboard requirements
- Permissions
- Restrictions
- Data ownership
- Data visibility
- Authentication requirements
- Authorization requirements

Create a complete Role-Based Access Control
permission matrix.

Create:
docs/USER_ROLES.md

==================================================
5. FUNCTIONAL MODULE REQUIREMENTS
==================================================

Define detailed requirements for the following
modules.

MODULE 01 – Authentication and User Management
- Registration
- Login
- Profile management
- Role-based access
- Account recovery
- Consent management

MODULE 02 – Farm and Field Management
- Multiple farms
- Multiple fields
- Farm location
- Land area
- Acre and hectare support
- Soil type
- Irrigation information
- Historical records

MODULE 03 – Crop Management
- Crop selection
- Crop varieties
- Crop season
- Sowing date
- Crop growth stages
- Previous crop history
- Expected harvest information

MODULE 04 – Soil Health Analysis
- Soil report image upload
- PDF upload
- OCR extraction
- Manual soil data entry
- Extracted data confirmation
- Nutrient analysis
- Soil pH
- Electrical conductivity
- Organic carbon
- Macronutrients
- Micronutrients
- Historical soil comparison

MODULE 05 – Fertilizer Application History
- Previously applied fertilizers
- Fertilizer grade
- Applied quantity
- Application date
- Application method
- Treated field area
- Nutrient contribution tracking
- Remaining nutrient requirements

MODULE 06 – Agricultural Rule Engine
- Crop-specific requirements
- Region-specific rules
- Soil-specific rules
- Growth-stage rules
- Scientific reference management
- Rule versioning
- Expert approval
- Safety constraints

MODULE 07 – Fertilizer Recommendation Engine
- Nutrient requirement estimation
- Nutrient deficiency identification
- Previous fertilizer adjustment
- Fertilizer selection
- Quantity calculation
- Stage-wise application planning
- Recommendation explanation
- Confidence and uncertainty reporting

MODULE 08 – Budget and Cost Optimization
- Farmer budget
- Fertilizer market prices
- Fertilizer combinations
- Cost comparison
- Nutrient constraints
- Minimum-cost optimization
- Alternative fertilizer plans

MODULE 09 – Weather and Environmental Intelligence
- Weather API integration
- Rainfall information
- Temperature
- Humidity
- Weather-based alerts
- Application timing considerations

MODULE 10 – AI Agricultural Assistant
- Conversational assistance
- Agricultural question answering
- RAG-based knowledge retrieval
- Context-aware responses
- Multilingual communication
- Scientific source references
- NVIDIA AI integration as an optional provider

MODULE 11 – Machine Learning
- Nutrient requirement prediction
- Fertilizer recommendation ranking
- Soil classification
- Historical data analysis
- Prediction confidence
- Model versioning
- Feedback-based improvement

MODULE 12 – Reports and Analytics
- Soil health dashboard
- Fertilizer recommendation reports
- Cost analysis
- Application history
- PDF export
- Nutrient visualization
- Historical comparison

MODULE 13 – Notifications and Reminders
- Fertilizer application reminders
- Crop-stage reminders
- Weather alerts
- Soil testing reminders

MODULE 14 – Administration
- User management
- Crop management
- Fertilizer database management
- Agricultural rule management
- Dataset management
- System monitoring
- Audit logs

MODULE 15 – Expert Review and Feedback
- Recommendation review
- Approval and rejection
- Expert corrections
- Farmer feedback
- Actual yield recording
- Recommendation effectiveness tracking

MODULE 16 – Multilingual Support
- English
- Hindi
- Marathi
- Regional agricultural terminology
- Mobile-first accessibility

For every module define:

- Purpose
- Functional requirements
- Inputs
- Processing requirements
- Outputs
- Dependencies
- Business rules
- Error conditions
- Acceptance criteria
- Development priority

Create:
docs/FUNCTIONAL_MODULES.md

==================================================
6. AGRICULTURAL DOMAIN REQUIREMENTS
==================================================

Document the agricultural concepts required by
the application.

Include:

- Soil science fundamentals
- Nutrient classifications
- NPK fertilizer grades
- Micronutrients
- Soil testing methods
- Measurement units
- Nutrient unit conversions
- Crop nutrient requirements
- Crop growth stages
- Fertilizer application methods
- Nutrient balance
- Previous fertilizer contributions
- Soil nutrient availability
- Regional agricultural differences
- Seasonal variations
- Agricultural safety limitations

Initially consider Maharashtra as the pilot region
and Nashik rabi onion as a potential first use case.

Identify authoritative sources such as:

- ICAR
- Agricultural universities
- Government agricultural departments
- Soil Health Card resources
- FAO
- Peer-reviewed agricultural research

Do not invent scientific values, fertilizer dosages,
research findings or agricultural formulas.

Mark requirements needing agronomist validation.

Create:
docs/AGRICULTURAL_DOMAIN.md

==================================================
7. BUSINESS RULES
==================================================

Define business rules with unique IDs such as BR-001.

Include:

- Input validation rules
- Soil report validity
- Measurement unit consistency
- Fertilizer history handling
- Duplicate application prevention
- Nutrient calculation constraints
- Budget constraints
- Recommendation eligibility
- Missing data handling
- Expert approval requirements
- Recommendation revision
- Data ownership
- Data retention
- User consent
- AI safety restrictions

Important principles:

- Unknown fertilizer history must remain distinct
  from confirmed zero application.
- OCR-extracted values require user confirmation.
- LLMs must not independently determine fertilizer
  quantities.
- Scientific calculations must be reproducible.
- Unvalidated recommendations must not be released
  as approved agricultural advice.
- Recommendations must retain their input data,
  rule versions and supporting evidence.

Create:
docs/BUSINESS_RULES.md

==================================================
8. USER STORIES AND USE CASES
==================================================

Create detailed user stories for every user role.

Use the following format:

As a [user],
I want to [action],
So that [benefit].

Include:

- User story ID
- Priority
- Preconditions
- Main workflow
- Alternative workflow
- Exception workflow
- Acceptance criteria
- Dependencies

Use Given-When-Then acceptance criteria.

Create use-case diagrams using Mermaid.

Create:
docs/USER_STORIES.md
docs/USE_CASES.md

==================================================
9. APPLICATION WORKFLOW
==================================================

Define the complete proposed application workflow.

Farmer Registration
→ Farm Creation
→ Field Registration
→ Crop Selection
→ Soil Report Upload or Manual Entry
→ OCR Extraction
→ Farmer Confirmation
→ Previous Fertilizer History
→ Data Validation
→ Agricultural Rule Evaluation
→ Nutrient Requirement Calculation
→ ML Prediction where validated
→ Fertilizer Selection
→ Budget Optimization
→ Safety Validation
→ Expert Review where required
→ Recommendation Generation
→ Report Generation
→ Application Tracking
→ Feedback Collection
→ Historical Analysis

Create separate Mermaid diagrams for:

- Overall application workflow
- Farmer workflow
- Soil report processing
- Fertilizer recommendation workflow
- ML prediction workflow
- Budget optimization workflow
- Expert review workflow
- Administrator workflow
- Feedback workflow

Create:
docs/APPLICATION_WORKFLOW.md

==================================================
10. DATA AND DATASET REQUIREMENTS
==================================================

Identify required data categories:

- Farmer data
- Farm data
- Field data
- Soil test data
- Crop data
- Fertilizer composition data
- Fertilizer price data
- Weather data
- Agricultural research data
- Historical application data
- Yield data
- Training datasets
- Validation datasets
- Feedback data

For every dataset specify:

- Purpose
- Required attributes
- Data types
- Measurement units
- Potential data sources
- Data quality requirements
- Data collection strategy
- Licensing considerations
- Privacy considerations
- Update frequency
- Validation requirements
- Missing data strategy

Assess potential sources including:

- AIKosh
- data.gov.in
- ICAR
- Soil Health Card resources
- Agricultural universities
- FAO
- Kaggle
- Government weather resources

Do not download datasets during this phase.
Do not claim dataset availability without evidence.

Create:
docs/DATA_REQUIREMENTS.md

==================================================
11. AI AND MACHINE LEARNING REQUIREMENTS
==================================================

Define the intended responsibilities of:

- Rule-based systems
- Machine learning
- Mathematical optimization
- Computer vision
- OCR
- Natural language processing
- Retrieval-Augmented Generation
- Large language models

Evaluate candidate technologies:

- Random Forest
- XGBoost
- LightGBM
- Scikit-learn
- PyTorch
- OpenCV
- Tesseract OCR
- PaddleOCR
- Google OR-Tools
- NVIDIA AI
- Vector search

For each proposed model identify:

- Problem statement
- Input features
- Target variable
- Dataset requirements
- Candidate algorithms
- Evaluation metrics
- Baseline approach
- Inference requirements
- Limitations
- Fallback mechanism

The core agricultural recommendation system must
remain operational without mandatory LLM dependency.

Do not train or implement models during this phase.

Create:
docs/AI_ML_REQUIREMENTS.md

==================================================
12. MVP AND FEATURE PRIORITIZATION
==================================================

Use the MoSCoW prioritization method:

- Must Have
- Should Have
- Could Have
- Won't Have for initial release

Divide the product into proposed releases:

MVP:
- User management
- Farm and field management
- Crop selection
- Manual soil data entry
- Fertilizer application history
- Validated agricultural rule engine
- Nutrient balance calculation
- Basic fertilizer recommendation
- Basic cost calculation
- Multilingual support
- Expert review
- Report generation

Version 2:
- OCR integration
- Machine learning models
- Weather integration
- Advanced optimization
- Historical analytics

Version 3:
- AI agricultural assistant
- RAG
- Advanced computer vision
- Predictive analytics
- Advanced automation

Evaluate feasibility and dependencies before
finalizing the priorities.

Create:
docs/MVP_SCOPE.md
docs/FEATURE_PRIORITY.md

==================================================
13. NON-FUNCTIONAL REQUIREMENTS
==================================================

Define measurable proposed requirements for:

- Performance
- Response time
- Scalability
- Availability
- Security
- Data privacy
- Reliability
- Maintainability
- Accessibility
- Mobile responsiveness
- Low-bandwidth usability
- Localization
- Backup and recovery
- Observability
- AI explainability
- Agricultural recommendation safety

Distinguish proposed targets from measured results.

Create:
docs/NON_FUNCTIONAL_REQUIREMENTS.md

==================================================
14. RISK ANALYSIS
==================================================

Identify and document:

- Incorrect fertilizer recommendations
- Inaccurate soil reports
- OCR extraction errors
- Insufficient training data
- Model bias
- Regional agricultural differences
- Incorrect measurement conversions
- Missing farmer history
- External API failures
- AI hallucinations
- Privacy risks
- Security risks
- Infrastructure costs
- Agricultural liability
- Farmer adoption challenges

Create a risk matrix containing:

- Risk ID
- Description
- Probability
- Impact
- Severity
- Mitigation
- Responsible role

Create:
docs/RISK_ANALYSIS.md

==================================================
15. REQUIREMENTS TRACEABILITY
==================================================

Create a Requirements Traceability Matrix connecting:

- Business objectives
- Functional requirements
- Non-functional requirements
- User stories
- Business rules
- Modules
- Acceptance criteria
- Planned development phases

Create:
docs/REQUIREMENTS_TRACEABILITY.md

==================================================
16. DOCUMENTATION MANAGEMENT
==================================================

Create a central documentation index containing
links and descriptions for all Phase 1 documents.

Maintain a work log containing:

- Phase number
- Completed tasks
- Created files
- Modified files
- Important decisions
- Assumptions
- Pending decisions
- Future dependencies

Create or update:
docs/README.md
docs/PHASE_1_SUMMARY.md
work.md

==================================================
FINAL EXECUTION INSTRUCTIONS
==================================================

Complete all 16 sections.

Create professional, detailed and project-specific
Markdown documentation directly inside the existing
repository.

Avoid duplicate documentation and unnecessary
boilerplate.

Preserve existing relevant documents and reconcile
conflicting requirements where possible.

Do not implement frontend, backend, database,
agricultural algorithms or machine learning models.

Do not execute installation commands.
Do not run individual verification tasks.
Do not commit or push changes automatically.

At the end provide only one consolidated report:

1. Phase 1 work completed
2. Files created
3. Files modified
4. Total requirements documented
5. Total user stories documented
6. MVP features finalized or proposed
7. Important product decisions
8. Pending manual decisions
9. Agricultural expert validation requirements
10. Final manual verification checklist
11. Readiness for Phase 2

Stop after completing Phase 1.
