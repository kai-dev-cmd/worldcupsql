#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS

# --- winner ---

do
  if [[ $YEAR != "year" ]]
  then
    TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")

if [[ -z $TEAM_ID ]]
then
  INSERT_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
  echo Inserted into teams, $WINNER
fi

# --- opponent ---

OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

  if [[ -z $OPPONENT_ID ]]
  then
    INSERT_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
    echo Inserted into teams, $OPPONENT
  fi

# --- get winner & opponent team_id ---

WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

echo Winner ID: $WINNER_ID
echo Opponent ID: $OPPONENT_ID

# --- insert into games ---

INSERT_GAME_RESULT=$($PSQL "
  INSERT INTO games(
    year,
    round,
    winner_id,
    opponent_id,
    winner_goals,
    opponent_goals
  )
  VALUES(
    $YEAR,
    '$ROUND',
    $WINNER_ID,
    $OPPONENT_ID,
    $WINNER_GOALS,
    $OPPONENT_GOALS
  )
")

echo Inserted game: $YEAR $WINNER vs $OPPONENT

  fi
done