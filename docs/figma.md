# Figma screen index

File **Nexspace-Education**, key `UJQtvLPbyeS4uIIqyWYH1T`, page **Mobile App** (`14001:2`).
URL: https://www.figma.com/design/UJQtvLPbyeS4uIIqyWYH1T/Nexspace-Education?node-id=14001-2

Every phone frame on the page with its node id, by Figma section, so a session can go straight to
`get_design_context(fileKey, nodeId)` without listing the page (a page listing is ~5 MB and costs a call).
Built from `get_metadata` on 2026-11-30; if a frame id stops resolving, the design moved: list only
that section's id, not the whole page.

Education "Student" and "Parent" exist twice on the page (ids `145xx`-`146xx` and a copy under
`14815:*`). Ask which one is current before building from either.

### Registration Flow

- `14126:836` Sign Up / Choose Role / Empty
- `14126:928` Sign Up / Choose Role / Selected
- `14126:1020` Sign Up / Account Details / Empty
- `14126:1137` Sign Up / Account Details / Filled
- `14126:1254` Sign Up / Account Details / Email Already Registered
- `14126:1371` Sign Up / Account Details / Passwords Do Not Match
- `14126:1488` Sign Up / Verify Email / Empty
- `14129:962` Sign Up / Student Details / Filled
- `14129:1054` Sign Up / Student Details / Student ID Not Found
- `14129:1145` Sign Up / Parent Details / Filled
- `14129:1232` Sign Up / Parent Details / Student ID Does Not Match
- `14130:1309` Sign Up / Review / Student
- `14130:1465` Sign Up / Review / Parent
- `14130:1620` Sign Up / Review / Teacher or Coach
- `14130:1775` Sign Up / Review / Old Boy
- `14138:1614` Sign Up / Guardian Details / Student / Filled
- `14138:1714` Sign Up / Guardian Details / Student / Own Email Used
- `14138:1814` Sign Up / Terms / Student
- `14138:1940` Sign Up / Terms / Parent
- `14138:2065` Sign Up / Terms / Teacher or Coach
- `14138:2190` Sign Up / Terms / Old Boy
- `14138:2315` Sign Up / Submitted
- `14138:2409` Sign Up / Approved
- `14138:2489` Sign Up / Declined
- `14148:3137` Sign Up / Student Details / Empty
- `14148:3245` Sign Up / Guardian Details / Student / Empty
- `14148:3363` Sign Up / Parent Details / Empty
- `14148:3687` Sign Up / Guardian Details / Student / Two Guardians
- `14148:3820` Sign Up / Parent Details / Two Sons
- `14151:3626` Sign Up / Old Boy Details / Empty
- `14151:3819` Sign Up / Old Boy Details / Filled
- `14151:4010` Sign Up / Old Boy Details / Sections Expanded
- `14151:4347` Sign Up / Old Boy Details / Clubs and Sports
- `14151:4510` Sign Up / Old Boy Details / Unsupported File
- `14215:4489` Sign Up / Teacher or Coach Details / Empty
- `14215:4605` Sign Up / Teacher or Coach Details / Teacher
- `14215:4814` Sign Up / Teacher or Coach Details / Coach
- `14215:5000` Sign Up / Teacher or Coach Details / Teacher and Coach
- `14215:5152` Sign Up / Teacher or Coach Details / Sports Picker
- `14215:5292` Sign Up / Teacher or Coach Details / School Email Required

### Login

- `14001:1496` Welcome / Default
- `14001:1536` Login / Empty
- `14017:7297` Password Reset / Login (Forgot Password Tapped)
- `14017:5558` Password Reset / Empty
- `14017:6178` Password Reset / Password Required
- `14017:6290` Password Reset / Passwords Do Not Match
- `14017:6372` Password Reset / Password Requirements Not Met
- `14006:4709` System / Offline
- `14017:6557` Account Access / Suspended
- `14017:6869` Membership Application / Under Review
- `14017:5351` System / Server Connection Error
- `14017:5407` System / Under Maintenance
- `14017:5454` Session / Expired
- `14001:4162` Login / Filled
- `14001:4376` Login / Password Required
- `14001:4576` Login / Invalid Email
- `14001:4265` Login / Incorrect Credentials
- `14001:1664` MFA Verification / Empty
- `14017:5495` Password Reset / Verify Identity
- `14017:6970` Password Reset / Password Updated
- `14011:4909` MFA Verification / Code Resent
- `14011:5012` MFA Verification / Resend Cooldown
- `14001:1724` MFA Verification / Code Entered
- `14011:5080` MFA Verification / Incorrect Code
- `14011:5142` MFA Verification / Expired Code
- `14011:5201` MFA Verification / Too Many Attempts
- `14011:5273` MFA Verification / Resend Limit Reached
- `14219:4509` Password Reset / Enter Email
- `14219:4584` Account Access / Appeal
- `14219:4856` Account Access / Appeal Sent

