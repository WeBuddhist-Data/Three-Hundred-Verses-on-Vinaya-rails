# Task: extract the structural divisions (sa bcad) stated by the text itself (part X = your letter)

Text: Shakyaprabha's auto-commentary (Prabhavati, 'od ldan) on the 'Three Hundred Verses' on novice vows, Tibetan (D4125).
Folder: C:/Users/LENOVO/Obside/Three-Hundred-Verses-on-Vinaya-rails/0-INBOX/temp/TOC-odldan/
Input: X-text.txt ("L<source line><TAB>text"). Output: out-X.tsv. No python/node (use Read, grep, perl). NEVER edit anything under 1-SOURCES. Edit nothing except your own out-X.tsv (temporary helper files: your scratchpad). Do not open other vaults.
Parts: A = chapter 1 with the opening (L1-442), B = chapter 2 (L443-1040), C = chapters 3-8 (L1041-1550), D = chapters 9-15 (L1551-end).

## The user's rule (most important)
We are making a table of contents (dkar chag / TOC tree). Examine the text's own sa bcad carefully. If the text has no sa bcad for something, DO NOT create it. Every entry must be a division that THIS TEXT ITSELF states, in its own words. Never supply names from your own knowledge, the root text file, or other commentaries. Fewer entries are better than one invented entry.

## What counts as a stated division
1. Chapter closing colophons (...རྫོགས་སོ།།).
2. The text's own enumerations ("X is twofold/threefold..." followed by the items) when the text then actually takes the items up in turn, so they structure the exposition.
3. The text's own announcements that a topic now begins ("ད་ནི་X བཤད་པར་བྱའོ", "X བརྗོད་པར་བྱ་སྟེ", "X་དབང་དུ་བྱས་ནས", "X་གང་ཞེ་ན" opening a new topic) and closing statements that a topic is finished ("X བཤད་ཟིན་ཏོ", "ཞར་ལ་འོངས་པ་རྫོགས་སོ" closing a named digression, etc.).
Do NOT list: doctrinal enumerations or definitions that do not organise the exposition (e.g. kinds of something mentioned inside a gloss), quoted scripture lists, objections and replies, or word-by-word glosses of verses.

## Nesting
Level 1 = the 15 chapters and, only if the text itself names them, the opening part before chapter 1's first topic and a concluding part. Level 2, 3, ... = divisions inside, nested only as the text's own statements show (what enumerates what). Give entries in text order, including your part's chapter entries.

## Title rule
The title is a phrase copied EXACTLY (verbatim contiguous substring of one line) from the text, normally from the statement in your evidence column: the topic's name as the text writes it (drop the surrounding "ད་ནི ... བཤད་པར་བྱ་སྟེ"). Do not reword, join separate pieces, or add particles. No final shad in the title column.
Chapter entries: use the colophon wording if it names the topic (e.g. from "...ལས་སྲོག་གཅོད་པ་སྤོང་བ་སྟེ་དང་པོ་རྫོགས་སོ" the title "སྲོག་གཅོད་པ་སྤོང་བ་སྟེ་དང་པོ"). If the colophon gives only the ordinal (e.g. "བསླབ་པའི་གཞི་གཉིས་པ..."), check whether the commentary itself gives a fuller contiguous name for this chapter (with the training-base ordinal or in its opening announcement) and use that; otherwise use the colophon wording. Say in the note which you did. Level-1 rows: put the line where the chapter BEGINS in column 3.

## Output: out-X.tsv, UTF-8, tab separated, no header, rows in text order
level <TAB> title <TAB> L<line where that division's discussion BEGINS> <TAB> L<line of the statement> <TAB> evidence: verbatim quote of 20-120 characters from that statement line, containing the title <TAB> confidence H/M/L <TAB> short note (may be empty; write "member" first for individual items of a counted set)
H = the text explicitly states this as a division; M = clearly a topic the text names, but its place in the hierarchy is judged; L = doubtful.

Read the WHOLE of X-text.txt (in pages; lines are long, so use small page limits if a read is truncated). Do not build the list from keyword search alone. Then run (in the folder): perl check.pl X   and fix until errors 0.

Final reply (short): row count and H/M/L, how this text states its divisions (2-3 sentences), the doubtful places (at most 10), possible typos noticed, and state plainly whether you read the whole file.
