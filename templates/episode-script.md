# Episode NN — Title

> Copy this template into `episodes/NN-topic/script.md` and replace all placeholders before recording. The episode plan defines scope; this script defines the exact recording and narration.

## 1. Episode brief

- **Objective:** [One specific learning outcome.]
- **Audience:** [What the viewer already knows.]
- **Target duration:** 3–5 minutes.
- **Narration language:** [EN/RU; decide before recording.]
- **Nextorm version:** [Exact released NuGet version.]
- **Provider / .NET SDK:** [Provider, database version if applicable]; .NET 11 SDK (`net11.0`).
- **Demo:** [Relative path to runnable project.]
- **References:** [Official documentation for this feature.]

## 2. Prerequisites and recording setup

- [Required packages and installation commands.]
- [Database initialization and synthetic fixture.]
- [Starting source file and initial state.]
- [IDE window, font size, terminal layout and OBS scene.]
- [Expected build/run commands.]

Record a clean starting state. Prebuild and verify the demonstration; no credentials, personal data or production connections on screen.

## 3. Recording script

Write the narration verbatim, not as a summary. Specify actions precisely enough that the recorder can follow the script without interpreting API usage or inventing code. Use short takes; adjust timestamps to actual speech and actions.

| Time | OBS scene | Narration (verbatim) | Screen actions | Editing notes |
|---|---|---|---|---|
| 00:00–00:20 | Intro / Code | [State the problem and promised result.] | [Show title and the task.] | [Opening title, if needed.] |
| 00:20–00:50 | Code | [Explain the starting point.] | [Open exact file; highlight relevant lines.] | [Remove setup pauses.] |
| 00:50–01:40 | Code | [Explain first implementation step.] | [Insert or reveal code block A.] | [Zoom if needed.] |
| 01:40–02:30 | Code | [Explain next implementation step.] | [Insert or reveal code block B.] | [Highlight changed lines.] |
| 02:30–03:10 | Code | [Explain the completed query.] | [Review relevant API calls.] | [Keep code readable.] |
| 03:10–04:10 | Execution | [Explain actual SQL and output.] | [Run the verified command; show SQL and result.] | [Remove waiting time, not evidence.] |
| 04:10–04:30 | Outro | [Summarize benefit and point to resources.] | [Show final result and GitHub/documentation links.] | [End title.] |

The timeline is a starting point, not a required pacing rule. Split or remove rows to fit the topic. Use spoken English technical terms consistently; avoid reading long code blocks aloud.

## 4. Demonstration code

The canonical code lives in the episode's Demo project. Refer to exact relative file paths and named code blocks here so the script and executable example remain in sync.

### Block A — [Purpose]

File: `Demo/Program.cs`

```csharp
// Replace with the verified demonstration fragment.
```

### Block B — [Purpose]

File: `Demo/Program.cs`

```csharp
// Replace with the verified demonstration fragment.
```

### Commands to execute

```shell
# Replace with the actual setup and execution commands.
```

## 5. Verified results

### Generated SQL

```sql
-- Paste actual SQL produced by the pinned version and provider.
```

### Output

```text
[Paste actual output.]
```

### Important limitations

- [Provider-specific behavior, supported types, cache semantics, or other relevant constraints.]
- [If benchmarking: versions, workload, hardware, method, measured results; distinguish assumptions from evidence.]

## 6. Editing and audio

- Record screen takes according to the storyboard.
- Record narration separately, or use approved TTS; retain the final spoken text.
- Remove unnecessary pauses and repeated takes; keep meaningful actions visible.
- Use the common 1080p30 / 16:9 style; verify code legibility on a phone.
- Generate subtitles from the final audio and review technical terms.
- Record final timestamps after editing; use those in publication metadata.

## 7. Publication handoff

Prepare `youtube.md` with title, description, thumbnail text, playlist, package version, demo and documentation links, final chapter timestamps, language and subtitle file. Follow [PUBLISHING.md](../PUBLISHING.md) from the repository root.

## 8. Acceptance checklist

### Before recording

- [ ] Scope matches the episode plan and one learning outcome.
- [ ] Demo builds and runs on the stated released version.
- [ ] Generated SQL and output are captured and verified.
- [ ] Narration and screen actions are complete and consistent with the demo.
- [ ] A timed read-through fits 3–5 minutes.
- [ ] Recording environment contains no secrets or personal data.

### Before publication

- [ ] Final video has readable code and clear, synchronized audio.
- [ ] Claims, captions and code match the verified demo.
- [ ] Thumbnail, metadata and actual chapter timestamps are ready.
- [ ] Unlisted upload reviewed; HD playback and subtitles checked.
- [ ] Public video URL added to the course index after publication.

## Responsibilities

The assistant or coding agent prepares the script, demo, validation instructions, subtitles and publishing metadata. The maintainer reviews technical correctness, sets up the local software, records, approves narration, edits and publishes. Automated steps may replace manual work when an appropriate workflow has been tested.
