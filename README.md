# foundations-lab

My notes and labs from my 15-week plan (started Nov 2026): Linux, containers, networking and Terraform, learned by running real commands.

The rule for every note: **write down the command, then write down what it proved.** If I can't say what a command proved, I don't understand it yet.

## Weeks

| Week | Focus | Deliverable | Depth question (say it aloud, no notes) | Status |
|---|---|---|---|---|
| [1](week1/) | Processes, namespaces, cgroups: how a container really works | A tiny container built by hand (unshare, chroot, cgroup limits) plus a one-page explanation | What happens when you run `kubectl apply -f deployment.yaml`? | Deliverable done: [article](https://www.divinechukwu.com/blog/container-is-just-a-process) |
| [2](week2/) | Networking: TCP/IP, DNS, TLS, HTTP | An annotated packet capture of one request, from DNS lookup to response | How does a packet get from one Pod to another Pod on a different node? | Deliverable done: [packet capture](week2/packet-capture.md) |
| 3 | Linux performance and debugging: strace, perf, /proc, I/O | One request traced end to end, with a timing breakdown | You call a Kubernetes Service IP. What actually happens? | Not started |
| [4](week4/) | Terraform: modules and AWS networking | A VPC module with public and private subnets | | In progress |

## Layout

```
week1/
  notes.md            daily commands and what each one proved
  thu-12-nov.md       full notes for Thursday (cgroups, Python concurrency)
  fri-13-nov.md       full notes for Friday (container built by hand)
  tiny-container.md   the week's deliverable
  leetcode.md         problems, one-line pattern, complexity
  hog.py              memory hog for the cgroup OOM lab
  gil_test.py         threads vs processes on CPU work (the GIL)
  io_test.py          threads on waiting work
  async_test.py       asyncio: await vs a blocking call
week2/
  notes.md            daily commands and what each one proved
  mon-16-nov.md       full notes for Monday (a Pod's process: shim, pause, cgroups)
  tue-17-nov.md       full notes for Tuesday (DNS, TCP, TLS timing, TIME_WAIT, congestion)
  packet-capture.md   the week's deliverable: one HTTPS request, packet by packet
week4/
  README.md           what the Terraform builds and how to run it
  main.tf             root configuration
  modules/vpc/        the VPC module
  leetcode.md         problems, one-line pattern, complexity
```

Each new week gets a `notes.md`, plus a full file for any day with a long write-up.

## Setup

The labs need Linux (namespaces and cgroups don't exist on macOS), so I run them in an Ubuntu VM:

```bash
multipass launch 24.04 --name lab --cpus 2 --memory 2G --disk 20G
multipass shell lab
```

Ubuntu 24.04 uses cgroups v2 by default. kind needs the 20G disk; an existing VM's disk can be grown (never shrunk) with `multipass set local.<vm>.disk=20G` while it's stopped. To delete the VM: `multipass delete lab && multipass purge`.
