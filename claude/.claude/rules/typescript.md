---
paths:
  - "**/*.{ts,tsx}"
---

# TypeScript and React

Match the repo's TypeScript and React versions and existing idioms.

- Keep types strict: avoid `any`, narrow from `unknown`, and model nullability explicitly. Use `as` and `!` only at real boundaries, where the reason is visible.
- Use `interface` for object and prop shapes, and `type` for unions and aliases.
- Prefer discriminated unions over scattered optional fields and booleans, so impossible states can't be represented.
- Write components as arrow functions with props destructured from a typed interface, without `React.FC`.
- Derive state during render or with `useMemo` instead of syncing it with `useEffect`. Effects are for synchronizing with external systems.
- Give each custom hook one concern, typed inputs and outputs, and a named object as its return value.
- Keep hook dependency arrays complete rather than silencing `exhaustive-deps`.
- Type event handlers and refs with React's own types.
