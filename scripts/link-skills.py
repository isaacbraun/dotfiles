from pathlib import Path
import sys


def link_skill(source: Path, destination: Path) -> bool:
    try:
        destination.symlink_to(source, target_is_directory=True)
    except FileExistsError:
        if destination.is_symlink() and destination.resolve() == source:
            return True
        print(f"Cannot link {destination}: path already exists", file=sys.stderr)
        return False
    return True


skills = Path(__file__).resolve().parents[1] / "skills"
home = Path.home()
destinations = [home / ".agents/skills", home / ".claude/skills"]
success = True
for directory in destinations:
    directory.mkdir(parents=True, exist_ok=True)
    for skill in sorted(skills.iterdir()):
        if (skill / "SKILL.md").is_file():
            if not link_skill(skill.resolve(), directory / skill.name):
                success = False

sys.exit(0 if success else 1)
