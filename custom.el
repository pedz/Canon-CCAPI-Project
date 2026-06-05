

(setq org-html-head "
<style>
html {
    font-family: \"Times New Roman\", serif;
}

kbd {
    display:          inline-block;
    margin:           0 .1em;
    padding:          .1em .6em;
    font-family:      -apple-system,BlinkMacSystemFont,\"Segoe UI Adjusted\",\"Segoe UI\",\"Liberation Sans\",sans-serif;
    font-size:        11px;
    line-height:      1.5;
    color:            hsl(210,8%,15%);
    text-shadow:      0 1px 0 hsl(0,0%,100%);
    background-color: hsl(210,8%,90%);
    border:           1px solid hsl(210,8%,65%);
    border-radius:    3px;
    box-shadow:       0 1px 1px hsla(210, 8%, 5%, 0.15), inset 0 1px 0 0 hsl(0, 0%, 100%);
    overflow-wrap:    break-word;
}

code:not(.verbatim) {
    border-radius: 4px;
    background-color: rgb(227, 230, 232);
    padding: 2px 4px 2px 4px;
}

dt {
    float:      left;
    width:      30%;
    text-align: right;
    padding:    .25em;
    clear:      left;
}

dd {
    float:   left;
    width:   60%;
    padding: .25em 0;
}

dl:after {
    content: \"\";
    display: table;
    clear:   both;
}
  </style>")

(setq org-html-text-markup-alist
      '((bold . "<b>%s</b>")
        (code . "<code class=\"code\">%s</code>")
        (italic . "<i>%s</i>")
        (strike-through . "<del>%s</del>")
        (underline . "<span class=\"underline\">%s</span>")
        (verbatim . "<code class=\"verbatim\">%s</code>")))


;;; Functions and key bindings so that Hyper (right command key)
;;; double and single left quote results in a pretty double and single
;;; quote respectively while Alt (right option key) results in a
;;; pretty double and single right quote.
(defun pedz/insert-left-double-quote ()
  "Inserts the Unicode left double quote character"
  (interactive)
  (insert-char (char-from-name "LEFT DOUBLE QUOTATION MARK")))
(defun pedz/insert-right-double-quote ()
  "Inserts the Unicode right double quote character"
  (interactive)
  (insert-char (char-from-name "RIGHT DOUBLE QUOTATION MARK")))
(defun pedz/insert-left-single-quote ()
  "Inserts the Unicode left single quote character"
  (interactive)
  (insert-char (char-from-name "LEFT SINGLE QUOTATION MARK")))
(defun pedz/insert-right-single-quote ()
  "Inserts the Unicode right single quote character"
  (interactive)
  (insert-char (char-from-name "RIGHT SINGLE QUOTATION MARK")))
(global-set-key (kbd "H-\"") #'pedz/insert-left-double-quote)
(global-set-key (kbd "A-\"") #'pedz/insert-right-double-quote)
(global-set-key (kbd "H-'" ) #'pedz/insert-left-single-quote)
(global-set-key (kbd "A-'" ) #'pedz/insert-right-single-quote)

;;; org-export-before-processing-functions
;;; org-export-before-parsing-functions

(defun my-org-export-filter ( _ )
  "Test test test"
  (message "I'm here!!! --%s--" (buffer-string)))

(add-to-list 'org-export-before-parsing-functions #'my-org-export-filter)
(setq org-export-filter-body-functions nil)
