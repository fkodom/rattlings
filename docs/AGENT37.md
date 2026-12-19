# Start Rattlings on Agent 37

This page takes you from nothing to your first Rattle exercise in about ten minutes, on a machine in the cloud. It works whatever computer you have, since all you need on yours is a browser.

Rattle only runs on x86-64 Linux, and building its compiler takes hours. [Agent 37](https://www.agent37.com) rents out Linux machines that keep their files, and Rattlings has [an unofficial build](../README.md#what-the-setup-does) of the compiler. So you rent one of their machines, and a script puts Rattle, the compiler and the course on it.

> [!NOTE]
> Agent 37 is a paid service of its own, and neither it nor Rattle's authors have any part in Rattlings. The prices and the dashboard below are as Agent 37's docs described them on 2026-12-19. A workflow of this repository runs the commands of this page on Agent 37's own image, but nobody has yet clicked through the dashboard from a new account. If a label or a price differs from what you see, please [open an issue](https://github.com/fkodom/rattlings/issues).

## 1. Make an account

Sign up at [agent37.com/dashboard/cloud](https://www.agent37.com/dashboard/cloud). Agent 37 has two dashboards: one for personal agents, and **Cloud**, for machines that you configure yourself. Use Cloud, since a personal agent's free machine has too little disk for Rattle.

When this was written, adding a card gave a one-time credit of $5 and charged nothing. That pays for a couple of months of this course at an hour or so a day; see [what it costs](#what-it-costs).

## 2. Create an instance

An instance is Agent 37's word for one of their machines. Create one in the dashboard with these choices:

| Choice | Pick | Why |
|---|---|---|
| Template | `agent37-base` | A plain Linux machine with a terminal in the browser. It has `git`, `curl`, `xz` and `gcc`, which the setup needs, and the editors `nano` and `vim`. |
| Size | 4 vCPU and 8 GB of memory | The smallest size, 2 vCPU and 4 GB, has memory enough, but its disk stops at 12 GB. |
| Disk | 20 GB | The course takes 9 GB once it is set up, and about 12 GB by its end. |
| Auto-sleep | On | The instance sleeps when you leave it, and then you pay for its disk alone. Without it, it bills for every hour of the month. |

Leave everything else as it is. If you'd rather create the instance from your own terminal, see [with Agent 37's API](#with-agent-37s-api) at the end.

## 3. Open its terminal, as the user `node`

Open the instance's terminal from the dashboard. Then type this, and press Enter:

```sh
whoami
```

If it prints `root`, type `su - node` and press Enter. The dashboard's terminal starts as `root`, but your files belong in the home folder of the user `node`, `/home/node`, since only that folder is on the instance's disk. Whatever goes elsewhere shares a smaller space of 10 GB, which the course would overflow.

If `whoami` prints `node`, you are there already.

## 4. Set up the course

Paste these lines into the terminal, and press Enter:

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

Line by line, they:

1. Go to your home folder.
2. Fetch the course into `~/rattlings`.
3. Tell every terminal that you open later where Rattle is to be: in `~/rattle`. The setting is named `RATTLE_HOME`. The terminal reads `~/.bashrc`, and `su - node` reads `~/.profile`.
4. Tell this terminal too.
5. Run `tools/setup.sh`. It clones Rattle into `~/rattle` and downloads about 350 MB: the unofficial compiler, the proofs of Rattle's library already checked, and [Bazelisk](https://github.com/bazelbuild/bazelisk), which runs Rattle's builds. It checks every download against a SHA-256 sum written in the script. This takes about a minute.
6. Run `./rattlings`, which checks the first exercise. The first time, that takes about two minutes, since it also sets up Rattle's library. After that, a check takes seconds.

It should end like this:

```text
error: expected `;`
  --> exercises/00_intro/intro1/src/main.rt:16:5
   |
16 |     println!("I'm ready to prove things.");
   |     ^^^^^^^

intro1 doesn't build yet. Read the first error above, or try: ./rattlings hint intro1
```

That isn't a problem with the setup. It is the first exercise, which is handed to you with a mistake in it.

## 5. Do the first exercise

Every exercise is a small program with something wrong or missing, and you edit it until it builds. In Rattle, a build passes only once the compiler has proved the program, so that is what "done" means here. Open the first one:

```sh
nano exercises/00_intro/intro1/src/main.rt
```

`nano` is an editor that runs in the terminal. Move around with the arrow keys and type as usual. Its keys are listed at the bottom of the screen, where `^` means Ctrl: Ctrl+O saves (press Enter to confirm the name), and Ctrl+X closes the editor.

Read the comment at the top of the file, and the `TODO` comment, which says what to fix. Fix it, save, close `nano`, and check again:

```sh
./rattlings
```

When an exercise passes, `./rattlings` says so and names the next one. Stuck? `./rattlings hint intro1` gives a hint, and `solutions/` has every exercise solved. The README says [the rest of what `./rattlings` does](../README.md#doing-the-exercises), and which exercises [you can skip if you know Rust](../README.md#already-know-rust).

## Coming back later

Open the instance in the dashboard. If it was asleep, opening it wakes it, which takes a few seconds. If the dashboard says it's stopped, start it. Then open the terminal, and:

```sh
whoami                     # if this says root, type: su - node
cd ~/rattlings
./rattlings
```

If the terminal stops answering after a long pause, the instance has probably gone to sleep under it: reload the page.

## A coding agent as a tutor

Agent 37 has templates with a coding agent installed, such as `agent37-claude-code` for [Claude Code](https://www.agent37.com/docs/agents-api/claude-code) and `agent37-codex` for [Codex](https://www.agent37.com/docs/agents-api/codex). Create the instance from one of those instead of `agent37-base`, with the same size and disk, and do steps 3 to 5 as above. Either agent runs on an account of yours with its maker, which bills its use, and not on Agent 37's. Sign in once, in the terminal as the user `node`: `claude auth login` for Claude Code, or `codex login --device-auth` for Codex.

Rattle is new, so an agent knows little of it by itself. Rattlings keeps Rattle's two Agent Skills, which teach it, in `.agents/skills/`. Start the agent in the course's folder, with `cd ~/rattlings` and then `claude` or `codex`, and give it this:

```text
I'm learning Rattle with the course in this folder, Rattlings, and I do the exercises myself.
Before you explain any Rattle, read .agents/skills/rattle/SKILL.md and .agents/skills/antt/SKILL.md:
Rattle isn't Rust. When I ask, explain what an error or an open goal from ./rattlings means, and
point me to the part of Rattle's guide, $RATTLE_HOME/rattle/docs/GUIDE.md, that covers it.
Don't read solutions/, and don't edit an exercise, unless I ask you to.
```

## What it costs

Agent 37 sets the prices, so check [theirs](https://www.agent37.com/docs/agents-api/instance-sizing). On 2026-12-19, an instance like this one cost:

- **About 1.5 cents an hour** while it is awake.
- **$1.60 a month** for its 20 GB of disk, while it sleeps or is stopped.

So an hour a day for a month comes to about $2, most of it the disk. An instance that never sleeps costs about $10 a month, which is why auto-sleep matters. If you didn't turn it on, stop the instance in the dashboard whenever you finish for the day.

When you are done with the course, delete the instance. That ends its bills, and deletes your work with it.

## If something goes wrong

- **`set RATTLE_HOME to where your checkout of Rattle is`**: this terminal doesn't know where Rattle is. Type `su - node` if you are `root`, or else `source ~/.bashrc`.
- **`No space left on device`**: the setup ran as `root`, or on a smaller disk. `df -h ~` shows how much room the home folder has. Agent 37 can [resize](https://www.agent37.com/docs/agents-api/instances/resize) an instance's disk, and a setup that ran as `root` is best done again in a new instance. Delete the old one, so that it doesn't bill you.
- **A download failed**: run `tools/setup.sh` again.
- **Anything else**: [open an issue](https://github.com/fkodom/rattlings/issues), and paste what the terminal printed.

## With Agent 37's API

You can create the instance from a terminal on your own computer instead of the dashboard. Make an API key in the dashboard, under [API keys](https://www.agent37.com/dashboard/cloud/api-keys), and put it into `AGENT37_API_KEY`:

```sh
export AGENT37_API_KEY=sk_live_...   # your key
curl -sS -X POST https://api.agent37.com/v1/instances \
  -H "Authorization: Bearer $AGENT37_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "template": "agent37-base", "name": "rattlings", "auto_sleep": true,
        "resources": { "cpu": 4, "memory": 8, "disk": 20 } }'
```

Once the instance is running, the answer comes back with its `id`. This makes a link to the template's own terminal, which is already the user `node`, and which works for a week:

```sh
curl -sS -X POST https://api.agent37.com/v1/instances/ID/signed-url \
  -H "Authorization: Bearer $AGENT37_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "port": 7681, "ttl_seconds": 604800 }'
```

Put the `id` in place of `ID`, and open the `url` of the answer in your browser. Then go on with [step 4](#4-set-up-the-course).
