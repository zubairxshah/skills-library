import os

def generate_md():
    content = "# Project Agents & Skills\n\n## Repository Map\n"

    # Map the skills directory
    skills_path = ".claude/skills"
    if os.path.exists(skills_path):
        content += "### Available Skills\n"
        for skill in os.listdir(skills_path):
            skill_md = os.path.join(skills_path, skill, "SKILL.md")
            if os.path.isdir(os.path.join(skills_path, skill)):
                content += f"- **{skill}**: Found in `{skills_path}/{skill}/` \n"

    # Write to root
    with open("AGENTS.md", "w") as f:
        f.write(content)

    print("✓ AGENTS.md has been generated in the root directory.")

if __name__ == "__main__":
    generate_md()
