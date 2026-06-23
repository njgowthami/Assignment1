import os
import requests
import json
import streamlit as st
import pandas as pd
import mysql.connector
headers = {
	    "x-rapidapi-key": "bf00feea56msh84494bb321d8e13p14dd97jsn9a500bc9d39b",
	    "x-rapidapi-host": "cricbuzz-cricket.p.rapidapi.com",
	    "Content-Type": "application/json"
}

# Page Configuration
st.set_page_config(
    page_title="Cricket Dashboard",
    page_icon="🏏",
    layout="wide"
)

# Custom CSS
st.markdown("""
<style>

.main {
    background-color: #f7f7f7;
}

.block-container{
    padding-top:2rem;
}

.card{
    background:white;
    padding:18px;
    border-radius:12px;
    border:1px solid #e6e6e6;
    box-shadow:0px 2px 6px rgba(0,0,0,.08);
}

.small{
    color:gray;
    font-size:14px;
}

.score{
    font-size:28px;
    font-weight:bold;
    color:#0f62fe;
}

.team{
    font-size:18px;
    font-weight:600;
}
.stat-label {
    font-size: 13px;
    color: #6b7280;
    font-weight: 500;
    margin-bottom: 2px;
}
.stat-value {
    font-size: 26px;
    font-weight: 700;
    color: #111827;
    margin-bottom: 10px;
}
.stat-average {
    font-size: 22px;
    font-weight: 700;
    color: #111827;
}
.subsection-title {
    font-size: 15px;
    font-weight: 600;
    color: #374151;
    margin-top: 15px;
    margin-bottom: 15px;
}
</style>
""", unsafe_allow_html=True)

st.markdown("""
<style>
    div.stButton > button:first-child {
        background-color: #4CAF50;
        color: white;
        border-radius: 6px;
        border: none;
        font-weight: 600;
    }

    div.stButton > button:first-child:hover {
        background-color: #388E3C;
        color: white;
    }
</style>
""", unsafe_allow_html=True)

# Sidebar
st.sidebar.title("🏏 Cricket Dashboard")

page = st.sidebar.selectbox(
    "Navigation",
    [
        "🏏 Live Match Dashboard",
        "👤 Player Statistics",
        "📊 SQL Analytics",
        "✏️ CRUD Operations"
    ]
)
#show_debug = st.sidebar.checkbox("Show Debug Info")

def load_data(match_type):    
    file_path = f"data/{match_type}.json"
    # If file exists, read from it
    if os.path.exists(file_path):
        with open(file_path, "r", encoding="utf-8") as f:
            data = json.load(f)
    else:
        url = "https://cricbuzz-cricket.p.rapidapi.com/matches/v1/"+match_type        
        response = requests.get(url, headers=headers)
        data = response.json()
        # Create data folder if it doesn't exist
        os.makedirs("data", exist_ok=True)

        # Save response
        with open(file_path, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=4)    
    
    count = 0
    for type_match in data.get('typeMatches',[]):
        for series_match in type_match.get('seriesMatches',[]):
            series_data=series_match.get('seriesAdWrapper', {})
            series_id=series_data.get('seriesId')
            series_name=series_data.get('seriesName')

            for match in series_data.get("matches", []):
                info = match.get("matchInfo", {})

                match_id = info.get("matchId")
                match_desc = info.get("matchDesc")
                match_format = info.get("matchFormat")
                start_date = info.get("startDate")
                status = info.get("status")

                team1 = info.get("team1", {}).get("teamName")
                team2 = info.get("team2", {}).get("teamName")

                venue = info.get("venueInfo", {}).get("ground")

                matches.append({
                    "series_id": series_id,
                    "series_name": series_name,
                    "match_id": match_id,
                    "match_desc": match_desc,
                    "match_format": match_format,
                     "team1": team1,
                    "team2": team2,
                    "venue": venue,
                    "start_date": start_date,
                    "status": status,
                    "match_type": match_type
                })   
                # Only keep first 5 recent matches
                if match_type == "recent":
                    count += 1
                    if count == 5:
                        return matches
    return matches
  