### Home

- `14345:4016` Home - Student

### Home > 6 · My calendar (from Home)

- `14450:9229` 6.1 My calendar — week view
- `14451:9390` 6.2 My calendar — month view
- `14451:9652` 6.3 My calendar — filtered: Sport
- `14451:9883` 6.4 My calendar — empty day

### Events - For All Users > 1 · Events list, search, filters & calendar

- `14444:98035` 1.1 Events — list
- `14444:98066` 1.2 Events — search focused
- `14444:98096` 1.3 Events — search results
- `14444:98110` 1.4 Events — no results
- `14444:98122` 1.5 Events — filter sheet
- `14444:98173` 1.6 Events — filtered
- `14444:98199` 1.7 Events — calendar view
- `14444:98284` 1.8 Events — loading
- `14444:98308` 1.9 Events — error / offline

### Events - For All Users > 2 · Event details

- `14444:98324` 2.1 Event details — top
- `14444:98347` 2.2 Event details — bottom (not joined)
- `14444:98391` 2.3 Event details — bottom (joined)
- `14444:98438` 2.4 Event details — reactions & comments
- `14444:98479` 2.5 Comments — composing
- `14444:98520` 2.7 Comments — empty

### Events - For All Users > 3 · Join / cancel RSVP

- `14444:98559` 3.1 Join — confirm sheet
- `14444:98588` 3.2 Join — success
- `14444:98615` 3.3 Join — add to calendar prompt
- `14444:98648` 3.4 Cancel RSVP — confirm sheet
- `14444:98681` 3.5 Cancel RSVP — result
- `14444:98705` 3.6 Join — error

### Events - For All Users > 5 · Donate to an event

- `14444:98731` 5.1 Donate — form
- `14444:98776` 5.2 Donate — form bottom
- `14444:98821` 5.3 Donate — custom amount
- `14444:98866` 5.4 Donate — payment method sheet
- `14444:98920` 5.5 Donate — processing
- `14444:98965` 5.6 Donate — success
- `14444:98984` 5.7 Donate — payment failed

### Events - For All Users > 4 · Participants (who’s going)

- `14444:99000` 4.1 Participants — not joined
- `14444:99031` 4.2 Participants — joined
- `14444:99062` 4.3 Participants — search
- `14444:99074` 4.4 Participants — empty
- `14444:99085` 4.5 Participants — loading
- `14444:99127` 4.6 Participants — decline sheet

### Student > Education home

- `14530:10024` 1.2 Education home — scrolled
- `14530:10244` 1.3 Education home — loading
- `14530:10303` 1.4 Education home — can’t load
- `14530:10374` 1.5 Education home — term not started
- `14528:11450` 1.1 Education home — Grade & subjects auto-selected
- `14609:102783` 9.1 Exam timetable

### Student > Grade & subjects

- `14530:10479` 2.1 Change grade & subjects — auto-selected
- `14530:10757` 2.2 Change grade & subjects — custom choice
- `14530:11033` 2.3 Education home — custom grade
- `14530:11276` 2.4 Reset to profile — confirmation
- `14530:11496` 2.5 Grade 12 — sixth form
- `14609:102181` 10.1 Update my subjects — no changes
- `14609:102214` 10.2 Update my subjects — changes made
- `14609:102247` 10.3 Education settings — subjects updated

### Student > Subject & terms

- `14532:11178` 3.1 Subject — Term 1 lessons
- `14532:11326` 3.2 Subject — scrolled: more lessons & other terms
- `14532:11468` 3.3 Subject — filtered by type
- `14532:11614` 3.4 Subject — Term 2 not started
- `14532:11725` 3.5 Subject — no lessons yet
- `14532:11812` 3.6 Lesson options sheet
- `14561:15905` 3.7 Subject — about, syllabus & exams

### Student > Search

- `14532:11958` 4.1 Search — focused
- `14532:12071` 4.2 Search — results
- `14532:12204` 4.3 Search — filter sheet
- `14532:12360` 4.4 Search — no results
- `14532:12447` 4.5 Search — filtered by content type

### Student > Lesson viewer

- `14533:12146` 5.1 Lesson — overview
- `14533:12290` 5.2 Lesson — about, share & questions
- `14533:12421` 5.3 Video part
- `14533:12502` 5.4 Audio part
- `14533:12635` 5.5 Images part
- `14533:12708` 5.6 Article part
- `14533:12751` 5.7 Document part
- `14533:12821` 5.8 Part completed automatically
- `14533:12902` 5.9 Lesson completed
- `14533:13000` 5.10 Lesson — overview (completed)
- `14533:13157` 5.11 Media couldn’t load
- `14533:13206` 5.12 Resume where you left off

