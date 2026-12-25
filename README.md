# Port Scanner Lab

Find open ports on a practice server, close the risky one, and scan again. While testing, I found two bugs in the scanner and fixed them.

**Credit:** the scanner is by [@deniskhud](https://github.com/deniskhud), from [CarterPerez-dev/Cybersecurity-Projects](https://github.com/CarterPerez-dev/Cybersecurity-Projects/tree/main/PROJECTS/beginner/simple-port-scanner) (AGPL-3.0). The original README is kept as `UPSTREAM_README.md`.

**Added on top of the original:** two bug fixes, six tests, a `Dockerfile` and a private practice network (`compose.yaml`, `lab/`).

## Run it

```bash
docker compose up -d --build
docker compose run --rm scanner sh tests/test.sh
docker compose run --rm scanner sh lab/scan.sh exposed
docker compose run --rm scanner sh lab/scan.sh hardened
docker compose down
```

Only scan systems you own or have permission to test. These targets publish no ports outside Docker.

## Find, fix, verify

The exposed server lets anyone on the network reach Redis (port 6379), a database, with no password.

![Exposed server](screenshots/03-exposed.png)

The hardened server has Redis listen only to itself (`127.0.0.1`). The rescan shows the port closed, while SSH and the web server still work.

![Hardened server](screenshots/04-hardened.png)

## Bugs found and fixed

| Problem | Cause | Fix |
|---|---|---|
| Service banners never appeared | The connection was closed before the reply could be read | Keep it open, with a timeout for quiet services |
| `-e 10` crashed, and `-e 5` meant 53 seconds | The number was read as a single text character | Read it as a number |

Before the fix:

![Tests before the fix](screenshots/01-before-fix.png)

After:

![Tests after the fix](screenshots/02-after-fix.png)

The "What's next" lines are Docker's own tip.

## Using the scanner

`-i` target, `-p` port range such as `20-25`, `-t` connections at once, `-e` timeout in seconds. The original README lists different option names than the code accepts.

## Limitations

- TCP only.
- Service names come from the port number, so they are guesses. The banner is better evidence.
- A single port such as `-p 80` scans 1 through 80.

## What I learned

An open port is a way into a system, so each one should have a reason to be open. Scanning after a change proves the change worked. Testing also showed that a tool can run without errors and still miss information, as the empty banners did.