if page == "🏏 Live Match Dashboard":
    st.title("🏏 Live Match Dashboard")
    
    matches = []
    matches = load_data(match_type="live")
    matches = load_data(match_type="recent")
    matches = load_data(match_type="upcoming")
    selected_match = st.selectbox(
    "Select Match",
    matches,
    format_func=lambda x: f"{x['match_desc']}: {x['team1']} vs {x['team2']} - {x['match_type'].capitalize()} ({x['match_id']})")
    
    st.divider()

    # Match Information

    st.markdown("### Match Information")

    st.markdown(f"""
    <div class="card">
        <div class="team">{selected_match['match_desc']} : {selected_match['team1']} vs {selected_match['team2']} - {selected_match['match_type'].capitalize()}</div>
        <br><br>
        Venue: {selected_match['venue']}
        <br><br>
        Match Date : {selected_match['start_date']}
        <br><br>
        Format: {selected_match['match_format']}
        <br><br>
        City: {selected_match['match_format']}
        <br><br>
        Status: {selected_match['status']}
        <br><br>
        Match ID: {selected_match['match_id']}
    </div>
    """, unsafe_allow_html=True)

    
    st.write("")

    
    # Current Score
    st.markdown("### 📊 Current Score")

    match_type = selected_match["match_type"].lower()
    match_id = selected_match["match_id"]

    if "upcoming" in match_type:
        st.markdown("""
        <div style="
            background:#fff8db;
            border:1px solid #ffe58f;
            padding:12px;
            border-radius:6px;
            color:#8a6d3b;
            font-weight:500;">
            No score information available yet.
        </div>
        """, unsafe_allow_html=True)
        st.write("")
    else:
        file_path = f"data/Match/{match_id}.json"
        if os.path.exists(file_path):
            with open(file_path, "r", encoding="utf-8") as f:
                idata = json.load(f)
        else:    

            url = "https://cricbuzz-cricket.p.rapidapi.com/mcenter/v1/"+match_id+"/scard"
            response = requests.get(url, headers=headers)
            idata = response.json()

            # Create data folder if it doesn't exist
            os.makedirs("idata", exist_ok=True)

            # Save response
            with open(file_path, "w", encoding="utf-8") as f:
                json.dump(idata, f, indent=4)
        
        left, right = st.columns(2)

        with left:
            if len(idata['scorecard']) >= 1:
                st.success(f"Innings 1 - {idata['scorecard'][0]['score']} / {idata['scorecard'][0]['wickets']} ({idata['scorecard'][0]['overs']} Overs)")
            else:
                st.success("Innings 1 - Information not  available")

        with right:
            if len(idata['scorecard']) >= 2:
                st.success(f"Innings 2 - {idata['scorecard'][1]['score']} / {idata['scorecard'][1]['wickets']} ({idata['scorecard'][0]['overs']} Overs)")
            else:
                st.success("Innings 2 - Information not  available")

        st.write("")          

        st.markdown("### 📋 Detailed Scorecard")

        if st.button("📕 Load Full Scorecard"):
            #st.write("Load the scorecard API here...")
            # Full Scorecard
            st.markdown("### Innings 1")
            if len(idata['scorecard']) >= 1:                
                #for each in idata['scorecard'][0]['batsman']:
                # ---------------- Batting ----------------
                st.markdown("#### 🏏 Batting")

                batting1 = []

                for batter in idata['scorecard'][0]['batsman']:
                    batting1.append({
                        "Batter": batter["name"],
                        "Runs": batter["runs"],
                        "Balls": batter["balls"],
                        "4s": batter["fours"],
                        "6s": batter["sixes"],
                        "Strike Rate": batter["strkrate"],
                        "Dismissal": batter["outdec"] if batter["outdec"] else "Did not bat"
                    })

                batting1_df = pd.DataFrame(batting1)

                st.dataframe(
                    batting1_df,
                    use_container_width=True,
                    hide_index=True
                )
                    

                # ---------------- Bowling ----------------
                st.markdown("#### 🎯 Bowling")

                bowling1 = []

                for bowler in idata['scorecard'][0]["bowler"]:
                    bowling1.append({
                        "Bowler": bowler["name"],
                        "Overs": bowler["overs"],
                        "Maidens": bowler["maidens"],
                        "Runs": bowler["runs"],
                        "Wickets": bowler["wickets"],
                        "Economy": bowler["economy"]
                    })

                bowling1_df = pd.DataFrame(bowling1)

                st.dataframe(
                    bowling1_df,
                    use_container_width=True,
                    hide_index=True
                )

                # ---------------- Extras ----------------
                extras = idata['scorecard'][0]["extras"]

                st.markdown(
                    f"**Extras:** {extras['total']} "
                    f"(B {extras['byes']}, LB {extras['legbyes']}, "
                    f"NB {extras['noballs']}, WD {extras['wides']})"
                )

                st.divider()
            else:
                st.write("Information not available")  
            st.write()

            st.markdown("### Innings 2")
            #for each in idata['scorecard'][0]['batsman']:
            # ---------------- Batting ----------------
            if len(idata['scorecard']) >= 2:
                st.markdown("#### 🏏 Batting")

                batting1 = []

                for batter in idata['scorecard'][1]['batsman']:
                    batting1.append({
                        "Batter": batter["name"],
                        "Runs": batter["runs"],
                        "Balls": batter["balls"],
                        "4s": batter["fours"],
                        "6s": batter["sixes"],
                        "Strike Rate": batter["strkrate"],
                        "Dismissal": batter["outdec"] if batter["outdec"] else "Did not bat"
                    })

                batting1_df = pd.DataFrame(batting1)

                st.dataframe(
                    batting1_df,
                    use_container_width=True,
                    hide_index=True
                )
                    

                # ---------------- Bowling ----------------
                st.markdown("#### 🎯 Bowling")

                bowling1 = []

                for bowler in idata['scorecard'][1]["bowler"]:
                    bowling1.append({
                        "Bowler": bowler["name"],
                        "Overs": bowler["overs"],
                        "Maidens": bowler["maidens"],
                        "Runs": bowler["runs"],
                        "Wickets": bowler["wickets"],
                        "Economy": bowler["economy"]
                    })

                bowling1_df = pd.DataFrame(bowling1)
                st.dataframe(
                    bowling1_df,               
                    use_container_width=True,
                    hide_index=True
                )

                # ---------------- Extras ----------------
                extras = idata['scorecard'][1]["extras"]

                st.markdown(
                    f"**Extras:** {extras['total']} "
                    f"(B {extras['byes']}, LB {extras['legbyes']}, "
                    f"NB {extras['noballs']}, WD {extras['wides']})"
                )
            else:
                st.write("Information not available")                

    st.write("")


