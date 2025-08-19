todos:

- Feed UI changes (now)
  * Header: circle avatar placeholder + placeholder username.
  * Image: full-width, shimmer skeleton until loaded.
  * Action bar: heart toggle.
  * Caption: **username** bold + caption text below image.
  * Timestamp: “x min/h ago” format under caption.

- Styling
  * Font: Roboto/SF Pro.
  * Colors: white bg, black username, gray timestamp.
  * Padding: \~8px.

- Next (after)
  - auth
    - error handling
      - render user facing error msg (current: dumps response json)
        - eg: login attempts to unverified emails should render appropriate msg
      - prompt users to complete email verification after registeration
  * Registration: input for username + profile picture upload.




notes:
- currently, user emails are not verified for account creation - fix this



RESUME HERE:
 - start by removeing the firebase deps - DONE
 - remove firebase creds/file - DONE
 - move supabase creds to .env - DONE
 - double check files before commit
 - prep and push the commit
 - setup registration without username and profile pic
 - finalise the login feature...
 - screenshot things
 - add images to readme...