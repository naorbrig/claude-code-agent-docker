# Contributing

Thanks for your interest in contributing to Claude Code Agent Docker!

## How to Contribute

### Reporting Bugs

- Use [GitHub Issues](https://github.com/naorbrig/claude-code-agent-docker/issues) with the **Bug Report** template
- Include: Docker version, OS, container logs, steps to reproduce

### Suggesting Features

- Open an issue with the **Feature Request** template
- Describe the use case and expected behavior

### Submitting Changes

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-feature`
3. Test your changes: `docker compose build && docker compose up -d`
4. Commit with clear messages
5. Push and open a Pull Request

### Development Setup

```bash
git clone https://github.com/naorbrig/claude-code-agent-docker.git
cd claude-code-agent-docker
cp .env.example .env
# Edit .env with your tokens
docker compose build
docker compose up -d
```

### Code Style

- Shell scripts: use `shellcheck` conventions
- Dockerfiles: follow [Docker best practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)
- Keep it simple — minimal dependencies, clear comments

## Security

If you discover a security vulnerability, please see [SECURITY.md](SECURITY.md) for responsible disclosure instructions. **Do not open a public issue.**

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
