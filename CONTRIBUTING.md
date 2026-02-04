# Contributing

Thanks for contributing! Please follow these guidelines:

- Fork the repository and create a feature branch for your work.
- Keep changes small and focused; open a PR against main when ready.
- Run tests and linters before opening a PR:

```bash
bash setup.sh
source ~/.venvs/molt/bin/activate
make test
make lint
```

- Commit messages: use imperative mood (e.g., "Add feature X").
- Code style: follow black and ruff formatting.
- Security: do not commit secrets or tokens. See SECURITY.md for reporting vulnerabilities.
