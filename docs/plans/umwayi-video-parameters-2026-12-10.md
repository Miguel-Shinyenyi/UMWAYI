UMWAYI VIDEO PARAMETERS, version 1, 2026-12-10 (guide, owner request 16:40 Nairobi)

PURPOSE
Make umwayi-os videos near perfect by giving the video pipeline measurable parameters, taken from a study of other videos and from a measurement of our own. This file is the spec. The measuring script is tools/video_audit.py in the video pack. Targets are first guesses; they change when posted videos show what works.

VERSION 2 (16:55): 10 YouTube videos and 10 Instagram reels measured. Version 1 had one reference.
VERSION 2.1 (2026-12-11): VP-12 added, the hackathon demo cut.

WHAT WAS STUDIED (and what was not)
- Measured, 20 videos, same method (sampled twice a second, first 75 s of each, in the owner's Chrome; a frame counts as a big change when the picture differs by 10 or more of 255 on average, still when it differs by 1 or less).
- YouTube, 10: Cursor 2.0, Cursor 3, Cursor cloud agents for Linear, Linear Agent, Linear Releases, Replit Agent 3, Claude Code on desktop, What is Claude Code, How Claude Code Works, Introducing Claude Code. One reading was a pre-roll ad (length did not match) and was thrown out and redone.
- Instagram, 10: reels from the #claudecode tag, sampled in the signed-in profile. Nine are creator reels (talking head, screen demo, text cards); none is a tool maker's launch reel. One is an 8 s static card. A fifth reel was a 5 s photo post and was replaced. I record no creator names.
- Read: three articles on hooks, demo pacing and developer video (dev.to, daily.dev). Most numbers in them are the authors' own claims with no named source. They are marked as claims.
- Not measured: sound (mute during sampling), caption size, whether the first frame states the pain. Those need a human look.
- Limits: 20 videos, one day, one search tag per platform, YouTube resolution as the player chose it. The numbers show a range, not a rule. The Instagram sample is creator content, not launch films; our videos sit between the two.

OUR BASELINE (PR 328 videos, version 6, measured by the same method)
- Vertical: 90.5 s, 1080x1920, 10 frames a second, video 285 kbps, mean volume minus 31.7 dB, mean brightness 26 of 255.
- Big picture changes: 0.7 a minute. Still frames: 74 percent of the video.
- Wide Mac version: 122.5 s, 10 frames a second, 1.5 changes a minute, 77 percent still.
- Frames seen: the first frame is a small line of yellow text on black with half the screen empty; a caption bar of about 20 pixels sits at the bottom; terminal text fills the top third; most of the frame is dark and empty.
Reading: our videos are screen recordings with captions. The references are edited films.

WHAT THE 20 VIDEOS SHOW (medians, with range)
Instagram reels, 10: length 37 s (8 to 123); big changes a minute 51 (0 to 115); still share 0.02 (0 to 0.67); 1080x1920 in all ten; mean brightness 94 of 255 (24 to 228).
YouTube, 10: length 77 s (20 to 234); big changes a minute 24.5 (7.6 to 47); still share 0.39 (0.08 to 0.66); brightness 165 (11 to 243).
YouTube launch films under 100 s, 6 of them: changes a minute 17 (7.6 to 39); still share 0.31.
Our v6 vertical: 90.5 s, 0.7 changes a minute, 0.74 still, brightness 26. Our wide v6: 122.5 s, 1.5 a minute, 0.77 still.
Readings:
- Our rhythm is below all 20 videos except the 8 s static card. The lowest YouTube film (Linear Agent) has 7.6 changes a minute, 11 times ours.
- Dark is not the problem. Linear Agent and Linear Releases are dark (brightness 14 and 11) and calm, and are still ten times livelier than ours. Rhythm and use of the frame are the gap, not colour.
- Instagram creators change the picture about once a second and almost never hold a still. A launch film holds stills about a third of the time, usually a big sentence or a UI at rest.
- Length: every reel under 125 s, median 37 s. Launch films for a new feature run 30 to 91 s. Ours at 90 to 122 s is long for a short and about right only for a wide demo.
- Size: all ten reels were 1080x1920, so ours matches on size.

REFERENCE (Cursor 2.0 launch, measured)
- 64.4 s long, 1080 by 608 source, light background (mean brightness 228 of 255).
- A big picture change about every 1.5 s (39 a minute); 41 percent of samples still.
- Opens on a single large centred sentence: "Introducing Composer, our first agent model." No logo animation first.
- Caution: a lab with a team and a budget made this. We cannot copy the look, only the rhythm and the order.

PARAMETERS (VP = video parameter). Each has a value, a reason, and a check.

VP-1 Length
- Short (Reels, Shorts, TikTok, Threads, X): 25 to 60 s, hard cap 60 s. Wide demo on YouTube or LinkedIn: 40 to 90 s. Never 90 s for a short.
- Reason: measured Instagram median 37 s; YouTube launch films 30 to 91 s; Shorts for developers work at 45 to 75 s (daily.dev, uncited).
- Check: ffprobe duration.

VP-2 Frame rate and quality
- 30 fps minimum, video bitrate 2500 kbps or more at 1080p. Our 10 fps is the first thing to fix; it makes cursor and text motion jump.
- Check: ffprobe.

VP-3 Rhythm
- Short: at least 30 visible changes a minute (a cut, a zoom, a new panel, a highlighted line moving); still share at most 0.15. Instagram median is 51 and 0.02; 8 of 10 reels are at 33 or more.
- Wide demo: at least 15 a minute; still share at most 0.45. YouTube launch film median is 17 and 0.31.
- No still stretch longer than 4 s without a caption change or a highlight.
- Check: video_audit.py, changes per minute and still share, with the limits for the kind of video.

VP-4 Hook, first 3 s
- Something moves or changes in the first second. The first frame shows the pain or the result in plain words, large. No logo, no title card, no slow zoom.
- Reason (claim, not verified): viewers decide in 1.4 to 2.3 s; hooks that layer two mechanisms keep more people. Also (author advice, dev.to): open with proof, not context.
- Check: motion in the first 3 s (script), and a human read of frame 1.

VP-5 Order of the story
- 0 to 3 s: the pain or the result in one line. 3 to 20 s: the pain on screen, real command output. 20 to 45 s: the fix running, one honest friction point (a failed try is fine; our fix loop shows this). 45 to 55 s: the result. Last 5 s: one line of what it does not do yet, then the link. The ask comes after the win.
- One promise per video. Two at most if linked. Cut any shot that does not support it.
- Rule of thumb (author claim): problem, change and payoff understood in 10 s.

VP-6 Captions
- Burned in, always on, because many views start muted (claims: 54 to 80 percent; sources not named). Large: at least 5 percent of the frame height for the main line, high contrast, one idea per caption, 6 words a second at most.
- Captions add the why, not what the screen already shows. Our current "umwayi starts a fix try on the same branch." describes the screen; replace it with the reason.
- Check: human read; text height measured by the render script when it draws the caption.

VP-7 Frame use and size
- Vertical 1080x1920 for shorts; wide 1920x1080 for YouTube and LinkedIn. Zoom the terminal to the 3 to 8 lines that matter, at least 20 pt equivalent, with a highlight box on the line. Never show a whole terminal at small size. Never leave more than one third of the frame empty.
- Dark theme is fine for code. Keep the page colour and caption colour distinct from the terminal.

VP-8 Sound
- Mean volume between minus 24 and minus 14 dB (ours is minus 31.7, too quiet). The owner's own voice only, or silent with captions; no synthetic voice of a real person. Short tones tied to events stay (the existing format). Music under speech at least 15 dB lower, only if licensed or generated.
- Check: ffmpeg volumedetect (script).

VP-9 Honesty and rules (these already bind; listed so one gate holds them all)
- No "enforced", "sandboxed" or "confined" until a real enforced run has finished a goal. AI use declared on screen. No company on the blocklist named. No home path, user name or email visible in any sampled frame. Real printed words of the tool, never paraphrase. Cooperative is said where it applies.
- Check: the existing honesty scan on the script, plus a frame sample scan for paths.

VP-10 Platform notes (from articles; not tested by us)
- YouTube: search-style title with the problem, chapters, pinned comment with the repo link. LinkedIn: wide or square, architecture angle. Reels, Shorts, TikTok: vertical, hook in 1 to 3 s, loop the last frame to the first if it costs nothing.
- Every platform: first comment carries the link; the video does not rely on the link.

VP-11 Budget
- Every render has an estimate in units before it starts (existing rule P5). Free credits count 0.

VP-12 Hackathon demo cut (added 2026-12-11 from the Devpost newsletter of 10 Dec, the Devpost article "6 tips for making a winning hackathon demo video", and the JetBrains judges' notes)
A hackathon demo is a third kind of video, next to the short and the wide demo. A judge watches it to decide, so it is built for judging.
- Length: the rules of each hackathon set the limit, and judges may stop at it. Twilio and PICO ask for under 3 minutes, Codegeist for under 5 (2024 rules, check 2026). Aim for 15 seconds under the limit. Never speed up the voice to fit. Check the limit on the rules page before each render.
- First 10 s: the product is on screen. First 30 s: what it is and who it is for, in plain words. No logo or title card first. This agrees with VP-4.
- Order for 3 minutes (Devpost suggestion): about 15 s on the problem, about 2 minutes of the product working, about 30 s on how it was built and what is next. Our VP-5 order fits: the one honest failed try and the "what it does not do yet" line stay in, because judges ask for directness about what works and what does not.
- One user flow and one "this is now possible" moment. Cut any feature that is not part of that flow (JetBrains judges).
- Real data: a real run with real output, never placeholder text. This is what our recordings already do.
- Readability: large font, zooms, arrows or highlight boxes (agrees with VP-7). Narration matches what is on screen. Quiet room, best microphone (agrees with VP-8). Text to speech is usually allowed; check whether the rules require English narration.
- Upload: public link, tested logged out, on a platform the rules allow. If the product needs a login, give the judges test credentials in the submission text.
- Timing: record a one-take version early and upload it at once, then improve it. Write the script in the submission form first.
- Rhythm for a 3 minute demo: use the wide limits of VP-3 (at least 15 changes a minute, still share at most 0.45). Caveat: the wide limits came from videos of 30 to 91 s. No measured reference of 3 minutes exists yet, so these two numbers are a first guess for this length. Measure five 3-minute winning demos before the first hackathon video.
- Honesty (VP-9 binds): cooperative is said where it applies, nothing says enforced before a real enforced run, AI use is declared, and nothing is submitted by umwayi. The owner clicks Submit.
- Check: video_audit.py with kind wide and the length limit from the rules page, plus a human scan of the first 10 s and of the upload link.

THE GATE
tools/video_audit.py runs VP-1 to VP-3, VP-5 and VP-8 numbers on any file and exits 2 on a failure. Today PR 328 vertical v6 fails seven of eight checks (only the size passes). I ran the script on that one file only, not on the others in social/media. The pipeline (L8) should call it after each render and refuse to hand the file to the owner on a fail, saying which check failed.

WHAT TO BUILD, IN ORDER (sizes are guesses, plus or minus 50 percent)
1. Re-render at 30 fps with a higher bitrate and louder audio. Small. This alone fixes VP-2, VP-8 and some of VP-7.
2. A scene list format with per-scene duration, a zoom box, a highlight line and a caption written as a reason. Medium. This fixes VP-3, VP-4, VP-6, VP-7.
3. A hook scene template: one line of the pain or result, large, moving in the first second. Small.
4. The audit gate wired into the pipeline, plus a frame sample for the privacy scan. Small.
5. A test set: render the same PR story under the old and the new format, post both, compare the platform numbers after 7 days. This is the only way to learn what works for this audience; the thresholds above are not proof.
6. Later: a quick reference measure of five more videos on each platform, with the same script, to replace guesses with numbers.

OPEN FOR THE OWNER
a. Approve this spec as version 1 and send it to the builder as a task (the guide recommends yes).
b. Instagram study is done for 10 reels from one tag. Next round (recommended): 10 more from tool makers and from screen-recording explainers, and the owner's own PR 328 reel next to them, so the sample is not only creators.
c. Light or dark look for the shorts. Cursor's launch film is light with big type. Recommendation: test one of each on the same story.
d. Re-render the posted PR 328 videos at 30 fps? Recommendation: no. Apply the spec to the next PR video, then compare.
e. Voice: own voice or silent with captions for the test set. Recommendation: silent with large captions first, voice on the second test.

SOURCES
Cursor 2.0 launch video on YouTube (measured); Linear, Vercel and Cursor channels on YouTube (titles and lengths); dev.to "Hook Engineering: The Science of the First 3 Seconds in Short-Form Video (2026)"; dev.to "7 reasons your demo video feels longer than it is"; daily.dev "Video marketing for developers: what works on YouTube Shorts and beyond" (published by an ad seller, several figures uncited).
