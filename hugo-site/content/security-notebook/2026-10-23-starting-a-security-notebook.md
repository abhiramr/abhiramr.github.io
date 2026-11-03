---
title: "Starting a Security Notebook"
date: 2026-10-23
tags:
  - security
  - llms
  - learning-in-public
draft: true
---

I work on a SecOps team as an MLSecOps engineer. And for a while now I've had the nagging feeling that I know a lot of security *things* without having the concepts down properly.

So I'm going to fix that, in public.

## The plan

Two tracks, two hours a day:

- **A textbook, cover to cover.** *Security Engineering* by Ross Anderson, one chapter a week. Textbooks give you consistency that random blog posts and videos don't.
- **Something I build.** A small AI gateway in Python - a service that sits between apps and LLMs. Every attack I learn about becomes a defense layer in it. And since a gateway has to be fast and observable, it doubles as practice in building software that scales.

Each week I'll write up the chapter, write up the build, and record a rough one-take video on the [EverythingPython](https://www.youtube.com/channel/UCeeNKQuq_h8_sMKtoAYS2Rw/) channel.

## Why start with threat modeling and not the shiny AI attacks

<!-- TODO: your take. Rough idea: almost every AI security issue is a trust boundary problem.
     Pickle = trusting a file. Prompt injection = the model trusting text. Agent attacks = tools trusting the model.
     Learn to see trust boundaries first, and the attacks stop being a list of tricks. -->

## The ground rules

- Published beats polished.
- Missed a day? Skip it, don't double up.
- Only public material, my own machines, and deliberately vulnerable practice targets.

Everything I write along the way goes in the [Security Notebook](/security-notebook/). Week 1 starts now.
