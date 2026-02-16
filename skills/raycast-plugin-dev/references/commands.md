# Raycast Plugin Dev Command Reference

Use repository root as the working directory unless noted.

## Standard Flow

1. Install dependencies:
   - `npm run bootstrap`
2. Run one plugin in dev mode:
   - `npm run dev:pet-snippets`
3. Validate plugin scope:
   - `bash skills/raycast-plugin-dev/scripts/verify_plugin.sh pet-snippets`
4. Validate whole workspace after shared changes:
   - `npm run lint`
   - `npm run build`

## Nix Flow

1. Export proxy values if needed by your network.
2. Enter shell:
   - `nix develop`
3. Continue with standard flow commands.

## Raycast Notes

- Use `ray build` and `ray lint` through package scripts instead of ad hoc calls.
- Do not use reserved action shortcuts such as `cmd+,` for custom actions.
