# Tree Cleanup

A small terminal app that cleans the names of a folder and everything inside it.

- replaces `_` with spaces
- removes extra spaces
- removes any text you choose (optional)
- keeps file extensions

`example_file_name_STRING_TO_REMOVE.mp3` -> `example file name.mp3`

## Usage

You need Ruby 2.5 or newer. No gems required.

```
ruby clean.rb FOLDER [TEXT_TO_REMOVE]
```

Examples:

```
ruby clean.rb my_folder
ruby clean.rb my_folder "string_to_remove"
```

The app shows a preview and asks before it renames anything.

## Notes

- There is no undo, so check the preview.
- The text to remove is case-sensitive.
- Hidden files (like `.gitignore`) are not changed.
- If the new name already exists, the item is skipped.
