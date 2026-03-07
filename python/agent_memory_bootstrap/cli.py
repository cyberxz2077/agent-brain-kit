from __future__ import annotations

import argparse
import os
import shutil
import sys
from pathlib import Path


def _repo_root() -> Path:
    return Path(__file__).resolve().parents[2]


def _template_root() -> Path:
    repo_templates = _repo_root() / "templates" / "Codex"
    if repo_templates.exists():
        return repo_templates
    packaged_templates = Path(__file__).resolve().parent / "templates" / "Codex"
    if packaged_templates.exists():
        return packaged_templates
    raise FileNotFoundError("No templates/Codex directory found")


def _replace_placeholders(content: str, install_root: Path) -> str:
    content = content.replace("__INSTALL_ROOT__", str(install_root))
    content = content.replace("{{BRAIN_KIT_PATH}}", str(install_root))
    return content


def install(target: Path, force: bool) -> int:
    template_root = _template_root()
    install_root = target.expanduser().resolve()
    install_root.mkdir(parents=True, exist_ok=True)

    for source in sorted(template_root.rglob("*")):
        relative = source.relative_to(template_root)
        destination = install_root / relative

        if source.is_dir():
            destination.mkdir(parents=True, exist_ok=True)
            continue

        if destination.exists() and not force:
            print(f"skip {destination} (exists, use --force to overwrite)")
            continue

        destination.parent.mkdir(parents=True, exist_ok=True)

        if source.suffix == ".md":
            content = source.read_text(encoding="utf-8")
            destination.write_text(
                _replace_placeholders(content, install_root),
                encoding="utf-8",
            )
        else:
            shutil.copy2(source, destination)

        print(f"write {destination}")

    print(f"\nInstalled AI brain scaffold at {install_root}")
    return 0


def parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(prog="ai-brain-init")
    p.add_argument(
        "--target",
        default=os.path.join("~", "Codex"),
        help="Install destination directory (default: ~/Codex)",
    )
    p.add_argument(
        "--force",
        action="store_true",
        help="Overwrite existing files",
    )
    return p


def main(argv: list[str] | None = None) -> int:
    args = parser().parse_args(argv)
    return install(Path(args.target), force=args.force)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
