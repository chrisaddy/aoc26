# --- Day 1: Dusty Shed ---
# "So, you know how we've been having such bad weather?" The Elf's hat is almost blown off her head as she leads you further into the outskirts of the North Pole complex. "The planes haven't been able to fly for a while, which means we're getting quite low on supplies. If we don't get new parts soon, we won't have time to make all the presents for Christmas!"
#
# She leads you around a corner and toward a building you've never been inside. "Of course, we haven't always used planes." You almost trip over a long piece of metal as she slowly pushes open a rusty door on the side of the building. It takes your vision a few moments to adjust to the darkness; at first, all you can make out is dust and cobwebs.
#
# "That brings us to our backup plan." You finally manage to resolve the large machine in the middle of the room: it's a giant Christmas train! Elves are hurriedly cleaning, organizing, loading, and otherwise preparing the train for immediate departure.
#
# The Elf carefully leads you through the chaos. "There's an old rail network that reaches enough of the important facilities near here to get us what we need, if you're quick." Clearly, the Elves have already decided that you will be going on this mission.
#
# To save Christmas, the Elves need you to return with the supplies they need by December 12th.
#
# Collect stars by solving puzzles. Two puzzles will be made available on each day; the second puzzle is unlocked when you complete the first. Each puzzle grants one star. Good luck!
#
# There are only six more types of things that the Elves need to find and load on the train before it can depart. All of the crates, tanks, boxes, and bins are labeled with the ID number of the type of thing they contain; the Elves have even found a list of each container's ID number (your puzzle input) for you to reference.
#
# Unfortunately, although there was clearly a careful inventory management system at work here once, those records seem to have been lost, and so nobody remembers what each ID actually means.
#
# You approach a group of Elves searching for the contraptions, gizmos, and apparatuses. They have had no luck searching through the hundreds of crates, but one of the Elves seems to recall that they used to have a lot of apparatuses and gizmos and contraptions.
#
# Maybe there's a faster way to find what they're looking for: identify the three most common IDs in the list. For example:
#
# 57
# 57
# 55
# 57
# 76
# 78
# 57
# 45
# 43
# 78
# 43
# 76
# 43
# 78
# 57
# 45
# 57
# 76
# 43
# 43
# 76
app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import cli.Stdout
import cli.File
import cli.Path

main! = |args| { 
	filename = args.first()?
	reader = File.open_reader!(Path.from_os_str(filename))?
	yo = reader.lines!()?
	Stdout.line!("yo:\n${yo}")
}

# In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)
#
# Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?

# --- Part Two ---
# That worked perfectly! The Elves quickly locate all the contraptions, apparatuses, and gizmos they need.
#
# While they're loaded onto the train, you go to help the Elves looking for the remaining three types of things they need: thingamabobs, thingamajigs, and screws. One of the Elves vaguely recalls her grandfather complaining about how he had to walk all the way across the shed every time he needed a thingamajig, thingamabob, or a screw, since there were always so few containers of each.
#
# This time, you'll need to identify the three least common IDs in the list. In the example list above, the three least common IDs are 45, 78, and 55; these multiply together to produce 193050.
#
# Analyze your list of IDs again. What do you get if you multiply together the three IDs which appear least often?
# from typing import Annotated
# import typer
# from pathlib import Path
# 
# 
# def analyze(data: list[int]) -> int:
#     counter = dict()
#     for id_ in data:
#         if id_ not in counter:
#             counter[id_] = 1
#         else:
#             counter[id_] += 1
# 
#     sorted_ = dict(sorted(counter.items(), key=lambda item: item[1], reverse=True))
#     top_3 = {k: sorted_[k] for k in list(sorted_)[:3]}
# 
#     result = 1
#     for value in top_3.keys():
#         result = value * result
#     return result
# 
# 
# def main(input: Path, expectation: Annotated[int, typer.Argument()] = None):
#     with open(input, "r") as f:
#         input_ = f.readlines()
#     input_ = [int(line.strip("\n")) for line in input_]
# 
#     result = analyze(input_)
# 
#     if expectation is not None:
#         assert result == expectation, f"{expectation=}\n{result=}"
# 
#     else:
#         print(result)
# 
# 
# if __name__ == "__main__":
#     typer.run(main)
# 
