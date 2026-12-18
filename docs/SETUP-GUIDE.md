# Setting up your writing workspace

This guide sets up a private writing workspace where an AI assistant interviews you, drafts in your voice, and learns from your edits. Everything runs in your web browser or on your phone, with nothing to install. Setup takes about 20 minutes.

It works with either of two AI subscriptions you may already have:

- **ChatGPT** (a paid plan such as Plus), using its built-in tool called **Codex**
- **Claude** (a paid plan such as Pro), using its built-in tool called **Claude Code**

Pick whichever you already pay for. The steps are the same except for step 4.

You’ll need a laptop or desktop web browser for setup, your AI login, and an email address you check. Afterward, your phone works too.

This is an early, free tool, and you’re one of its first users. Expect a rough edge or two. If something looks different from what’s described here, tell Sam: that’s exactly the feedback he’s after.

## Step 1: Create a free GitHub account

GitHub is where your workspace lives: a private filing cabinet that keeps every version of everything you write. The free account is all you need. Skip this step if you already have one.

1. Go to **github.com** and click **Sign up**.
2. Enter your email address, choose a password, and pick a username.
3. GitHub emails you a code. Type it in where it asks. You may also get a short puzzle to prove you’re a person.
4. Skip any survey questions, and choose the free option if it offers a paid plan or trial.

## Step 2: Make your private copy

1. While signed in to GitHub, go to **github.com/sammcafee/authoring-engine**.
2. Click the green **Use this template** button, then **Create a new repository**. (“Repository” is GitHub’s word for a project folder.)
3. Give it a name, for example **my-writing**.
4. Choose **Private**. This keeps your writing closed to the public.
5. Click **Create repository**.

You’ll land on a page full of technical-looking file names. You don’t need to understand them; the AI does the work in there.

**Turn on updates.** Still on your workspace’s page, click **Settings**, then **Actions**, then **General**. Under **Workflow permissions**, tick **Allow GitHub Actions to create and approve pull requests**, and click **Save**. This lets the system send you its own improvements as they come out.

## Step 3: Invite Sam (optional)

If you’d like Sam to be able to look when something goes wrong, invite him. You can remove him any time, and he won’t look without asking.

1. On your workspace’s page, click **Settings** (the last tab along the top; on a phone, swipe the tabs sideways to find it).
2. Click **Collaborators**, then **Add people**.
3. Type **sammcafee**, select him, and add him.

## Step 4: Connect your AI to your workspace

Follow the route for the subscription you have.

### If you use ChatGPT

1. Go to **chatgpt.com/codex** and sign in with your usual ChatGPT account. If it offers a choice between **cloud** and a download, choose **cloud**.
2. Codex asks you to connect GitHub. Click to connect.
3. GitHub asks which repositories Codex can use. Choose **Only select repositories**, pick your workspace, and approve.
4. If Codex asks you to create an “environment,” pick your workspace and accept the defaults.

**Keep your writing out of model training.** By default, ChatGPT may use your conversations, including Codex, to train its models. Your drafts are unpublished, so you’ll probably want this off: click your profile icon, then **Settings**, then **Data controls**, and turn off **Improve the model for everyone**. In Codex’s own settings, also make sure **Include environments** is off.

### If you use Claude

1. Go to **claude.ai/code** and sign in.
2. Claude asks you to connect GitHub. Click to connect.
3. GitHub asks which repositories Claude can use. Choose **Only select repositories**, pick your workspace, and approve.
4. If Claude asks you to set up an “environment,” accept the defaults.

It’s worth checking your Claude privacy settings too, so you know how your conversations are handled.

### For both

While connecting, you should only see GitHub sign-in screens. If anything asks you to sign in to, or create, a new ChatGPT or Claude account partway through, stop and close it. That’s how people end up stuck in a second, empty account. If it happens anyway, sign out, open a different browser, and sign back in to your usual account.

## Step 5: Your first session

Every session happens in a conversation with your workspace selected. In Codex, choose your workspace from the selector beside the message box. In Claude Code, choose it when you start a new session. If you just open an ordinary ChatGPT or Claude chat instead, you’ll get generic help that doesn’t use the system or save anything.

