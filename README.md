Artist Compiler & Manual Reviewer

A lightweight Ruby tool that helps you scrape, merge, deduplicate, and manually review Spotify artists for a personal “blocked / allowed” system. Since Spotify does not provide a public API to block artists, this project focuses on manual curation, keeping the workflow fast and organized.

------------------------------------------------------------
What This Tool Does
------------------------------------------------------------

- Import multiple artist CSVs scraped from the browser
- Merge them into one clean list
- Remove duplicates (keyed by URL)
- Exclude artists already in your allowlist/blocklist
- Provide a CLI to manually review each artist:
  - Press "a" to allow
  - Press "b" to block
  - Press "o" to open the artist page in your browser
  - Press Enter to skip
- Automatically update allowed_artists.csv and blocked_artists.csv

------------------------------------------------------------
Project Structure
------------------------------------------------------------

artist_compiler/
  main.rb
  settings.rb
  cli.rb
  lib/
    artist.rb
    csv_loader.rb
    list_compiler.rb
    classifier.rb
    browser_opener.rb
  data/
    scrapped_artists/
    blacklists/
      allowed_artists.csv
      blocked_artists.csv
    final_list.csv
  scripts/
    update_allowed.rb
    update_blocked.rb
    interactive_classify.rb
  other_stuff/
    browser_scraper.js
  README.md

------------------------------------------------------------
How the Workflow Works
------------------------------------------------------------

1. Use the browser scraper to extract raw artists from Spotify pages.
2. Save the CSVs into data/scrapped_artists/.
3. Run the compiler to generate a clean final_list.csv.
4. Use the CLI to manually review each artist.
5. Updated allowlists/blocklists affect future compilations automatically.

------------------------------------------------------------
Installation
------------------------------------------------------------

Requirements:
- Ruby 3.0+
- macOS, Linux, or Windows
- No additional gems required

------------------------------------------------------------
1. Scrape Artists Using the Browser Tool
------------------------------------------------------------

Open DevTools → Console → paste the contents of:
other_stuff/browser_scraper.js

It will:
- collect all artist links on the page
- remove duplicates
- sort them alphabetically
- download a CSV such as: artists_af82k3d0.csv

Move that CSV into:
data/scrapped_artists/

You can add as many CSVs as you want.

------------------------------------------------------------
2. Build the Final Merged List
------------------------------------------------------------

Run:

ruby main.rb

This creates:
data/final_list.csv

The compiler:
- merges all scrapped CSVs
- removes duplicates (based on URL)
- excludes artists already allowed or blocked

Example output:
Generated 154 artists into final_list.csv

------------------------------------------------------------
3. Review Artists via CLI
------------------------------------------------------------

Run:
ruby cli.rb

You will see:

1) Manual review (terminal)
2) Manual review + open artist in browser
3) Update allowed/blocked
4) Rebuild final list

------------------------------------------------------------
Manual Review Mode
------------------------------------------------------------

Choose option 1.

For each artist:

Artist: Zezim do Acordeon
URL: https://open.spotify.com/artist/123abc

[a] allow
[b] block
[o] open in browser
[enter] skip
>

Keys:
- "a" → add to allowed_artists.csv
- "b" → add to blocked_artists.csv
- "o" → opens the artist page in your browser
- Enter → skip

Artists you classify are removed from the current session to prevent duplicates in the loop.

------------------------------------------------------------
4. Update Lists Manually
------------------------------------------------------------

Add an artist to the allowlist:

ruby scripts/update_allowed.rb

Add an artist to the blocklist:

ruby scripts/update_blocked.rb

Each script asks:

Artist URL:
Artist name (optional):

------------------------------------------------------------
How Deduplication Works
------------------------------------------------------------

Artists are considered unique by URL.
Names are allowed to be blank or inconsistent.
This ensures stability across scrapes.

------------------------------------------------------------
How Blacklists Are Applied
------------------------------------------------------------

The compiler removes any artist whose URL exists in:
- allowed_artists.csv
- blocked_artists.csv

This keeps final_list.csv focused only on pending decisions.

------------------------------------------------------------
Future Ideas
------------------------------------------------------------

This README describes the Phase 1 manual review system.

Possible future expansions:
- Extract genres and top tracks automatically from artist pages
- Browser automation with Selenium
- Auto-generate review prompts (name, genre, songs)
- Human-in-the-loop blocking workflow
- Dashboard or UI

When ready, say:
"Let's start planning the Selenium version."

------------------------------------------------------------
End of README
------------------------------------------------------------
