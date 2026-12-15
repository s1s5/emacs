;; Rust: 組み込みの rust-ts-mode（tree-sitter）を使う
;;
;; 文法はこの設定ディレクトリ内の tree-sitter/ に置く（ホスト・コンテナで共有）。
;; treesit の探索順は treesit-extra-load-path → user-emacs-directory/tree-sitter
;; → システムの動的ライブラリなので、extra-load-path を先に指せばここで完結する。
;;
;; 注意: rust-ts-mode.el は読込時点で (treesit-ready-p 'rust) を評価し、
;; その結果で auto-mode-alist を登録する。パス設定は require より前に行うこと。
(require 'treesit)

(defvar my-rust-conf-dir
  (file-name-directory (or load-file-name
                           buffer-file-name
                           (expand-file-name "~/.config/emacs/60-rust-mode.el"))))

(let ((grammar-dir (expand-file-name "tree-sitter" my-rust-conf-dir)))
  (when (file-directory-p grammar-dir)
    (add-to-list 'treesit-extra-load-path grammar-dir)))

(require 'rust-ts-mode)

(if (treesit-ready-p 'rust t)
    (add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))
  (display-warning 'rust
                   (format "Rust の tree-sitter 文法が見つかりません: %s"
                           (expand-file-name "tree-sitter" my-rust-conf-dir))
                   :warning))