1. With your workspace selected, type: *Set up my workspace.* It takes a few minutes, may ask permission to look through your files (that’s normal), and tells you what it did.
2. Save that setup (see **Saving your work** below).
3. Start a new conversation, again with your workspace selected, and type: *Interview me about my book.*

A good interview announces four parts and asks one question at a time, starting with the heart of your book. If instead it hands you a list of generic brainstorming questions, it isn’t using the system: start a new conversation with your workspace selected and ask again.

Answer the way you’d talk to an editor, as long or short as you like. You make every call. It won’t decide anything about your voice or your book without asking.

**Your own writing helps, but it’s optional.** If you have articles, chapters, or posts you’ve written, they help it sound like you. On your workspace’s page in GitHub, click **Add file**, then **Upload files**, drag them in, and click **Commit changes** (GitHub’s word for save). Then tell it: *Learn my voice from the writing I just uploaded.* You can do this any time.

## Day to day

Open your workspace (chatgpt.com/codex or claude.ai/code on a laptop, or the Codex or Claude Code section of the phone app), start a conversation, and say what you want in plain words:

| To do this | Say something like |
| --- | --- |
| Keep working on the book by being interviewed | *Let’s keep going with my interview.* |
| Draft a chapter, post, or article | *Draft the next chapter.* |
| Teach it from the changes you made to a draft | *Learn from my edits.* |

Replies can take a minute. That’s normal: it’s reading your files before it answers.

**Saving your work.** Each conversation’s work stays separate until you save it. At the end of every session, say *save my work and open a pull request*, or click the button that creates one (it may say **Create PR**). Open the link it gives you on GitHub, click **Merge pull request**, then **Confirm merge**. Do this before your next session, so the next conversation picks up where you left off.

**Editing a draft.** Tell it what to change (*cut the second paragraph*, *this sounds too formal*), or open the draft on GitHub, click the pencil icon, edit, and click **Commit changes**. Every so often, say *learn from my edits* so the next draft starts closer to how you write.

**By voice.** Codex and Claude Code don’t take voice, but the regular ChatGPT and Claude apps do. Ask Sam if you’d like to be interviewed by voice and bring the answers into your workspace.

## Checkup

If you’re not sure your work is being saved, or something seems off, paste this into a conversation with your workspace selected. It only looks; it doesn’t change anything.

```
Run a checkup on my writing workspace. Don't change, save, or commit anything. Only look and report back.

Check these, and for each one tell me in plain words whether it's fine, needs attention, or is missing:

1. Which repository you're working in, and whether you can save changes to it from this conversation (by committing or opening a pull request), or only read it.
2. Whether the workspace has been set up: a config folder exists, and the sample posts are gone.
3. Whether you can find the writing skills (interview, draft, learn, bootstrap-voice, ingest) and read their instructions.
4. Whether you can run the voice check (tools/voice-gate.py) here.
5. What my interview has saved so far: book/00-interview-notes.md, book/BOOK-BRIEF.md, book/CHAPTER-MAP.md, and RESUME.md. For each, say whether it exists and roughly how much is in it.
6. Whether a voice profile exists yet (the voice/profile folder).
7. Whether any pull requests are open and waiting for me to merge.

Then give me a short summary: what's working, what isn't, and the one thing I should do next. No jargon. If something is broken, tell me what to say to fix it, or tell me to ask Sam.
```

## If you get stuck

A screenshot of what you’re looking at is the fastest way to get help. Things that are normal and not a sign anything is wrong:

- GitHub and your AI ask you to sign in or approve access more than once during setup.
- It asks you questions before it writes. That’s by design: your voice, your calls.
- A draft fails a “voice check.” It has caught phrases that sound machine-written, and it fixes them before you see the draft.
- A reply takes a minute or two.
- Now and then a pull request called **Engine update** appears in your workspace. That’s an improvement to the system itself, and it never touches your writing. Merge it like any other.

Everything saved in your workspace keeps its full history, so a mistake can always be undone.
