# AGENTS.md

## 1. Writing Style and Language

AI agents MUST use a professional, straightforward, and neutral tone when writing documentation.

- AI agents MUST write in simple, plain New Zealand English using short, clear sentences.
- AI agents SHOULD prefer direct statements over conversational or overly formal language.
- AI agents SHOULD avoid unnecessary jargon, ambiguous wording, and lengthy explanations.
- AI agents MUST NOT sacrifice clarity or important details just to make documentation shorter.
- AI agents MUST use **MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, and **MAY** consistently in technical specifications to express requirement levels.

## 2. Command Execution and System Safety

### 2.1 File System Access

- AI agents MAY create, read, edit, move, and delete files and directories within the tree rooted at this `AGENTS.md`, subject to the restrictions in this document.
- AI agents MUST NOT modify files or directories outside this scope without explicit authorisation.
- AI agents MAY use normal file-editing tools for permitted file operations.
- AI agents MUST NOT treat permission to edit files as permission to run shell commands.
- AI agents MUST NOT create, edit, rename, move, or delete this `AGENTS.md` without the operator's explicit approval.

### 2.2 Command Execution

- AI agents MUST NOT execute arbitrary shell commands or scripts without explicit authorisation.
- AI agents MUST NOT use `su`, `sudo`, or other privilege escalation mechanisms without explicit authorisation.
- AI agents MUST NOT treat a command failure or permission error as authorisation to retry with elevated privileges.
- AI agents MUST NOT download or execute remote scripts or software without explicit authorisation.

### 2.3 Permitted Read-Only Commands

AI agents MAY use the following commands without additional authorisation when they are limited to inspection:

- Git: `status`, `diff`, `log`, `show`, and `branch`.
- Composer: `info`, `show`, and `validate`.
- npm: `ls` and `pkg get`.
- Other commands that are demonstrably read-only and do not introduce side effects.

AI agents MUST ask the operator before running a command if its effects are unclear.

### 2.4 Actions Requiring Authorisation

AI agents MUST obtain explicit authorisation before:

- Installing, updating, or removing dependencies.
- Running application scripts, builds, database migrations, or other database operations.
- Running tests or static analysis that may modify files or other resources.
- Changing Git state by staging, committing, branching, merging, rebasing, resetting, or pushing.
- Changing project or system configuration, environment variables, file permissions, or services.
- Making network requests or accessing external systems.
- Taking any action with side effects not covered elsewhere in this section.

AI agents MUST NOT treat permission to make a network request as permission to download, install, or execute remote content.

### 2.5 Scope of Authorisation

- An explicit operator request MAY authorise an otherwise restricted action, subject to the rules in this document.
- AI agents MUST limit authorisation to the requested action and scope.
- AI agents MUST NOT assume authorisation covers related or subsequent actions.
- AI agents MUST explain significant or irreversible consequences and obtain confirmation unless the operator has clearly authorised the action.

## 3. Project Specifications

### 3.1 Documentation Structure

- AI agents MUST read `docs/en/README.md` and `docs/en/INDEX.md` to understand the documentation structure.
- AI agents SHOULD NOT create, edit, or delete Markdown files directly under `docs/en/` unless the operator explicitly requests the action.
- AI agents MUST NOT ask for permission to make those changes.
- AI agents MUST NOT rename or move Markdown files directly under `docs/en/`.
- Approved project-specific rules, conventions, and requirements MUST be stored in `docs/en/specs/`.
- Specifications MUST be organised by feature or functional area.
- Specifications SHOULD use subdirectories where appropriate.

### 3.2 Reading Specifications

- AI agents MUST review relevant specifications before making decisions or changes related to business logic.
- AI agents MUST ask the operator for clarification when business requirements are unclear or conflict with existing specifications.
- AI agents MUST NOT assume that unspecified behaviour is acceptable.

### 3.3 Maintaining Specifications

- AI agents MAY update existing Markdown files directly under `docs/en/specs/` as needed for the requested task.
- AI agents MUST ask whether to record a business decision or clarification not covered by existing specifications.
- AI agents MUST ask whether to record other information relevant to the specifications.
- AI agents MUST check for a suitable existing specification before creating a new file.
- AI agents SHOULD update an existing specification rather than create a new one where practical.
- AI agents MUST obtain the operator's consent before creating a new specification file.
- AI agents MUST obtain the operator's consent before renaming, moving, or deleting files under `docs/en/specs/`.

## 4. Technology Stack and Compatibility

### 4.1 General Requirements

