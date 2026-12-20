# Start Rattlings on Agent 37

This page takes you from nothing to your first Rattle exercise in about ten minutes, with only a browser. Rattle only runs on x86-64 Linux, so the course runs on a Linux machine that you rent from [Agent 37](https://www.agent37.com).

> [!NOTE]
> Agent 37 is a paid service. Neither it nor Rattle's authors have any part in Rattlings, and the compiler that the setup fetches is an unofficial build of Rattle's. Prices, the dashboard and SSH are described as Agent 37's docs gave them on 2026-12-19. If something differs, please [open an issue](https://github.com/fkodom/rattlings/issues).

## 1. Create a machine

1. Sign up at [agent37.com/dashboard/cloud](https://www.agent37.com/dashboard/cloud). When this was written, adding a card gave a one-time credit of $5 and charged nothing.
2. Create an instance, which is Agent 37's word for a machine, with these settings:

   | Setting | Choose |
   |---|---|
   | Template | `agent37-base` |
   | Size | 4 vCPU and 8 GB of memory |
   | Disk | 20 GB. The course takes about 12 GB, and the smallest size can't have more. |
   | Auto-sleep | On, so that you pay only for the disk while you are away |

3. Open the instance's terminal from the dashboard.

   **Or connect over SSH**, to work in your own terminal or editor. That needs Node.js 20 or later on your computer, and an API key from the dashboard's [API keys](https://www.agent37.com/dashboard/cloud/api-keys) page. On your computer, once:

   ```sh
   npm install -g agent37     # Agent 37's command-line tool
   agent37 ssh setup          # asks for the API key, and registers your SSH key
   ssh node@ID.agent37.app    # ID is the instance's id, the first part of https://ID.agent37.app
   ```

   - **Log in as `node`**, as above, and not as `root`, which the setup makes the default.
   - **In VS Code**, install the extension Remote - SSH, run **Remote-SSH: Connect to Host**, and enter `node@ID.agent37.app`.
   - **Keep the API key to yourself.** The setup saves it in `~/.config/agent37/config.json`, and it controls every instance in your Agent 37 account, and the money in it.
   - **Close the connection when you finish**, VS Code's window too. While it is open, the instance stays awake and bills.

## 2. Set up the course

Type `whoami` in the terminal. If it prints `root`, type `su - node`. Your work has to go in the home folder of the user `node`, since only that folder is on the instance's disk.

Then paste this, and press Enter:

<!-- setup -->
```sh
cd ~
git clone https://github.com/fkodom/rattlings.git
echo 'export RATTLE_HOME="$HOME/rattle"' >> ~/.bashrc
echo 'export RATTLE_HOME="$HOME/rattle"' >> ~/.profile
export RATTLE_HOME="$HOME/rattle"
cd rattlings
tools/setup.sh
./rattlings
```

This fetches the course and Rattle's source. It downloads Rattle's compiler, the proofs of its library already checked, and Bazel's launcher, about 350 MB in all, and checks each against a SHA-256 sum. Then it checks the first exercise. It takes about two minutes, and ends like this:

```text
error: expected `;`
  --> exercises/00_intro/intro1/src/main.rt:16:5
   |
16 |     println!("I'm ready to prove things.");
   |     ^^^^^^^

intro1 doesn't build yet. Read the first error above, or try: ./rattlings hint intro1
```

That's the first exercise, which is handed to you with a mistake in it.

## 3. Do the exercises

Each exercise is a small program with something wrong or missing. In Rattle, a program builds only once the compiler has proved it, so an exercise is done when it is proved. Open the first one:

```sh
nano exercises/00_intro/intro1/src/main.rt
```

Read the comments, and fix what the `TODO` says. Save with Ctrl+O and then Enter, and close the editor with Ctrl+X. Then check again:

```sh
./rattlings
```

| Command | What it does |
|---|---|
| `./rattlings` | Checks the first exercise that you haven't finished |
| `./rattlings hint NAME` | Shows an exercise's hint, as in `./rattlings hint intro1` |
| `./rattlings list` | Lists the exercises, and which of them are done |
| `./rattlings reset NAME` | Puts an exercise back as it was |

If a hint isn't enough, `solutions/` has every exercise solved. If you know Rust, the README lists [30 exercises that you can skip](../README.md#already-know-rust).

## Coming back

Open the instance in the dashboard, or connect with `ssh node@ID.agent37.app`. Either wakes it in a few seconds. In the dashboard's terminal, type `su - node` if `whoami` says `root`. Then:

```sh
cd ~/rattlings
./rattlings
```

## What it costs

On 2026-12-19, this machine cost about 1.5 cents an hour while awake, and $1.60 a month for its disk while asleep. An hour a day for a month comes to about $2. Without auto-sleep it costs about $10 a month, so if it's off, stop the instance in the dashboard when you finish for the day. Delete the instance when you are done with the course: that ends its bills, and deletes your work.

## A coding agent as a tutor

This is optional. Create the instance from the template `agent37-claude-code` or `agent37-codex` instead, with the same settings, and set up as above. The agent runs on your own account with Anthropic or OpenAI. Sign it in once, as the user `node`, with `claude auth login` or `codex login --device-auth`. Then run `cd ~/rattlings`, start `claude` or `codex`, and give it this:

```text
I'm learning Rattle with the course in this folder, Rattlings, and I do the exercises myself.
Before you explain any Rattle, read .agents/skills/rattle/SKILL.md and .agents/skills/antt/SKILL.md:
Rattle isn't Rust. When I ask, explain what an error or an open goal from ./rattlings means, and
point me to the part of Rattle's guide, $RATTLE_HOME/rattle/docs/GUIDE.md, that covers it.
Don't read solutions/, and don't edit an exercise, unless I ask you to.
```

## If something goes wrong

- **`set RATTLE_HOME to where your checkout of Rattle is`**: the terminal is `root`. Type `su - node`.
- **`No space left on device`**: the setup ran as `root`. Delete the instance, and set up a new one as `node`.
- **A download failed**: run `tools/setup.sh` again.
- **The terminal stops answering**: the instance went to sleep. Reload the page.
- **Anything else**: [open an issue](https://github.com/fkodom/rattlings/issues), and paste what the terminal printed.

<details>
<summary>If the dashboard doesn't offer these settings, create the instance with Agent 37's API</summary>

Make an API key in the dashboard, under [API keys](https://www.agent37.com/dashboard/cloud/api-keys). Then run this on your own computer, and the instance shows up in the dashboard:

```sh
export AGENT37_API_KEY=sk_live_...   # your key
curl -sS -X POST https://api.agent37.com/v1/instances \
  -H "Authorization: Bearer $AGENT37_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "template": "agent37-base", "name": "rattlings", "auto_sleep": true,
        "resources": { "cpu": 4, "memory": 8, "disk": 20 } }'
```

</details>