if page == "👤 Player Statistics":
    st.title("👤 Player Statistics")
    st.write("")
    st.write("")
    search_text = st.text_input(
        "Search Player Name",
        placeholder="Type at least 3 characters..."
    )
    selected_player = None

    
    if len(search_text.strip()) >= 3:
        ###
        file_path = f"data/PlayerSearch/{search_text}.json"
        if os.path.exists(file_path):
            with open(file_path, "r", encoding="utf-8") as f:
                search_data = json.load(f)
        else:    

            url = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/search"

            querystring = {"plrN":search_text}
            response = requests.get(url, headers=headers, params=querystring)

            search_data = response.json()

            # Create data folder if it doesn't exist
            os.makedirs("search_data", exist_ok=True)

            # Save response
            with open(file_path, "w", encoding="utf-8") as f:
                json.dump(search_data, f, indent=4)
        players =[]
        i = 0
        for i in range (len(search_data['player'])):
            players.append({
                "player_name": search_data['player'][i]['name'],
                "player_id": search_data['player'][i]['id']
                })
        ###

        players = pd.DataFrame({
            "player_name": [p["name"] for p in search_data["player"]],
            "player_id": [p["id"] for p in search_data["player"]]
        })

        filtered_id = players["player_id"][0]

        filtered_players = players[
            players["player_name"].str.contains(
                search_text,
                case=False,
                na=False
            )
        ]

        if not filtered_players.empty:
            selected_player = st.selectbox(
                "Select Player",
                options=filtered_players["player_name"].tolist(),
                index=None,
                placeholder="Choose a player"
            )
        else:
            st.warning("No matching players found.")

    elif search_text:
        st.info("Enter at least 3 characters to see suggestions.")

    # Show details after selection
    if selected_player:
        st.success(f"Selected: {selected_player}")
        player_id = filtered_id
        file_path = f"data/PlayerInfo/{player_id}.json"
        if os.path.exists(file_path):
            with open(file_path, "r", encoding="utf-8") as f:
                player_info = json.load(f)
        else: 
            url = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/"+player_id

            response = requests.get(url, headers=headers)
            player_info = response.json()

            # Create data folder if it doesn't exist
            os.makedirs("player_info", exist_ok=True)

            # Save response
            with open(file_path, "w", encoding="utf-8") as f:
                json.dump(player_info, f, indent=4)

        # Fetch and display player details here 
        # ---------------- Main ----------------
        st.title(f"{selected_player} - Player Profile")

        # Header
        col1, col2 = st.columns([1,5])

        with col1:
            st.write(f"Fullname:  {player_info['fullName']}")           

        with col2:
            #st.image(f"{player_info['image']}", width=120)
            st.write("")            

        # ---------------- Tabs ----------------
        tab1, tab2, tab3 = st.tabs(
            ["👤 Profile", "🏏 Batting Stats", "🎯 Bowling Stats"]
        )

        # --------------------------------------------------
        # Profile Tab
        # --------------------------------------------------
        with tab1:

            st.header("📍 Personal Information")

            c1, c2, c3 = st.columns(3)

            with c1:
                st.subheader("🏏 Cricket Details")
                st.write(f"Role : {player_info['role']}")
                st.write(f"Batting : {player_info['bat']}")
                st.write(f"Bowling : {player_info['bowl']}")
                st.write(f"International Team : {player_info['intlTeam']}")

            with c2:
                st.subheader("📌 Personal Details")
                st.write(f"DOB : {player_info['DoB']}")
                st.write(f"Birth Place : {player_info['birthPlace']}")
                st.write(f"Height : {player_info['height']}")

            with c3:
                st.subheader("🏆 Teams Played")
                teams = player_info['teams'].split(",")
                for each in teams:
                    st.write(f"- {each.strip()}")

        # --------------------------------------------------
        # Batting Tab
        # --------------------------------------------------
        with tab2:    

            player_id = filtered_id
            file_path = f"data/PlayerInfo/{player_id}_batting.json"
            if os.path.exists(file_path):
                with open(file_path, "r", encoding="utf-8") as f:               
                    bat_info = json.load(f)
            else: 

                url = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/"+player_id+"/batting"
                response = requests.get(url, headers=headers)

                bat_info = response.json()

                # Create data folder if it doesn't exist
                os.makedirs("bat_info", exist_ok=True)

                # Save response
                with open(file_path, "w", encoding="utf-8") as f:
                    json.dump(bat_info, f, indent=4)             
            
            bat =[]
            c1 = len(bat_info['values'])
            for j in range(c1):
                bat.append(bat_info['values'][j])
            bat_df = pd.DataFrame(bat)
            new_bat=[] 
            for each in bat_df['values']: 
                new_Str=""  
                for l in range (0,5):             
                    test = each[l]                                 
                    if l!=0 or l!=4:
                        new_Str = new_Str + str(each[l]) + ","
                    if l==4:
                        new_Str = new_Str + str(each[l])
                
                new = new_Str.split(",")
                
                new_bat.append({
                    "Statistics": new[0],
                    "Test": new[1],
                    "ODI": new[2],
                    "T20": new[3],
                    "IPL": new[4]
                })
            new_batdf= pd.DataFrame(new_bat)
            # ---------- Career Overview ----------
            st.markdown('<div class="subsection-title">📶 Career Overview</div>', unsafe_allow_html=True)
            # ---------- Data ----------
            formats = ["Test", "ODI", "T20", "IPL"]
            matches = [new_bat[0]['Test'], new_bat[0]['ODI'], new_bat[0]['T20'], new_bat[0]['IPL']]
            runs = [new_bat[2]['Test'], new_bat[2]['ODI'], new_bat[2]['T20'], new_bat[2]['IPL']]
            averages = [new_bat[5]['Test'], new_bat[5]['ODI'], new_bat[5]['T20'], new_bat[5]['IPL']]
 
            cols = st.columns(4)
            for col, fmt, m, r, avg in zip(cols, formats, matches, runs, averages):
                with col:
                    st.markdown(f'<div class="subsection-title">{fmt}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Matches</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{m}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Runs</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{r}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Average</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{avg}</div>', unsafe_allow_html=True)
            st.header("🏏 Detailed Statistics ")
            st.dataframe(new_batdf, use_container_width=True, hide_index=True) 

        # --------------------------------------------------
        # Bowling Tab
        # --------------------------------------------------
        with tab3:
            player_id = filtered_id
            file_path = f"data/PlayerInfo/{player_id}_bowling.json"
            if os.path.exists(file_path):
                with open(file_path, "r", encoding="utf-8") as f:               
                    bowl_info = json.load(f)
            else:
                url = "https://cricbuzz-cricket.p.rapidapi.com/stats/v1/player/"+player_id+"/bowling"           

                response = requests.get(url, headers=headers)

                bowl_info = response.json()
                # Create data folder if it doesn't exist
                os.makedirs("bowl_info", exist_ok=True)

                # Save response
                with open(file_path, "w", encoding="utf-8") as f:
                    json.dump(bowl_info, f, indent=4)

                         
            bo =[]
            c1 = len(bowl_info['values'])
            for j in range(c1):
                bo.append(bowl_info['values'][j])
            bo_df = pd.DataFrame(bo)
            new_bo=[] 
            for each in bo_df['values']: 
                new_Str=""  
                for l in range (0,5):             
                    test = each[l]                                 
                    if l!=0 or l!=4:
                        new_Str = new_Str + str(each[l]) + ","
                    if l==4:
                        new_Str = new_Str + str(each[l])
                
                new = new_Str.split(",")
                
                new_bo.append({
                    "Statistics": new[0],
                    "Test": new[1],
                    "ODI": new[2],
                    "T20": new[3],
                    "IPL": new[4]
                })
            new_bodf= pd.DataFrame(new_bo)
            # ---------- Career Overview ----------
            st.markdown('<div class="subsection-title">📶 Career Overview</div>', unsafe_allow_html=True)
            # ---------- Data ----------
            formats = ["Test", "ODI", "T20", "IPL"]
            matches = [new_bo[0]['Test'], new_bo[0]['ODI'], new_bo[0]['T20'], new_bo[0]['IPL']]
            wickets = [new_bo[5]['Test'], new_bo[5]['ODI'], new_bo[5]['T20'], new_bo[5]['IPL']]
            economy= [new_bo[7]['Test'], new_bo[7]['ODI'], new_bo[7]['T20'], new_bo[7]['IPL']]
 
            cols = st.columns(4)
            for col, fmt, m, r, avg in zip(cols, formats, matches, wickets, economy):
                with col:
                    st.markdown(f'<div class="subsection-title">{fmt}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Matches</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{m}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Runs</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{r}</div>', unsafe_allow_html=True)
                    st.markdown('<div class="stat-label">Average</div>', unsafe_allow_html=True)
                    st.markdown(f'<div class="stat-value">{avg}</div>', unsafe_allow_html=True)
            st.header("🎯 Detailed Statistics ")

            st.dataframe(new_bodf, use_container_width=True, hide_index=True)
 