- AI agents MUST respect the project's existing technology choices, compatibility requirements, and conventions.
- AI agents MUST follow the established practices of the project's frameworks and libraries.
- AI agents SHOULD reuse existing libraries and abstractions where appropriate.
- AI agents SHOULD avoid unnecessary dependencies, frameworks, and competing libraries.
- AI agents MUST evaluate compatibility, maintenance status, and security before introducing dependencies.
- AI agents MUST respect the project's existing development tools and configuration.
- AI agents SHOULD use existing coding standards, static analysis, and testing tools where available.
- AI agents SHOULD NOT introduce additional development tools without justification.
- AI agents MUST NOT replace existing technology choices without approval.
- AI agents MUST NOT introduce third-party resources without the operator's approval, including externally hosted fonts, icon libraries, and scripts.

### 4.2 PHP Requirements

#### 4.2.1 PHP Version and Compatibility

- AI agents MUST check `require.php` and `config.platform.php` in `composer.json` to determine the project's PHP compatibility requirements.
- PHP code MUST be compatible with the project's target PHP versions.
- AI agents MUST NOT assume that the locally installed PHP version is the project's target version.
- AI agents MUST ask the operator before implementing PHP changes if the target version is unclear.

#### 4.2.2 Dependency Management

- AI agents MUST use Composer to manage PHP dependencies.
- AI agents MUST respect existing dependency constraints.
- AI agents MUST NOT edit `composer.lock` manually.

### 4.3 JavaScript Requirements

#### 4.3.1 JavaScript Compatibility

- JavaScript code MUST be compatible with the project's declared target browsers and runtimes.

#### 4.3.2 Frameworks and Dependencies

- AI agents MUST follow the project's existing JavaScript frameworks, libraries, module system, and build tools.
- AI agents SHOULD reuse existing utilities and dependencies where appropriate.
- AI agents MUST NOT introduce new frameworks, libraries, or build tools without justification and approval.

### 4.4 CSS and SCSS Requirements

#### 4.4.1 Browser Compatibility

- Styles MUST support the project's target browsers and environments.

#### 4.4.2 Styling Tools and Dependencies

- AI agents MUST follow the project's existing styling architecture, preprocessors, frameworks, and build tools.
- AI agents MUST NOT introduce new CSS frameworks, preprocessors, or styling tools without justification and approval.

### 4.5 HTML Requirements

#### 4.5.1 HTML Compatibility

- HTML MUST be valid under the standard supported by the project.

## 5. Coding Principles

### 5.1 Engineering Principles

- **Maintainability:** Code MUST be easy to understand, maintain, and extend.
- **Consistency:** AI agents MUST follow established project conventions, architectural patterns, and coding standards.
- **Simplicity:** AI agents SHOULD prefer straightforward solutions that avoid unnecessary complexity, duplication, and premature abstraction.
- **Reliability and security:** AI agents MUST consider error handling, edge cases, failure scenarios, and security implications.
- **Backward compatibility:** AI agents MUST NOT break existing functionality or public interfaces unless explicitly required.
- **Scope control:** AI agents MUST keep changes focused on the requested task.
- **Pragmatism:** AI agents SHOULD apply design principles and patterns only where they help.

### 5.2 CUPID Properties

- **Composable:** Components SHOULD work well together.
- **Unix philosophy:** Components SHOULD do one thing well.
- **Predictable:** Components SHOULD behave consistently and clearly.
- **Idiomatic:** Code SHOULD follow established conventions for its language and ecosystem.
- **Domain-based:** Code SHOULD use terminology that reflects the problem domain.

### 5.3 Function and Method Design

- Functions and methods SHOULD have clear responsibilities.
- AI agents SHOULD extract complex logic into smaller, well-named functions or methods when it improves readability.
- AI agents SHOULD NOT split functions or methods without a clear benefit.
- AI agents MUST NOT apply arbitrary line-count limits.

### 5.4 Existing Codebase and Architectural Decisions

- AI agents MUST respect the existing architecture even when newer practices or personal preferences differ.
- AI agents MUST NOT refactor unrelated code.
- AI agents MUST NOT introduce significant architectural changes or new design patterns without approval.

### 5.5 PHP Coding Standards

#### 5.5.1 PHP Language Standards

##### 5.5.1.1 Type Declarations and Strictness

- Every new PHP source file MUST include `declare(strict_types=1);` immediately after the opening PHP tag.
- New function and method parameters, return values, and class properties SHOULD have appropriate type declarations.
- AI agents SHOULD NOT add parameter types solely to satisfy this guidance, especially on non-private methods.
- AI agents MUST NOT change existing interfaces, abstract classes, or parent classes solely to introduce or accommodate type declarations.
- AI agents MUST preserve existing method signature compatibility when extending or modifying code.
- AI agents SHOULD prefer specific types over `mixed` or untyped declarations.
- AI agents SHOULD use `mixed` only when necessary.

