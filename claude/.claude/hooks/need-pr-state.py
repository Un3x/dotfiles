#!/usr/bin/env python3
# Stop hook: blocks a turn whose need line (❓ 👀 ▶️ ⏳) links a GitHub PR already merged or closed,
# or whose ⏳ line says a PR waits on a review when no review is requested and it has no review, or is already approved,
# or whose need line points to an earlier message for its content and carries no code or link itself.
# Reads the hook input on stdin; asks GitHub through `gh`. Wired in settings.json under Stop. Any failure lets the stop through.
import json
import re
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

ICONS = ("❓", "👀", "▶", "⏳")
PR_URL = re.compile(r"https://github\.com/[\w.-]+/[\w.-]+/pull/\d+")
LINK_TARGET = re.compile(r"\]\([^)]*\)|https?://\S+")
WAITS_ON_REVIEW = re.compile(r"\breviews?\b|relecture|\brelire\b|\brevue\b", re.IGNORECASE)
MAX_PRS = 6
POINTS_BACK = re.compile(r"\b(earlier|last|previous) message\b|\bmy message above\b|\bfrom before\b", re.IGNORECASE)
CARRIES_CONTENT = re.compile(r"`|\]\(|https?://")


def pr_state(url):
    try:
        out = subprocess.run(
            ["gh", "pr", "view", url, "--json", "state,reviewRequests,reviews,reviewDecision"],
            capture_output=True, text=True, timeout=8, check=True,
        ).stdout
        return json.loads(out)
    except (subprocess.SubprocessError, ValueError):
        return None


def need_links(message):
    links = {}
    for line in message.splitlines():
        if not any(icon in line for icon in ICONS):
            continue
        waits_on_review = "⏳" in line and bool(WAITS_ON_REVIEW.search(LINK_TARGET.sub("", line)))
        for url in PR_URL.findall(line):
            if url in links or len(links) < MAX_PRS:
                links[url] = links.get(url, False) or waits_on_review
    return links


def problem(url, waits_on_review, pr):
    if not pr:
        return None
    if pr.get("state") in ("MERGED", "CLOSED"):
        return f"{url} is {pr['state'].lower()}, but a need line still asks about it."
    if not waits_on_review or pr.get("reviewRequests"):
        return None
    reviews = pr.get("reviews") or []
    if pr.get("reviewDecision") == "APPROVED" or any(r.get("state") == "APPROVED" for r in reviews):
        return f"{url} is already approved and no review is requested, but a ⏳ line says it waits on a review."
    if not reviews:
        return f"{url} has no review request and no review, but a ⏳ line says it waits on one."
    return None


def pointing_back(message):
    return [
        line.strip() for line in message.splitlines()
        if any(icon in line for icon in ICONS) and POINTS_BACK.search(line) and not CARRIES_CONTENT.search(line)
    ]


def main():
    hook = json.load(sys.stdin)
    if hook.get("stop_hook_active"):
        return
    message = hook.get("last_assistant_message") or ""
    back = pointing_back(message)
    if back:
        reason = "A need line points to an earlier message instead of carrying its content: " + " | ".join(back) + " Write the question, the command or what to read out in this message."
        print(json.dumps({"decision": "block", "reason": reason}))
        return
    if not shutil.which("gh"):
        return
    links = need_links(message)
    if not links:
        return
    with ThreadPoolExecutor(max_workers=len(links)) as pool:
        states = dict(zip(links, pool.map(pr_state, links)))
    found = [p for url, waits in links.items() if (p := problem(url, waits, states[url]))]
    if found:
        reason = " ".join(found) + " Read each PR again (`gh pr view`), then rewrite the message: a need already met gets one line that says so, and goes."
        print(json.dumps({"decision": "block", "reason": reason}))


try:
    main()
except Exception:
    pass
