# Translate Offline

## Git

This is a solo project with one long-lived branch: `main`.

### Day to day
- Small fixes are committed straight to `main`.
- Big work goes on a short-lived feature branch off `main` (for example `feature/camera-history`). Merge it back into `main` when it's done and delete the branch.
- Push `main` (and any new tags) to GitHub (`origin`) at the end of each session.

### Tagging App Store submissions
- Every build submitted to the App Store gets an annotated tag at the exact commit that was built, named `<platform>/<version>`: `ios/1.0`, `mac/1.0.3`, and so on.
- Commit everything the build needs (version and build number included) before building, so the tagged commit matches what was uploaded.
- The tag message names the version and build and the upload date, for example:

  ```
  git tag -a mac/1.4 -m "Mac 1.4 (build 10)" -m "Uploaded to App Store Connect on 2026-12-01."
  ```

- If the tagged commit and the ones just before it only changed the App Store listing or docs, say so in the message and name the commit the app's code matches.
- TestFlight-only builds that are never submitted are not tagged.
- Push tags with `git push origin --tags` (or `git push origin <tag>`).

### Hotfixes for a released version
For a critical bug in a released version, when `main` already has unreleased work:

1. Branch from the release tag: `git switch -c hotfix/ios-1.1.1 ios/1.1`
2. Fix the bug and bump the version and build number on that branch.
3. Build, submit, and tag the submitted commit (`ios/1.1.1`).
4. Merge the branch into `main`: `git switch main && git merge hotfix/ios-1.1.1`
5. Delete the branch, then push `main` and the tag.

### Past releases
The Mac releases 1.0 through 1.3 were tagged after the fact by matching each App Store Connect upload time to the last commit before it. `mac/1.0.1` is approximate: its version bump was never committed.
