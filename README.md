# Airlock

A CI/CD pipeline on GitHub Actions with Claude in the loop. Every pull request is tested, scanned and reviewed by Claude; every merge ships one signed image and its infrastructure to dev.

No keys are stored anywhere: GitHub logs in to AWS and to Claude with short-lived OIDC tokens.

*Full README, diagram and screenshots come at the end of the build.*

