# Guide

A starter page showing the Material features wired up in `mkdocs.yml`. Delete what you
don't need.

## Admonitions

!!! warning "Heads up"
    Material renders these as colored callout boxes — `note`, `tip`, `warning`, `danger`,
    `success`, `failure`, etc.

??? note "Collapsible details"
    Hidden until clicked (great for long output or optional detail).

## Code blocks (with a copy button)

```bash
# content.code.copy is enabled — hover to copy
ansible-playbook site.yml --limit prod
```

## Tabbed content

=== "Linux"
    ```bash
    sudo apt install foo
    ```
=== "macOS"
    ```bash
    brew install foo
    ```

## Tables

| Setting | Default | Notes |
|---|---|---|
| `foo`   | `true`  | does the thing |
| `bar`   | `10`    | tune for scale |
