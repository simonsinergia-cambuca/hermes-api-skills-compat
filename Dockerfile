FROM nousresearch/hermes-agent@sha256:bc79a80fc9cb97521f4380c5d5b2ad88e2469e50fc1d5027339bbb42cc206854

LABEL org.opencontainers.image.title="Hermes Agent skills API compatibility build"
LABEL org.opencontainers.image.version="0.23.5-emily.1"

RUN python -c 'from pathlib import Path; p=Path("/opt/hermes/gateway/platforms/api_server.py"); s=p.read_text(); old="skip_disabled=False, include_editorial=True"; assert s.count(old) == 1, "Pinned Hermes source no longer matches the reviewed patch"; p.write_text(s.replace(old, "skip_disabled=False", 1))'
