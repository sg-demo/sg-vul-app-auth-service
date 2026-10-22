# sg-vul-app-auth-service

Auth service: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-identity`
- Version: 1.8.0
- Release branch: `release/1.7`

## Build

```
docker build -t auth-service .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
