# Kosm test app

A minimal HTTP app for testing Kosm deployments on Socrat. It serves
`Hello world` as HTML at `/` on port `8080`. The [app manifest](app.toml)
declares the manifest version, service name and port.

## Run locally

```sh
docker build -t kosm-test-app .
docker run --rm -p 127.0.0.1:8080:8080 kosm-test-app
```

From another terminal, run `curl -fsS http://127.0.0.1:8080/` to check the response.

## Deploy to Socrat

Install the Kosm CLI, select the Socrat kubeconfig context with the
`kosm-developer` role, and sign in to Harbor with push access to the `kosm`
project. See the [Kosm installation guide](https://github.com/markmelix/kosm#install-the-sandbox-on-socrat).

Run these commands from this repository.

```sh
kosm validate
kosm deploy
curl -fsS https://hello.apps.socrat.alchemmist.xyz/
```

Use `kosm status` to check the rollout, `kosm logs` to stream logs, and
`kosm destroy` to remove the test service from Socrat.
