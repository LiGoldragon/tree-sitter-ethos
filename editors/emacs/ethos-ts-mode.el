;;; ethos-ts-mode.el --- Tree-sitter mode for Ethos -*- lexical-binding: t; -*-

;; Package-Requires: ((emacs "29.1"))

;;; Commentary:

;; Tree-sitter-backed major mode for authored Ethos files.

;;; Code:

(require 'treesit)

(defgroup ethos-ts nil
  "Tree-sitter support for Ethos files."
  :group 'languages)

(defface ethos-ts-declaration-face
  '((t :inherit font-lock-type-face :weight bold :foreground "#4EC9B0"))
  "Face for the head of an Ethos declaration, variant, or kind."
  :group 'ethos-ts)

(defcustom ethos-ts-language-source
  '(ethos "https://github.com/LiGoldragon/tree-sitter-ethos")
  "Tree-sitter grammar source for Ethos."
  :type '(repeat sexp)
  :group 'ethos-ts)

(defvar ethos-ts-mode--font-lock-settings
  (treesit-font-lock-rules
   :language 'ethos
   :feature 'comment
   '((comment) @font-lock-comment-face)

   :language 'ethos
   :feature 'literal
   '((string) @font-lock-string-face
     (meaning) @font-lock-doc-face)

   :language 'ethos
   :feature 'root
   '(((source_file (symbol) @font-lock-keyword-face)
      (:match "^\\(Library\\|Signal\\|Sema\\|Type\\)$" @font-lock-keyword-face)))

   :language 'ethos
   :feature 'import
   '((headed head: (symbol) @font-lock-constant-face
             separator: (separator ":")))

   :language 'ethos
   :feature 'declaration
   '(((headed head: (symbol) @font-lock-function-name-face)
      (:match "^[a-z_]" @font-lock-function-name-face))
     ((symbol) @font-lock-builtin-face
      (:match "^\\(String\\|Integer\\|Decimal\\|Boolean\\|Meaning\\|Vector\\|Option\\|Result\\|Self\\)$" @font-lock-builtin-face))
     ((symbol) @font-lock-constant-face
      (:match "^[A-Z][A-Z0-9_]+$" @font-lock-constant-face))
     (headed head: (symbol) @ethos-ts-declaration-face))

   :language 'ethos
   :feature 'reference
   '(((symbol) @font-lock-type-face
      (:match "^[A-Z]" @font-lock-type-face)))))

(defun ethos-ts-mode-install-language-source ()
  "Register `ethos' in `treesit-language-source-alist'."
  (interactive)
  (add-to-list 'treesit-language-source-alist ethos-ts-language-source))

;;;###autoload
(define-derived-mode ethos-ts-mode prog-mode "Ethos"
  "Major mode for Ethos files."
  (unless (treesit-ready-p 'ethos)
    (ethos-ts-mode-install-language-source))
  (when (treesit-ready-p 'ethos)
    (treesit-parser-create 'ethos)
    (setq-local treesit-font-lock-settings ethos-ts-mode--font-lock-settings)
    (setq-local treesit-font-lock-feature-list
                '((comment root)
                  (literal import declaration)
                  (reference)))
    (treesit-major-mode-setup)))

;;;###autoload
(add-to-list 'auto-mode-alist '("\\.ethos\\'" . ethos-ts-mode))

(provide 'ethos-ts-mode)

;;; ethos-ts-mode.el ends here
