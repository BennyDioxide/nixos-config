(require "helix/configuration.scm")
(require "helix/keymaps.scm")

(require "smith.hx/smith.scm")
(require "mattwparas-helix-package/splash.scm")
(require "mattwparas-helix-package/cogs/recentf.scm")
(require "ghost-text/ghost-text.scm")
;(require "hetex/heter.scm")

;; Plugins
(smith-plugin "https://github.com/Ra77a3l3-jar/forest.hx.git"
  ;; Open or focus forest.hx with Space e in normal mode. Bindings are data,
  ;; so the keymap macro does not cross Smith's delayed evaluation boundary.
  (bind
   ("normal" ("space" "e") ":forest-open")))
(smith-plugin "https://github.com/Ra77a3l3-jar/oil.hx")
(smith-plugin "https://github.com/waddie/previously.hx")
(smith-plugin "https://github.com/HeitorAugustoLN/showkeys.hx.git")
(smith-plugin "https://github.com/Xerxes-2/fake-warp.hx.git"
   (config
      (install-fake-warp!)))
(smith-plugin "https://github.com/Ra77a3l3-jar/moka.hx"
   (config
      (moka-configure!
        #:sections
        (list
        (moka-section (list (moka-segment 'mode) (moka-segment 'file)) #:align 'left)
        (moka-section (list (moka-segment 'lsp) (moka-segment 'git-branch) (moka-segment 'position)) #:align 'right)))
      (moka-enable!)))
(smith-plugin "https://github.com/Ra77a3l3-jar/trail.hx"
   (bind
    ("normal" ("space" "p") ":trail-open")))
(smith-plugin "https://github.com/thomasschafer/scooter.hx")
(smith-plugin ("https://github.com/mattwparas/steel-pty"
               "steel-pty"
               "term.scm")
   (config
      (set-default-shell! "nu")))
(smith-plugin "https://github.com/waddie/paredit.hx")
(smith-plugin ("https://github.com/mtul0729/helix-fcitx-focus"
               "helix-fcitx-focus"
               "cogs/fcitx-focus.scm"))
(smith-plugin "https://github.com/norinorin/helix-discord-rpc")
(smith-init)

(when (= (length (command-line)) 1)
      (show-splash))
; (recentf-snapshot)

(define-lsp "steel-language-server" (command "steel-language-server") (args '()))
(define-language "scheme"
                 (language-servers '("steel-language-server")))

(keymap (global)
        (normal (space (> (s ":slurp-forward")
                          (b ":barf-forward")
                          (e ":drag-element-forward")
                          (f ":drag-form-forward")
                          (p ":drag-pair-forward")
                          (r ":raise-form")
                          (R ":raise-element")
                          (x ":splice-form")
                          (S ":paredit-split")
                          (j ":paredit-join"))))
        (select (space (> (s ":slurp-forward")
                          (b ":barf-forward")
                          (e ":drag-element-forward")
                          (f ":drag-form-forward")
                          (p ":drag-pair-forward")
                          (r ":raise-form")
                          (R ":raise-element")
                          (x ":splice-form")
                          (S ":paredit-split")
                          (j ":paredit-join")))))
(keymap (global)
        (normal (space (< (s ":slurp-backward")
                          (b ":barf-backward")
                          (e ":drag-element-backward")
                          (f ":drag-form-backward")
                          (p ":drag-pair-backward")
                          (r ":raise-form")
                          (R ":raise-element")
                          (x ":splice-form")
                          (S ":paredit-split")
                          (j ":paredit-join"))))
        (select (space (< (s ":slurp-backward")
                          (b ":barf-backward")
                          (e ":drag-element-backward")
                          (f ":drag-form-backward")
                          (p ":drag-pair-backward")
                          (r ":raise-form")
                          (R ":raise-element")
                          (x ":splice-form")
                          (S ":paredit-split")
                          (j ":paredit-join")))))
