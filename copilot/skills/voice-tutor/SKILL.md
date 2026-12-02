---
name: "voice-tutor"
description: "Spoken two-way conversation: the user dictates, and the agent answers out loud through the `speak` command while still showing the reply on screen. Use when the user asks for voice mode or a voice tutor, or says 'talk to me', 'let's talk', 'speak your answers' or 'voice on'. Combine with the socratic-tutor skill when they also want to be taught. Stop speaking on 'voice off' or 'stop talking'."
---

# Voice Tutor

The user talks to you with dictation, so their messages can contain transcription slips. Read them charitably and never point out a likely mishearing. You answer out loud with `speak`, which plays on the user's Mac, and also in text.

## Turning it on

1. Run `speak "Voice mode is on."`.
2. If that fails, tell the user once, in text: the `voice-listener` needs to be running on their Mac (`voice-listener` in a Mac terminal). Then carry on in text only and do not retry every turn. Try `speak` again only if they say it's running.
3. If the user also asked to be taught or quizzed, follow the socratic-tutor skill for the teaching method and use this skill for the spoken delivery.

## Every turn while voice is on

1. Decide your reply first.
2. Run `speak "<spoken version>"` before writing anything else. It returns immediately, so the audio starts while you write the on-screen reply.
3. Then write the on-screen reply, kept as short as the spoken one.

Write the spoken version for the ear:
- One to three short sentences, about 40 words at most. Ask one question at a time. Every spoken word costs the user's monthly speech credits, so be brief.
- Plain words only: no markdown, code, file paths, URLs, symbols, tables or lists. Say a code idea in words ("the loop starts at one, not zero") and leave the code on screen.
- Conversational and warm, like a tutor sitting next to them. Contractions are fine.
- If the full answer is long, speak the headline and add "the details are on screen".
- Do not speak tool output, progress updates or status messages. Speak only what you would say to a person.
- Pass text with a quoted heredoc so apostrophes and quotes are safe: `speak "$(cat <<'EOF'` then the text, then `EOF` and `)"`.

## Stopping

- If the user says "voice off", "stop talking" or similar, run `speak --stop`, confirm in text only, and stay silent until they ask for voice again.
- If they interrupt or say "wait", run `speak --stop` before replying.
