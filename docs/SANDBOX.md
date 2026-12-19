# A sandbox for Rattlings

Rattle only runs on x86-64 Linux, and Rattlings uses [an unofficial build](../README.md#what-the-setup-does) of its compiler. A sandbox takes care of both: it is a Linux machine that holds Rattle, the course and nothing else of yours. With the two in the cloud, it doesn't matter what your own computer runs, and nothing is installed on it.

This page has three of them. All run the same [setup](../README.md#setup) as the README, so pick by what you have:

| Sandbox | What it is | You need | To the first exercise |
|---|---|---|---|
| [Agent 37](#agent-37) | A Linux machine in the cloud that is yours until you delete it, with a terminal in the browser and, if you like, an AI agent beside you | An Agent 37 account, which bills by the hour | About 3 minutes |
| [GitHub Codespaces](#github-codespaces) | VS Code in the browser, on a machine in the cloud | A GitHub account | About 5 minutes |
| [Docker](#docker) | A container on your own machine | An x86-64 machine with Docker, and 20 GB of free disk | About 5 minutes |

If you have an x86-64 Linux machine and are happy to use it as it is, you need none of this: follow the [README](../README.md#setup).

A workflow of this repository builds the Docker image and the Codespaces container, and checks exercises in both. The steps for Agent 37's dashboard and for Codespaces itself are written from their docs, and nobody has walked through them from a new account yet, so a label may differ from what you see, and the times are estimates. Please [open an issue](https://github.com/fkodom/rattlings/issues) where this page is wrong.

## What a sandbox needs

- **An x86-64 processor with AVX2.** Nearly every x86-64 processor of the last ten years has AVX2. A Mac with Apple silicon isn't x86-64 at all, which is why the first two sandboxes are in the cloud.
- **2 cores and 4 GiB of memory.** Every exercise of the course has been checked under that limit. More cores make each check quicker.
- **15 GB of disk.** The course fills 12 GB of it: 4 GB for Rattle and the proofs that come with its compiler, and the rest for what Bazel, Rattle's build tool, makes as you go.

On 2 cores, the first check takes two minutes, since it sets up Bazel and Rattle's library. After that, checking an exercise takes 5 to 20 seconds.

## Agent 37

[Agent 37](https://www.agent37.com) rents out sandboxes: each is a Linux machine with a disk that keeps your files, which can sleep while you are away and wake when you come back. Rattlings itself was written and checked in one.

1. **Make an account** at [agent37.com](https://www.agent37.com/dashboard/cloud). When this was written, adding a card gave a credit of $5 and charged nothing.
2. **Create an instance**, which is their word for one such machine, in the dashboard. Choose these:
   - **Template:** `agent37-base` is a plain Linux machine with a terminal in the browser, and has all that the setup needs. Choose an agent's template instead, such as `agent37-claude-code` or `agent37-pi`, to have [an agent beside you](#with-an-agent-beside-you).
   - **Size:** 4 vCPU and 8 GB of memory, with a disk of 20 GB. The smallest size has memory enough, but its disk stops at 12 GB, which the course fills to the brim.
3. **Open the instance's terminal**, and run the README's setup there:

   ```sh
   git clone https://github.com/fkodom/rattlings.git
   cd rattlings
   export RATTLE_HOME="$HOME/rattle"
   echo "export RATTLE_HOME=\"$RATTLE_HOME\"" >> ~/.bashrc
   tools/setup.sh
   ./rattlings
   ```

   The last line should end by saying that `intro1` doesn't build yet. That is where the course starts, and [the README](../README.md#doing-the-exercises) says how it goes on.

Everything above lands in the home folder, which is on the instance's disk, so it is still there after the instance has slept or restarted.

**To edit the exercises**, the terminal has `nano` and `vim`. For an editor of your own, Agent 37's [SSH](https://www.agent37.com/docs/agents-api/ssh) makes the instance a host that VS Code's Remote SSH can open. Log in as `node`, the user that owns the files, and run `source ~/.bashrc` if a session has no `RATTLE_HOME`.

**What it costs** is set by Agent 37, so read [their prices](https://www.agent37.com/docs/agents-api/instance-sizing). On 2026-12-19, an instance of this size cost about a cent and a half for each hour that it was awake, and $1.60 a month for its disk while it slept. Turn on auto-sleep when you create it, and delete the instance when you are done with the course.

If you'd rather use their API than the dashboard, this creates the same instance, with [a key of yours](https://www.agent37.com/dashboard/cloud/api-keys) in `AGENT37_API_KEY`:

```sh
curl -X POST https://api.agent37.com/v1/instances \
  -H "Authorization: Bearer $AGENT37_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "template": "agent37-base", "name": "rattlings", "auto_sleep": true,
        "resources": { "cpu": 4, "memory": 8, "disk": 20 } }'
```

### With an agent beside you

An instance of an agent's template has a coding agent in it, which can run the setup for you and then explain an error or a proof goal when you are stuck. Rattle is new, so an agent knows little of it by itself. This repository has Rattle's two [Agent Skills](../.agents/skills/README.md), which teach it. Give the agent this to start with:

```text
Clone https://github.com/fkodom/rattlings into ~/rattlings. Add `export RATTLE_HOME="$HOME/rattle"`
to ~/.bashrc, and set it for yourself too. Then run tools/setup.sh in the clone, and ./rattlings,
which should end by saying that intro1 doesn't build yet.

Read the clone's AGENTS.md, and the two skills that it names, before you write or explain any
Rattle. I am here to learn Rattle with this course, so I do the exercises myself. When I ask,
explain what an error or an open goal means, and point me to the part of Rattle's guide that
covers it. Don't read solutions/, and don't fix an exercise for me, unless I ask you to.
```

## GitHub Codespaces

[Codespaces](https://github.com/features/codespaces) gives you VS Code in the browser on a machine of GitHub's. This repository has a [configuration](../.devcontainer/devcontainer.json) for it, which runs the setup when the machine is made.

1. On [the repository's page](https://github.com/fkodom/rattlings), choose **Code**, then **Codespaces**, then **Create codespace on main**.
2. Wait until the terminal at the bottom is done with `tools/setup.sh`, which takes a minute or two.
3. Run `./rattlings` in that terminal.

GitHub gives a personal account some use of Codespaces free each month, and [bills the rest](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces). When this was written, the free part was 60 hours a month on a machine of 2 cores, and 15 GB of disk. This course takes most of that disk. A codespace stops by itself when you leave it. Delete it when you are done with the course, since its disk counts for as long as it exists.

The same configuration works with the [Dev Containers](https://code.visualstudio.com/docs/devcontainers/containers) extension of VS Code, on an x86-64 machine that has Docker.

## Docker

The [Dockerfile](../Dockerfile) at the root of this repository builds an image with everything in it. Building it took four minutes on one of GitHub's machines. The image takes 13 GB of disk, and your container adds a few more as you go.

```sh
git clone https://github.com/fkodom/rattlings.git
cd rattlings
docker build -t rattlings .
docker run -it --name rattlings rattlings
```

The last line puts you into the container, in the course's folder, where `./rattlings` starts the course. Its first check takes seconds, since the image has done the slow part already.

Your work is in the container. Leave it with `exit`, don't delete it with `docker rm`, and come back to the same one:

```sh
docker start -ai rattlings
```

The container has `nano` and `vi`. To edit with VS Code, attach it to the running container with the Dev Containers extension.

Docker needs an x86-64 machine here as well. On a Mac with Apple silicon it would have to emulate one, which we haven't tried, so use one of the sandboxes in the cloud there.

## What is trusted

A sandbox keeps the compiler away from your own files. It doesn't change what the compiler is: every sandbox here fetches [the unofficial build](../README.md#what-the-setup-does) with `tools/setup.sh`, which checks each file against a SHA-256 sum that is written in that script. Rattle's authors had no part in that build, and Rattle itself is a research preview. To trust nothing but Rattle's source, [build the compiler yourself](../README.md#building-the-compiler-from-source), which a sandbox with 32 GiB of memory can do as well.
