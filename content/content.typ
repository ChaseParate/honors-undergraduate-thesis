= Introduction

_TradeTracker_ is a mobile and web application that eases some of the tasks that trading card game (TCG) collectors and players face when participating in the hobby.
A very common problem that TCG collectors face is managing their collection; there are thousands of trading cards in many of the most popular TCGs (e.g., _Pokémon TCG_, _Yu-Gi-Oh!_, and _Magic: The Gathering_).
For a TCG collector to determine if they own a card, they need to manually search through their physical collection of cards, or manually query and maintain a digital record of collected cards.
Remembering details about every card that one owns, like the current market price, is impossible, so many collectors turn to external tools, such as _TCGPlayer_, to determine the value of individual cards.
Another major problem that TCG players face is socialization.

Almost all of the popular TCG formats require multiple players, so it's essential to find other people to play with.
TCG players either need to be "in the know" to find events and tournaments where they can play with others, or they need to do lots of research across many platforms to find nearby card shops and their event schedules.
Moreover, players being able to readily trade cards with players is a very important part of the hobby (hence it's titularity) since it encourages people to experiment with more strategies when playing and socialize with others.

_TradeTracker_ addresses the problems of manual collection management and cumbersome sociability by facilitating card collection management and giving players an open forum to socialize in.
The application eases collection management by allowing users to scan a photo of one or more cards with their camera, after which the application with identify the card(s) and prompt the user to confirm that the cards were identified correctly and to continue with adding the cards to their virtual collect.
Once a user verifies that the cards were correctly scanned and added to their collection, they can easily search and filter through their collection to see more details about the card, including it's current market price.
The application eases socialization by allowing users to submit posts that other users can see and interact with, along with having in-app direct messaging and trading functionality.
For example, one user can make a post saying that they are willing to trade a certain card for a certain other card.
From there, the users can directly message each other and negotiate a trade.
Finally, once they physically trade the cards, both users can confirm the trade in the app and both of their digital collections will update accordingly.
By addressing these difficulties, we hope _TradeTracker_ gives TCG collectors and players alike a centralized place to participate and enjoy the trading card game hobby.

_TradeTracker_ was developed for the University of Utah's Kahlert School of Computing senior capstone project.
The developers on the project were:

- Chase Harkcom (me), primary backend developer and DevOps engineer.
- Thomas Stratford, backend developer and computer vision lead.
- Andy Hsu, mainly a frontend developer.
- Jie Lin, mainly a frontend developer.

Development started in the latter half of the Spring 2025 semester (around April 2025), was paused over the summer (from around May 2025 to late August 2025), and was resumed at the beginning of the Fall 2025 semester (late August 2025).
We used FastAPI and SQLite for our backend server and database respectively, and Expo (React Native) for our mobile and web frontend.
We hosted the backend server remotely on an AWS EC2 instance.
// TODO: Include if we put the app on the Google Play Store or Apple App Store.

We attempted to use Agile methodologies and Scrum practices to develop our project, mirroring how much of the modern software development industry operates.
Agile is an approach to developing software that focuses on adapting to changes and teams self-organizing based on what works best for them @agile_alliance_what_is_agile.
Scrum is a product development framework that is often used alongside Agile, which includes organizing tasks into lists called "backlogs" and fixed intervals called "sprints" @agile_alliance_what_is_scrum.
At the end of each sprint, the team is to meet to review the results of the sprint and perform a retrospective, reflecting on how things went during the sprint.
Moreover, Scrum describes a few roles, such as the "Scrum Master" and "Product Owner" to facilitate the completion of tasks through the backlogs and sprints.
For our project, we applied these two practices by organizing our work into two-week sprints, performing stand-up meetings twice a week, estimating issues at the beginning of every sprint, and performing a sprint retrospective at the end of each sprint.
We didn't perform all of the different techniques suggested by the Scrum framework---part of working in an Agile format is to do whatever works best for the team, so we stuck with what was most comfortable for us, while factoring in our shared feedback from sprint retrospectives.

// Should I put anything else here?

#pagebreak(weak: true)

/*
Tentative Outline:
- Explanation of project (much more detail than above)
 - include system architecture design (REST), stuff with devops, computer vision stuff, etc
- Use of agile/scrum
 - Results/failings from using that
- User feedback (idk if this should be its own section)
- Discussion (reflection on project as a whole and agile methodologies--where they worth doing?)
 - Further work? Like will the project keep going
 - Summary of paper/conclusion?
*/

// You should insert a image/figure of the issue board at some point.

= Methods
#lorem(100)

#pagebreak(weak: true)

= Results
#lorem(100)

#pagebreak(weak: true)

= Limitations
#lorem(100)

#pagebreak(weak: true)

= Discussion
#lorem(100)

#pagebreak(weak: true)

#bibliography("bibliography.bib", title: "References", style: "association-for-computing-machinery")
