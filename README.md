# Flake Templates

To use a template, you can use the `nix flake init` command and specify the template with the `--template` flag:

```
nix flake init --template "github:john-terrell/flake-templates#torch-basics"
```

Alternatively, you can use the `nix flake new` command to create a new flake project in a new directory:

```
nix flake new --template "github:john-terrell/flake-templates#torch-basics" my-project
