<%@include file="header.jsp" %>

    <main id="home">

        <section id="intro">
            <h2>Welcome to Sports Hub</h2>
            <p>Your go-to source for <span class="highlight">NFL team stats</span>, standings, and game day info.</p>
            <figure>
                <img src="images/Stadium.jpg" alt="Football Stadium" width="500">
                <figcaption>Game day at the stadium</figcaption>
            </figure>
        </section>

        <section id="teams">
            <h2>Featured Teams</h2>
            <article>
                <h3>Kansas City Chiefs</h3>
                <p>Back-to-back Super Bowl champions known for their high-powered offense and clutch performances in big games.</p>
            </article>
            <article>
                <h3>San Francisco 49ers</h3>
                <p>A powerhouse NFC team with one of the most balanced rosters in the league on both sides of the ball.</p>
            </article>
            <article>
                <h3>Dallas Cowboys</h3>
                <p>America's Team with a passionate fanbase and a roster built to compete deep into the playoffs every year.</p>
            </article>
        </section>

        <section id="stats">
            <h2>2025 Season Standings</h2>
            <div class="table-container">
                <table id="stats-table">
                    <thead>
                        <tr>
                            <th>Team</th>
                            <th>Wins</th>
                            <th>Losses</th>
                            <th>Points For</th>
                            <th>Points Against</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Kansas City Chiefs</td>
                            <td>15</td>
                            <td>2</td>
                            <td>371</td>
                            <td>291</td>
                        </tr>
                        <tr>
                            <td>San Francisco 49ers</td>
                            <td>12</td>
                            <td>5</td>
                            <td>491</td>
                            <td>310</td>
                        </tr>
                        <tr>
                            <td>Dallas Cowboys</td>
                            <td>12</td>
                            <td>5</td>
                            <td>425</td>
                            <td>382</td>
                        </tr>
                        <tr>
                            <td>Green Bay Packers</td>
                            <td>10</td>
                            <td>7</td>
                            <td>394</td>
                            <td>350</td>
                        </tr>
                        <tr>
                            <td>Buffalo Bills</td>
                            <td>13</td>
                            <td>4</td>
                            <td>451</td>
                            <td>300</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>

        <section id="register">
            <h2>Fan Registration</h2>
            <form action="FormServlet" method="post">

                <label>Name:</label>
                <input type="text" name="name" placeholder="Enter your name"/><br>

                <label>Email:</label>
                <input type="text" name="email" placeholder="Enter your email"/><br>

                <label>Favorite Team:</label>
                <select name="favoriteTeam">
                    <option value="">Select a team</option>
                    <option value="Chiefs">Kansas City Chiefs</option>
                    <option value="49ers">San Francisco 49ers</option>
                    <option value="Cowboys">Dallas Cowboys</option>
                    <option value="Packers">Green Bay Packers</option>
                    <option value="Bills">Buffalo Bills</option>
                </select><br>

                <label>Preferred Content:</label>
                <select name="content" size="3" multiple>
                    <option value="scores">Live Scores</option>
                    <option value="news">Team News</option>
                    <option value="stats">Player Stats</option>
                    <option value="highlights">Highlights</option>
                </select><br>

                <label>Notifications:</label><br>
                <input type="checkbox" name="notify" value="email"> Email Updates<br>
                <input type="checkbox" name="notify" value="sms"> SMS Alerts<br>
                <input type="checkbox" name="notify" value="app"> App Notifications<br><br>

                <label>Experience Level:</label><br>
                <input type="radio" name="experience" value="casual"> Casual Fan<br>
                <input type="radio" name="experience" value="dedicated"> Dedicated Fan<br>
                <input type="radio" name="experience" value="superfan"> Super Fan<br><br>

                <label>&nbsp;</label>
                <input type="submit" value="Submit"/><br>

            </form>
        </section>

        <aside id="sidebar">
            <h3>Quick Info</h3>
            <ul>
                <li>Season: 2025 NFL</li>
                <li>Conference: AFC &amp; NFC</li>
                <li>Super Bowl: LIX</li>
            </ul>
        </aside>

    </main>

<%@include file="footer.jsp" %>