;;; lispm-store-i18n-test.el --- Offline catalog localization regressions  -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Ryan.K
;; SPDX-License-Identifier: AGPL-3.0-or-later

;;; Commentary:

;; Offline regression tests verifying zero `lispm-desktop-catalog-problems'
;; diagnostics on `catalog.eld', complete five-language `:i18n' coverage on
;; all App Store items, and native-language search matching in
;; `lispm-desktop-store'.

;;; Code:

(require 'ert)
(require 'cl-lib)
(require 'seq)
(require 'lispm-store-check
         (expand-file-name
          "lispm-store-check.el"
          (file-name-directory
           (or load-file-name (bound-and-true-p byte-compile-current-file) buffer-file-name))))

(eval-and-compile
  (unless (locate-library "lispm-exec")
    (provide 'lispm-exec)))
(require 'lispm-desktop-catalog)
(require 'lispm-desktop-store)

(defconst lispm-store-i18n--languages '(zh-Hans zh-Hant ja de fr)
  "Target non-English languages required on every App Store listing.")

(defun lispm-store-i18n--catalog ()
  "Read and return the LispM Store catalog plist from `catalog.eld'."
  (lispm-desktop-catalog-read lispm-store-check-root))

(defun lispm-store-i18n--store-item-p (item)
  "Return non-nil when ITEM is an `app' or `extension' entry."
  (memq (plist-get (cdr item) :kind) lispm-desktop-catalog-kinds))

(defun lispm-store-i18n--complete-translation-p (entry)
  "Return non-nil when `(LANG . PLIST)' ENTRY holds all localized fields."
  (let ((lprops (cdr-safe entry)))
    (and (consp entry)
         (seq-every-p (lambda (key)
                        (let ((val (plist-get lprops key)))
                          (and (stringp val) (not (string-empty-p val)))))
                      '(:name :subtitle :description))
         (<= (length (plist-get lprops :subtitle))
             lispm-desktop-catalog-subtitle-length)
         (let ((kws (plist-get lprops :keywords)))
           (and (proper-list-p kws) (not (null kws)))))))

(defun lispm-store-i18n--rank-query (items id query)
  "Return the search rank of item ID in ITEMS for QUERY, or nil."
  (let ((item (assq id items))
        (words (lispm-desktop-store--words query)))
    (and item words (lispm-desktop-store--rank item words))))

(ert-deftest lispm-store-i18n-catalog-has-zero-problems ()
  "Verify `catalog.eld' produces zero errors and zero warnings."
  (let ((catalog (lispm-store-i18n--catalog)))
    (should-not (lispm-desktop-catalog-problems catalog lispm-store-check-root))
    (should-not (cdr (lispm-store-check-catalog)))
    (let* ((items (plist-get catalog :items))
           (ui (cdr (assq 'lispm-ui items)))
           (pkg (plist-get ui :package)))
      (should (equal (plist-get (cdr pkg) :rev)
                     "a5ae9a46bf7847ee353206e67fa90ed37c07c1da")))))

(ert-deftest lispm-store-i18n-all-store-items-localized ()
  "Verify every app and extension has `:keywords' and five-language `:i18n'."
  (let ((items (plist-get (lispm-store-i18n--catalog) :items)))
    (dolist (item items)
      (let ((id (car item))
            (props (cdr item)))
        (if (lispm-store-i18n--store-item-p item)
            (let ((kws (plist-get props :keywords))
                  (i18n (plist-get props :i18n)))
              (should (and id (proper-list-p kws) kws))
              (dolist (lang lispm-store-i18n--languages)
                (let ((entry (assq lang i18n)))
                  (should (equal (list id lang (lispm-store-i18n--complete-translation-p entry))
                                 (list id lang t))))))
          (should-not (plist-member props :keywords))
          (should-not (plist-member props :i18n)))))))

(ert-deftest lispm-store-i18n-native-queries-match ()
  "Verify native-language Store queries match localized items across locales."
  (let ((items (seq-filter #'lispm-store-i18n--store-item-p
                           (plist-get (lispm-store-i18n--catalog) :items)))
        (cases '((zh-Hans
                  ("邮件" mail 1) ("邮箱" mail 2) ("日历" calendar 0)
                  ("计算器" calculator 0) ("便签" stickies 0) ("笔记" stickies 2)
                  ("密码" 1password 2) ("音乐" emms 2) ("视频" yeetube 2)
                  ("安全" security 0) ("远程" remote 1) ("游戏" tetris 2)
                  ("聊天" telega 2) ("阅读器" elfeed 2))
                 (zh-Hant
                  ("郵件" mail 1) ("行事曆" calendar 0) ("計算機" calculator 0)
                  ("便條紙" stickies 0) ("密碼" 1password 2))
                 (ja
                  ("メール" mail 1) ("カレンダー" calendar 0) ("電卓" calculator 0)
                  ("付箋" stickies 0) ("パスワード" 1password 2) ("音楽" emms 2)
                  ("動画" yeetube 2))
                 (de
                  ("Kalender" calendar 0) ("Rechner" calculator 0) ("E-Mail" mail 2)
                  ("Notizzettel" stickies 0) ("Passwörter" 1password 2)
                  ("Sicherheit" security 0))
                 (fr
                  ("Courrier" mail 1) ("Calculatrice" calculator 0)
                  ("Calendrier" calendar 0) ("Aide-mémoire" stickies 0)
                  ("Mots de passe" 1password 2) ("Sécurité" security 0)))))
    (pcase-dolist (`(,lang . ,queries) cases)
      (let ((lispm-desktop-language lang))
        (let ((calc (assq 'calculator items)))
          (should (not (equal (lispm-desktop-store-item-subtitle calc)
                              (plist-get (cdr calc) :subtitle))))
          (should (not (equal (lispm-desktop-store-item-description calc)
                              (plist-get (cdr calc) :description)))))
        (pcase-dolist (`(,query ,id ,max-rank) queries)
          (let ((rank (lispm-store-i18n--rank-query items id query)))
            (should (and (integerp rank) (<= rank max-rank)))
            (should (lispm-desktop-store--matches-p (assq id items) query))))))))

(provide 'lispm-store-i18n-test)
;;; lispm-store-i18n-test.el ends here
