# Write a function that loads the content from the prompts.md file.
from google.adk.skills import load_skill_from_dir
from google.adk.tools import skill_toolset
from typing import List

def load_prompts(path: str) -> str:
    with open(path, 'r') as f:
        return f.read()

def load_skills(skills_path: List[str]) -> skill_toolset.SkillToolset:
    skills = [load_skill_from_dir(skill_path) for skill_path in skills_path]
    return skill_toolset.SkillToolset(skills=skills)