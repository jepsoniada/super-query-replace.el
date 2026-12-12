;;; super-query-replace.el --- -*- lexical-binding:t -*-
;; Package-Version: 1
;; Package-Requires: ((emacs "31.0.1") (transient "20261113.1458"))

(require 'transient)

(defcustom sqr-customs nil
  "List of buffer-specific transient suffixes for `super-query-replace'."
  :local t
  :group 'super-query-replace)

(defun sqr--query-replace-symbol ()
  (interactive)
  (minibuffer-with-setup-hook
      (lambda ()
        (insert "\\_<\\_>")
        (backward-char 3))
    (call-interactively #'query-replace-regexp)))

(transient-define-prefix sqr--buffer-specific ()
  [ :description "buffer specific"
    :setup-children
    (lambda (_)
      (transient-parse-suffixes
       'super-query-replace
       (if-let ((_ (boundp 'sqr-customs))
                (_ (local-variable-p 'sqr-customs)))
           sqr-customs
         '((:info "nothing here" :face shadow :format " %d")))))])

;;;###autoload
(transient-define-prefix super-query-replace ()
  [ :class transient-columns
    [ :description "universal"
      ("t" "query-replace" query-replace)
      ("r" "query-replace-regexp" query-replace-regexp)
      ("s" "sqr--query-replace-symbol" sqr--query-replace-symbol)]
    sqr--buffer-specific]
  [ ("q" "quit" transient-quit-all)])
