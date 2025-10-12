#let footnote_link(url) = footnote(link(url))

= Introduction

_TradeTracker_ was developed for the University of Utah's Kahlert School of Computing senior capstone project.
_TradeTracker_ is a mobile and web application that eases some of the tasks that trading card game (TCG) collectors and players face when participating in the hobby.
A very common problem that TCG collectors face is managing their collection; there are thousands of trading cards in the most popular TCGs.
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

We attempted to use Agile methodologies and Scrum practices to develop our project, mirroring how much of the modern software development industry operates.
Agile is an approach to developing software that focuses on adapting to changes and teams self-organizing based on what works best for them @agile_alliance_what_is_agile.
Scrum is a product development framework that is often used alongside Agile, which includes organizing tasks into lists called "backlogs" and fixed intervals called "sprints" @agile_alliance_glossary_scrum.
At the end of each sprint, the team is to meet to review the results of the sprint and perform a retrospective, reflecting on how things went during the sprint.
Moreover, Scrum describes a few roles, such as the "Scrum Master" and "Product Owner" to facilitate the completion of tasks through the backlogs and sprints.
For our project, we applied these two practices by organizing our work into two-week sprints, performing stand-up meetings twice a week, estimating issues at the beginning of every sprint, and performing a sprint retrospective at the end of each sprint.
We didn't perform all of the different techniques suggested by the Scrum framework---part of working in an Agile format is to do whatever works best for the team, so we stuck with what was most comfortable for us, while factoring in our shared feedback from sprint retrospectives.
Thus, we did not intentionally allocate specific "Scrum Master" or "Product Owner" roles; we don't have a formal project manager or anything like that---we just treated each other as equal software developers.
However, as the team member writing a thesis how we used agile practices, I always led meetings and made sure that our issue board was up to date, so I suppose I was acting as an implicit defacto "Scrum Master".

// Should I put anything else here?

#pagebreak(weak: true)

/*
Tentative Outline:
- Explanation of project (much more detail than above)
 - include system architecture design (e.g., REST), stuff with devops, computer vision stuff, etc
- Use of agile/scrum
 - Results/failings from using that
- User feedback (idk if this should be its own section)
- Discussion (reflection on project as a whole and agile methodologies--where they worth doing?)
 - Further work? Like will the project keep going
 - Summary of paper/conclusion?
*/

= Background and Technical Requirements
As mentioned previously, _TradeTracker_ is an application that aims to aid TCG players and collectors.
Specifically, we identified the following user groups that would be inclined to use our app:
- Hobbyists
- Influencers
- Investors
- Professional players
- Card shop owners
- Tournament/event organizers

Numerous other mobile apps provide similar card scanning/identification functionality, including _Poke TCG_ #footnote_link("https://apps.apple.com/us/app/pok%C3%A9-tcg-scanner-dragon-shield/id1199495742"), _Collectr_ #footnote_link("https://apps.apple.com/us/app/collectr-tcg-collector-app/id1603892248"), and _PokeTCG Sim_ #footnote_link("https://apps.apple.com/us/app/poketcg-sim-open-card-packs/id1635855177").
These listed apps primarily focus on the financial aspect of collecting cards, but not so much the social and community-driven aspects.
These apps target the "investor" and "influencer" user base, who are primarily interested in making a profit on the card market instead of the "game" parts of TCGs.
Our app aims to cater to both financially and community-driven TCG consumers.
We will provide similar services, like card price lookup and integration with card marketplaces to accommodate financially-driven players, as well as community-driven resources like event listings and inter-user communication.
Also, our app is currently supporting the three most popular trading card games in the United States: _Pokémon TCG_, _Yu-Gi-Oh!_, and _Magic: The Gathering_.

_TradeTracker_ was built by four developers in about 6 months of active development time, with each developer spending approximately 10 hours per week on the product.
Development started in the latter half of the Spring 2025 semester (around April 2025), was paused over the summer (from around May 2025 to late August 2025), and was resumed at the beginning of the Fall 2025 semester (late August 2025).
We used GitLab for hosting our code repository, issue board, and wiki.
The developers on the project were:

- Chase Harkcom (me), primary backend developer and DevOps engineer.
- Thomas Stratford, computer vision lead and secondary backend developer.
- Andy Hsu, frontend developer.
- Jie Lin, frontend developer.