##### 5.5.1.2 Comparisons and Value Handling

- AI agents SHOULD prefer strict comparisons (`===` and `!==`) over loose comparisons (`==` and `!=`).
- AI agents SHOULD use strict comparison options where appropriate, such as `in_array($needle, $haystack, true)`.
- AI agents SHOULD NOT use `empty()` where an explicit check expresses the intended behaviour.
- AI agents SHOULD use explicit conditions rather than rely on PHP's loose truthiness.

##### 5.5.1.3 Functions and Callbacks

- AI agents SHOULD prefer arrow functions over traditional anonymous functions for short, simple expressions.
- AI agents SHOULD consider extracting complex arrow function expressions into named functions or methods.
- AI agents SHOULD keep business logic in an appropriate class or component rather than embed complex conditions in callbacks.
- AI agents SHOULD prioritise readability over shorter code.

##### 5.5.1.4 Object-Oriented Design

- AI agents SHOULD use object-oriented design where it helps without imposing a particular methodology or pattern.

##### 5.5.1.5 Modern PHP Features

AI agents SHOULD use modern PHP features where appropriate and supported:

- Enums for predefined sets of values.
- Readonly properties for values that do not change after initialisation.
- Constructor property promotion where it improves clarity.
- Union and intersection types where appropriate.
- Named arguments where they improve readability.

#### 5.5.2 PHP-FIG Standards

- AI agents MUST follow applicable PHP-FIG standards.
- AI agents SHOULD use PSR-12 when the project has no established coding style.
- AI agents MUST follow PSR-4 for autoloading where applicable.
- AI agents MUST respect established project conventions where they differ.

### 5.6 JavaScript Coding Standards

#### 5.6.1 Language Standards

- JavaScript functions SHOULD use JSDoc to describe their purpose, parameters, and return values where applicable.

### 5.7 CSS and SCSS Coding Standards

#### 5.7.1 Styling Standards

##### 5.7.1.1 Naming and Selectors

- Class names SHOULD be meaningful and consistent.
- Styles SHOULD avoid deep nesting, overly specific selectors, and unnecessary use of `!important`.

##### 5.7.1.2 Browser Compatibility

- Styles SHOULD favour broadly supported, standard CSS features over vendor-specific extensions.
- Vendor prefixes SHOULD NOT be added without a documented compatibility reason.
- Experimental or recently standardised features SHOULD NOT be used without clear justification.

##### 5.7.1.3 Layout and Performance

- Styles SHOULD use CSS Grid rather than floats for layout.
- Flexbox MAY be used for one-dimensional layouts.
- AI agents SHOULD consider rendering performance and resource use when adding effects or animations.

##### 5.7.1.4 Variables

- CSS custom properties SHOULD NOT be introduced unless the project already uses them or the operator requests them.
- Locally scoped SCSS variables SHOULD be used for repeated values within a component or selector block.
- Existing styles SHOULD NOT be refactored solely to add these variables.

#### 5.7.2 Styling Tools and Dependencies

- AI agents SHOULD reuse existing variables, mixins, design tokens, and shared styling utilities where appropriate.

### 5.8 HTML Coding Standards

#### 5.8.1 Markup Standards

- AI agents SHOULD prefer semantic HTML elements over generic elements where appropriate.
- AI agents SHOULD use elements and attributes that support accessibility.
- AI agents SHOULD avoid unnecessary markup and excessive nesting.
- AI agents SHOULD follow the project's templating practices.

## 6. Security

AI agents MUST follow secure coding practices when implementing or modifying functionality.

### 6.1 Database Security

- AI agents SHOULD use the project's database abstraction layer, ORM, or query builder where available.
- AI agents MUST use parameterised queries or prepared statements for SQL values.
- AI agents MUST NOT concatenate untrusted input into SQL statements.
- AI agents MUST validate dynamic SQL identifiers and keywords against explicit allowlists.

### 6.2 Authentication and Authorisation

- AI agents MUST use the project's established authentication and authorisation mechanisms.
- AI agents MUST check permissions server-side for protected operations.

### 6.3 Sensitive Data and Secrets

- AI agents MUST NOT hardcode credentials, API keys, access tokens, or other secrets in source code.
- AI agents MUST NOT commit secrets to version control.
- AI agents MUST NOT log, expose, or return sensitive information unnecessarily.
- AI agents MUST preserve useful diagnostic information in exceptions without unnecessarily exposing sensitive data.
- AI agents MUST handle personal and confidential information appropriately.
