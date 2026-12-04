;;; -*- lexical-binding: t -*-
;; completion-at-point 用のポップアップ補完。eglot の capf や agent-shell の
;; @ 補完など、completion-at-point-functions を使うものすべてに効く。
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t)
  (corfu-cycle t))

;; agent-shell で、中身が空のポップアップ枠が表示されたまま残ることがある
;; (Emacs 31.1 macOS で確認、原因は未特定)。corfu が消した後も枠が見えて
;; いたら、少し待ってもう一度非表示にする。
(defun my/corfu-ensure-frame-hidden (frame)
  "補完中でないのに FRAME が残っていたら非表示にする。"
  (run-at-time 0.1 nil
               (lambda ()
                 (when (and (frame-live-p frame)
                            (frame-visible-p frame)
                            (not completion-in-region-mode))
                   (make-frame-invisible frame)))))

(with-eval-after-load 'corfu
  (advice-add 'corfu--hide-frame-deferred :after #'my/corfu-ensure-frame-hidden))

;; デフォルトの emacs コマンドは -nw (ターミナル)。Emacs 30 以前はターミナルで
;; ポップアップを描画するのに corfu-terminal が必要だったが、Emacs 31 は
;; corfu 本体がネイティブに対応したため不要 (読み込むと警告が出る)。
(use-package corfu-terminal
  :ensure t
  :unless (or (display-graphic-p) (>= emacs-major-version 31))
  :config
  (corfu-terminal-mode 1))
