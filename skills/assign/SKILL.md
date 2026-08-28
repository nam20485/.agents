---
name: assign
description: "Generic assignment dispatcher — invokes any workflow assignment by name. Use when you need to run a specific assignment."
---

<objective>
Generic assignment dispatcher that invokes any workflow assignment by name. The assignment name is extracted from the prompt arguments and executed.
</objective>

<instructions>
set {variable:__assignment} to the words following assign from the prompt.

You have been assigned the {variable:__assignment} assignment.
</instructions>
