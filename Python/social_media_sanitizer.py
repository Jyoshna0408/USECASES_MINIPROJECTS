# Social Media Sanitizer

#1. Sample posts
posts = [
    "Aarav: I hate how slow this app is, really bad experience http://slowapp.com",
    "Sneha: Had a lovely evening walk today, feeling refreshed!",
    "Rahul: This toxic behaviour in games is getting worse http://gamingissues.com",
    "Priya: Stop sending spam messages please.",
    "Anjali: Why is there so much hate online these days?",
    "Pooja: Found a useful article on productivity http://productivitytips.com check it out!",
    "Rahul: Honestly this update is bad, not happy with it.",
    "Kiran: I hate getting stuck in traffic every single day!",
    "Ramesh: What nonsense update is this?",
    "Priya: Found a useful blog on coding http://codingtips.com check it out!",
    "Shiva: This product is fake and worst quality.",
]

#2. Word Masking
banned_words = ["bad", "toxic", "hate", "abuse", "stupid", "idiot", "fake", "fraud", "cheat", "scam", "spam", "ugly", "loser", "nonsense", "worst"]
clean_posts = []

print("=" * 80)
print("                SOCIAL MEDIA CONTENT SANITIZER REPORT")
print("=" * 80)

for p in posts:
    user, content = p.split(":",1)

    for w in banned_words:
        if w in content.lower():
            content = content.replace(w,"***")
            content = content.replace(w.capitalize(), "***")
           
    
    clean_posts.append(user + ": " + content)

print("CLEANED POSTS:")
print()
for cp in clean_posts:
    print(cp)

#3.	Link Extraction
links = []
for p in posts:
    words = p.split()

    for w in words:
        if w.startswith("http"):
            links.append(w)


print()
print("-" * 70)
print("               EXTRACTED LINKS:")
print("-" * 70)
for l in links:
    print(l)
print()

#Saving links to a file
with open("links.txt", "w") as f:
    for l in links:
        f.write(l + "\n")

import os
file_path = os.path.abspath("links.txt")
print("File saved at:", file_path)
print()

#4.	Summary Dictionary
flags = {}
clean_count = 0
for p in posts:
    user,content = p.split(":",1)

    if user not in flags:
        flags[user] = 0

    for w in banned_words:
        if w in content.lower():
            flags[user] += 1
            clean_count += 1
            break

print("-" * 70)
print("              USER FLAG SUMMARY:")
print("-" * 70)
for user, count in flags.items():
    print(user,":",count)
print()
#5.	Final User Report
total_posts = len(posts)

blocked_posts = 0  #if more than 1 banned_words in single post, block the post
print("Blocked posts:")
for p in posts:
    c=0
    for w in banned_words:
        if w in p.lower():
            c+=1
    
    if c > 1:
        print(p)
        blocked_posts += 1
if blocked_posts == 0:
    print("No posts were blocked.")


print("\nFINAL USER REPORT:")
print("Total Posts Screened:", total_posts)
print("Cleaned Posts:", clean_count)
print("Blocked Posts:", blocked_posts)
print("Posts with links:", len(links))
print()
print("-------------------THANK YOU-------------------")