We used the FastAPI #footnote_link("https://fastapi.tiangolo.com/") library for our backend server/REST API and SQLite for our database.
We chose FastAPI because Andy and I had just used it in our _Web Development 2_ course here at the University of Utah.
Moreover, we considered using Django #footnote_link("https://www.djangoproject.com/") (the framework that was used in the _Web Development 1_ class) instead, but we ultimately chose FastAPI due to it allowing for much more customizability with how the application lifecycle runs (easing the usage the image classification/computer vision libraries that will be mentioned later), it being much more popular in industry, and we just preferred the framework more overall.
Django is more attuned for being a full-stack web framework, while we only cared about having a backend server/API, so FastAPI seemed like the best fit overall.
Another bonus of using FastAPI is that it automatically generates an OpenAPI specification for API routes, meaning we could easily generate Swagger API documentation and automate route/type synchronization between the frontend and backend.

We used a few other libraries in our backend server, including _pytest_ #footnote_link("https://docs.pytest.org/en/stable/") for comprehensive unit testing, _SQLModel_ #footnote_link("https://sqlmodel.tiangolo.com/") for database-code interaction, and _Alembic_ #footnote_link("https://alembic.sqlalchemy.org/en/latest/") to ease database migrations.
We implemented user authentication and authorization using JSON web tokens, leveraging _bcrypt_ #footnote_link("https://pypi.org/project/bcrypt/") and _python-jose_ #footnote_link("https://python-jose.readthedocs.io/en/latest/"), alongside the Google Credentials API for Google account integration.
Finally, we used a few external APIs to populate our databases with card data:
// TODO: Mention more about testing and documentation

#list(..(
  ("Pokémon TCG Developers", "https://pokemontcg.io/", "Pokémon TCG"),
  ("YGOPRODeck", "https://ygoprodeck.com/api-guide/", "Yu-Gi-Oh!"),
  ("MTG Developers", "https://docs.magicthegathering.io/", "Magic: The Gathering"),
).map(d => {
  let (api_name, api_link, tcg_name) = d
  [#emph(api_name) #footnote_link(api_link) for the #emph(tcg_name) card data.]
}))

// TODO: Mention how we downloaded/cached card images to not kill the APIs (a.k.a., we rehosted the images).
// TODO: Mention the card marketplace APIs we used.

We hosted the backend server remotely on an AWS EC2 instance (using the free tier of AWS resources).
// TODO: Speak more about dev ops.
// TODO: Mention how web dev 1 class helped with dev ops since I had little-to-no prior experience.
// TODO: CI/CD?

For our frontend application, we used the Expo framework, which is backed by React Native.
Using a React Native-based framework allowed us to have a unified codebase for our iOS, Android, and web applications.
We also used a few minor libraries to aid in the frontend development process, including _VisionCamera_ #footnote_link("https://react-native-vision-camera.com/") for more camera features than Expo itself provided, _Tailwind CSS_ #footnote_link("https://tailwindcss.com/")/NativeWind #footnote_link("https://www.nativewind.dev/") for easier and more ergonomic component styling, _TanStack Query_ #footnote_link("https://tanstack.com/query/") to simplify query state and resource management, and _HeyAPI_ #footnote_link("https://heyapi.dev/openapi-ts/get-started/") for backend API type synchronization on the frontend.

When we were in the pre-production phase of the project, we had a tough choice to make between using a React Native framework (like Expo) or the popular Flutter #footnote_link("https://flutter.dev/") framework.
Both frameworks are geared toward making multi-platform (i.e., web, iOS, and Android) applications.
Our team deliberated on this choice for a bit, but we ultimately decided on using Expo because most of us had at least some light React experience, meaning we wouldn't have a to learn a language/ecosystem from scratch (as would be the case with Flutter and the Dart ecosystem), and also because React is a much more popular library in the industry, so we were hoping this would help us gain some valuable experience that could be applied in an professional setting post-graduation.

// TODO: Include if we put the app on the Google Play Store or Apple App Store.

The final facet of our application is the card scanning computer vision module, which we created to identify trading cards based on scanned images from the mobile application.
This module runs on the backend behind an API endpoint.
When a user scans a card in the app, the image is sent to the backend through that endpoint, where the system attempts to identify and return the canonical identity of the scanned card.
We use several YOLO-based segmentation models to detect, isolate, and align the cards from the provided image.
As of writing, we employ a cropping and perspective transformation model specific to each card game (_Pokémon TCG_, _Yu-Gi-Oh!_, and _Magic: The Gathering_), which has yielded the most accurate results so far.
The transformed images are then processed using the ImageHash Python library #footnote_link("https://pypi.org/project/ImageHash/") to compute both a perceptual hash and a difference hash, which capture the visual characteristics of the cards.
These hashes allow us to measure similarity between a scanned image and known “model” card images.
The hashes of all known cards are stored in a special type of search tree called a BK-tree #footnote_link("https://en.wikipedia.org/wiki/BK-tree"), enabling fast lookup of the closest matching card.
// TODO: Update this if Thomas changes the way that the computer vision/object detection stuff works.

