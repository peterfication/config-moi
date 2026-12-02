# NOTE: PG1X_BIN is set in the system environmentVariables.nix
PG_SERVER_OPTIONS='-c unix_socket_permissions=0700 -c listen_addresses=localhost -c logging_collector=off -c log_destination=stderr -c log_line_prefix=%m[%p]%q%u@%d'

_s_pgc_db_recreate() {
  local pg_bin="$1" pg_port="$2"
  shift 2

  if (( $# != 1 )) || [[ -z "$1" ]]; then
    print -u2 'Expected exactly one database name.'
    return 2
  fi

  "$pg_bin/dropdb" -h localhost -p "$pg_port" --if-exists -- "$1" &&
    "$pg_bin/createdb" -h localhost -p "$pg_port" -- "$1"
}

# PostgreSQL 16
export PG16_HOME="$HOME/.local/share/postgres16"
export PG16_DATA="$PG16_HOME/data"
export PG16_LOGDIR="$PG16_HOME/log"
export PG16_RUNDIR="$PG16_HOME/run"
export PG16_LOGFILE="$PG16_LOGDIR/postgres.log"
export PG16_PIDFILE="$PG16_RUNDIR/postgres.pid"
PG16_PORT=16432

alias s-pgc16_init='mkdir -p "$PG16_LOGDIR" "$PG16_RUNDIR" && "$PG16_BIN/initdb" -D "$PG16_DATA"'
alias s-pgc16_service_start='mkdir -p "$PG16_LOGDIR" "$PG16_RUNDIR" && "$PG16_BIN/pg_ctl" -D "$PG16_DATA" -l "$PG16_LOGFILE" -o "-p $PG16_PORT -k ${(qq)PG16_RUNDIR} $PG_SERVER_OPTIONS" -w start'
alias s-pgc16_service_stop='"$PG16_BIN/pg_ctl" -D "$PG16_DATA" -m fast -w stop'
alias s-pgc16_service_restart='mkdir -p "$PG16_LOGDIR" "$PG16_RUNDIR" && "$PG16_BIN/pg_ctl" -D "$PG16_DATA" -m fast -w restart -l "$PG16_LOGFILE" -o "-p $PG16_PORT -k ${(qq)PG16_RUNDIR} $PG_SERVER_OPTIONS"'
alias s-pgc16_service_status='"$PG16_BIN/pg_ctl" -D "$PG16_DATA" status'
alias s-pgc16_service_tail='tail -n 200 -f "$PG16_LOGFILE"'
alias s-pgc16_ready='"$PG16_BIN/pg_isready" -h localhost -p "$PG16_PORT"'
alias s-pgc16-db-create='"$PG16_BIN/createdb" -h localhost -p "$PG16_PORT"'
alias s-pgc16-db-drop='"$PG16_BIN/dropdb" -h localhost -p "$PG16_PORT"'
alias s-pgc16-db-recreate='_s_pgc_db_recreate "$PG16_BIN" "$PG16_PORT"'

# PostgreSQL 17
export PG17_HOME="$HOME/.local/share/postgres17"
export PG17_DATA="$PG17_HOME/data"
export PG17_LOGDIR="$PG17_HOME/log"
export PG17_RUNDIR="$PG17_HOME/run"
export PG17_LOGFILE="$PG17_LOGDIR/postgres.log"
export PG17_PIDFILE="$PG17_RUNDIR/postgres.pid"
PG17_PORT=17432

alias s-pgc17_init='mkdir -p "$PG17_LOGDIR" "$PG17_RUNDIR" && "$PG17_BIN/initdb" -D "$PG17_DATA"'
alias s-pgc17_service_start='mkdir -p "$PG17_LOGDIR" "$PG17_RUNDIR" && "$PG17_BIN/pg_ctl" -D "$PG17_DATA" -l "$PG17_LOGFILE" -o "-p $PG17_PORT -k ${(qq)PG17_RUNDIR} $PG_SERVER_OPTIONS" -w start'
alias s-pgc17_service_stop='"$PG17_BIN/pg_ctl" -D "$PG17_DATA" -m fast -w stop'
alias s-pgc17_service_restart='mkdir -p "$PG17_LOGDIR" "$PG17_RUNDIR" && "$PG17_BIN/pg_ctl" -D "$PG17_DATA" -m fast -w restart -l "$PG17_LOGFILE" -o "-p $PG17_PORT -k ${(qq)PG17_RUNDIR} $PG_SERVER_OPTIONS"'
alias s-pgc17_service_status='"$PG17_BIN/pg_ctl" -D "$PG17_DATA" status'
alias s-pgc17_service_tail='tail -n 200 -f "$PG17_LOGFILE"'
alias s-pgc17_ready='"$PG17_BIN/pg_isready" -h localhost -p "$PG17_PORT"'
alias s-pgc17-db-create='"$PG17_BIN/createdb" -h localhost -p "$PG17_PORT"'
alias s-pgc17-db-drop='"$PG17_BIN/dropdb" -h localhost -p "$PG17_PORT"'
alias s-pgc17-db-recreate='_s_pgc_db_recreate "$PG17_BIN" "$PG17_PORT"'

# PostgreSQL 18
export PG18_HOME="$HOME/.local/share/postgres18"
export PG18_DATA="$PG18_HOME/data"
export PG18_LOGDIR="$PG18_HOME/log"
export PG18_RUNDIR="$PG18_HOME/run"
export PG18_LOGFILE="$PG18_LOGDIR/postgres.log"
export PG18_PIDFILE="$PG18_RUNDIR/postgres.pid"
PG18_PORT=18432

alias s-pgc18_init='mkdir -p "$PG18_LOGDIR" "$PG18_RUNDIR" && "$PG18_BIN/initdb" -D "$PG18_DATA"'
alias s-pgc18_service_start='mkdir -p "$PG18_LOGDIR" "$PG18_RUNDIR" && "$PG18_BIN/pg_ctl" -D "$PG18_DATA" -l "$PG18_LOGFILE" -o "-p $PG18_PORT -k ${(qq)PG18_RUNDIR} $PG_SERVER_OPTIONS" -w start'
alias s-pgc18_service_stop='"$PG18_BIN/pg_ctl" -D "$PG18_DATA" -m fast -w stop'
alias s-pgc18_service_restart='mkdir -p "$PG18_LOGDIR" "$PG18_RUNDIR" && "$PG18_BIN/pg_ctl" -D "$PG18_DATA" -m fast -w restart -l "$PG18_LOGFILE" -o "-p $PG18_PORT -k ${(qq)PG18_RUNDIR} $PG_SERVER_OPTIONS"'
alias s-pgc18_service_status='"$PG18_BIN/pg_ctl" -D "$PG18_DATA" status'
alias s-pgc18_service_tail='tail -n 200 -f "$PG18_LOGFILE"'
alias s-pgc18_ready='"$PG18_BIN/pg_isready" -h localhost -p "$PG18_PORT"'
alias s-pgc18-db-create='"$PG18_BIN/createdb" -h localhost -p "$PG18_PORT"'
alias s-pgc18-db-drop='"$PG18_BIN/dropdb" -h localhost -p "$PG18_PORT"'
alias s-pgc18-db-recreate='_s_pgc_db_recreate "$PG18_BIN" "$PG18_PORT"'

# PostgreSQL 19
export PG19_HOME="$HOME/.local/share/postgres19"
export PG19_DATA="$PG19_HOME/data"
export PG19_LOGDIR="$PG19_HOME/log"
export PG19_RUNDIR="$PG19_HOME/run"
export PG19_LOGFILE="$PG19_LOGDIR/postgres.log"
export PG19_PIDFILE="$PG19_RUNDIR/postgres.pid"
PG19_PORT=19432

alias s-pgc19_init='mkdir -p "$PG19_LOGDIR" "$PG19_RUNDIR" && "$PG19_BIN/initdb" -D "$PG19_DATA"'
alias s-pgc19_service_start='mkdir -p "$PG19_LOGDIR" "$PG19_RUNDIR" && "$PG19_BIN/pg_ctl" -D "$PG19_DATA" -l "$PG19_LOGFILE" -o "-p $PG19_PORT -k ${(qq)PG19_RUNDIR} $PG_SERVER_OPTIONS" -w start'
alias s-pgc19_service_stop='"$PG19_BIN/pg_ctl" -D "$PG19_DATA" -m fast -w stop'
alias s-pgc19_service_restart='mkdir -p "$PG19_LOGDIR" "$PG19_RUNDIR" && "$PG19_BIN/pg_ctl" -D "$PG19_DATA" -m fast -w restart -l "$PG19_LOGFILE" -o "-p $PG19_PORT -k ${(qq)PG19_RUNDIR} $PG_SERVER_OPTIONS"'
alias s-pgc19_service_status='"$PG19_BIN/pg_ctl" -D "$PG19_DATA" status'
alias s-pgc19_service_tail='tail -n 200 -f "$PG19_LOGFILE"'
alias s-pgc19_ready='"$PG19_BIN/pg_isready" -h localhost -p "$PG19_PORT"'
alias s-pgc19-db-create='"$PG19_BIN/createdb" -h localhost -p "$PG19_PORT"'
alias s-pgc19-db-drop='"$PG19_BIN/dropdb" -h localhost -p "$PG19_PORT"'
alias s-pgc19-db-recreate='_s_pgc_db_recreate "$PG19_BIN" "$PG19_PORT"'
