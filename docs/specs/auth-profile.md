# Spec — F1 Auth & profile

| Field | Value |
|---|---|
| ID | F1 |
| Status | Approved |
| Depends on | none |
| Homework | HomeWork 3 — Firebase Authentication only |

## 1. Goal

Each student has a private account. Sign-up and sign-in go through Firebase Authentication. The full name is stored on the Auth profile (`displayName`). No Firestore write is allowed in this homework.

## 2. User stories

- As a visitor, I register with my full name, email and password.
- As a user, I sign in with email and password and land on the home screen.
- As a user, I stay signed in across restarts, and I can sign out.

## 3. Acceptance criteria

**Register (`/register`)**
- [ ] **AC1** — Three fields only: full name, email, password. On success the account exists in Firebase Authentication and `displayName` is the full name.
- [ ] **AC2** — Given an email already in use, I see a French message and stay on the page.
- [ ] **AC3** — Given an invalid field, the field shows its error and no network call is made.

**Sign in (`/login`)**
- [ ] **AC4** — Given correct credentials, I land on `/subjects`.
- [ ] **AC5** — Given wrong credentials, I see a French message. The raw Firebase code is never shown.
- [ ] **AC6** — While signing in, a progress indicator is shown and the button is disabled.

**Forms (login and register)**
- [ ] **AC7** — Each form uses a `Form` and a `GlobalKey<FormState>`.
- [ ] **AC8** — Each `TextFormField` has a `validator` and an `onSaved`. Submitted values come from `onSaved`, never from a `TextEditingController`.
- [ ] **AC9** — Submit order is `validate()` → `save()` → Firebase. Failed validation means no network call.

**Session**
- [ ] **AC10** — A signed-in user who restarts the app opens on `/subjects`.
- [ ] **AC11** — A signed-out user who opens a protected route is sent to `/login`.

## 4. UI

| Screen | Content | States |
|---|---|---|
| Login | email, password, *Se connecter*, link to Register | idle · loading · error |
| Register | full name, email, password, *Créer le compte* | idle · loading · field errors · error |
| Subjects | home after login | signed-in shell |

## 5. Data

- Entity `AppUser { id, email, displayName }`
- Sign-up stores the full name on the user profile (`displayName`).
- The delivered app uses Firebase Authentication on the personal project `studybuddy-yassine-abid`. It runs with `flutter run -d chrome`. Tests keep the local auth repository.
- Firestore is out of scope for HomeWork 3.

## 6. Architecture slice

- domain: `AppUser`; `AuthRepository`; use cases `SignIn`, `Register`, `SignOut`, `WatchAuthState`
- data: `AuthRepositoryImpl` talks to Firebase Auth and maps `FirebaseAuthException` to French `AuthFailure` messages
- presentation: `LoginCubit`, `RegisterCubit` + pages
- core: router redirect, DI

## 7. Errors and edge cases

| Situation | Expected behavior |
|---|---|
| Empty email | Field error, no network call |
| Invalid email format | Field error, no network call |
| Password shorter than 6 characters | Field error (Firebase minimum) |
| `invalid-credential` / `wrong-password` / `user-not-found` | "E-mail ou mot de passe incorrect." |
| `email-already-in-use` | "Cet e-mail est déjà utilisé." |
| `weak-password` | "Le mot de passe est trop faible." |
| `network-request-failed` | "Pas de connexion. Réessaie." |
| `too-many-requests` | "Trop de tentatives. Attends un moment." |

## 8. Tests required

- Validators: name, email, password.
- Cubits: loading then success, loading then failure.
- Widget: login page shows field errors without calling the repository.

## 9. Out of scope

Firestore profile documents, Google sign-in, password reset, profile editing.

## 10. Open questions

- None.
