;; -*- lisp-data -*-

;; The catalog of the LispM Store: what LispM Desktop's App Store offers to
;; install, applications and extensions, and the roles and skills of LispM's
;; agents.  It is data, read and never evaluated; README.org describes its
;; format, and `make check' checks it.

(:name "LispM Store"
 :items
 (;; Applications.

  (elfeed
   :kind app
   :name "Elfeed"
   :subtitle "Web feeds"
   :category news
   :description "A reader of web feeds, RSS and Atom: blogs, news and podcasts, searched and tagged in Emacs."
   :icon "elfeed"
   :banner "elfeed"
   :about "elfeed"
   :author "Christopher Wellons"
   :license "Unlicense"
   ;; Release 4.2.1.
   :package (elfeed :url "https://github.com/skeeto/elfeed"
                    :rev "acbb86e342d2b8f85dfb30dce9df01db9a829c77")
   :command elfeed
   :keywords ("rss" "atom" "feed" "reader" "news" "blog" "podcast")
   :i18n ((zh-Hans :name "Elfeed" :subtitle "网页订阅阅读器" :keywords ("阅读器" "订阅" "新闻" "博客" "播客" "资讯" "RSS")
                   :description "RSS 与 Atom 网页订阅阅读器：在 Emacs 中搜索并标记博客、新闻与播客。")
          (zh-Hant :name "Elfeed" :subtitle "網頁訂閱閱讀器" :keywords ("閱讀器" "訂閱" "新聞" "部落格" "播客" "資訊" "RSS")
                   :description "RSS 與 Atom 網頁訂閱閱讀器：在 Emacs 中搜尋並標記部落格、新聞與 Podcast。")
          (ja :name "Elfeed" :subtitle "Webフィードリーダー" :keywords ("リーダー" "フィード" "ニュース" "ブログ" "ポッドキャスト" "購読" "RSS")
              :description "RSS・Atom対応のWebフィードリーダー。ブログ、ニュース、ポッドキャストをEmacsで検索・タグ管理。")
          (de :name "Elfeed" :subtitle "Web-Feeds lesen" :keywords ("Feedreader" "Nachrichten" "Blogs" "Podcasts" "Leser" "Abonnements" "RSS")
              :description "RSS- und Atom-Reader für Blogs, Nachrichten und Podcasts, in Emacs durchsucht und verschlagwortet.")
          (fr :name "Elfeed" :subtitle "Flux web et RSS" :keywords ("Lecteur" "Flux" "Actualités" "Blogs" "Podcasts" "Abonnements" "RSS")
              :description "Lecteur de flux RSS et Atom pour blogs, actualités et podcasts, cherchés et étiquetés dans Emacs.")))

  (emms
   :kind app
   :name "EMMS"
   :subtitle "Music player"
   :category music
   :description "The Emacs Multimedia System: your Music library and folders of music, played through mpv or macOS's afplay, with playlists and a browser of your library."
   :icon "emms"
   :banner "emms"
   :about "emms"
   :author "Jorgen Schäfer and the Emms developers"
   :license "GPL-3.0-or-later"
   :package emms
   :command emms-browser
   :needs ((program "mpv" :for "playing music" :brew "mpv"
                    :instead ("afplay") :more "seeking and radio streams")
           (program "exiftool" :for "reading the tags of AAC and Apple Lossless files" :brew "exiftool"
                    :instead ("mdls") :more "the tags Spotlight has not read"))
   :keywords ("music" "audio" "player" "mp3" "playlist" "radio" "mpv")
   :i18n ((zh-Hans :name "EMMS" :subtitle "音乐播放器" :keywords ("音乐" "播放器" "音频" "歌单" "播放列表" "电台" "歌曲")
                   :description "Emacs 多媒体系统：通过 mpv 或 macOS 的 afplay 播放音乐资料库与本地文件夹，支持播放列表与资料库浏览。")
          (zh-Hant :name "EMMS" :subtitle "音樂播放器" :keywords ("音樂" "播放器" "音訊" "歌單" "播放列表" "電台" "歌曲")
                   :description "Emacs 多媒體系統：透過 mpv 或 macOS 的 afplay 播放音樂資料庫與資料夾，支援播放列表與曲庫瀏覽。")
          (ja :name "EMMS" :subtitle "音楽プレーヤー" :keywords ("音楽" "ミュージック" "プレーヤー" "再生" "プレイリスト" "ラジオ" "オーディオ")
              :description "Emacsマルチメディアシステム：ミュージックライブラリやフォルダの音楽をmpvやafplayで再生し、プレイリストで管理。")
          (de :name "EMMS" :subtitle "Musik-Player" :keywords ("Musik" "Audio" "Musikplayer" "Wiedergabeliste" "Playlist" "Radio" "Mediathek")
              :description "Das Emacs-Multimediasystem: spielt Ihre Musik-Mediathek und Musikordner über mpv oder afplay mit Playlists und Browser ab.")
          (fr :name "EMMS" :subtitle "Lecteur de musique" :keywords ("Musique" "Audio" "Lecteur" "Liste de lecture" "Playlist" "Radio" "Chansons")
              :description "Le système multimédia d'Emacs : lit votre bibliothèque Musique et vos dossiers via mpv ou afplay, avec listes de lecture.")))

  (yeetube
   :kind app
   :name "Yeetube"
   :subtitle "YouTube videos"
   :category music
   :description "YouTube searched from Emacs, the videos listed with their channels and lengths, played through mpv, downloaded with yt-dlp, and saved for later."
   :icon "yeetube"
   :banner "yeetube"
   :about "yeetube"
   :author "Thanos Apollo"
   :license "GPL-3.0-or-later"
   ;; Release 2.3.1, whose tag is named 0.2.3.
   :package (yeetube :url "https://git.thanosapollo.org/yeetube"
                     :rev "4bbb5c37b77811b69b2d4483bdb7042247c587a1")
   :command yeetube-search
   ;; mpv plays YouTube's videos through yt-dlp.
   :needs ((program "mpv" :for "playing videos" :brew "mpv"
                    :commands (yeetube-play yeetube-replay yeetube-play-saved-video)
                    :variables (yeetube-mpv-program))
           (program "yt-dlp" :for "downloading videos, and playing them in mpv" :brew "yt-dlp"
                    :commands (yeetube-play yeetube-replay yeetube-play-saved-video
                               yeetube-download-video yeetube-download-videos)
                    :variables (yeetube-ytdlp-program)))
   :keywords ("youtube" "video" "streaming" "download" "mpv" "yt-dlp")
   :i18n ((zh-Hans :name "Yeetube" :subtitle "YouTube 视频" :keywords ("视频" "影音" "油管" "播放" "下载" "流媒体" "YouTube")
                   :description "在 Emacs 中搜索 YouTube 视频，查看频道与时长，使用 mpv 播放、yt-dlp 下载或保存稍后观看。")
          (zh-Hant :name "Yeetube" :subtitle "YouTube 影片" :keywords ("影片" "視訊" "影音" "播放" "下載" "串流" "YouTube")
                   :description "在 Emacs 中搜尋 YouTube 影片，檢視頻道與片長，透過 mpv 播放、yt-dlp 下載或儲存稍後觀看。")
          (ja :name "Yeetube" :subtitle "YouTube動画" :keywords ("動画" "ビデオ" "再生" "ダウンロード" "ストリーミング" "YouTube")
              :description "EmacsからYouTubeを検索し、チャンネルや再生時間を一覧表示。mpvで再生、yt-dlpで保存・ダウンロード。")
          (de :name "Yeetube" :subtitle "YouTube-Videos" :keywords ("Video" "Videos" "Streaming" "Herunterladen" "Wiedergabe" "YouTube")
              :description "YouTube aus Emacs durchsuchen, Videos mit Kanal und Länge auflisten, mit mpv abspielen und per yt-dlp herunterladen.")
          (fr :name "Yeetube" :subtitle "Vidéos YouTube" :keywords ("Vidéo" "Vidéos" "Streaming" "Téléchargement" "Lecture" "YouTube")
              :description "Rechercher sur YouTube depuis Emacs, parcourir chaînes et durées, lire avec mpv et télécharger avec yt-dlp.")))

  (calculator
   :kind app
   :name "Calculator"
   :subtitle "Calc"
   :category utilities
   :description "Calc, Emacs's calculator: arbitrary precision, units, matrices, algebra and calculus, in reverse Polish or algebraic notation."
   :icon "calculator"
   :banner "calculator"
   :about "calculator"
   :author "David Gillespie"
   :license "GPL-3.0-or-later"
   :command calc
   :keywords ("calculator" "calc" "math" "algebra" "calculus" "matrix" "rpn" "units")
   :i18n ((zh-Hans :name "计算器" :subtitle "科学计算与代数" :keywords ("计算器" "算数" "数学" "代数" "微积分" "矩阵" "单位换算" "科学计算")
                   :description "Emacs 内置计算器 Calc：支持任意精度、单位换算、矩阵、代数与微积分，提供逆波兰与代数记法。")
          (zh-Hant :name "計算機" :subtitle "科學計算與代數" :keywords ("計算機" "計算器" "數學" "代數" "微積分" "矩陣" "單位換算" "科學計算")
                   :description "Emacs 內建計算機 Calc：支援任意精度、單位換算、矩陣、代數與微積分，提供逆波蘭與代數記法。")
          (ja :name "電卓" :subtitle "関数・数式電卓 Calc" :keywords ("電卓" "計算機" "計算" "数学" "代数" "微積分" "行列" "単位")
              :description "Emacsの多機能電卓Calc：任意精度演算、単位変換、行列、代数、微積分をRPNまたは数式記法で計算。")
          (de :name "Rechner" :subtitle "Wissenschaftlich rechnen" :keywords ("Rechner" "Taschenrechner" "Mathematik" "Algebra" "Matrix" "Einheiten" "Rechnen")
              :description "Calc, der Rechner von Emacs: beliebige Genauigkeit, Einheiten, Matrizen, Algebra und Analysis in UPN oder Algebra-Notation.")
          (fr :name "Calculatrice" :subtitle "Calcul scientifique" :keywords ("Calculatrice" "Calculette" "Calcul" "Mathématiques" "Algèbre" "Matrice" "Unités")
              :description "Calc, la calculatrice d'Emacs : précision arbitraire, unités, matrices, algèbre et analyse, en notation RPN ou algébrique.")))

  (calendar
   :kind app
   :name "Calendar"
   :subtitle "Months and the diary"
   :category productivity
   :description "Emacs's calendar: months at a glance, holidays, sunrise and sunset, phases of the moon, and the diary."
   :icon "calendar"
   :banner "calendar"
   :about "calendar"
   :author "Edward M. Reingold"
   :license "GPL-3.0-or-later"
   :command calendar
   :keywords ("calendar" "dates" "diary" "holidays" "schedule" "moon" "almanac")
   :i18n ((zh-Hans :name "日历" :subtitle "月份与日记" :keywords ("日历" "日程" "日期" "节假日" "日记" "月相" "黄历")
                   :description "Emacs 日历：纵览月份、节假日、日出日落、月相变化与个人日记。")
          (zh-Hant :name "行事曆" :subtitle "月份與日記" :keywords ("行事曆" "日曆" "日程" "日期" "節日" "日記" "月相")
                   :description "Emacs 行事曆：一覽月份、節日、日出日落、月相變化與個人日記。")
          (ja :name "カレンダー" :subtitle "月表示と日記" :keywords ("カレンダー" "予定" "スケジュール" "祝日" "日記" "日付" "暦")
              :description "Emacsのカレンダー：月間一覧、祝日、日の出・日の入り、月齢、ダイアリーを表示。")
          (de :name "Kalender" :subtitle "Monate und Tagebuch" :keywords ("Kalender" "Termine" "Feiertage" "Tagebuch" "Datum" "Mondphasen" "Zeitplan")
              :description "Der Kalender von Emacs: Monatsübersicht, Feiertage, Sonnenauf- und -untergang, Mondphasen und Tagebuch.")
          (fr :name "Calendrier" :subtitle "Mois et journal" :keywords ("Calendrier" "Agenda" "Dates" "Jours fériés" "Journal" "Lune" "Planning")
              :description "Le calendrier d'Emacs : mois d'un coup d'œil, jours fériés, lever et coucher du soleil, phases de la lune et journal.")))

  (stickies
   :kind app
   :name "Stickies"
   :subtitle "Notes on the desktop"
   :category productivity
   :description "Mac OS 9's Stickies: notes in seven colours over the desktop, rolled up into their title bars, kept as headings of one org file that agents read too."
   :icon "stickies"
   :banner "stickies"
   :about "stickies"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-stickies :url "https://github.com/LispMachineLab/lispm-stickies"
                            :rev "7fa7ad4ba7939bf946778e8df565a80d94bef473")
   :feature lispm-stickies
   :requires (lispm-ui)
   :keywords ("notes" "sticky" "memo" "post-it" "org" "desktop")
   :i18n ((zh-Hans :name "便签" :subtitle "桌面彩色便签" :keywords ("便签" "便笺" "笔记" "备忘录" "记事" "桌面便签")
                   :description "Mac OS 9 风格的桌面便签：七种颜色悬浮于桌面，可卷起至标题栏，保存在单个 Org 文件中供代理一并读取。")
          (zh-Hant :name "便條紙" :subtitle "桌面彩色便條" :keywords ("便條紙" "便簽" "筆記" "備忘錄" "記事" "桌面便條")
                   :description "Mac OS 9 風格的桌面便條紙：七種顏色置於桌面，可捲起至標題列，儲存在單一 Org 檔案中供代理讀取。")
          (ja :name "付箋" :subtitle "デスクトップのメモ" :keywords ("付箋" "スティッキーズ" "メモ" "ノート" "備忘録" "デスクトップ")
              :description "Mac OS 9風の付箋メモ：7色のメモをデスクトップに貼り、タイトルバーへ巻き上げ可能。単一のOrgファイルとして保存。")
          (de :name "Notizzettel" :subtitle "Notizen am Schreibtisch" :keywords ("Notizzettel" "Notizen" "Haftnotizen" "Memo" "Merkzettel" "Schreibtisch")
              :description "Mac OS 9 Notizzettel: Notizen in sieben Farben auf dem Schreibtisch, einklappbar in die Titelleiste, als Org-Datei gespeichert.")
          (fr :name "Aide-mémoire" :subtitle "Notes sur le bureau" :keywords ("Aide-mémoire" "Notes" "Post-it" "Mémo" "Calepin" "Bureau")
              :description "L'Aide-mémoire de Mac OS 9 : notes en sept couleurs sur le bureau, enroulables dans leur barre de titre et gardées en Org.")))

  (comfyui
   :kind app
   :name "LispM-ComfyUI"
   :subtitle "Images, node by node"
   :category productivity
   :description "ComfyUI's workflows drawn as ComfyUI draws them, from your ComfyUI server: nodes added, linked and set from the keyboard, the workflow run, each node lit as it runs and the images it makes shown in it, the server's library opened and saved, and LispM's agents editing and running it too."
   :icon "comfyui"
   :banner "comfyui"
   :about "comfyui"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-comfyui :url "https://github.com/LispMachineLab/lispm-comfyui"
                           :rev "92a069d0333d466ed2a1439eec96b1596d4ac04b")
   :command lispm-comfyui
   :requires (lispm-ui)
   :keywords ("comfyui" "image" "generation" "diffusion" "nodes" "workflow" "ai-art")
   :i18n ((zh-Hans :name "LispM-ComfyUI" :subtitle "节点式图像生成" :keywords ("图像" "绘图" "生成" "工作流" "节点" "生图" "AI绘画")
                   :description "连接你的 ComfyUI 服务器绘制节点工作流：用键盘添加、连线和配置节点，运行并实时预览生成图像，支持代理协同编辑。")
          (zh-Hant :name "LispM-ComfyUI" :subtitle "節點式影像生成" :keywords ("影像" "繪圖" "生成" "工作流程" "節點" "生圖" "AI繪圖")
                   :description "連接你的 ComfyUI 伺服器繪製節點工作流程：用鍵盤新增、連線與設定節點，執行並即時預覽生成影像，支援代理協作。")
          (ja :name "LispM-ComfyUI" :subtitle "ノードで画像生成" :keywords ("画像生成" "イラスト" "ワークフロー" "ノード" "画像" "AI画像")
              :description "ComfyUIサーバーのワークフローを描画・実行：キーボードでノードを追加・接続し、生成画像をその場で表示。エージェント連携対応。")
          (de :name "LispM-ComfyUI" :subtitle "Bilder per Knoten-Fluss" :keywords ("Bildgenerierung" "Bilder" "Workflow" "Knoten" "Grafik" "KI-Bilder")
              :description "ComfyUI-Workflows Ihres Servers direkt in Emacs: Knoten per Tastatur verbinden, ausführen, erzeugte Bilder ansehen und speichern.")
          (fr :name "LispM-ComfyUI" :subtitle "Images, nœud par nœud" :keywords ("Images" "Génération" "Flux" "Nœuds" "Graphisme" "Art IA")
              :description "Les flux ComfyUI de votre serveur dessinés dans Emacs : nœuds liés au clavier, exécutés en direct avec aperçu des images créées.")))

  (mail
   :kind app
   :name "LispM Mail"
   :subtitle "Your mail, in one window"
   :category productivity
   :description "Your mail accounts in a classic-style window: a folder list with the unread counts, a table of messages sorted by any column, the message chosen under it in its box of headers, replies and new mail written and sent in the background. Accounts are added in a form that fills their servers in from the address, for Gmail, iCloud, QQ Mail, NetEase and others. Made of Emacs's own mail: imap.el, smtpmail and message mode."
   :icon "mail"
   :banner "mail"
   :about "mail"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-mail :url "https://github.com/LispMachineLab/lispm-mail"
                        :rev "9bed823f295d6f98b0ab9966252913ea99b0b6f6"
                        :assets (("lispm-mail-secrets.eld"
                                  :url "https://github.com/LispMachineLab/lispm-mail/releases/download/v0.5.1/lispm-mail-secrets.eld"
                                  :sha256 "37c49f23acebbdbbdea68159bf42ec62712b58b04fd311258612a95e90331b4f")))
   :command lispm-mail
   :requires (lispm-ui)
   :keywords ("email" "mail" "inbox" "imap" "smtp" "gmail" "icloud" "messages")
   :i18n ((zh-Hans :name "LispM 邮件" :subtitle "一窗统览所有邮件" :keywords ("邮件" "邮箱" "电子邮箱" "收件箱" "发信" "QQ邮箱" "网易邮箱" "Gmail")
                   :description "经典单窗口邮件客户端：显示文件夹未读数、可排序邮件列表与信头正文预览，后台收发回复，自动配置 Gmail、iCloud、QQ 邮箱与网易邮箱。")
          (zh-Hant :name "LispM 郵件" :subtitle "單一視窗管理郵件" :keywords ("郵件" "信箱" "電子郵件" "收件匣" "寄信" "Gmail" "iCloud")
                   :description "經典單視窗郵件用戶端：顯示信件匣未讀數、可排序信件列表與內文預覽，背景收發信件，自動設定 Gmail、iCloud、QQ 與網易信箱。")
          (ja :name "LispM メール" :subtitle "メールを1つのウィンドウで" :keywords ("メール" "電子メール" "受信トレイ" "送信" "メールソフト" "Gmail" "iCloud")
              :description "クラシックな3ペインのメールクライアント：未読数付きフォルダ一覧、並べ替え可能なメッセージ表、GmailやiCloudの自動設定に対応。")
          (de :name "LispM Mail" :subtitle "E-Mail in einem Fenster" :keywords ("E-Mail" "Mail" "Postfach" "Posteingang" "Nachrichten" "IMAP" "SMTP")
              :description "Ihre E-Mail-Konten im klassischen Fenster: Ordnerliste mit Ungelesen-Zähler, sortierbare Nachrichtenliste, IMAP und SMTP für Gmail, iCloud u. a.")
          (fr :name "LispM Courrier" :subtitle "Tout votre courrier" :keywords ("Courrier" "Courriel" "E-mail" "Messagerie" "Boîte de réception" "IMAP" "SMTP")
              :description "Vos comptes de messagerie dans une fenêtre classique : dossiers avec non-lus, liste triable, lecture et envoi IMAP/SMTP pour Gmail, iCloud et autres.")))

  (security
   :kind app
   :name "Security"
   :subtitle "What agents run, checked"
   :category utilities
   :description "Checks what agents are given to run, the MCP servers and skills of LispM, Claude Code and Codex: their settings and text against rules, skills' code read as Lisp, servers' tools pinned, packages looked up in OSV."
   :icon "security"
   :banner "security"
   :about "security"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-security :url "https://github.com/LispMachineLab/lispm-security"
                            :rev "22875553b6580de699ae32fddb6acebeb9f7d644")
   :command lispm-security
   :requires (lispm-ui)
   :keywords ("security" "audit" "scanner" "vulnerability" "mcp" "osv" "permissions")
   :i18n ((zh-Hans :name "安全" :subtitle "审查代理运行内容" :keywords ("安全" "审计" "扫描" "漏洞" "权限" "防护" "审查")
                   :description "检查授予 LispM、Claude Code 与 Codex 代理运行的 MCP 服务器和技能：核对规则、解析 Lisp 代码、固定工具并查询 OSV 漏洞库。")
          (zh-Hant :name "安全性" :subtitle "審查代理執行內容" :keywords ("安全" "安全性" "稽核" "掃描" "漏洞" "權限" "防護")
                   :description "檢查提供給 LispM、Claude Code 與 Codex 代理執行的 MCP 伺服器與技能：比對規則、分析程式碼、鎖定工具並查詢 OSV 漏洞。")
          (ja :name "セキュリティ" :subtitle "エージェントの安全検査" :keywords ("セキュリティ" "安全" "監査" "脆弱性" "スキャン" "権限" "保護")
              :description "LispM、Claude Code、CodexのMCPサーバーやスキルを検査：ルール照合、Lispコード解析、ツールのピン留め、OSV脆弱性調査を実行。")
          (de :name "Sicherheit" :subtitle "Agenten-Werkzeuge prüfen" :keywords ("Sicherheit" "Prüfung" "Audit" "Schwachstellen" "Scanner" "Schutz" "Berechtigungen")
              :description "Prüft MCP-Server und Skills von LispM, Claude Code und Codex gegen Sicherheitsregeln, analysiert Skill-Code und gleicht Pakete mit OSV ab.")
          (fr :name "Sécurité" :subtitle "Vérifier les agents" :keywords ("Sécurité" "Audit" "Analyse" "Vulnérabilités" "Permissions" "Protection")
              :description "Inspecte les serveurs MCP et compétences de LispM, Claude Code et Codex : règles, lecture du code Lisp, outils épinglés et base OSV.")))

  (tractatus
   :kind app
   :name "Tractatus"
   :subtitle "Wittgenstein in diagrams"
   :category productivity
   :description "Read all 526 propositions of the Tractatus alongside a network you can edit. Compare nested pictures in a matrix and see how changing one link affects the whole."
   :icon "tractatus"
   :banner "tractatus"
   :about "tractatus"
   :author "Ryan Kung"
   :license "GPL-3.0-or-later"
   :package (lispm-tractatus :url "https://github.com/RyanKung/tractatus.el"
                              :rev "c0fabefed18c8a5781839b77dc994de8bd90753a")
   :command lispm-tractatus
   :requires (lispm-ui)
   :emacs 30
   :keywords ("Wittgenstein" "logic" "philosophy" "book" "reader" "network" "matrix")
   :i18n ((zh-Hans :name "逻辑哲学论" :subtitle "在图中读维特根斯坦" :keywords ("Tractatus" "维特根斯坦" "哲学" "逻辑" "网络图" "矩阵")
                   :description "对照德文原文读完 526 条命题。在网络图里断开一条线，切到矩阵，看看它在各层摹写中的对应位置。")
          (zh-Hant :name "邏輯哲學論" :subtitle "在圖中讀維根斯坦" :keywords ("Tractatus" "維根斯坦" "哲學" "邏輯" "網路圖" "矩陣")
                   :description "對照德文原文讀完 526 條命題。在網路圖裡斷開一條線，切到矩陣，看看它在各層摹寫中的對應位置。")
          (ja :name "論理哲学論考" :subtitle "図で読むウィトゲンシュタイン" :keywords ("Tractatus" "哲学" "論理" "行列" "ウィトゲンシュタイン")
              :description "ドイツ語の原文と照らし合わせて全526命題を読む。図の矢印を一本消し、行列に切り替えて、入れ子になった図の対応をたどれます。")
          (de :name "Tractatus" :subtitle "Wittgenstein in Bildern" :keywords ("Logik" "Philosophie" "Wittgenstein" "Netz" "Matrix")
              :description "Alle 526 Sätze des Tractatus im Original lesen. Einen Pfeil im Netz entfernen und die Änderung in der verschachtelten Matrix verfolgen.")
          (fr :name "Tractatus" :subtitle "Wittgenstein en images" :keywords ("logique" "philosophie" "Wittgenstein" "réseau" "matrice")
              :description "Parcourez les 526 propositions du Tractatus en allemand. Retirez une flèche du réseau et suivez la modification dans les blocs de la matrice.")
          (es :name "Tractatus" :subtitle "Wittgenstein en imágenes" :keywords ("filosofía" "lógica" "Wittgenstein" "red" "matriz")
              :description "Lee las 526 proposiciones junto al original alemán. Quita una flecha de la red y sigue el cambio en los bloques de la matriz.")))

  (writingwell
   :kind app
   :name "WritingWell"
   :subtitle "English writing studio"
   :category productivity
   :description "Two-column zero-LLM English writing studio for Org, Markdown and LaTeX: real-time spelling, grammar and paragraph flow highlights, WordNet synonyms, Ignore All persistence, live preview and a Review pane with a five-axis radar chart and CEFR level guide."
   :icon "writingwell"
   :banner "writingwell"
   :about "writingwell"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-writingwell :url "https://github.com/LispMachineLab/lispm-writingwell"
                               :rev "3acc2ba02946b0cac55edfba765f02e78c8039ca")
   :command lispm-writingwell
   :requires (lispm-ui)
   :keywords ("writing" "grammar" "spelling" "synonyms" "wordnet" "org" "markdown" "latex" "proofreading")
   :i18n ((zh-Hans :name "WritingWell" :subtitle "离线英文写作工作室" :keywords ("写作" "英文" "语法" "拼写" "同义词" "润色" "校对" "Markdown" "Org")
                   :description "零 LLM 离线双栏英文写作工作室，支持 Org、Markdown 与 LaTeX：实时拼写、语法与段落逻辑高亮、WordNet 同义词、词条忽略、实时预览，以及带五维雷达图与 CEFR 等级说明的评审面板。")
          (zh-Hant :name "WritingWell" :subtitle "離線英文寫作工作室" :keywords ("寫作" "英文" "文法" "拼寫" "同義詞" "潤飾" "校對" "Markdown" "Org")
                   :description "零 LLM 離線雙欄英文寫作工作室，支援 Org、Markdown 與 LaTeX：即時拼寫、文法與段落邏輯高亮、WordNet 同義詞、忽略詞彙、即時預覽，以及含五維雷達圖與 CEFR 等級說明的評審面板。")
          (ja :name "WritingWell" :subtitle "オフライン英語執筆スタジオ" :keywords ("執筆" "英語" "文法" "スペル" "類語" "校正" "Markdown" "Org")
              :description "Org・Markdown・LaTeX対応のオフライン英語執筆スタジオ：スペル・文法・論理フローのハイライト、WordNet類語、ライブプレビュー、5軸レーダーチャートとCEFRレベル解説付きレビューパネル。")
          (de :name "WritingWell" :subtitle "Englisch-Schreibstudio" :keywords ("Schreiben" "Grammatik" "Rechtschreibung" "Synonyme" "Korrektur" "Markdown" "Org")
              :description "Zweispaltiges Offline-Schreibstudio für Org, Markdown und LaTeX ohne LLM: Rechtschreibung, Grammatik, Textfluss, WordNet-Synonyme, Live-Vorschau sowie Review-Ansicht mit 5-Achsen-Radar und CEFR-Stufe.")
          (fr :name "WritingWell" :subtitle "Studio d'écriture" :keywords ("Écriture" "Grammaire" "Orthographe" "Synonymes" "Relecture" "Markdown" "Org")
              :description "Studio d'écriture anglaise hors ligne en deux colonnes pour Org, Markdown et LaTeX : orthographe, grammaire, cohérence, synonymes WordNet, aperçu en direct et panneau Review avec radar à cinq axes et niveau CEFR.")))

  (remote
   :kind app
   :name "LispM Remote"
   :subtitle "LispM from your phone"
   :category utilities
   :description "LispM from a phone or another computer, anywhere, over Rings Network: pair once with a QR code, then talk to its agents, answer what they wait on and work in its windows from lispm.ai/remote, sealed end to end, with no server of ours in between."
   :icon "remote"
   :banner "remote"
   :about "remote"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-remote :url "https://github.com/LispMachineLab/lispm-remote"
                          :rev "95a9a223b167bb88235c45a3be26a1355aedffb9"
                          :lisp-dir "lisp")
   :command lispm-remote
   :requires (lispm-ui)
   :keywords ("remote" "mobile" "phone" "pairing" "qr" "encrypted" "p2p")
   :i18n ((zh-Hans :name "LispM 远程" :subtitle "在手机上使用 LispM" :keywords ("远程" "远程控制" "远程桌面" "手机" "移动设备" "扫码" "端到端加密")
                   :description "通过 Rings Network 从手机或另一台电脑随处访问 LispM：扫码配对一次，即可端到端加密与代理对话、审批请求并操作窗口。")
          (zh-Hant :name "LispM 遠端" :subtitle "從手機操控 LispM" :keywords ("遠端" "遠端控制" "遠端桌面" "手機" "行動裝置" "掃碼" "加密")
                   :description "透過 Rings Network 從手機或另一台電腦隨處存取 LispM：掃碼配對一次，即可端對端加密與代理對話、回覆確認並操作視窗。")
          (ja :name "LispM リモート" :subtitle "スマホからLispMを操作" :keywords ("リモート" "遠隔操作" "スマホ" "スマートフォン" "ペアリング" "暗号化")
              :description "Rings Network経由でスマートフォンや別PCからLispMに接続：QRコードで一度ペアリングすれば、E2E暗号化でエージェント対話や画面操作が可能。")
          (de :name "LispM Remote" :subtitle "LispM auf dem Telefon" :keywords ("Fernzugriff" "Remote" "Telefon" "Handy" "Mobil" "QR-Code" "Verschlüsselt")
              :description "LispM vom Telefon oder Zweitrechner über Rings Network nutzen: einmal per QR-Code koppeln und Ende-zu-Ende-verschlüsselt arbeiten.")
          (fr :name "LispM Remote" :subtitle "LispM sur téléphone" :keywords ("À distance" "Distant" "Téléphone" "Mobile" "Jumelage" "Chiffré")
              :description "Accédez à LispM depuis un téléphone ou un autre ordinateur via Rings Network : jumelage par QR code et chiffrement de bout en bout.")))

  (1password
   :kind app
   :name "1Password"
   :subtitle "Passwords and codes"
   :category utilities
   :description "The vaults of 1Password through op, its command-line tool: items searched as you type, usernames, passwords and one-time codes copied and cleared from the clipboard after 90 seconds, new logins with generated passwords. Secrets are read only when used, never kept nor written to disk."
   :icon "1password"
   :banner "1password"
   :about "1password"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-1password :url "https://github.com/LispMachineLab/lispm-1password"
                             :rev "9e61ab923fa0327840be35a5606b05f46a9e99f2")
   :command lispm-1password
   :requires (lispm-ui)
   :needs ((program "op" :for "reading your vaults" :cask "1password-cli"))
   :keywords ("password" "passwords" "vault" "totp" "2fa" "otp" "secrets" "login")
   :i18n ((zh-Hans :name "1Password" :subtitle "密码与动态验证码" :keywords ("密码" "密码管理器" "验证码" "双因素" "保险库" "登录" "密钥")
                   :description "通过官方 op 命令行访问 1Password 保险库：即时搜索条目，复制用户名、密码与一次性验证码并在 90 秒后自动清空剪贴板，秘密绝不落盘。")
          (zh-Hant :name "1Password" :subtitle "密碼與動態驗證碼" :keywords ("密碼" "密碼管理器" "驗證碼" "雙重驗證" "保險庫" "登入" "金鑰")
                   :description "透過官方 op 命令列存取 1Password 保險庫：即時搜尋項目，複製帳號、密碼與一次性驗證碼並於 90 秒後清除剪貼簿，絕不寫入磁碟。")
          (ja :name "1Password" :subtitle "パスワードと認証コード" :keywords ("パスワード" "暗証番号" "認証コード" "ワンタイムパスワード" "二要素認証" "保管庫" "ログイン")
              :description "公式CLI「op」で1Passwordの保管庫を検索：ID・パスワード・ワンタイムコードをコピーし90秒後に自動消去。秘密情報はディスクに保存しません。")
          (de :name "1Password" :subtitle "Passwörter und Codes" :keywords ("Passwort" "Passwörter" "Tresor" "Zugangsdaten" "Einmalcode" "2FA" "Anmeldung")
              :description "1Password-Tresore über das CLI op: Zugangsdaten und Einmalcodes suchen, kopieren und nach 90 Sekunden aus der Zwischenablage löschen.")
          (fr :name "1Password" :subtitle "Mots de passe et codes" :keywords ("Mot de passe" "Mots de passe" "Coffre" "Code" "2FA" "Identifiants" "Connexion")
              :description "Vos coffres 1Password via l'outil op : recherche instantanée, copie d'identifiants, mots de passe et codes à usage unique effacés après 90 s.")))

  ;; To chat with.

  (erc
   :kind app
   :name "ERC"
   :subtitle "IRC chat"
   :category social
   :description "ERC, Emacs's own IRC client: the networks you are on, Libera.Chat or another, each over its channels and the people talking with you, connected to again as it opens."
   :icon "erc"
   :banner "erc"
   :about "erc"
   :author "Alexander L. Belikoff"
   :license "GPL-3.0-or-later"
   :command erc-tls
   :keywords ("irc" "chat" "channels" "libera" "messaging" "social")
   :i18n ((zh-Hans :name "ERC" :subtitle "IRC 聊天客户端" :keywords ("聊天" "IRC" "频道" "群聊" "社交" "即时通讯")
                   :description "Emacs 自带的 IRC 客户端：连接 Libera.Chat 等网络，管理各个频道与私聊会话，打开时自动重连。")
          (zh-Hant :name "ERC" :subtitle "IRC 聊天用戶端" :keywords ("聊天" "IRC" "頻道" "群組" "社交" "即時通訊")
                   :description "Emacs 內建的 IRC 用戶端：連線 Libera.Chat 等網路，管理各頻道與對話，開啟時自動重新連線。")
          (ja :name "ERC" :subtitle "IRCチャット" :keywords ("チャット" "IRC" "チャンネル" "会話" "メッセージ")
              :description "Emacs標準のIRCクライアント：Libera.Chatなどのネットワークやチャンネルに接続し、起動時に自動で再接続。")
          (de :name "ERC" :subtitle "IRC-Chat" :keywords ("Chat" "IRC" "Kanäle" "Nachrichten" "Unterhaltung")
              :description "Der IRC-Client von Emacs: verbindet Sie mit Netzwerken wie Libera.Chat, deren Kanälen und Unterhaltungen.")
          (fr :name "ERC" :subtitle "Discussion IRC" :keywords ("Discussion" "Chat" "IRC" "Salons" "Messagerie")
              :description "Le client IRC intégré à Emacs : vos réseaux comme Libera.Chat, leurs salons et vos discussions, reconnectés à l'ouverture.")))

  (slack
   :kind app
   :name "Slack"
   :subtitle "Workspaces and channels"
   :category social
   :description "emacs-slack: your Slack workspaces' channels and direct messages, signed in to with the token and cookie Slack's web app signs in with, which auth-source keeps."
   :icon "slack"
   :banner "slack"
   :about "slack"
   :author "Yuya Minami"
   :license "GPL-3.0-or-later"
   ;; No releases; a commit of main that was read.
   :package (slack :url "https://github.com/emacs-slack/emacs-slack"
                   :rev "8163416ce7d1074d62df764b9071d92c63fc8888")
   :command slack-start
   :needs ((program "curl" :for "talking to Slack and fetching its files" :brew "curl"))
   :keywords ("slack" "chat" "workspace" "channels" "team" "messaging")
   :i18n ((zh-Hans :name "Slack" :subtitle "工作区与频道聊天" :keywords ("聊天" "团队" "工作区" "频道" "办公" "即时通讯" "Slack")
                   :description "emacs-slack：访问 Slack 工作区的频道与私信，使用网页版令牌与 Cookie 登录并由 auth-source 安全保存。")
          (zh-Hant :name "Slack" :subtitle "工作區與頻道聊天" :keywords ("聊天" "團隊" "工作區" "頻道" "辦公" "即時通訊" "Slack")
                   :description "emacs-slack：存取 Slack 工作區的頻道與私訊，透過網頁版權杖與 Cookie 登入並由 auth-source 安全保存。")
          (ja :name "Slack" :subtitle "ワークスペースとチャット" :keywords ("チャット" "ワークスペース" "チャンネル" "チーム" "連絡" "Slack")
              :description "emacs-slack：SlackワークスペースのチャンネルやDMをEmacsで利用。認証情報はauth-sourceで管理。")
          (de :name "Slack" :subtitle "Workspaces und Kanäle" :keywords ("Chat" "Workspace" "Kanäle" "Team" "Nachrichten" "Slack")
              :description "emacs-slack: Kanäle und Direktnachrichten Ihrer Slack-Workspaces in Emacs, angemeldet über auth-source.")
          (fr :name "Slack" :subtitle "Espaces et canaux" :keywords ("Discussion" "Chat" "Équipe" "Canaux" "Messagerie" "Slack")
              :description "emacs-slack : les canaux et messages directs de vos espaces Slack dans Emacs, conservés via auth-source.")))

  (telega
   :kind app
   :name "Telega"
   :subtitle "Telegram"
   :category social
   :description "Telega, a Telegram client: your chats, groups and channels, with photos, stickers and voice notes, through telega-server, which it builds once from TDLib, Telegram's library."
   :icon "telega"
   :banner "telega"
   :about "telega"
   :author "Zajcev Evgeny"
   :license "GPL-3.0-or-later"
   ;; Its tags stopped at 0.8.03; a commit of master that was read.
   :package (telega :url "https://github.com/zevlg/telega.el"
                    :rev "382276c2443f644a981f67f1f2340115696453e2")
   :command telega
   ;; Homebrew's release of TDLib, 1.8.0, is older than the 1.8.66 Telega needs.
   :needs ((library "TDLib" :for "talking to Telegram, through telega-server" :brew "tdlib" :head t
                    :file "include/td/telegram/td_json_client.h")
           (program "cc" :for "building telega-server, once" :xcode t))
   :keywords ("telegram" "chat" "messenger" "groups" "channels" "tdlib")
   :i18n ((zh-Hans :name "Telega" :subtitle "Telegram 客户端" :keywords ("聊天" "电报" "群聊" "频道" "消息" "即时通讯" "Telegram")
                   :description "基于官方 TDLib 构建的 Telegram 客户端：支持私聊、群组与频道，可收发图片、贴纸与语音消息。")
          (zh-Hant :name "Telega" :subtitle "Telegram 用戶端" :keywords ("聊天" "電報" "群組" "頻道" "訊息" "即時通訊" "Telegram")
                   :description "基於官方 TDLib 建構的 Telegram 用戶端：支援私訊、群組與頻道，可收發圖片、貼圖與語音訊息。")
          (ja :name "Telega" :subtitle "Telegramクライアント" :keywords ("チャット" "テレグラム" "メッセンジャー" "グループ" "メッセージ" "Telegram")
              :description "TDLibを用いた高機能Telegramクライアント：チャット、グループ、チャンネル、写真・スタンプ・音声メッセージに対応。")
          (de :name "Telega" :subtitle "Telegram-Messenger" :keywords ("Chat" "Messenger" "Gruppen" "Kanäle" "Nachrichten" "Telegram")
              :description "Telegram-Client auf Basis von TDLib: Einzelchats, Gruppen und Kanäle mit Fotos, Stickern und Sprachnachrichten.")
          (fr :name "Telega" :subtitle "Messagerie Telegram" :keywords ("Discussion" "Chat" "Messagerie" "Groupes" "Canaux" "Telegram")
              :description "Client Telegram fondé sur TDLib : discussions, groupes et canaux avec photos, autocollants et messages vocaux.")))

  ;; Games, installed.

  (doom
   :kind app
   :name "LispM Doom"
   :subtitle "Freedoom, with OpenGL"
   :category games
   :description "Doom in a buffer, its levels drawn with OpenGL by dsda-doom's engine, playing Freedoom, with sound and music."
   :icon "doom"
   :banner "doom"
   :about "doom"
   :author "LispMachineLab, dsda-doom and Freedoom"
   :license "AGPL-3.0-or-later AND GPL-2.0-or-later AND BSD-3-Clause"
   ;; Release 0.2.1.
   :package (lispm-doom :url "https://github.com/LispMachineLab/lispm-doom"
                        :rev "986db372704e0a52854f85f603196e9c5be17b94"
                        :lisp-dir "lisp")
   :command lispm-doom
   :requires (lispm-ui)
   ;; It runs in Emacs 32, LispM's experimental install.
   :emacs 32
   :needs ((library "SDL2_mixer" :for "the game's sound and music" :brew "sdl2_mixer"
                    :file "lib/libSDL2_mixer-2.0.0.dylib")
           (library "libsndfile" :for "the game's sounds" :brew "libsndfile"
                    :file "lib/libsndfile.1.dylib")
           (library "libzip" :for "reading zipped game files" :brew "libzip"
                    :file "lib/libzip.5.dylib"))
   :keywords ("doom" "freedoom" "fps" "shooter" "game" "opengl" "action")
   :i18n ((zh-Hans :name "LispM Doom" :subtitle "OpenGL 经典射击游戏" :keywords ("游戏" "射击" "毁灭战士" "动作" "3D游戏" "Doom")
                   :description "在 Emacs 缓冲区中畅玩 Doom：由 dsda-doom 引擎通过 OpenGL 渲染 Freedoom 关卡，包含完整音效与配乐。")
          (zh-Hant :name "LispM Doom" :subtitle "OpenGL 經典射擊遊戲" :keywords ("遊戲" "射擊" "毀滅戰士" "動作" "3D遊戲" "Doom")
                   :description "在 Emacs 緩衝區中暢玩 Doom：由 dsda-doom 引擎透過 OpenGL 繪製 Freedoom 關卡，支援音效與配樂。")
          (ja :name "LispM Doom" :subtitle "OpenGLで動くFreedoom" :keywords ("ゲーム" "シューティング" "FPS" "アクション" "Doom")
              :description "Emacsバッファ内で動くDoom：dsda-doomエンジンのOpenGL描画でFreedoomを効果音・BGM付きでプレイ。")
          (de :name "LispM Doom" :subtitle "Freedoom mit OpenGL" :keywords ("Spiel" "Spiele" "Shooter" "Action" "OpenGL" "Doom")
              :description "Doom im Emacs-Puffer, mit OpenGL durch die dsda-doom-Engine gezeichnet: Freedoom mit Sound und Musik.")
          (fr :name "LispM Doom" :subtitle "Freedoom avec OpenGL" :keywords ("Jeu" "Jeux" "Tir" "Action" "OpenGL" "Doom")
              :description "Doom dans un tampon Emacs, rendu en OpenGL par le moteur dsda-doom avec Freedoom, effets sonores et musique.")))

  ;; Games, built into Emacs.

  (tetris
   :kind app
   :name "Tetris"
   :subtitle "Falling blocks"
   :category games
   :description "Fit the falling blocks into whole rows, which clear, before the stack reaches the top."
   :icon "tetris"
   :banner "tetris"
   :about "tetris"
   :author "Glynn Clements"
   :license "GPL-3.0-or-later"
   :command tetris
   :keywords ("tetris" "blocks" "puzzle" "arcade" "game")
   :i18n ((zh-Hans :name "俄罗斯方块" :subtitle "经典下落方块" :keywords ("游戏" "俄罗斯方块" "方块" "益智" "街机")
                   :description "旋转并摆放不断下落的方块，填满整行即可消除得分，别让方块堆到顶端。")
          (zh-Hant :name "俄羅斯方塊" :subtitle "經典落下磚塊" :keywords ("遊戲" "俄羅斯方塊" "方塊" "益智" "街機")
                   :description "旋轉並排列落下的方塊，填滿整列即可消除得分，避免堆疊至頂端。")
          (ja :name "テトリス" :subtitle "落ち物パズル" :keywords ("ゲーム" "テトリス" "パズル" "ブロック" "落ちゲー")
              :description "落ちてくるブロックを並べて横一列を揃え、上まで積み上がる前に消していく定番パズル。")
          (de :name "Tetris" :subtitle "Fallende Blöcke" :keywords ("Spiel" "Spiele" "Puzzle" "Blöcke" "Geschicklichkeit")
              :description "Fallende Blöcke zu vollen Reihen zusammensetzen und abräumen, bevor der Stapel den oberen Rand erreicht.")
          (fr :name "Tetris" :subtitle "Blocs qui tombent" :keywords ("Jeu" "Jeux" "Puzzle" "Casse-tête" "Blocs" "Arcade")
              :description "Assemblez les blocs qui tombent en lignes complètes pour les effacer avant que la pile n'atteigne le sommet.")))

  (snake
   :kind app
   :name "Snake"
   :subtitle "Eat and grow"
   :category games
   :description "Steer a snake round the field to eat the fruit; it grows with each one, and the game ends when it runs into a wall or itself."
   :icon "snake"
   :banner "snake"
   :about "snake"
   :author "Glynn Clements"
   :license "GPL-3.0-or-later"
   :command snake
   :keywords ("snake" "arcade" "classic" "game")
   :i18n ((zh-Hans :name "贪吃蛇" :subtitle "吃果子变长" :keywords ("游戏" "贪吃蛇" "休闲" "街机" "经典游戏")
                   :description "操控小蛇在场地中吃掉果实不断变长，撞上墙壁或自己的身体即告结束。")
          (zh-Hant :name "貪食蛇" :subtitle "吃果實變長" :keywords ("遊戲" "貪食蛇" "貪吃蛇" "休閒" "街機")
                   :description "操控小蛇在場地中吃掉果實並不斷變長，撞到牆壁或自身即結束遊戲。")
          (ja :name "スネーク" :subtitle "食べて伸びるヘビゲーム" :keywords ("ゲーム" "スネーク" "ヘビ" "アーケード" "レトロ")
              :description "ヘビを操ってフルーツを食べるたびに体が伸びる定番ゲーム。壁や自分の体にぶつかると終了。")
          (de :name "Snake" :subtitle "Fressen und wachsen" :keywords ("Spiel" "Spiele" "Schlange" "Arcade" "Klassiker")
              :description "Steuern Sie die Schlange zu den Früchten: mit jeder Frucht wächst sie, bis sie eine Wand oder sich selbst trifft.")
          (fr :name "Serpent" :subtitle "Manger et grandir" :keywords ("Jeu" "Jeux" "Serpent" "Snake" "Arcade")
              :description "Dirigez le serpent vers les fruits : il s'allonge à chacun d'eux jusqu'à heurter un mur ou sa propre queue.")))

  (pong
   :kind app
   :name "Pong"
   :subtitle "Bats and a ball"
   :category games
   :description "The table tennis of the first video games, for two players at one keyboard."
   :icon "pong"
   :banner "pong"
   :about "pong"
   :author "Benjamin Drieu"
   :license "GPL-3.0-or-later"
   :command pong
   :keywords ("pong" "table-tennis" "ping-pong" "two-player" "arcade" "game")
   :i18n ((zh-Hans :name "乒乓" :subtitle "双人挡板击球" :keywords ("游戏" "乒乓" "乒乓球" "双人游戏" "街机" "Pong")
                   :description "电子游戏史上的初代乒乓球对决，支持两名玩家在同一键盘上对战。")
          (zh-Hant :name "桌球" :subtitle "雙人球拍對戰" :keywords ("遊戲" "桌球" "乒乓球" "雙人遊戲" "街機" "Pong")
                   :description "電子遊戲史上的經典桌球對決，支援兩名玩家在同一鍵盤上對戰。")
          (ja :name "ポン" :subtitle "ラケットとボールの卓球" :keywords ("ゲーム" "ポン" "卓球" "ピンポン" "対戦" "アーケード")
              :description "ビデオゲーム黎明期の卓球ゲーム。1つのキーボードで2人対戦が可能。")
          (de :name "Pong" :subtitle "Schläger und Ball" :keywords ("Spiel" "Spiele" "Tischtennis" "Arcade" "Klassiker")
              :description "Das Tischtennis der ersten Videospiele für zwei Spieler an einer Tastatur.")
          (fr :name "Pong" :subtitle "Raquettes et balle" :keywords ("Jeu" "Jeux" "Ping-pong" "Tennis de table" "Arcade")
              :description "Le tennis de table des premiers jeux vidéo, pour deux joueurs sur un même clavier.")))

  (gomoku
   :kind app
   :name "Gomoku"
   :subtitle "Five in a row"
   :category games
   :description "Five stones in a row on an open board, against Emacs."
   :icon "gomoku"
   :banner "gomoku"
   :about "gomoku"
   :author "Philippe Schnoebelen"
   :license "GPL-3.0-or-later"
   :command gomoku
   :keywords ("gomoku" "five-in-a-row" "board-game" "strategy" "gobang" "game")
   :i18n ((zh-Hans :name "五子棋" :subtitle "五子连珠对弈" :keywords ("游戏" "五子棋" "棋类" "对弈" "策略")
                   :description "在棋盘上与 Emacs 对弈，率先将五枚棋子连成一线即可获胜。")
          (zh-Hant :name "五子棋" :subtitle "五子連珠對弈" :keywords ("遊戲" "五子棋" "棋類" "對弈" "策略")
                   :description "在棋盤上與 Emacs 對弈，率先將五顆棋子連成一線即可獲勝。")
          (ja :name "五目並べ" :subtitle "5つ並べて勝負" :keywords ("ゲーム" "五目並べ" "ボードゲーム" "対局" "囲碁")
              :description "広い盤面でEmacsと対局し、先に石を縦・横・斜めに5つ並べた方が勝ちのボードゲーム。")
          (de :name "Gomoku" :subtitle "Fünf in einer Reihe" :keywords ("Spiel" "Spiele" "Brettspiel" "Strategie" "Fünf gewinnt")
              :description "Setzen Sie auf dem offenen Brett fünf Steine in eine Reihe gegen Emacs.")
          (fr :name "Gomoku" :subtitle "Cinq pierres alignées" :keywords ("Jeu" "Jeux" "Plateau" "Stratégie" "Morpion")
              :description "Alignez cinq pierres de suite sur le plateau face à Emacs.")))

  (bubbles
   :kind app
   :name "Bubbles"
   :subtitle "Pop the bubbles"
   :category games
   :description "Remove groups of touching bubbles of one colour; the bigger the group, the more it scores."
   :icon "bubbles"
   :banner "bubbles"
   :about "bubbles"
   :author "Ulf Jasper"
   :license "GPL-3.0-or-later"
   :command bubbles
   :keywords ("bubbles" "match" "samegame" "colors" "puzzle" "game")
   :i18n ((zh-Hans :name "消泡泡" :subtitle "同色泡泡消除" :keywords ("游戏" "泡泡" "消除" "益智" "休闲")
                   :description "消除相邻的同色泡泡群；一次连消的数量越多，得分越高。")
          (zh-Hant :name "消泡泡" :subtitle "同色泡泡消除" :keywords ("遊戲" "泡泡" "消除" "益智" "休閒")
                   :description "消除相鄰的同色泡泡群；一次消除的數量越多，分數越高。")
          (ja :name "バブルス" :subtitle "同じ色の泡を消すパズル" :keywords ("ゲーム" "バブル" "パズル" "さめがめ" "色合わせ")
              :description "隣接する同じ色のバブルをまとめて消去。一度に大きく消すほど高得点。")
          (de :name "Bubbles" :subtitle "Blasen platzen lassen" :keywords ("Spiel" "Spiele" "Blasen" "Puzzle" "Farben")
              :description "Entfernen Sie zusammenhängende Gruppen gleichfarbiger Blasen: je größer die Gruppe, desto höher die Punktzahl.")
          (fr :name "Bulles" :subtitle "Éclater les bulles" :keywords ("Jeu" "Jeux" "Bulles" "Puzzle" "Couleurs")
              :description "Retirez les groupes de bulles adjacentes d'une même couleur : plus le groupe est grand, plus il rapporte.")))

  (5x5
   :kind app
   :name "5x5"
   :subtitle "Fill the grid"
   :category games
   :description "Fill every square of the grid; each move fills or empties a square and the squares beside it."
   :icon "5x5"
   :banner "5x5"
   :about "5x5"
   :author "Dave Pearson"
   :license "GPL-3.0-or-later"
   :command 5x5
   :keywords ("5x5" "lights-out" "grid" "logic" "puzzle" "game")
   :i18n ((zh-Hans :name "5x5 翻转格" :subtitle "填满整张方格" :keywords ("游戏" "方格" "点灯" "逻辑" "益智" "解谜")
                   :description "每次点击会翻转当前格及其上下左右相邻格，设法填满棋盘上的每一个方格。")
          (zh-Hant :name "5x5 翻轉格" :subtitle "填滿整張方格" :keywords ("遊戲" "方格" "點燈" "邏輯" "益智" "解謎")
                   :description "每次點擊會翻轉當前格與相鄰四格，設法填滿棋盤上的每一個方格。")
          (ja :name "5x5" :subtitle "グリッド反転パズル" :keywords ("ゲーム" "パズル" "ライツアウト" "論理パズル" "グリッド")
              :description "選んだマスと上下左右のマスが反転するライツアウト系パズル。すべてのマスを埋めればクリア。")
          (de :name "5x5" :subtitle "Das Gitter füllen" :keywords ("Spiel" "Spiele" "Logik" "Gitter" "Rätsel" "Puzzle")
              :description "Füllen Sie jedes Feld des Gitters: jeder Zug schaltet ein Feld und seine Nachbarfelder um.")
          (fr :name "5x5" :subtitle "Remplir la grille" :keywords ("Jeu" "Jeux" "Grille" "Logique" "Casse-tête" "Puzzle")
              :description "Remplissez chaque case de la grille : chaque coup inverse une case et ses voisines.")))

  (solitaire
   :kind app
   :name "Solitaire"
   :subtitle "Peg solitaire"
   :category games
   :description "Jump pegs over one another to take them off the board, until one is left in the middle."
   :icon "solitaire"
   :banner "solitaire"
   :about "solitaire"
   :author "Jan Schormann"
   :license "GPL-3.0-or-later"
   :command solitaire
   :keywords ("solitaire" "peg-solitaire" "board-game" "puzzle" "game")
   :i18n ((zh-Hans :name "孔明棋" :subtitle "单人跳棋解谜" :keywords ("游戏" "孔明棋" "独立钻石" "单人跳棋" "棋类" "益智")
                   :description "让棋子跳过相邻棋子将其移出棋盘，直到正中央只剩最后一颗棋子。")
          (zh-Hant :name "孔明棋" :subtitle "單人跳棋解謎" :keywords ("遊戲" "孔明棋" "獨立鑽石" "單人跳棋" "棋類" "益智")
                   :description "讓棋子跳過相鄰棋子並將其取下，直到棋盤中央只剩最後一顆棋子。")
          (ja :name "ペグソリティア" :subtitle "1つ残す盤上パズル" :keywords ("ゲーム" "ソリティア" "ペグソリティア" "パズル" "ボードゲーム")
              :description "ピンを飛び越えて取り除き、最後に中央の1本だけを残す伝統的なボードパズル。")
          (de :name "Solitär" :subtitle "Steckhalma-Brettspiel" :keywords ("Spiel" "Spiele" "Solitär" "Steckhalma" "Brettspiel" "Rätsel")
              :description "Überspringen Sie Stifte auf dem Spielbrett, bis nur noch ein einziger in der Mitte übrig bleibt.")
          (fr :name "Solitaire" :subtitle "Solitaire à billes" :keywords ("Jeu" "Jeux" "Solitaire" "Plateau" "Casse-tête")
              :description "Sautez par-dessus les pions pour les retirer du plateau jusqu'à n'en laisser qu'un seul au centre.")))

  (blackbox
   :kind app
   :name "Blackbox"
   :subtitle "Find the hidden balls"
   :category games
   :description "Find the balls hidden in a black box by firing rays into it and watching where they come out."
   :icon "blackbox"
   :banner "blackbox"
   :about "blackbox"
   :author "F. Thomas May"
   :license "GPL-3.0-or-later"
   :command blackbox
   :keywords ("blackbox" "rays" "deduction" "logic" "puzzle" "game")
   :i18n ((zh-Hans :name "黑箱推理" :subtitle "射线探测隐藏小球" :keywords ("游戏" "黑箱" "推理" "逻辑" "解谜" "益智")
                   :description "向黑箱发射探测射线并观察射出位置，推理出隐藏在箱内的小球坐标。")
          (zh-Hant :name "黑箱推理" :subtitle "射線探測隱藏小球" :keywords ("遊戲" "黑箱" "推理" "邏輯" "解謎" "益智")
                   :description "向黑箱發射探測射線並觀察射出位置，推理出隱藏在箱內的小球位置。")
          (ja :name "ブラックボックス" :subtitle "光線で隠れた球を推理" :keywords ("ゲーム" "ブラックボックス" "推理" "論理パズル" "パズル")
              :description "黒い箱に光線を撃ち込み、出てくる位置を手がかりに隠されたボールの場所を推理する論理パズル。")
          (de :name "Blackbox" :subtitle "Versteckte Kugeln finden" :keywords ("Spiel" "Spiele" "Logik" "Deduktion" "Rätsel")
              :description "Finden Sie versteckte Kugeln in einer schwarzen Box, indem Sie Strahlen hineinschicken und deren Austritt beobachten.")
          (fr :name "Boîte noire" :subtitle "Trouver les billes" :keywords ("Jeu" "Jeux" "Logique" "Déduction" "Énigme" "Blackbox")
              :description "Déduisez la position des billes cachées dans une boîte noire en y envoyant des rayons et en observant leur sortie.")))

  (mpuz
   :kind app
   :name "Mpuz"
   :subtitle "A puzzle in letters"
   :category games
   :description "A multiplication written in letters: find the digit each letter stands for."
   :icon "mpuz"
   :banner "mpuz"
   :about "mpuz"
   :author "Philippe Schnoebelen"
   :license "GPL-3.0-or-later"
   :command mpuz
   :keywords ("mpuz" "cryptarithm" "math" "digits" "letters" "puzzle" "game")
   :i18n ((zh-Hans :name "字母算式" :subtitle "乘法竖式破译谜题" :keywords ("游戏" "算式" "数学" "数字谜" "推理" "益智")
                   :description "用字母写成的乘法竖式谜题：推算出每个字母各自代表的数字。")
          (zh-Hant :name "字母算式" :subtitle "乘法直式破譯謎題" :keywords ("遊戲" "算式" "數學" "數字謎" "推理" "益智")
                   :description "以字母寫成的乘法直式謎題：推算出每個字母所代表的數字。")
          (ja :name "覆面算" :subtitle "文字の掛け算パズル" :keywords ("ゲーム" "覆面算" "算数パズル" "数学" "論理パズル")
              :description "アルファベットで書かれた掛け算の筆算から、各文字が表す数字を解き明かす覆面算パズル。")
          (de :name "Mpuz" :subtitle "Buchstaben-Rechenrätsel" :keywords ("Spiel" "Spiele" "Kryptogramm" "Rechenrätsel" "Mathematik" "Logik")
              :description "Eine in Buchstaben geschriebene Multiplikation: finden Sie heraus, für welche Ziffer jeder Buchstabe steht.")
          (fr :name "Mpuz" :subtitle "Multiplication codée" :keywords ("Jeu" "Jeux" "Cryptarithme" "Calcul" "Énigme" "Logique")
              :description "Une multiplication écrite en lettres : retrouvez le chiffre représenté par chaque lettre.")))

  (hanoi
   :kind app
   :name "Towers of Hanoi"
   :subtitle "The puzzle, solved"
   :category games
   :description "The Towers of Hanoi, solved before your eyes: a tower of discs moved from peg to peg, never a larger disc on a smaller one."
   :icon "hanoi"
   :banner "hanoi"
   :about "hanoi"
   :author "Damon Anton Permezel"
   :license "LicenseRef-Public-Domain"
   :command hanoi
   :keywords ("hanoi" "towers" "discs" "recursion" "puzzle" "game")
   :i18n ((zh-Hans :name "汉诺塔" :subtitle "圆盘移塔演示" :keywords ("游戏" "汉诺塔" "河内塔" "递归" "益智" "谜题")
                   :description "亲眼观看汉诺塔求解过程：将整座圆盘塔从一根柱移到另一根柱，且大盘绝不压在小盘之上。")
          (zh-Hant :name "河內塔" :subtitle "圓盤移塔演示" :keywords ("遊戲" "河內塔" "漢諾塔" "遞迴" "益智" "謎題")
                   :description "親眼觀看河內塔求解過程：將整座圓盤塔在柱間移動，且大盤絕不疊在小盤之上。")
          (ja :name "ハノイの塔" :subtitle "円盤移動パズルの実演" :keywords ("ゲーム" "ハノイの塔" "パズル" "再帰" "アルゴリズム")
              :description "大きい円盤を小さい円盤の上に置かずに柱から柱へ移す「ハノイの塔」の解法を目の前で実演。")
          (de :name "Türme von Hanoi" :subtitle "Das Turmrätsel gelöst" :keywords ("Spiel" "Spiele" "Hanoi" "Rätsel" "Scheiben" "Rekursion")
              :description "Die Türme von Hanoi vor Ihren Augen gelöst: Scheiben wandern Stab für Stab, nie eine größere auf einer kleineren.")
          (fr :name "Tours de Hanoï" :subtitle "Le casse-tête résolu" :keywords ("Jeu" "Jeux" "Hanoï" "Casse-tête" "Disques" "Récursion")
              :description "Les Tours de Hanoï résolues sous vos yeux : une pile de disques déplacée de tige en tige sans poser un grand sur un petit.")))

  (life
   :kind app
   :name "Life"
   :subtitle "Conway's game"
   :category games
   :description "Conway's Game of Life: cells living, dying and being born, one generation after another."
   :icon "life"
   :banner "life"
   :about "life"
   :author "Kyle Jones"
   :license "GPL-3.0-or-later"
   :command life
   :keywords ("life" "conway" "cellular-automaton" "simulation" "game")
   :i18n ((zh-Hans :name "生命游戏" :subtitle "康威细胞自动机" :keywords ("游戏" "生命游戏" "康威" "细胞自动机" "演化" "模拟")
                   :description "康威生命游戏：观察细胞在世代交替中繁衍、存活与消亡的演化图景。")
          (zh-Hant :name "生命遊戲" :subtitle "康威細胞自動機" :keywords ("遊戲" "生命遊戲" "康威" "細胞自動機" "演化" "模擬")
                   :description "康威生命遊戲：觀察細胞在世代交替中誕生、存活與凋亡的演化過程。")
          (ja :name "ライフゲーム" :subtitle "コンウェイの生命シミュレーション" :keywords ("ゲーム" "ライフゲーム" "セルオートマトン" "シミュレーション" "コンウェイ")
              :description "コンウェイのライフゲーム：世代ごとにセルが誕生・生存・死滅していくセル・オートマトン。")
          (de :name "Spiel des Lebens" :subtitle "Conways Zellautomat" :keywords ("Spiel" "Spiele" "Conway" "Simulation" "Zellautomat")
              :description "Conways Spiel des Lebens: Zellen entstehen, leben und vergehen von Generation zu Generation.")
          (fr :name "Jeu de la vie" :subtitle "L'automate de Conway" :keywords ("Jeu" "Jeux" "Conway" "Simulation" "Automate cellulaire")
              :description "Le Jeu de la vie de Conway : des cellules naissent, vivent et meurent de génération en génération.")))

  (dunnet
   :kind app
   :name "Dunnet"
   :subtitle "A text adventure"
   :category games
   :description "A text adventure in the manner of Zork, played by typing what to do: look, take the shovel, go east."
   :icon "dunnet"
   :banner "dunnet"
   :about "dunnet"
   :author "Ron Schnell"
   :license "GPL-3.0-or-later"
   :command dunnet
   :keywords ("dunnet" "adventure" "interactive-fiction" "zork" "text-game" "game")
   :i18n ((zh-Hans :name "Dunnet" :subtitle "经典文字冒险" :keywords ("游戏" "文字冒险" "互动小说" "解谜" "探索")
                   :description "Zork 风格的纯文字冒险游戏，通过输入英文指令探索世界：观察四周、拿起铁锹、向东前行。")
          (zh-Hant :name "Dunnet" :subtitle "經典文字冒險" :keywords ("遊戲" "文字冒險" "互動小說" "解謎" "探索")
                   :description "Zork 風格的純文字冒險遊戲，透過輸入指令探索世界：觀察四周、拿起鏟子、向東前進。")
          (ja :name "Dunnet" :subtitle "テキストアドベンチャー" :keywords ("ゲーム" "アドベンチャー" "テキストゲーム" "探索" "謎解き")
              :description "Zork風の古典的テキストアドベンチャーゲーム。コマンドを入力して探索や謎解きを進める。")
          (de :name "Dunnet" :subtitle "Ein Textabenteuer" :keywords ("Spiel" "Spiele" "Textadventure" "Abenteuer" "Rätsel")
              :description "Ein klassisches Textadventure im Stil von Zork, gesteuert durch eingetippte Befehle.")
          (fr :name "Dunnet" :subtitle "Une aventure textuelle" :keywords ("Jeu" "Jeux" "Aventure" "Fiction interactive" "Texte")
              :description "Un jeu d'aventure textuel dans l'esprit de Zork, joué en tapant vos actions au clavier.")))

  ;; Classic AI: programs from the history of AI, ELIZA's Doctor built
  ;; into Emacs, MYCIN and SHRDLU in Common Lisp.

  (doctor
   :kind app
   :name "Doctor"
   :subtitle "The psychotherapist"
   :category classic-ai
   :description "ELIZA's psychotherapist, who answers what you tell it with questions of its own."
   :icon "doctor"
   :banner "doctor"
   :about "doctor"
   :author "The GNU Emacs developers"
   :license "GPL-3.0-or-later"
   :command doctor
   :keywords ("eliza" "doctor" "psychotherapist" "chatbot" "classic-ai")
   :i18n ((zh-Hans :name "心理医生" :subtitle "ELIZA 对话心理师" :keywords ("心理医生" "聊天机器人" "经典AI" "人工智能" "ELIZA")
                   :description "内置于 Emacs 的经典人工智能程序 ELIZA 心理治疗师，用反问回应你倾诉的一切。")
          (zh-Hant :name "心理醫生" :subtitle "ELIZA 對話心理師" :keywords ("心理醫生" "聊天機器人" "經典AI" "人工智慧" "ELIZA")
                   :description "內建於 Emacs 的經典人工智慧程式 ELIZA 心理治療師，以提問回應你傾訴的話語。")
          (ja :name "ドクター" :subtitle "ELIZAの心理療法士" :keywords ("ドクター" "カウンセラー" "対話" "古典AI" "ELIZA")
              :description "古典的AIプログラムELIZAの精神分析医。あなたの言葉に対して質問を返しながら対話を続ける。")
          (de :name "Doctor" :subtitle "Der Psychotherapeut" :keywords ("Psychotherapeut" "Chatbot" "Klassische KI" "Dialog" "ELIZA")
              :description "ELIZAs Psychotherapeut in Emacs, der Ihre Aussagen mit eigenen Gegenfragen beantwortet.")
          (fr :name "Docteur" :subtitle "Le psychothérapeute" :keywords ("Psychothérapeute" "Dialogue" "IA classique" "Chatbot" "ELIZA")
              :description "Le psychothérapeute d'ELIZA intégré à Emacs, qui répond à ce que vous lui confiez par ses propres questions.")))

  (mycin
   :kind app
   :name "MYCIN"
   :subtitle "The 1970s expert system"
   :category classic-ai
   :description "MYCIN, Stanford's expert system of the 1970s: it asks about a patient and the cultures taken, names the organisms likely to infect the blood with how certain it is, and says why it asks. Norvig's Common Lisp from Paradigms of AI Programming, run unchanged."
   :icon "mycin"
   :banner "mycin"
   :about "mycin"
   :author "LispMachineLab, after Peter Norvig"
   :license "AGPL-3.0-or-later AND MIT"
   :package (lispm-mycin :url "https://github.com/LispMachineLab/lispm-mycin"
                         :rev "2964fa9bb5df2d577e121345145810856edc4cc7")
   :command lispm-mycin
   :requires (emacs-cl lispm-ui)
   :keywords ("mycin" "expert-system" "medical" "diagnosis" "rules" "common-lisp" "classic-ai")
   :i18n ((zh-Hans :name "MYCIN" :subtitle "1970年代专家系统" :keywords ("专家系统" "医学诊断" "规则推理" "经典AI" "Common Lisp")
                   :description "斯坦福大学 1970 年代医学专家系统：询问患者与培养皿结果，按置信度推断血液感染病原体并解释推理依据。")
          (zh-Hant :name "MYCIN" :subtitle "1970年代專家系統" :keywords ("專家系統" "醫學診斷" "規則推理" "經典AI" "Common Lisp")
                   :description "史丹佛大學 1970 年代醫學專家系統：詢問病患與培養結果，依確信度推論感染菌種並說明提問理由。")
          (ja :name "MYCIN" :subtitle "1970年代のエキスパートシステム" :keywords ("エキスパートシステム" "推論" "医療診断" "古典AI" "Common Lisp")
              :description "スタンフォード大学の古典的医療診断エキスパートシステム。患者や培養結果から感染菌を確信度付きで推論し理由を説明。")
          (de :name "MYCIN" :subtitle "1970er-Expertensystem" :keywords ("Expertensystem" "Diagnose" "Regeln" "Klassische KI" "Common Lisp")
              :description "Stanfords medizinisches Expertensystem der 1970er-Jahre in Common Lisp: erfragt Befunde, schätzt Erreger mit Gewissheit und begründet Fragen.")
          (fr :name "MYCIN" :subtitle "Système expert de 1970" :keywords ("Système expert" "Diagnostic" "Règles" "IA classique" "Common Lisp")
              :description "Le système expert médical de Stanford des années 1970 en Common Lisp : interroge, estime les pathogènes avec certitude et explique pourquoi.")))

  (shrdlu
   :kind app
   :name "SHRDLU"
   :subtitle "Winograd's blocks world"
   :category classic-ai
   :description "Terry Winograd's SHRDLU of 1970 talks in English about a table of blocks, pyramids and a box, and moves them with a hand, drawn as it goes. The Common Lisp port of the 1990s, run unchanged but for fixes, fetched with git on its first start."
   :icon "shrdlu"
   :banner "shrdlu"
   :about "shrdlu"
   :author "LispMachineLab, after Terry Winograd"
   :license "AGPL-3.0-or-later"
   :package (lispm-shrdlu :url "https://github.com/LispMachineLab/lispm-shrdlu"
                          :rev "66bca9bbb51b5633be781a73724e2b616705fb9b")
   :command lispm-shrdlu
   :requires (emacs-cl lispm-ui)
   :needs ((program "git" :for "fetching SHRDLU's Common Lisp on its first start" :xcode t))
   :keywords ("shrdlu" "blocks-world" "winograd" "natural-language" "planner" "common-lisp" "classic-ai")
   :i18n ((zh-Hans :name "SHRDLU" :subtitle "积木世界自然语言理解" :keywords ("积木世界" "自然语言" "规划" "经典AI" "Common Lisp")
                   :description "Terry Winograd 于 1970 年打造的积木世界系统：用英语与它交谈，看机械手实时抓放桌面上的积木、金字塔与盒子。")
          (zh-Hant :name "SHRDLU" :subtitle "積木世界自然語言理解" :keywords ("積木世界" "自然語言" "規劃" "經典AI" "Common Lisp")
                   :description "Terry Winograd 於 1970 年打造的積木世界系統：用英語與它交談，觀看機械手即時移動桌面上的積木、角錐與盒子。")
          (ja :name "SHRDLU" :subtitle "ウィノグラードの積み木の世界" :keywords ("積み木の世界" "自然言語処理" "古典AI" "ウィノグラード" "Common Lisp")
              :description "1970年にTerry Winogradが作った自然言語理解システム。英語で指示するとアームが積み木やピラミッドを動かし図示する。")
          (de :name "SHRDLU" :subtitle "Winograds Klötzchenwelt" :keywords ("Klötzchenwelt" "Sprachverstehen" "Klassische KI" "Winograd" "Common Lisp")
              :description "Terry Winograds SHRDLU von 1970 spricht auf Englisch über Klötze, Pyramiden und eine Schachtel und bewegt sie sichtbar mit einem Greifer.")
          (fr :name "SHRDLU" :subtitle "Le monde des blocs" :keywords ("Monde des blocs" "Langage naturel" "IA classique" "Winograd" "Common Lisp")
              :description "Le SHRDLU de Terry Winograd (1970) dialogue en anglais sur une table de blocs et de pyramides et les déplace sous vos yeux.")))

  ;; Extensions: agents for the editor, in AI Harness, then the others.

  (acp
   :kind extension
   :name "ACP Agents"
   :subtitle "ACP coding harnesses"
   :category ai-harness
   :description "Connects ACP coding agents (Gemini CLI, OpenCode, Codex, Claude, Copilot, Goose, Qwen, Cursor) to LispM with a Mac OS 9 Platinum UI, per-session MCP, scoped filesystem and terminal callbacks, and persistent sessions."
   :icon "acp"
   :banner "acp"
   :about "acp"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-acp :url "https://github.com/LispMachineLab/lispm-acp"
                       :rev "efce588a993b21a29b9b330bf0dbc270c499f53d")
   :feature lispm-acp-agents
   :keywords ("acp" "agent-client-protocol" "gemini" "opencode" "codex" "copilot" "agent" "ai-harness")
   :i18n ((zh-Hans :name "ACP Agents" :subtitle "ACP 智能体接入" :keywords ("ACP" "协议" "智能体" "代理" "编程助手" "AI")
                   :description "通过 Agent Client Protocol 接入 Gemini CLI、OpenCode、Codex、Claude、Copilot、Goose、Qwen、Cursor 等智能体，提供 Mac OS 9 Platinum 界面、每会话 MCP、目录隔离文件与终端及持久化会话。")
          (zh-Hant :name "ACP Agents" :subtitle "ACP 智慧代理接入" :keywords ("ACP" "協定" "智慧代理" "代理" "程式助手" "AI")
                   :description "透過 Agent Client Protocol 接入 Gemini CLI、OpenCode、Codex、Claude、Copilot、Goose、Qwen、Cursor 等智慧代理，提供 Mac OS 9 Platinum 介面、每工作階段 MCP、目錄隔離檔案與終端及持久化工作階段。")
          (ja :name "ACP Agents" :subtitle "ACP コーディングエージェント" :keywords ("ACP" "プロトコル" "エージェント" "コーディング支援" "開発" "AI")
              :description "Agent Client Protocol で Gemini CLI、OpenCode、Codex、Claude、Copilot、Goose、Qwen、Cursor を LispM に統合。Mac OS 9 Platinum UI、セッション毎の MCP、ディレクトリ制限付きファイル/端末とセッション永続化に対応。")
          (de :name "ACP Agents" :subtitle "ACP-Agenten für LispM" :keywords ("ACP" "Protokoll" "Agent" "KI-Agent" "Programmierung" "Entwicklung")
              :description "Bindet ACP-Agenten (Gemini CLI, OpenCode, Codex, Claude, Copilot, Goose, Qwen, Cursor) mit Mac OS 9 Platinum UI, MCP pro Sitzung, begrenztem Dateisystem/Terminal und Sitzungsspeicher in LispM ein.")
          (fr :name "ACP Agents" :subtitle "Agents ACP pour LispM" :keywords ("ACP" "Protocole" "Agent" "Assistant IA" "Programmation" "Développement")
              :description "Connecte les agents ACP (Gemini CLI, OpenCode, Codex, Claude, Copilot, Goose, Qwen, Cursor) à LispM avec une interface Mac OS 9 Platinum, MCP par session, fichiers/terminal isolés et sessions persistantes.")))

  (hermes
   :kind extension
   :name "Hermes"
   :subtitle "Nous Research's agent"
   :category ai-harness
   :description "Hermes, Nous Research's agent, in the editor beside Claude Code and Codex: started in a terminal at the project, its sessions listed and resumed, and Emacs's state shown to it."
   :icon "hermes"
   :banner "hermes"
   :about "hermes"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :program "hermes"
   :install "curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash"
   :package (lispm-hermes :url "https://github.com/LispMachineLab/lispm-hermes"
                          :rev "ef2186530703f07d57fc17f94f8e38ed15bec4ab")
   :feature lispm-hermes
   :keywords ("hermes" "nous" "agent" "coding-agent" "terminal" "ai-harness")
   :i18n ((zh-Hans :name "Hermes" :subtitle "Nous Research 智能体" :keywords ("智能体" "代理" "编程助手" "终端" "开发" "AI")
                   :description "在编辑器中与 Claude Code、Codex 并列运行 Nous Research 的 Hermes 代理：在项目终端启动、列出与恢复会话，并共享 Emacs 状态。")
          (zh-Hant :name "Hermes" :subtitle "Nous Research 智慧代理" :keywords ("智慧代理" "代理" "程式助手" "終端機" "開發" "AI")
                   :description "在編輯器中與 Claude Code、Codex 並列執行 Nous Research 的 Hermes 代理：於專案終端啟動、管理工作階段並共享 Emacs 狀態。")
          (ja :name "Hermes" :subtitle "Nous Researchのエージェント" :keywords ("エージェント" "コーディング支援" "ターミナル" "開発" "AI")
              :description "Nous Research製エージェントHermesをClaude CodeやCodexと並べて統合：プロジェクト端末で起動し、セッション再開やEmacs状態の共有に対応。")
          (de :name "Hermes" :subtitle "Agent von Nous Research" :keywords ("Agent" "KI-Agent" "Programmierung" "Terminal" "Entwicklung")
              :description "Hermes von Nous Research im Editor neben Claude Code und Codex: im Projekt-Terminal starten, Sitzungen fortsetzen und Emacs-Zustand teilen.")
          (fr :name "Hermes" :subtitle "L'agent de Nous Research" :keywords ("Agent" "Assistant IA" "Programmation" "Terminal" "Développement")
              :description "Hermes de Nous Research dans l'éditeur aux côtés de Claude Code et Codex : lancé au projet, sessions reprises et état d'Emacs partagé.")))

  (holon
   :kind extension
   :name "Holon"
   :subtitle "Agents that keep working"
   :category ai-harness
   :description "Holon, open-source software that keeps AI agents at work on your own computer, in the editor beside Claude Code and Codex: an agent made for the project and opened in Holon's terminal UI, its agents listed by project and taken up again, their conversations read as transcripts."
   :icon "holon"
   :banner "holon"
   :about "holon"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :needs ((program "holon" :for "running Holon's agents" :brew "holon-run/tap/holon"
                    :commands (lispm-holon-new lispm-holon-setup)))
   :package (lispm-holon :url "https://github.com/LispMachineLab/lispm-holon"
                         :rev "0b4e1214b9f25a8c8c16b25d13901df4eefcf657")
   :feature lispm-holon
   :keywords ("holon" "autonomous" "agent" "background" "transcripts" "ai-harness")
   :i18n ((zh-Hans :name "Holon" :subtitle "持续运行的本地智能体" :keywords ("智能体" "代理" "后台运行" "自动化" "会话记录" "AI")
                   :description "让 AI 代理在你自己的电脑上持续工作的开源系统：按项目创建和恢复代理会话，在终端界面交互并阅读完整对话记录。")
          (zh-Hant :name "Holon" :subtitle "持續運作的本機代理" :keywords ("智慧代理" "代理" "背景執行" "自動化" "對話紀錄" "AI")
                   :description "讓 AI 代理在個人電腦上持續運作的開源軟體：依專案建立與接續代理，於終端介面互動並檢視完整對話紀錄。")
          (ja :name "Holon" :subtitle "働き続けるローカルエージェント" :keywords ("エージェント" "自律稼働" "バックグラウンド" "開発支援" "AI")
              :description "自分のPC上でAIエージェントを継続稼働させるオープンソース環境：プロジェクト別に管理・再開し、対話ログを閲覧可能。")
          (de :name "Holon" :subtitle "Dauerhaft aktive Agenten" :keywords ("Agent" "Hintergrund" "Automatisierung" "Protokolle" "KI-Agent")
              :description "Open-Source-Laufzeit für kontinuierlich arbeitende KI-Agenten auf Ihrem Rechner: nach Projekt verwalten, fortsetzen und Protokolle lesen.")
          (fr :name "Holon" :subtitle "Des agents autonomes" :keywords ("Agent" "Autonome" "Arrière-plan" "Transcriptions" "IA")
              :description "Logiciel libre gardant des agents IA au travail sur votre machine : sessions par projet, reprise dans le terminal et lecture des transcriptions.")))

  (openclaw
   :kind extension
   :name "OpenClaw"
   :subtitle "Answers in every chat"
   :category ai-harness
   :description "OpenClaw, the open-source personal assistant that answers wherever you chat with it, in the editor beside Claude Code and Codex: a session made in the project and opened in OpenClaw's terminal UI, your conversations with it, from the terminal, its web UI or a chat app, listed and taken up again, read as transcripts."
   :icon "openclaw"
   :banner "openclaw"
   :about "openclaw"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :program "openclaw"
   :install "curl -fsSL https://openclaw.ai/install.sh | bash"
   :package (lispm-openclaw :url "https://github.com/LispMachineLab/lispm-openclaw"
                            :rev "b14acb2936a794892eb5bd2cf491e7a1a8c9e879")
   :feature lispm-openclaw
   :keywords ("openclaw" "assistant" "chat" "agent" "sessions" "ai-harness")
   :i18n ((zh-Hans :name "OpenClaw" :subtitle "随处应答的个人助手" :keywords ("个人助手" "智能体" "聊天" "会话" "开源助手" "AI")
                   :description "跨聊天渠道随叫随到的开源个人助手 OpenClaw：在编辑器内发起项目会话，集中浏览并恢复来自终端、网页或聊天软件的对话记录。")
          (zh-Hant :name "OpenClaw" :subtitle "隨處回應的個人助理" :keywords ("個人助理" "智慧代理" "聊天" "對話" "開源助理" "AI")
                   :description "跨聊天平台隨問隨答的開源個人助理 OpenClaw：於編輯器建立專案工作階段，瀏覽並接續來自終端機、網頁或通訊軟體的對話。")
          (ja :name "OpenClaw" :subtitle "どこでも答えるAIアシスタント" :keywords ("アシスタント" "エージェント" "チャット" "会話履歴" "AI")
              :description "あらゆるチャットから応答するオープンソース個人アシスタントOpenClawをエディタに統合：端末・Web・チャットアプリの会話を一覧・再開。")
          (de :name "OpenClaw" :subtitle "Antwortet in jedem Chat" :keywords ("Assistent" "Chat" "Agent" "Gespräche" "KI-Assistent")
              :description "Der quelloffene persönliche Assistent OpenClaw im Editor: Sitzungen starten sowie Gespräche aus Terminal, Web und Chat-Apps fortsetzen.")
          (fr :name "OpenClaw" :subtitle "Assistant sur tout chat" :keywords ("Assistant" "Discussion" "Chat" "Agent" "Conversations" "IA")
              :description "L'assistant personnel libre OpenClaw dans l'éditeur : sessions liées au projet et reprise de vos conversations du terminal, du web ou des chats.")))

  (antigravity
   :kind extension
   :name "Antigravity"
   :subtitle "Google's coding agent"
   :category ai-harness
   :description "Antigravity, Google's coding agent, in the editor beside Claude Code and Codex: started in a terminal at the project, its sessions and subagents listed and resumed, and Emacs's state shown to it."
   :icon "antigravity"
   :banner "antigravity"
   :about "antigravity"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :program "agy"
   :install "agy install"
   :package (lispm-antigravity :url "https://github.com/LispMachineLab/lispm-antigravity"
                               :rev "9a02a968405083a5c07bd7f1916f9b0c3be994a8")
   :feature lispm-antigravity
   :keywords ("antigravity" "google" "agy" "coding-agent" "subagents" "ai-harness")
   :i18n ((zh-Hans :name "Antigravity" :subtitle "Google 编程智能体" :keywords ("编程助手" "智能体" "代码代理" "谷歌" "子代理" "Google")
                   :description "在编辑器中与 Claude Code、Codex 并列使用 Google 的编程代理 Antigravity：在项目终端启动，浏览与恢复会话及子代理，并同步 Emacs 状态。")
          (zh-Hant :name "Antigravity" :subtitle "Google 程式設計代理" :keywords ("程式助手" "智慧代理" "程式碼" "子代理" "Google")
                   :description "在編輯器中與 Claude Code、Codex 並列使用 Google 的程式代理 Antigravity：於專案終端啟動，管理工作階段與子代理並共享 Emacs 狀態。")
          (ja :name "Antigravity" :subtitle "Googleのコーディングエージェント" :keywords ("コーディング" "エージェント" "プログラミング" "サブエージェント" "Google")
              :description "GoogleのコーディングエージェントAntigravityをエディタに統合：プロジェクト端末での起動、セッションやサブエージェントの再開に対応。")
          (de :name "Antigravity" :subtitle "Googles Coding-Agent" :keywords ("Coding-Agent" "Programmierung" "Subagenten" "Entwicklung" "Google")
              :description "Antigravity, Googles Programmier-Agent, neben Claude Code und Codex im Editor: Sitzungen und Subagenten auflisten, fortsetzen und koppeln.")
          (fr :name "Antigravity" :subtitle "Agent de code Google" :keywords ("Agent de code" "Programmation" "Sous-agents" "Développement" "Google")
              :description "Antigravity, l'agent de programmation de Google, dans l'éditeur : lancé au projet, sessions et sous-agents repris avec l'état d'Emacs.")))

  (emacs-cl
   :kind extension
   :name "Common Lisp"
   :subtitle "Emacs Common Lisp"
   :description "Common Lisp written in Emacs Lisp, Lars Brinkhoff's emacs-cl made to run on Emacs 30 and 31: a listener, M-x emacs-cl-repl, and the Common Lisp that MYCIN and SHRDLU run on, in a batch Emacs beside yours."
   :icon "emacs-cl"
   :banner "emacs-cl"
   :about "emacs-cl"
   :author "Lars Brinkhoff, LispMachineLab"
   :license "GPL-2.0-or-later"
   :package (emacs-cl :url "https://github.com/LispMachineLab/emacs-cl"
                      :rev "62007715826889b7daaedfd27cbaa9aa864842f1")
   :feature emacs-cl
   :keywords ("common-lisp" "lisp" "repl" "compiler" "runtime" "extension")
   :i18n ((zh-Hans :name "Common Lisp" :subtitle "Emacs Common Lisp 环境" :keywords ("编程语言" "解释器" "交互环境" "扩展" "Lisp" "REPL")
                   :description "用 Emacs Lisp 实现的 Common Lisp（适配 Emacs 30 与 31 的 emacs-cl）：提供交互式 REPL，并作为 MYCIN 与 SHRDLU 的运行环境。")
          (zh-Hant :name "Common Lisp" :subtitle "Emacs Common Lisp 環境" :keywords ("程式語言" "直譯器" "互動環境" "延伸功能" "Lisp" "REPL")
                   :description "以 Emacs Lisp 實作的 Common Lisp（支援 Emacs 30 與 31 的 emacs-cl）：提供互動式 REPL，並作為 MYCIN 與 SHRDLU 的執行環境。")
          (ja :name "Common Lisp" :subtitle "Emacs上のCommon Lisp" :keywords ("プログラミング言語" "処理系" "拡張機能" "Lisp" "REPL")
              :description "Emacs Lispで実装されたCommon Lisp処理系（Emacs 30/31対応）：対話型REPLを備え、MYCINやSHRDLUの実行基盤として動作。")
          (de :name "Common Lisp" :subtitle "Emacs Common Lisp" :keywords ("Programmiersprache" "Laufzeit" "Erweiterung" "Lisp" "REPL")
              :description "In Emacs Lisp geschriebenes Common Lisp für Emacs 30 und 31: mit eigenem Listener-REPL und als Laufzeitumgebung für MYCIN und SHRDLU.")
          (fr :name "Common Lisp" :subtitle "Common Lisp dans Emacs" :keywords ("Langage" "Interpréteur" "Extension" "Lisp" "REPL")
              :description "Common Lisp écrit en Emacs Lisp pour Emacs 30 et 31 : offre un REPL interactif et fait tourner MYCIN ainsi que SHRDLU.")))

  (lispm-ui
   :kind extension
   :name "LispM UI"
   :subtitle "What apps are drawn with"
   :description "What LispM's applications are drawn with, in any Emacs: forms written as data, and the ways they ask you something, an alert, a choice or a file, drawn in the desktop's classic look, or asked in Emacs's own fields and minibuffer where there is no desktop."
   :icon "lispm-ui"
   :banner "lispm-ui"
   :about "lispm-ui"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-ui :url "https://github.com/LispMachineLab/lispm-ui"
                      :rev "ccbf754067228537872022743c4b322b32e0fe0a")
   :feature lispm-ui
   :keywords ("ui" "toolkit" "forms" "dialogs" "widgets" "platinum" "extension")
   :i18n ((zh-Hans :name "LispM UI" :subtitle "LispM 应用界面组件库" :keywords ("界面" "组件库" "对话框" "表单" "工具包" "扩展")
                   :description "绘制 LispM 各类应用程序的界面基础库：以数据描述表单、提醒框、选择器与文件对话框，兼容经典桌面外观与纯 Emacs 迷你缓冲区。")
          (zh-Hant :name "LispM UI" :subtitle "LispM 應用介面元件庫" :keywords ("介面" "元件庫" "對話框" "表單" "工具箱" "延伸功能")
                   :description "繪製 LispM 各類應用程式的介面基礎庫：以資料描述表單、提示框、選單與檔案對話框，相容經典桌面外觀與純 Emacs 操作。")
          (ja :name "LispM UI" :subtitle "アプリのUI描画ライブラリ" :keywords ("インターフェース" "ツールキット" "ダイアログ" "フォーム" "UI" "拡張機能")
              :description "LispMアプリケーションのUIツールキット：フォーム、アラート、選択・ファイルダイアログをクラシック外観または標準Emacsで描画。")
          (de :name "LispM UI" :subtitle "Oberflächen-Bibliothek" :keywords ("Oberfläche" "Dialoge" "Formulare" "Toolkit" "UI" "Erweiterung")
              :description "Die UI-Bibliothek für LispM-Programme in jedem Emacs: Formulare, Hinweise, Auswahlen und Dateidialoge im klassischen Stil oder Minibuffer.")
          (fr :name "LispM UI" :subtitle "Bibliothèque d'interface" :keywords ("Interface" "Boîte de dialogue" "Formulaires" "UI" "Extension")
              :description "La boîte à outils graphique des applications LispM dans tout Emacs : formulaires, alertes, choix et fichiers au style classique ou minibuffer.")))

  (lispm-prolog
   :kind extension
   :name "LispM Prolog"
   :subtitle "Org-mode logic queries"
   :description "Bounded ISO Prolog queries over LispM Agent's Org workspace (tasks, memory, blackboard, inbox) and Merkle diffs, backed by lispm-kernel's embedded Prolog engine."
   :icon "lispm-prolog"
   :banner "lispm-prolog"
   :about "lispm-prolog"
   :author "LispMachineLab"
   :license "AGPL-3.0-or-later"
   :package (lispm-prolog :url "https://github.com/LispMachineLab/lispm-prolog"
                          :rev "5a4558c71356d1d834ac16c53f27ae414a71176e"
                          :lisp-dir "lisp")
   :feature lispm-prolog
   :keywords ("prolog" "logic" "org-mode" "dependencies" "knowledge-graph" "extension")
   :i18n ((zh-Hans :name "LispM Prolog" :subtitle "Org 逻辑推理查询" :keywords ("逻辑编程" "推理" "依赖分析" "知识图谱" "扩展" "Prolog")
                   :description "基于 lispm-kernel 嵌入式 Prolog 引擎的 Org 工作区逻辑查询扩展：支持任务依赖闭包、环检测、过期笔记追踪与多代理冲突检查。")
          (zh-Hant :name "LispM Prolog" :subtitle "Org 邏輯推理查詢" :keywords ("邏輯程式" "推理" "相依分析" "知識圖譜" "延伸功能" "Prolog")
                   :description "基於 lispm-kernel 嵌入式 Prolog 引擎的 Org 工作區邏輯查詢延伸功能：支援任務相依、循環偵測、過期筆記追蹤與多代理衝突檢查。")
          (ja :name "LispM Prolog" :subtitle "Org論理クエリ拡張" :keywords ("論理プログラミング" "推論" "依存関係" "知識グラフ" "拡張機能" "Prolog")
              :description "lispm-kernel内蔵PrologエンジンによるOrgワークスペース向け論理クエリ拡張：タスク依存関係、循環検出、古いノート抽出に対応。")
          (de :name "LispM Prolog" :subtitle "Org-Logikabfragen" :keywords ("Logikprogrammierung" "Abhängigkeiten" "Wissensgraph" "Erweiterung" "Prolog")
              :description "Begrenzte ISO-Prolog-Abfragen über Org-Aufgaben, Notizen und Merkle-Diffs auf Basis der eingebetteten Prolog-Engine von lispm-kernel.")
          (fr :name "LispM Prolog" :subtitle "Requêtes logiques Org" :keywords ("Programmation logique" "Dépendances" "Graphe" "Extension" "Prolog")
              :description "Requêtes ISO Prolog bornées sur l'espace de travail Org de LispM Agent, propulsées par le moteur Prolog intégré à lispm-kernel.")))

  ;; Agent roles, LispM Agent's: the App Store does not list them.

  (reviewer
   :kind role
   :name "Reviewer"
   :description "Reviews changes for bugs and risks, and reports what it finds with the places; never edits."
   :file "roles/reviewer.org")

  (researcher
   :kind role
   :name "Researcher"
   :description "Answers questions from the web and the project's files, reading sources rather than snippets, and cites them."
   :file "roles/researcher.org")

  ;; Skills, LispM Agent's too.

  (feeds
   :kind skill
   :name "Read feeds"
   :description "Lets agents search and read your Elfeed entries, tag them, mark them read, fetch new ones and show them in Elfeed."
   :file "skills/feeds.org"
   :requires (elfeed))

  (music
   :kind skill
   :name "Play music"
   :description "Lets agents find, play, pause and skip music with EMMS, and say what is playing."
   :file "skills/music.org"
   :requires (emms))

  (sticky-notes
   :kind skill
   :name "Stick notes"
   :description "Lets agents list and read your notes in Stickies, stick a new one on the desktop and change a note's text or colour, each once you approve it."
   :file "skills/sticky-notes.org"
   :requires (stickies))

  (use-mail
   :kind skill
   :name "Use Mail"
   :description "Lets agents search your mail on its servers, Gmail with Gmail's own search, read it and list your mailboxes; a draft they write, and moving or deleting mail, waits for your approval each time; sending stays yours."
   :file "skills/use-mail.org"
   :requires (mail))

  (blocks-world
   :kind skill
   :name "Talk with SHRDLU"
   :description "Lets agents talk with SHRDLU in English, in its window: have its hand move the blocks, and ask what is where, what it did and why."
   :file "skills/blocks-world.org"
   :requires (shrdlu))

  (check-security
   :kind skill
   :name "Check security"
   :description "Lets agents scan what they are given to run, read Security's findings and explain them; only you trust a server or set a finding aside."
   :file "skills/check-security.org"
   :requires (security))

  (chat-irc
   :kind skill
   :name "Chat on IRC"
   :description "Lets agents list your IRC conversations in ERC with what is unread, read and search what was said, and send a message once you approve it."
   :file "skills/chat-irc.org"
   :requires (erc))

  (chat-slack
   :kind skill
   :name "Chat on Slack"
   :description "Lets agents list your Slack conversations with what is unread, read their messages and threads, search with Slack's search, and send a message once you approve it."
   :file "skills/chat-slack.org"
   :requires (slack))

  (chat-telegram
   :kind skill
   :name "Chat on Telegram"
   :description "Lets agents list your Telegram chats in Telega with what is unread, read their messages, search with Telegram's search, and send a message once you approve it."
   :file "skills/chat-telegram.org"
   :requires (telega))))
