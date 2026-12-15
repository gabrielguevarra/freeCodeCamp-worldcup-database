#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  #teams from winners
  if [[ $WINNER != 'winner' ]]
  then
    EXISITING_TEAM=$($PSQL "SELECT name FROM teams WHERE name='$WINNER'")
    if [[ -z "$EXISITING_TEAM" ]] 
    then
      INSERT_TEAM=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
      #echo Team $WINNER has been added.
    #else
      #echo Team already exists.
    fi
  fi

  #teams from opponents
  if [[ $OPPONENT != 'opponent' ]]
  then
    EXISITING_TEAM=$($PSQL "SELECT name FROM teams WHERE name='$OPPONENT'")
    if [[ -z "$EXISITING_TEAM" ]] 
    then
      INSERT_TEAM=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
      #echo Team $OPPONENT has been added.
    #else
      #echo Team already exists.
    fi
  fi

  #games data
  if [[ $YEAR =~ ^[0-9]+$ ]]
  then
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    INSERT_GAME_DATA=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)")
    echo -e "\nFrom $YEAR, $ROUND - $WINNER vs. $OPPONENT\n$WINNER score: $WINNER_GOALS\n$OPPONENT score: $OPPONENT_GOALS\nWinner: $WINNER"
  fi
done