### Student > Questions & comments

- `14534:12820` 6.1 Comments — list
- `14534:12960` 6.2 Ask a question — composing
- `14534:13054` 6.3 Replies thread
- `14534:13181` 6.4 Comments — empty
- `14534:13231` 6.5 Posting — optimistic
- `14534:13337` 6.6 Posting — failed
- `14534:13453` 6.7 Comment options — own
- `14534:13580` 6.8 Report a comment
- `14534:13665` 6.9 Comments turned off
- `14534:13767` 6.10 Comment blocked — respectful language

### Student > Share with schoolmates

- `14535:13568` 7.1 Share sheet — choose schoolmates
- `14535:13724` 7.2 Share sheet — 3 selected with note
- `14535:13879` 7.3 Shared — confirmation

### Student > First-time subject selection

- `14612:16949` 8.1 First visit — no subjects yet
- `14612:17001` 8.2 Select subjects — none selected
- `14612:17240` 8.3 Select subjects — 6 selected
- `14612:17480` 8.4 Confirm subjects
- `14612:17786` 8.5 Saving…
- `14612:18088` 8.6 Subjects saved
- `14612:18125` 8.7 Education home — your subjects
- `14612:18151` 8.8 Select subjects — search
- `14612:18234` 8.9 Couldn’t save subjects

### Parent > 1 · Choose a child

- `14626:15882` 1.1 Parent Education — choose a child
- `14626:15957` 1.2 Parent Education — child tapped

### Parent > 2 · Child overview

- `14626:16034` 2.1 Child overview — Malik
- `14626:16150` 2.2 Child overview — scrolled
- `14626:16277` 2.3 Switch child sheet
- `14626:16397` 2.4 Child overview — no subjects yet

### Parent > 5 · Exam timetable

- `14628:17032` 5.1 Exam timetable — Malik
- `14628:17189` 5.2 Exam timetable — nothing scheduled

### Student > Education home (second copy, ids 14815:*)

- `14815:110560` 1.2 Education home — scrolled
- `14815:110902` 1.3 Education home — loading
- `14815:111026` 1.4 Education home — can’t load
- `14815:111120` 1.5 Education home — term not started
- `14815:111326` 1.1 Education home — Grade & subjects auto-selected
- `14815:111417` 9.1 Exam timetable

### Student > Grade & subjects (second copy, ids 14815:*)

- `14815:111447` 2.1 Change grade & subjects — auto-selected
- `14815:112005` 2.2 Change grade & subjects — custom choice
- `14815:112456` 2.3 Education home — custom grade
- `14815:112640` 2.4 Reset to profile — confirmation
- `14815:112750` 2.5 Grade 12 — sixth form
- `14815:113190` 10.1 Update my subjects — no changes
- `14815:113510` 10.2 Update my subjects — changes made
- `14815:113808` 10.3 Education settings — subjects updated

### Student > Subject & terms (second copy, ids 14815:*)

- `14815:114017` 3.1 Subject — Term 1 lessons
- `14815:114285` 3.2 Subject — scrolled: more lessons & other terms
- `14815:114411` 3.3 Subject — filtered by type
- `14815:114620` 3.4 Subject — Term 2 not started
- `14815:114870` 3.5 Subject — no lessons yet
- `14815:115053` 3.6 Lesson options sheet
- `14815:115352` 3.7 Subject — about, syllabus & exams

### Student > Search (second copy, ids 14815:*)

- `14815:115705` 4.1 Search — focused
- `14815:116013` 4.2 Search — results
- `14815:116217` 4.3 Search — filter sheet
- `14815:116434` 4.4 Search — no results
- `14815:116572` 4.5 Search — filtered by content type

### Student > Lesson viewer (second copy, ids 14815:*)

- `14815:116715` 5.1 Lesson — overview
- `14815:117214` 5.2 Lesson — about, share & questions
- `14815:117523` 5.3 Video part
- `14815:117804` 5.4 Audio part
- `14815:118172` 5.5 Images part
- `14815:118463` 5.6 Article part
- `14815:118971` 5.7 Document part
- `14815:119244` 5.8 Part completed automatically
- `14815:119449` 5.9 Lesson completed
- `14815:119752` 5.10 Lesson — overview (completed)
- `14815:120030` 5.11 Media couldn’t load
- `14815:120311` 5.12 Resume where you left off

