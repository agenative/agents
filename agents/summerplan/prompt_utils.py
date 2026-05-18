# Write a function that loads the content from the prompts.md file.

def load_prompts(path: str) -> str:
    #print the current working directory
    import os
    print(f"Current working directory: {os.getcwd()}")
    with open(path, 'r') as f:
        return f.read()