We also planned a stretch feature of a separate moderation tool, where if users report offensive/inappropriate content, it would be flagged and be ready for review in this external application.
However, as of writing, we have prioritized other features.
// TODO: Update status of moderation tool?

#figure(
  image("../assets/system_architecture_diagram.png"),
  caption: [System Architecture Diagram],
)

#pagebreak(weak: true)

= Usage of Agile and Scrum
Throughout the development of _TradeTracker_, we followed an Agile methodology guided by Scrum principles.
This approach allowed our team to remain flexible and adaptive as our project evolved, particularly when balancing our external academic and personal responsibilities alongside our varying skill sets.
Agile provided us with a structure that encouraged asynchronous, continuous improvement and collaboration while emphasizing working software over rigid planning, while Scrum gave us a template for determining what should be discussed in each of our meetings.

To start, my team leveraged GitLab's issue board feature to keep track of the work we had done and each sprint's progress (i.e., the "stories").
Each of us had a pretty distinct role in the project, so determining who would take which issues/stories was pretty straightforward; I (and sometimes Thomas) would be assigned any backend issues, Thomas would be assigned to any computer vision/card scanning issues, and Jie and Andy would share frontend stories.
// TODO: Talk more about this.

#figure(
  image("../assets/issue_board.png"),
  caption: [Issue Board],
)

My team met on Monday and Wednesday mornings remotely over Discord for about an hour.
At the beginning of each meeting, we would start with a short stand-up section, where each member of the team would briefly discuss what they worked on since the last meeting, what they were planning on working on until the next meeting, and any blockers they've encountered since the previous meeting.
These meetings helped everyone on the team stay up to date on the state of the project and other team members, ensuring consistent communication despite our different schedules and workloads.

We organized our development process into two-week sprints.
The capstone course is separated into 3 sets of four weeks (for the Alpha, Beta, and Final Release phases), so we had two sprints per phase.
At our first meeting of a new sprint, we would perform issue estimation.
Throughout the sprint we all created new issues as needed that would be further triaged at the aforementioned meeting.
Near the end of each sprint (i.e., the second Wednesday of the sprint), we performed a sprint retrospective, where we spent time discussing what went well, what went poorly, how we could improve as a team, and some general shoutouts to praise any exceptional work.
The sprint retrospective was a late addition to our sprint process since we have been working quite well as a team, so we have only performed a few as of writing.

We began each sprint with an estimation of our currently open issues using story points.
Story points @agile_alliance_glossary_points are a metric for estimating how difficult a task is or how long it will take.
These meetings consisted of taking the issues in our backlog, triaging the issue (i.e., determining if the problem/feature described in the issue was already resolved or splitting the issue into multiple parts if necessary), and assigning it to the current sprint if applicable.
Moreover, we would hold vote on the issue to determine its "weight" (GitLab's representation of story points).
We performed this vote by me counting down in voice chat, and everybody sending a number using Discord's text chat feature once the countdown finished.
If we all unanimously voted, we would assign the story points to the story, and 

// Talk about code reviews

// Talk about user feedback

In summary, this adapted Agile/Scrum structure worked well for our team.
It provided a consistent rhythm for development while remaining flexible enough to accommodate external constraints, such as academic deadlines and the summer development pause.
The iterative cycle of planning, development, and reflection kept the project organized, motivated us to deliver tangible progress every sprint, and allowed us to look back on our recent progress and adapt our development processes to be more efficient and manageable.
However, we also encountered challenges, particularly around accurately coordinating schedules and maintaining our typical development cadence during busier academic weeks.
Despite these hurdles, Agile and Scrum proved to be valuable frameworks for maintaining momentum and focus throughout the project.

#pagebreak(weak: true)

= Reflection
#lorem(100)

#pagebreak(weak: true)

= Conclusion
#lorem(100)

#pagebreak(weak: true)

#bibliography("bibliography.bib", title: "References", style: "association-for-computing-machinery")
