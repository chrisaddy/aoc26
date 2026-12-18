# --- Part Two ---
# Unfortunately, you've confirmed the Elves' suspicions: this program simply won't take the robot far enough.
#
# The Elves would just give the robot a longer program, but some of the keys on their keyboard are broken, so they can't type the letters they need. The only thing they can do is rearrange the colors in the existing program.
#
# However, they do know a trick for making the robot travel long distances. Whenever the robot is about to move, it should always get the instruction that would cause it to move the furthest. So, if the robot is at an orange waypoint, it would be best if the robot's next instruction were o (for distance 6); if there aren't any o instructions left, the next-best instruction would be r (for distance 5), and so on.
#
# So, your job is to rearrange the colors in the robot's program so that each color causes the robot to move as far as possible. For example, suppose the robot had an initial program of rybryb:
#
# The robot starts at a red waypoint.
# The first instruction in the rearranged program could be r (distance 6), y (distance 2), or b (distance 4), so the first instruction should be r.
# The next instruction could again be r (distance 6), y (distance 2), or b (distance 4), so the next instruction should be r.
# Next, there are no more r instructions left to use; the options are y (distance 2) or b (distance 4). So, the next instruction should be b.
# Now, the options are b (distance 6) or y (distance 4), so the next instruction should again be b.
# Finally, the only instructions left are all y, so the last two instructions will both be y (distance 4, then distance 6).
# So, the program rybryb could be rearranged into rrbbyy, giving a total distance of 32.
#
# Here are a few more examples:
#
# The program vrvbvg could be rearranged into rvvvbg, a total distance of 33.
# The program groovyyoyo could be rearranged for a total distance of 55.
# The program roygbvroygbvroygbv could be rearranged for a total distance of 103.
# Use the Elves' trick to rearrange the instructions in the program. Starting at a red waypoint, what distance would the rearranged program cause the robot to travel?
#
from functools import reduce

advent_program = "vrroyvrorbryvryvrrbrvrvyvvvbrrorrrrrrybbvbbbrvrvbryoryvobbbyorbvbrborrvvyvyobroyvbyyovyyvybryvorrbvbryyyrryrvvbyyvvyyyrrrvrbboryyrrovryvoyroovvvvbovrrvbbrrvyvbvvyrobrvvvrybbryvrrvrvrrvrbbyrrvvvrorybyrryrrbrrbvvyybrybbryyvvvyrrboryyyrvorovybbbyvyrbyvbbrbbbbobryyrvrvvobvvvoryybvybrbrvbyryovvvbvvoobbrbyrryrbrrrvybvrrrorbryrbvbvbbbyvyvyrbbbbryboboobrrbovyvvborvrvyyvryrvrrrbvryybvbvyrboyyvrovyobyobroryboboyvyroybrybbbryybrrrvvyyooyorrrbvvrroyryrvbbbrbbbyybrbybybybborvbrbbybrrrbboyyybbrvryyvovoyroobyrbbobrovovrvyrybobryvvbrbvyrbbbrvryvovrrvrybbvbvvvrrbbrvbrvvrbybryyyoovryobybvybbbrybvvorrrrbyyyvbvorrbrrrryrvobyrrbbybbrvbvvyyoovybyyyryyovrrrrbvbyorbbbbvrryvyoboybbbvvorbbbbvoybbrroryorrvvryyyybyoyyybyoyorvvyorrrrbryvybyrbvvrrrbrrrrryvybvbbvrbybborroyborbvrboyryyrovbbbbvbrvoyvvrybrrrrbvrvvbvyyvbvbvyyrbvvrvrrbrybvrrybbbovvobrrrvvryvbrbrorryrrobrybbrrvrryrybyyorbvovbooryvrbybrroyvovobvbyvbryryvvrvrrrrborbbborbyrbryorbrorbrybrbbrvyryyvroyvbvyrvbroyrrvrvyyyrovoobbrrorvbyrrryryboyyoovrbobbobvr"

waypoints: dict[str, int] = {
    "r": 1,
    "o": 2,
    "y": 3,
    "g": 4,
    "b": 5,
    "v": 6,
}

def recompile(program: str) -> str:
    alphabet = ["r", "v", "b", "g", "y", "o", "r"]
    return "".join(sorted(program, key = lambda step: [alphabet.index(c) for c in step]))

def step(current: str, next: str):
    return ((waypoints[next] - waypoints[current]) % 6) or 6


def distance(program: str):
    total = 0
    program = "r" + recompile(program)
    program_length = len(program)
    for i in range(0, program_length):
        if (i + 1) == program_length:
            break
        total += step(program[i], program[i + 1])
    return total


assert recompile("rybryb") == "rrbbyy"
assert recompile("vrvbvg") == "rvvvbg"
assert recompile("groovyyoyo") == "rvgyyyoooo"
assert recompile("roygbvroygbvroygbv") == "rrrvvvbbbgggyyyooo"


assert distance("rybryb") == 32
assert distance("vrvbvg") == 33
assert distance("groovyyoyo") == 55
assert distance("roygbvroygbvroygbv") == 103


print(distance(advent_program))
