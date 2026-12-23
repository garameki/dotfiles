" ------------------------------------
"  初心者向けのおすすめ初期設定
" ------------------------------------
set number          " 行番号を表示する
set ruler           " 画面右下にカーソル位置を表示する
set title           " 編集中のファイル名を表示する
set showmode        " 現在のモード（INSERTなど）を表示する

set encoding=utf-8  " 文字コードをUTF-8にする
set fencs=utf-8,euc-jp,sjis,cp932  " 読み込み時の文字コード自動判別

set tabstop=4       " Tab文字の幅をスペース4つ分にする
set shiftwidth=4    " 自動インデント時の幅を4にする
set expandtab       " Tabキーを押したときに半角スペースを入力する
set autoindent      " 改行時に自動でインデントを入れる
set smartindent     " プログラムに合わせて賢くインデントを入れる

set hls             " 検索結果をハイライト（黄色）表示する
set ignorecase      " 検索時に大文字・小文字を区別しない
set smartcase       " 検索時に大文字が含まれていたら区別する

" マウス機能をオフ（外部からのコピペをスムーズにするため）
set mouse=

" Ctrl+Z で元に戻す (Undo)
nnoremap <C-z> u
inoremap <C-z> <C-o>u

" Ctrl+Y でやり直す (Redo)
nnoremap <C-y> <C-r>
inoremap <C-y> <C-o><C-r>

