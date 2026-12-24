alias s_ls='screen -ls'
alias s_where='echo $STY'
alias s_tree='pstree -p $USER'
alias s_r='screen -r'
alias s_dr='screen -dr'
alias s_S='screen -S'
alias d1090='dump1090-mutability --interactive --write-json /tmp/dump1090 --write-json-every 1'

unalias gqrx-tunnel 2>/dev/null
gqrx-tunnel() {
  if [ "$(hostname)" = "penguin" ]; then
    echo "Gqrxトンネルを起動します..."
    pkill -f "7356:127.0.0.1:7356" 2>/dev/null
    ssh -fN -R 10.255.255.1:7356:127.0.0.1:7356 osaru@10.255.255.1
  else
    echo "警告: このコマンドは Chromebook (penguin) だけの機能です。" >&2
    return 1
  fi
}

unalias gqrx-tunnel-stop 2>/dev/null
gqrx-tunnel-stop() {
  if [ "$(hostname)" = "penguin" ]; then
    if pkill -f "7356:127.0.0.1:7356"; then
      echo "Gqrxトンネルを停止しました。"
    else
      echo "起動中のGqrxトンネルは見つかりませんでした。"
    fi
  else
    echo "警告: このコマンドは Chromebook (penguin) だけの機能です。" >&2
    return 1
  fi
}

alias reload='source ~/.bashrc'
