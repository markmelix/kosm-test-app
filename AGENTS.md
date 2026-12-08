# Coding Guidelines

- Do not add comments to code. Preserve existing comments.
- Prioritize readability. Use simple, direct constructs and avoid unnecessary complexity.
- Arrange functions so the file reads from top to bottom. Put the entry point first, then the helpers in the order the reader encounters them.
- Make each call clear on its own. Use names that show what an operation does and named variants when a boolean would hide the choice.
- Avoid high cyclomatic complexity and nested loops. Move complex logic into related functions and modules.
- Keep functions short. Extract a helper when its name explains a whole step. Keep related lines together when that makes the code easier to follow.
- Leave a blank line between all distinct code elements, including declarations, definitions, and logical blocks.
- Write code and user-facing text in the application in English.

