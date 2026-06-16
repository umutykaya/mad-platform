# Contribution Guidelines

Thank you for your interest in contributing to the Azure Data Platform Terraform modules!

## Getting Started

1. Fork the repository
2. Clone your fork locally
3. Create a feature branch: `git checkout -b feature/description`
4. Install pre-commit hooks: `pre-commit install`

## Development Standards

### Code Style

- Format all Terraform files: `terraform fmt -recursive`
- Use consistent naming conventions
- Add comments for complex logic
- Update documentation with changes

### Testing

- Validate syntax: `terraform validate`
- Run linting: `tflint`
- Security scan: `tfsec`
- Test examples: `cd examples/default && terraform validate`

### Commit Guidelines

- Use clear, descriptive commit messages
- Reference issues when applicable
- Keep commits atomic and focused

### Pull Requests

- Provide a clear description of changes
- Reference related issues
- Ensure all CI/CD checks pass
- Request review from maintainers

## Reporting Issues

- Use GitHub Issues for bug reports and feature requests
- Provide detailed reproduction steps for bugs
- Include relevant Terraform version and Azure region information

## Code of Conduct

- Be respectful and inclusive
- Focus on the code, not the person
- Help others learn and grow

Thank you for contributing!
