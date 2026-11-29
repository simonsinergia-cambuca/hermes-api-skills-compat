# Hermes API skills compatibility image

This public repository contains only a reproducible container build recipe for an upstream Hermes Agent API bug. It does not contain Emily application code, credentials, or user data.

The Dockerfile starts from the immutable official Hermes Agent v0.23.5 OCI index digest and applies the upstream issue's one-line fix: `/v1/skills` must call `find_all_skills(skip_disabled=False)` because the installed helper does not accept `include_editorial`.

The build asserts that the source call appears exactly once. It fails closed if the pinned image changes. After deployment, validate `GET /v1/skills` returns HTTP 200 with the `object=list` envelope and real bundled skills; then test one skill through Emily.

This corresponds to the upstream Hermes issue: https://github.com/NousResearch/hermes-agent/issues/132317
