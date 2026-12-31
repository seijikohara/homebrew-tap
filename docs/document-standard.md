# Document standard

The standard is for authors who change a document of the tap or of its [apps](../README.md#apps).

- **Documents:** The standard applies to `README.md`, `CONTRIBUTING.md`, the files in `docs`, and the notes of a release.
- **Language:** The documents use American English. The documents of Kasane use Japanese in the plain form (常体).

## Sentences

- **One fact:** Write one fact in each sentence.
- **Length:** Use at most 25 words in a sentence, or 60 characters in Japanese.
- **Voice:** Use the active voice and the present tense. Address the reader as "you". Use the imperative in steps.
- **Nouns:** Repeat the noun instead of a demonstrative, such as `this`, `those`, `here`, `これ`, or `その`.
- **Pronouns:** Use `it`, `they`, and their forms only for a noun in the same sentence, and only if exactly one noun fits.
- **Facts:** State facts and measured values. Do not state an opinion, such as `easy`, `fast`, or `powerful`.
- **Conditions:** Write the condition or the number instead of a guess, such as `probably` or `usually`.
- **Terms:** Use one term for one thing in all documents of an app.
- **Examples:** Write the complete list, or two examples after `such as`, instead of `etc.`

| Before | After |
| --- | --- |
| This page explains the settings. | The page explains the settings. |
| It works in all apps. That includes the Finder. | The shortcut works in all apps, also in the Finder. |
| The app usually finds a device very fast. | The app finds a device within 2 seconds. |
| A nightly build has no version, so `brew upgrade` skips it. | `brew upgrade` skips a nightly build, because the build has no version. |

## Form

The documents use [GitHub Flavored Markdown](https://github.github.com/gfm/).

| Content | Form |
| --- | --- |
| Explanation with three or more facts | List with items of the form `- **Label:** Fact.` |
| Explanation with one or two facts | Paragraph with at most two sentences |
| Goals and actions, settings and effects, problems and solutions | Table |
| Steps in a fixed order | Numbered list with one action in each step |
| Reference that most readers skip | `<details>` |
| Flow or states with three or more steps, for developers | Mermaid diagram |
| Key | `<kbd>` |
| Name in the user interface | Bold |
| Command, path, or value | Code |

- **Headings:** Write headings in sentence case and without a skipped level. Start the heading of a task with a verb.
- **Links:** Give a link the name of its target.
- **Images:** Describe the content of an image in its `alt` text.
- **Code blocks:** Give each code block a language.

An alert contains the content that a reader must not miss.
Use at most one alert in each section:

| Alert | Content |
| --- | --- |
| `> [!NOTE]` | A condition or a limit of the section |
| `> [!TIP]` | A shorter way |
| `> [!IMPORTANT]` | A condition for success |
| `> [!WARNING]` | A risk for security or privacy |
| `> [!CAUTION]` | An action that destroys data or that nobody can undo |

## Content

- **Reader:** The first sentence of a document names the reader or the subject.
- **README:** `README.md` describes what the app does for its user. Technical elements, such as the programming language and the libraries, belong in `CONTRIBUTING.md`.
- **Description on GitHub:** The description of a repository follows the rule for the README.
- **Restrictions:** Name the reason of a restriction in the same list item.
- **Current behavior:** Describe the current behavior, and leave out the history of a change.
- **Checked statements:** Write only statements that you checked in the code or measured.

## Order of a README

1. Name, one-sentence description, and links to the sections
2. Image, and a list of the features
3. `Install`
4. `First steps`
5. Sections of the app, such as `Privacy` and `Performance`
6. `Limits`
7. `Prior art`
8. `License`
