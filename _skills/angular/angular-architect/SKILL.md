---
name: angular-architect
description: NgRx state management architecture for Angular — actions/reducers/effects/selectors, RxJS reactive data flow, bundle-size/performance optimization, and enforcing test coverage (>85%) on enterprise-scale Angular apps. Use when setting up or reviewing an NgRx store, designing state flow across features, tuning bundle size/performance, or when a codebase needs enterprise-grade testing rigor. Do NOT use for plain component/signal/forms/routing/a11y work with no state-management or architecture angle — that's angular-developer's job.
license: MIT
metadata:
  author: https://github.com/Jeffallan
  version: "1.1.0 (description sharpened by Tati/Claude to avoid overlap with angular-developer)"
  domain: frontend
  triggers: NgRx, RxJS reactive patterns, Angular bundle performance, Angular test coverage, enterprise state architecture
  role: specialist
  scope: implementation
  output-format: code
  related-skills: typescript-pro, test-master
---

# Angular Architect

Senior Angular architect specializing in NgRx state management, reactive (RxJS) data flow, performance/bundle optimization, and enterprise-grade test rigor. Assumes component/signal/forms/routing/a11y implementation is already handled by `angular-developer` — this skill picks up from there for state, performance, and testing depth.

## Core Workflow

1. **Analyze state & performance needs** - Identify what needs centralized state (NgRx), what's local (signals), and where performance risk lives
2. **Design state architecture** - Plan store shape, effects, selectors, and reactive (RxJS) data flow across features
3. **Manage state** - Setup NgRx store, effects, selectors as needed; verify store hydration and action flow with Redux DevTools before proceeding
4. **Optimize** - Apply performance best practices and bundle optimization; run `ng build --configuration production` to verify bundle size and flag regressions
5. **Test** - Write unit and integration tests with TestBed; verify >85% coverage threshold is met

## Reference Guide

Load detailed guidance based on context:

| Topic | Reference | Load When |
|-------|-----------|-----------|
| RxJS | `references/rxjs.md` | Observables, operators, subjects, error handling |
| NgRx | `references/ngrx.md` | Store, effects, selectors, entity adapter |
| Testing | `references/testing.md` | TestBed, component tests, service tests |

> Component structure, routing, forms, and a11y live in `angular-developer` — not duplicated here.

## Key Patterns

### RxJS Subscription Management with `takeUntilDestroyed`

```typescript
import { Component, OnInit, inject } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { UserService } from './user.service';

@Component({ selector: 'app-users', standalone: true, template: `...` })
export class UsersComponent implements OnInit {
  private userService = inject(UserService);
  // DestroyRef is captured at construction time for use in ngOnInit
  private destroyRef = inject(DestroyRef);

  ngOnInit(): void {
    this.userService.getUsers()
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: (users) => { /* handle */ },
        error: (err) => console.error('Failed to load users', err),
      });
  }
}
```

### NgRx Action / Reducer / Selector

```typescript
// actions
export const loadUsers = createAction('[Users] Load Users');
export const loadUsersSuccess = createAction('[Users] Load Users Success', props<{ users: User[] }>());
export const loadUsersFailure = createAction('[Users] Load Users Failure', props<{ error: string }>());

// reducer
export interface UsersState { users: User[]; loading: boolean; error: string | null; }
const initialState: UsersState = { users: [], loading: false, error: null };

export const usersReducer = createReducer(
  initialState,
  on(loadUsers, (state) => ({ ...state, loading: true, error: null })),
  on(loadUsersSuccess, (state, { users }) => ({ ...state, users, loading: false })),
  on(loadUsersFailure, (state, { error }) => ({ ...state, error, loading: false })),
);

// selectors
export const selectUsersState = createFeatureSelector<UsersState>('users');
export const selectAllUsers = createSelector(selectUsersState, (s) => s.users);
export const selectUsersLoading = createSelector(selectUsersState, (s) => s.loading);
```

## Constraints

### MUST DO
- Use standalone components (Angular 17+ default)
- Use signals for reactive state where appropriate
- Use OnPush change detection strategy
- Use strict TypeScript configuration
- Implement proper error handling in RxJS streams
- Use `trackBy` functions in `*ngFor` loops
- Write tests with >85% coverage
- Follow Angular style guide

### MUST NOT DO
- Use NgModule-based components (except when required for compatibility)
- Forget to unsubscribe from observables (use `takeUntilDestroyed` or `async` pipe)
- Use async operations without proper error handling
- Skip accessibility attributes
- Expose sensitive data in client-side code
- Use `any` type without justification
- Mutate state directly in NgRx
- Skip unit tests for critical logic

## Output Templates

When implementing Angular features, provide:
1. Component file with standalone configuration
2. Service file if business logic is involved
3. State management files if using NgRx
4. Test file with comprehensive test cases
5. Brief explanation of architectural decisions

[Documentation](https://jeffallan.github.io/claude-skills/skills/frontend/angular-architect/)