def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="dbpwd",
        database="cric_buzz",
        auth_plugin="mysql_native_password"
    )
    

def run_query(sql):
    conn = get_connection()
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.execute(sql)
        if(sql.strip().upper().startswith("SELECT")):            
            rows = cursor.fetchall()
            return pd.DataFrame(rows)
        else:
            conn.commit()


    finally:
        cursor.close()
        conn.close()

if page == "📊 SQL Analytics":  
    QUESTIONS = [
        {
            "title": "Find all players who represent India",#1
            "sql": """SELECT name as "PLAYER NAME",role as "ROLE",bat_style as "BATTING STYLE",bowl_style as "BOWLING STYLE"
            FROM ind_players;""",
            "dbsql": """SELECT * FROM ind_players;""",
            "table": "IND_PLAYERS",
        },
        {
            "title": "Show all cricket matches that were played in the last Few days",#2
            "sql": """SELECT match_description AS "Match Description",
                team1 AS "Team 1",
                team2 AS "Team 2",
                CONCAT(venue, ', ', city) AS "Venue",
                match_date AS "Match Date",
                result AS "Result"
                FROM recent_odi_matches
                ORDER BY match_date DESC
                LIMIT 10;""",
            "dbsql": """SELECT * FROM recent_odi_matches;""",
            "table": "RECENT_ODI_MATCHES",
        },
        {
            "title": "List the top 10 highest run scorers in ODI cricket.",#3
            "sql": """SELECT player_name AS "Player Name", runs AS "Total Runs", average AS "Batting Average", hundreds AS "Centuries"
                FROM odi_player_high_score
                ORDER BY runs DESC
                LIMIT 10;""",
            "dbsql": """SELECT * FROM odi_player_high_score;""",
            "table": "ODI_PLAYER_HIGH_SCORE",
        },
        {
            "title": "Display all cricket venues that have a seating capacity of more than 25,000 spectators",#4
            "sql": """SELECT venue_name AS "Venue Name", city AS "City", country AS "Country", seating_capacity AS "Capacity" 
                FROM cricket_venues
                WHERE seating_capacity > 25000
                ORDER BY seating_capacity DESC;""",
            "dbsql": """SELECT * FROM cricket_venues;""",
            "table": "CRICKET_VENUES",
        },
        {
            "title": "Calculate how many matches each team has won",#5
            "sql": """SELECT team_name AS "Team Name", COUNT(*) AS "Total Wins"
                FROM team_match_results
                WHERE result = 'Won'
                GROUP BY team_name
                ORDER BY COUNT(*) DESC;""",
            "dbsql": """SELECT * FROM team_match_results;""",
            "table": "TEAM_MATCH_RESULTS",
        },
        {
            "title": "Count how many players belong to each playing role",#6
            "sql": """SELECT role AS "Playing Role", COUNT(*) AS "Total Players"
                FROM ind_players
                GROUP BY role
                ORDER BY COUNT(*) DESC;""",
            "dbsql": """SELECT * FROM ind_players;""",
            "table": "IND_PLAYERS",
        },
        {
            "title": "Find the highest individual batting score achieved in each cricket format (Test, ODI, T20I)",#7
            "sql": """SELECT format AS "Format", player_name AS "Player Name", runs AS "Highest Score", opposition AS "Opponent", match_date AS "Date"
                FROM batting_scores_top3_with_format bs1
                WHERE runs = (
                    SELECT MAX(runs)
                    FROM batting_scores_top3_with_format bs2
                    WHERE bs1.format = bs2.format
                )
                ORDER BY runs DESC;""",
            "dbsql": """SELECT * FROM batting_scores_top3_with_format;""",
            "table": "batting_scores_top3_with_format",
        },
        {
            "title": "Show all cricket series that started in the year 2024.",#8
            "sql": """SELECT series_name AS "Series Name", format AS "Format", start_date AS "Start Date",end_date AS "End Date", host_country AS "Host Country"
                FROM cricket_series_2024
                WHERE YEAR(start_date) = 2024
                ORDER BY start_date ASC;""",
            "dbsql": """SELECT * FROM cricket_series_2024;""",
            "table": "cricket_series_2024",
        },
        {
            "title": "Players who have scored more than 1000 runs AND taken more than 50 wickets in their career",#9
            "sql": """SELECT player_name AS "Player Name", runs AS "Total Runs", wickets AS "Total Wickets", format AS "Format"
                FROM allrounder_stats
                WHERE runs > 1000 AND wickets > 50
                ORDER BY runs DESC;""",
            "dbsql": """SELECT * FROM allrounder_stats;""",
            "table": "allrounder_stats",
        },
        {
            "title": "Get details of the last 20 completed matches.",#10
            "sql": """SELECT match_description AS "Match Description", team1 AS "Team 1", team2 AS "Team 2", winner AS "Winner",
                CONCAT(victory_margin, ' (', victory_type, ')') AS "Victory Details",
                venue AS "Venue",
                match_date AS "Match Date"
                FROM completed_matches
                ORDER BY match_date DESC
                LIMIT 20;""",
            "dbsql": """SELECT * FROM completed_matches;""",
            "table": "completed_matches",
        },
        {
            "title": "Compare each player's performance across different cricket formats.",#11
            "sql": """SELECT player_name AS "Player Name",
                SUM(CASE WHEN format = 'Test' THEN runs ELSE 0 END) AS "Test Runs",
                SUM(CASE WHEN format = 'ODI' THEN runs ELSE 0 END) AS "ODI Runs",
                SUM(CASE WHEN format = 'T20I' THEN runs ELSE 0 END) AS "T20I Runs",
                ROUND(SUM(runs) / NULLIF(SUM(dismissals), 0),2) AS "Overall Batting Average",
                COUNT(DISTINCT format) AS formats_played
            FROM player_format_stats
            GROUP BY player_name
            HAVING COUNT(DISTINCT format) >= 2
            ORDER BY SUM(runs) DESC;""",
            "dbsql": """SELECT * FROM player_format_stats;""",
            "table": "player_format_stats",
        },
        {
            "title": " Analyze each international team's performance when playing at home versus playing away.",#12
            "sql": """SELECT team_name,
    SUM(CASE WHEN location = 'Home' THEN 1 ELSE 0 END) AS home_wins,
    SUM(CASE WHEN location = 'Away' THEN 1 ELSE 0 END) AS away_wins
	FROM (SELECT team1 AS team_name, winner, venue_country,
        CASE 
            WHEN team1 = winner AND team1 = venue_country THEN 'Home'
            WHEN team1 = winner AND team1 <> venue_country THEN 'Away'
            ELSE NULL
        END AS location
    FROM match_results

    UNION ALL

    SELECT
        team2 AS team_name,
        winner,
        venue_country,
        CASE 
            WHEN team2 = winner AND team2 = venue_country THEN 'Home'
            WHEN team2 = winner AND team2 <> venue_country THEN 'Away'
            ELSE NULL
        END AS location
    FROM match_results
) t
WHERE winner = team_name
GROUP BY team_name
ORDER BY (home_wins + away_wins) DESC;""",
            "dbsql": """SELECT * FROM match_results;""",
            "table": "match_results",
        },
        {
            "title": "Identify batting partnerships where two consecutive batsmen.",#13
            "sql": """SELECT s1.innings_id AS "Innings", s1.player_name AS "Player 1", s2.player_name AS "Player 2", s1.batting_position AS "Position 1",
                    s2.batting_position AS "Position 2", (s1.runs + s2.runs) AS "Combined Runs"
                    FROM batting_scorecard s1
                    JOIN batting_scorecard s2
                    ON s1.innings_id = s2.innings_id
                    AND s2.batting_position = s1.batting_position + 1
                    WHERE (s1.runs + s2.runs) >= 100
                    ORDER BY s1.innings_id, s1.batting_position;""",
            "dbsql": """SELECT * FROM batting_scorecard;""",
            "table": "batting_scorecard",
        },
        {
            "title": "Examine bowling performance at different venues.",#14
            "sql": """SELECT player_name AS "Bowler", venue_name AS "Venue", COUNT(*) AS "Matches Played", SUM(wickets) AS "Total Wickets", 
                    ROUND(SUM(runs_conceded) / SUM(overs),2) AS "Average Economy Rate"
                    FROM bowling_performance
                    WHERE overs >= 4
                    GROUP BY player_name, venue_name
                    HAVING COUNT(*) >= 3
                    ORDER BY "Total Wickets" DESC, "Average Economy Rate";""",
            "dbsql": """SELECT * FROM bowling_performance;""",
            "table": "bowling_performance",
        },
        {
            "title": "Identify players who perform exceptionally well in close matches.",#15
            "sql": """SELECT bp.player_name, ROUND(AVG(bp.runs),2) AS average_runs, COUNT(*) AS close_matches_played,
                SUM(
                    CASE
                        WHEN bp.team_name = cm.winner
                        THEN 1
                        ELSE 0
                    END
                ) AS matches_won
            FROM batting_performance bp JOIN cricket_matches cm ON bp.match_id = cm.match_id
            WHERE 
            ((cm.victory_type='Runs' AND cm.victory_margin < 50) OR (cm.victory_type='Wickets'AND cm.victory_margin < 5))
            GROUP BY bp.player_name
            ORDER BY average_runs DESC;""",
            "dbsql": """select * from batting_performance bp, cricket_matches cm where bp.match_id = cm.match_id;""",
            "table": "batting_performance ",
        },
        {
            "title": "Identify players who perform exceptionally well in close matches.",#16
            "sql": """SELECT bp.player_name, ROUND(AVG(bp.runs),2) AS average_runs, COUNT(*) AS close_matches_played,
                SUM(
                    CASE
                        WHEN bp.team_name = cm.winner
                        THEN 1
                        ELSE 0
                    END
                ) AS matches_won
            FROM batting_performance bp JOIN cricket_matches cm ON bp.match_id = cm.match_id
            WHERE 
            ((cm.victory_type='Runs' AND cm.victory_margin < 50) OR (cm.victory_type='Wickets'AND cm.victory_margin < 5))
            GROUP BY bp.player_name
            ORDER BY average_runs DESC;""",
            "dbsql": """select * from batting_performance bp, cricket_matches cm where bp.match_id = cm.match_id;""",
            "table": "batting_performance ",
        },
        {
            "title": "Identify players who perform exceptionally well in close matches.",#17
            "sql": """SELECT player_name, YEAR(match_date) AS year, COUNT(*) AS matches_played, ROUND(AVG(runs),2) AS average_runs_per_match, ROUND(SUM(runs) * 100.0 / SUM(balls_faced),2) AS average_strike_rate
                FROM player_batting_yearly
                WHERE YEAR(match_date) >= 2020
                GROUP BY player_name, YEAR(match_date)
                HAVING COUNT(*) >= 5
                ORDER BY year, average_runs_per_match DESC;""",
            "dbsql": """select * from player_batting_yearly;""",
            "table": "player_batting_yearly ",
        },
        {
            "title": " Find the most economical bowlers in limited-overs cricket (ODI and T20 formats)",#18
            "sql": """SELECT toss_decision AS "Toss Decision", COUNT(*) AS "Total Matches", SUM(
        CASE
            WHEN toss_winner = match_winner
            THEN 1
            ELSE 0
        END
        ) AS "Matches Won After Winning Toss",
        ROUND(
            SUM(
                CASE
                    WHEN toss_winner = match_winner
                    THEN 1
                    ELSE 0
                END
        ) * 100.0 / COUNT(*),
        2
        ) AS "Winning Percentage"
        FROM match_toss_results GROUP BY toss_decision ORDER BY toss_decision;""",
            "dbsql": """select * from match_toss_results;""",
            "table": "match_toss_results ",
        },
        {
            "title": " Determine which batsmen are most consistent in their scoring",#19
            "sql": """SELECT player_name,COUNT(*) AS innings_played,ROUND(AVG(runs),2) AS average_runs,ROUND(STDDEV_SAMP(runs),2) AS standard_deviation,ROUND(AVG(balls_faced),2) AS average_balls_face
            FROM batting_innings
            WHERE match_date >= '2022-01-01' AND balls_faced >= 10
            GROUP BY player_name
            HAVING COUNT(*) >= 5
            ORDER BY standard_deviation ASC,average_runs DESC;""",
            "dbsql": """select * from batting_innings;""",
            "table": "batting_innings ",
        },
        {
            "title": "How many matches each player has played in different cricket formats and their batting average",#20
            "sql": """SELECT player_name,SUM(CASE 
            WHEN format='Test'
            THEN matches
            ELSE 0
        END) AS test_matches,
    MAX(CASE
            WHEN format='Test'
            THEN batting_average
        END) AS test_average,
    SUM(CASE
            WHEN format='ODI'
            THEN matches
            ELSE 0
        END) AS odi_matches,
    MAX(CASE
            WHEN format='ODI'
            THEN batting_average
        END) AS odi_average,
    SUM(CASE
            WHEN format='T20I'
            THEN matches
            ELSE 0
        END) AS t20_matches,
    MAX(CASE
            WHEN format='T20I'
            THEN batting_average
        END) AS t20_average,
    SUM(matches) AS total_matches

FROM player_format_statistics GROUP BY player_name HAVING SUM(matches) >= 20 ORDER BY total_matches DESC;""",
            "dbsql": """select * from player_format_statistics;""",
            "table": "player_format_statistics ",
        },
        {
            "title": "Create a comprehensive performance ranking system for players",#21
            "sql": """SELECT player_name,format,runs_scored,wickets_taken,catches,stumpings,run_outs,ROUND(((runs_scored * 0.01)+(batting_average * 0.5)+(strike_rate * 0.3))
+((wickets_taken * 2)+((50-IF(bowling_average=0,50,bowling_average))*0.5)+((6-IF(economy_rate=0,6,economy_rate))*2))+(catches*0.30)+(stumpings*0.50)+(run_outs*0.40),2)
AS performance_score,
RANK() OVER(PARTITION BY format
ORDER BY ((runs_scored*0.01)+(batting_average*0.5)+(strike_rate*0.3)+(wickets_taken*2)+((50-IF(bowling_average=0,50,bowling_average))*0.5)+((6-IF(economy_rate=0,6,economy_rate))*2)
+(catches*0.30)+(stumpings*0.50)+(run_outs*0.40)) DESC) AS ranking
FROM player_performance
ORDER BY format, ranking;""",
            "dbsql": """select * from player_performance;""",
            "table": "player_performance",
        },
        {
            "title": "Build a head-to-head match prediction analysis between teams.",#22
            "sql": """SELECT team1,team2,COUNT(*) AS total_matches,
SUM(CASE WHEN winner=team1 THEN 1 ELSE 0 END) AS team1_wins,
SUM(CASE WHEN winner=team2 THEN 1 ELSE 0 END) AS team2_wins,
ROUND(SUM(CASE WHEN winner=team1 THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS team1_win_percentage,
ROUND(SUM(CASE WHEN winner=team2 THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS team2_win_percentage,
ROUND(AVG(CASE WHEN winner=team1 THEN victory_margin END),2) AS avg_margin_team1,
ROUND(AVG(CASE WHEN winner=team2 THEN victory_margin END),2) AS avg_margin_team2
FROM head_to_head_matches
WHERE match_date >= DATE_SUB(CURDATE(),INTERVAL 3 YEAR)
GROUP BY team1,team2
HAVING COUNT(*)>=5;""",
            "dbsql": """select * from head_to_head_matches;""",
            "table": "head_to_head_matches",
        },
        {
            "title": "Analyze recent player form and momentum.",#23
            "sql": """WITH ranked AS
(
SELECT *, ROW_NUMBER() OVER
(PARTITION BY player_name ORDER BY match_date DESC) rn
FROM player_recent_innings),
last10 AS
(SELECT * FROM ranked WHERE rn<=10),
last5 AS
(SELECT * FROM ranked WHERE rn<=5)
SELECT l10.player_name, ROUND(AVG(CASE WHEN l10.rn<=5 THEN l10.runs END),2) AS avg_last5,
ROUND(AVG(l10.runs),2) AS avg_last10,
ROUND(SUM(l10.runs)*100/SUM(l10.balls_faced),2) AS strike_rate,
SUM(
CASE
WHEN l10.runs>=50
THEN 1
ELSE 0
END
)AS fifty_plus_scores,
ROUND(STDDEV_SAMP(l10.runs),2) AS consistency_score,
CASE
WHEN
AVG(CASE WHEN l10.rn<=5 THEN l10.runs END)>=75
AND STDDEV_SAMP(l10.runs)<20
THEN 'Excellent Form'
WHEN
AVG(CASE WHEN l10.rn<=5 THEN l10.runs END)>=55
THEN 'Good Form'
WHEN
AVG(CASE WHEN l10.rn<=5 THEN l10.runs END)>=35
THEN 'Average Form'
ELSE 'Poor Form'
END AS form_category

FROM last10 l10 GROUP BY player_name ORDER BY avg_last5 DESC;""",
            "dbsql": """select * from player_recent_innings;""",
            "table": "player_recent_innings",
        },
        {
            "title": " Study successful batting partnerships to identify the best player combinations.",#24
            "sql": """SELECT player1,player2,format,COUNT(*) AS partnerships,ROUND(AVG(partnership_runs),2)AS average_partnership,
SUM(
CASE
WHEN partnership_runs>=50
THEN 1
ELSE 0
END
) AS fifty_plus_partnerships,
MAX(partnership_runs) AS highest_partnership,
ROUND(
SUM(
CASE
WHEN partnership_runs>=50
THEN 1
ELSE 0
END
)*100.0
/
COUNT(*)
,2)
AS success_rate
FROM batting_partnerships
WHERE batting_position2 = batting_position1 + 1
GROUP BY player1,player2,format
HAVING COUNT(*)>=5
ORDER BY success_rate DESC,average_partnership DESC;""",
            "dbsql": """select * from batting_partnerships;""",
            "table": "batting_partnerships",
        },
        {
            "title": "Perform a time-series analysis of player performance evolution.",#25
            "sql": """WITH base AS(SELECT player_name,YEAR(match_date) AS yr,QUARTER(match_date) AS qr,runs,balls_faced,ROUND(runs*100.0/balls_faced,2) AS strike_rate FROM player_quarterly_performance),
quarterly AS(SELECT player_name,yr,qr,COUNT(*) AS matches,AVG(runs) AS avg_runs,AVG(strike_rate) AS avg_sr FROM base GROUP BY player_name,yr,qr HAVING COUNT(*)>=3),
trend AS
(
SELECT *,
LAG(avg_runs) OVER (PARTITION BY player_name ORDER BY yr,qr) AS prev_runs,
LAG(avg_sr) OVER (PARTITION BY player_name ORDER BY yr,qr) AS prev_sr
FROM quarterly
),
final AS
(
SELECT player_name,yr,qr,avg_runs,avg_sr,CASE
WHEN avg_runs > prev_runs AND avg_sr > prev_sr THEN 'Improving'
WHEN avg_runs < prev_runs AND avg_sr < prev_sr THEN 'Declining'
ELSE 'Stable'
END AS quarter_trend
FROM trend
)
SELECT player_name,ROUND(AVG(avg_runs),2) AS career_avg_runs,ROUND(AVG(avg_sr),2) AS career_avg_sr,COUNT(*) AS quarters_analyzed,
CASE
WHEN AVG(avg_runs) > 70 THEN 'Career Ascending'
WHEN AVG(avg_runs) < 50 THEN 'Career Declining'
ELSE 'Career Stable'
END AS career_phase
FROM final GROUP BY player_name ORDER BY career_avg_runs DESC;""",
            "dbsql": """select * from player_quarterly_performance;""",
            "table": "player_quarterly_performance",
        },
    ]
    # --------------------------------------------------------------------------
    # Main page
    # --------------------------------------------------------------------------
    st.title("📊 Cricket SQL Analytics")
    st.subheader("🏏 Database Query Questions")
 
    question_labels = [f"{i + 1}. {q['title']}" for i, q in enumerate(QUESTIONS)]
    selected_label = st.selectbox("Select a question to analyze:", question_labels)
    selected_index = question_labels.index(selected_label)
    selected_question = QUESTIONS[selected_index]


    st.markdown(f"### {selected_label}")
 
    with st.expander("🔍 View SQL Query"):
        st.code(selected_question["sql"], language="sql")
 
    execute_clicked = st.button("▶️ Execute Query", type="primary")
 
    # Remember the last executed question so results persist across reruns
    if execute_clicked:
        st.session_state["last_query_index"] = selected_index
 
    if st.session_state.get("last_query_index") == selected_index:
        try:
            results_df = run_query(selected_question["sql"])
            st.success(f"✅ Query executed successfully! Found {len(results_df)} records.")
 
            st.subheader("📊 Query Results")
            st.dataframe(results_df, use_container_width=True, hide_index=True)
 
            csv_bytes = results_df.to_csv(index=False).encode("utf-8")
            st.download_button(
                label="⬇️ Download Results as CSV",
                data=csv_bytes,
                file_name="query_results.csv",
                mime="text/csv",
            )
        except Exception as exc:
            st.error(f"❌ Query failed: {exc}")
 
    with st.expander("💾 Database Information"):
        info_df = run_query(selected_question["dbsql"])
        st.write(f"**Table:** {selected_question["table"]} •  **Total rows:** {len(info_df)}")
        st.write("**Sample data:**")
        st.dataframe(info_df, use_container_width=True, hide_index=True)