### Student > Questions & comments (second copy, ids 14815:*)

- `14815:120462` 6.1 Comments — list
- `14815:120678` 6.2 Ask a question — composing
- `14815:121078` 6.3 Replies thread
- `14815:121297` 6.4 Comments — empty
- `14815:121434` 6.5 Posting — optimistic
- `14815:121604` 6.6 Posting — failed
- `14815:121777` 6.7 Comment options — own
- `14815:121901` 6.8 Report a comment
- `14815:122098` 6.9 Comments turned off
- `14815:122298` 6.10 Comment blocked — respectful language

### Student > Share with schoolmates (second copy, ids 14815:*)

- `14815:122585` 7.1 Share sheet — choose schoolmates
- `14815:122901` 7.2 Share sheet — 3 selected with note
- `14815:123183` 7.3 Shared — confirmation

### Student > First-time subject selection (second copy, ids 14815:*)

- `14815:123380` 8.1 First visit — no subjects yet
- `14815:123653` 8.2 Select subjects — none selected
- `14815:123965` 8.3 Select subjects — 6 selected
- `14815:124216` 8.4 Confirm subjects
- `14815:124674` 8.5 Saving…
- `14815:125035` 8.6 Subjects saved
- `14815:125211` 8.7 Education home — your subjects
- `14815:125472` 8.8 Select subjects — search
- `14815:125703` 8.9 Couldn’t save subjects

### Parent > 1 · Choose a child (second copy, ids 14815:*)

- `14815:125994` 1.1 Parent Education — choose a child
- `14815:126011` 1.2 Parent Education — child tapped

### Parent > 2 · Child overview (second copy, ids 14815:*)

- `14815:126030` 2.1 Child overview — Malik
- `14815:126055` 2.2 Child overview — scrolled
- `14815:126080` 2.3 Switch child sheet
- `14815:126109` 2.4 Child overview — no subjects yet

### Parent > 5 · Exam timetable (second copy, ids 14815:*)

- `14815:126123` 5.1 Exam timetable — Malik
- `14815:126148` 5.2 Exam timetable — nothing scheduled

### Sports - For All Users > 1 · Sports list, search, filters & calendar

- `14859:23119` 1.1 Sports — list
- `14859:23150` 1.2 Sports — search focused
- `14859:23180` 1.3 Sports — search results
- `14859:23194` 1.4 Sports — no results
- `14859:23206` 1.5 Sports — filter sheet
- `14859:23257` 1.6 Sports — filtered
- `14859:23283` 1.7 Sports — calendar view
- `14859:23368` 1.8 Sports — loading
- `14859:23392` 1.9 Sports — error / offline

### Sports - For All Users > 2 · Match details

- `14859:23408` 2.1 Match details — top
- `14859:23431` 2.2 Match details — bottom (not joined)
- `14859:23475` 2.3 Match details — bottom (joined)
- `14859:23522` 2.4 Match details — reactions & comments
- `14859:23563` 2.5 Comments — composing
- `14859:23604` 2.7 Comments — empty

### Sports - For All Users > 3 · Join / cancel RSVP

- `14859:23643` 3.1 Join — confirm sheet
- `14859:23672` 3.2 Join — success
- `14859:23699` 3.3 Join — add to calendar prompt
- `14859:23732` 3.4 Cancel RSVP — confirm sheet
- `14859:23765` 3.5 Cancel RSVP — result
- `14859:23789` 3.6 Join — error

### Sports - For All Users > 5 · Donate to the team

- `14859:23815` 5.1 Donate — form
- `14859:23860` 5.2 Donate — form bottom
- `14859:23905` 5.3 Donate — custom amount
- `14859:23950` 5.4 Donate — payment method sheet
- `14859:24004` 5.5 Donate — processing
- `14859:24049` 5.6 Donate — success
- `14859:24068` 5.7 Donate — payment failed

### Sports - For All Users > 4 · Participants (who’s going)

- `14859:24084` 4.1 Participants — not joined
- `14859:24115` 4.2 Participants — joined
- `14859:24146` 4.3 Participants — search
- `14859:24158` 4.4 Participants — empty
- `14859:24169` 4.5 Participants — loading
- `14859:24211` 4.6 Participants — decline sheet

### Sports – Multi-day sport (Mobile)

- `14889:27110` S1 Sports — list (multi-day sport as one card)
- `14889:27268` S2 Sport detail — overview (multi-day)
- `14891:27496` S3 Sport detail — schedule (Day 1)
- `14891:27574` S4 Sport detail — schedule (Day 3 · finalists TBD)
- `14891:27698` S5 Match sheet (tap a match)
- `14891:27781` S6 Sport detail — single team (sessions)
