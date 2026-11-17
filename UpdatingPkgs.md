# Updating the applications in pkgs

NOTE: For the instructions below the Osu page is used as the example but _should_ apply to any of the pkgs

1. Go to the release page and copy the sha next to the application you want. In my case I want the 2026.1117.0 app image. So my sha is:
   sha256:4ebbcb5b581c036f16785500af5c8d13ad1e6d93196fd36be8f245c2a0ea1d2d

2. Then run `nix hash convert --hash-algo sha256 --to sri {hashHere}` to convert the sha to a sri. it should still start with sha256. In my case it's:
   sha256-TrvLW1gcA28WeFUAr1yNE60ebZMZb9Nr6PJFwqDqHS0=

3. Then open up the pkg in vim and update both the version and the hash(es)

4. Run nrs
