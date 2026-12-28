#web scraping a job site 

# the site -- https://realpython.github.io/fake-jobs/

#import all needed libraries
import json #converts data into json text
import requests #allows for http requests
from bs4 import BeautifulSoup #reads html


URL = "https://realpython.github.io/fake-jobs/"
KEYWORD = "scientist"

#request the webpage
webpage = requests.get(URL)

#parse HTML for searching purposes
parsed_page = BeautifulSoup(webpage.text, "html.parser")

#extract job postings
jobs = []
for job in parsed_page.select("div.card-content"): #"div.card-content" comes from the page's html 
    title = job.select_one("h2.title").text.strip() #extracts and formats the job title
    if KEYWORD in title.lower():
        jobs.append({
            "title": title,
            "company": job.select_one("h3.company").text.strip(), #adds and formats additional job information
            "location": job.select_one("p.location").text.strip(),
        })


#save to JSON
with open("jobs.json", "w") as f: #w means write and f is the file name
    json.dump(jobs, f, indent=2) #writes with 2 space indentation

print(f"Saved {len(jobs)} jobs to jobs.json") #reports how many were saved

#print full jobs available

for number, job in enumerate(jobs, start=1):
    print(f"{number}. {job['title']} - {job['company']} ({job['location']})")