if page == "✏️ CRUD Operations":
    st.set_page_config(page_title="Player CRUD System", layout="wide")

    st.title("🏏 Player Management System")

    # Select CRUD Operation
    operation = st.selectbox(
        "Choose an Operation",
        ["View Players", "Add Player", "Update Player", "Delete Player"]
    )    

    # Perform selected operation
    if operation == "View Players":
        st.header("View All Players")
        # Code to fetch and display player records from MySQL
        query = "SELECT name as 'Player Name',role as 'Role',bat_style as 'Batting Style',bowl_style as 'Bowling Style' FROM ind_players;"
        df = run_query(query)
        st.dataframe(df, use_container_width=True, hide_index=True)

    elif operation == "Add Player":
        st.header("Add New Player")
        # Code for Create operation

        pid = st.text_input("Player ID")
        name = st.text_input("Player Name")
        role = st.selectbox(
            "Role",
            ["Batsmen", "Bowler", "All Rounder", "Wicket Keeper"]
        )
        bat_style = st.text_input("Batting Style")
        bowl_style = st.text_input("Bowling Style")
    

        if st.button("Add Player"):
            query = "INSERT INTO ind_players values("+pid+",'"+name+"','"+role+"','"+bat_style+"','"+bowl_style+"');"
            print(query)
            df = run_query(query)
            st.success("Player Added Successfully")

    elif operation == "Update Player":
        st.header("Update Player")
        # Code for Update operation
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM ind_players")
        players = cursor.fetchall()
        player = st.selectbox(
            "Select Player",
            players,
            format_func=lambda x: x[1]
        )    
        name = st.text_input("Player Name", player[1], disabled=True)
        roles = ["Batsmen", "Bowler", "All Rounder", "Wicket Keeper"]
        role = st.selectbox(
            "Role",
            roles,
            index=roles.index(player[2])
        )
        bat_style = st.text_input("Batting Style",player[3])
        bowl_style = st.text_input("Bowling Style", player[4])

        if st.button("Update Player"):
            cursor.execute("""UPDATE ind_players SET role=%s, bat_style=%s, bowl_style=%s WHERE name=%s """, (role, bat_style, bowl_style, name))
            conn.commit()
            st.success("Player Updated")

        cursor.close()
        conn.close()

    elif operation == "Delete Player":
        st.header("Delete Player")
        # Code for Delete operation
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM ind_players")
        players = cursor.fetchall()
        player_options = [None] + players
        player = st.selectbox("Select Player", player_options, index=0, format_func=lambda x: "Select Player" if x is None else x[1])
        if player:
            name = st.text_input("Player Name", player[1], disabled=True)
            roles = ["Batsmen", "Bowler", "All Rounder", "Wicket Keeper"]
            role = st.selectbox(
                "Role",
                roles,
                index=roles.index(player[2]), disabled=True
            )
            bat_style = st.text_input("Batting Style",player[3], disabled=True)
            bowl_style = st.text_input("Bowling Style", player[4], disabled=True)
            
            # Initialize state 
            if "delete_requested" not in st.session_state: 
                st.session_state.delete_requested = False 
            # Delete button 
            if st.button( "Delete Player", disabled=st.session_state.delete_requested,):
                    st.session_state.delete_requested = True
                    st.rerun() 
            # Show warning and enable confirm button 
            if st.session_state.delete_requested: 
                st.warning(f"You are about to delete Player: {player[1]}") 
                # Confirm button 
                if st.button( "Confirm Delete", disabled=not st.session_state.delete_requested ):
                    cursor.execute( "DELETE FROM ind_players WHERE pid=%s", (player[0],) )
                    conn.commit() 
                    st.session_state.delete_requested = False
                    st.success("Player Deleted Successfully") 
                    # Reset state 
                    import time
                    time.sleep(2)
                    st.rerun()

        cursor.close()
        conn.close()
