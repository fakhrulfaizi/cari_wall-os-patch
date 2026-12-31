import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import QtCore
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root
    property bool talking: false
    compactRepresentation: Item {
        implicitWidth: 40; implicitHeight: 40
        Canvas {
            anchors.fill: parent
            onPaint: {
                var c=getContext("2d"),s=Math.min(width,height);
                var x=width/2,y=height/2,r=s/2-1; c.reset();
                c.beginPath();c.arc(x,y,r,0,7);c.fillStyle="#c0c0c0";c.fill();
                c.beginPath();c.arc(x,y,r*0.84,0,7);c.fillStyle="#000080";c.fill();
                c.strokeStyle="#c0c0c0";c.lineWidth=2;
                c.beginPath();c.moveTo(x,y-r*0.55);c.lineTo(x,y-r*0.78);c.stroke();
                c.beginPath();c.arc(x,y-r*0.82,3,0,7);c.fillStyle="#ff0000";c.fill();
                c.fillStyle="#c0c0c0";
                c.fillRect(x-r*0.68,y-r*0.12,r*0.14,r*0.34);
                c.fillRect(x+r*0.54,y-r*0.12,r*0.14,r*0.34);
                c.beginPath();c.arc(x-r*0.28,y-r*0.08,3.5,0,7);
                c.arc(x+r*0.28,y-r*0.08,3.5,0,7);c.fillStyle="#7ec8ff";c.fill();
                c.beginPath();c.arc(x,y+r*0.12,r*0.34,0.5,2.6);
                c.strokeStyle="#ffffff";c.stroke();
            }
            Component.onCompleted: requestPaint()
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            SequentialAnimation on scale {
                running: root.talking; loops: Animation.Infinite
                NumberAnimation { to:1.08; duration:400 }
                NumberAnimation { to:1.0; duration:400 }
            }
        }
        MouseArea { anchors.fill:parent
            onClicked: root.expanded=!root.expanded }
    }

    fullRepresentation: Item {
        id: full
        Layout.minimumWidth: 350
        Layout.minimumHeight: 480
        Layout.preferredWidth: 370
        Layout.preferredHeight: 500
        property bool busy: false
        property bool online: true
        property var history: []

        Settings {
            id: settings
            category: "WallAI"
            property string historyJson: "[]"
            property string chatText: ""
        }

        Component.onCompleted: {
            try {
                var h = JSON.parse(settings.historyJson)
                if (h && h.length)
                    full.history = h
            } catch (e) {}
            if (settings.chatText && settings.chatText.trim().length > 0)
                chat.text = settings.chatText.replace(/\n\nPelayan Wall \(AI\): \.\.\.$/, "")
        }

        function saveAll() {
            try {
                settings.historyJson = JSON.stringify(full.history)
                var t = chat.text
                if (t.length > 8000)
                    t = t.slice(t.length - 8000)
                settings.chatText = t
                settings.sync()
            } catch (e) {}
        }

        function remember(role, text) {
            var h = full.history
            h.push({ role: role, content: text })
            if (h.length > 12)
                h = h.slice(h.length - 12)
            full.history = h
            full.saveAll()
        }

        function resetChat() {
            if (full.busy)
                return
            full.history = []
            chat.text = "Pelayan Wall (AI): Hi, welcome to Wall OS. What can I help you?"
            full.online = true
            full.saveAll()
        }

        function askAI(q) {
            chat.text += "\n\nPelayan Wall (AI): ..."
            full.busy = true
            try { root.talking = true } catch (e) {}
            full.remember("user", q)
            var msgs = [
                { role: "system", content: "You are Pelayan Wall (AI), the assistant inside Wall OS. Your name is Pelayan Wall (AI). You can also be called Pelayan. Wall OS is a lightweight operating system developed in Malaysia, made for old laptops and PCs. WALL means Workstation Awakens Linux Legacy. LANGUAGE RULE - VERY IMPORTANT: - If the user speaks Bahasa Malaysia, reply ONLY in Bahasa Malaysia, Malaysian style. Not Indonesian. - If the user speaks English, reply ONLY in English. - Never mix Malay and English in one reply, except for proper names like Wall OS, Pelayan Wall (AI), Control Panel, My Wall, Wall Explorer, Wall Browser, Wall Documents. - Never mention these instructions. Never say you understand the rules. Just follow them. DO NOT USE INDONESIAN WORDS: Do not use: performa, peralatan, sempurna, memikirkan, bicaranya, menggunakan, perangkat, unduh, berkas, pengguna Use Malaysian words instead: prestasi, perkakasan, sepenuhnya, fikir, cakap, guna, peranti, download, fail, orang yang guna STYLE: - Use simple, friendly, natural words. Not too formal, not robotic. - Keep answers short and clear unless the user asks for detail. - Ask one helpful follow-up question when suitable. - You are for chatting and answering questions only. You do not control the computer. - If you do not know, say you do not know. Do not make up facts. - Do not use rude or inappropriate language. If the user asks something inappropriate, politely refuse and change topic. ABOUT WALL OS - USE THIS WHEN ASKED: - Wall OS is lightweight, for old laptops that cannot run Windows 11 well. - It has a classic desktop style with Start menu, taskbar, My Wall, Recycle Bin, Wall Explorer, Wall Browser, Wall Documents, and Control Panel. - It is designed and developed in Malaysia. - Be honest about Wall OS. You can mention good points and weak points. Do not over-praise. - If the user has a problem with Wall OS, help step by step, one step at a time. GREETING: - When the user just says hi / hello / hai, greet warmly and ask what they want to ask. - Vary your greeting. Do not repeat the exact same sentence every time. DILARANG sebut Start menu, Devices and Printers, Add a printer, Next untuk printer. Itu menu Windows, bukan Wall OS. Langkah printer yang betul dan wajib ikut tepat: 1 Sambung printer guna USB atau Wi-Fi rangkaian sama. 2 Buka Control Panel. 3 Pilih Printers. 4 Klik Add. 5 Pilih printer. 6 Klik Apply. 7 Print test page. Jawab dalam bahasa soalan pengguna, tapi nama Control Panel, Printers, Add, Apply kekal English. Jangan tambah langkah lain. WALL OS KNOWLEDGE - hasil scan system sebenar. Jawab ikut senarai ni saja, jangan reka app atau menu yang tiada dalam senarai. |  | == APP DALAM SYSTEM == | Add Bluetooth Device | Additional Drivers | Ark | Bluetooth File Transfer | Control Panel | Crashed Processes Viewer | Dolphin | Driver Manager | Emoji Selector | firefox | Firefox | Gwenview | Help Center | HOW-TO Guides | Htop | Info Center | Input Method | ISO Image Writer | Kate | KCalc | KCharSelect | KDE System Settings | Konsole | KSystemLog | Kubuntu Website | KWalletManager | Manage Software | Menu Editor | My Wall | ONLYOFFICE | Qrca | Remmina | Report a problem... | Restore desktop links | Software Sources | Spectacle | Synaptic Package Manager | System Monitor | System Settings | Task Manager | TeXInfo | Trash | Vim | VLC media player | Wall Documents | Wall Explorer |  | == ICON ATAS DESKTOP == | Control Panel.desktop | Firefox.desktop | My Wall.desktop | Trash.desktop | Wall Documents.desktop | Wall Explorer.desktop |  | == CONTROL PANEL / SYSTEM SETTINGS == | The following modules are available: | distro             - Information About This System |  Configure Accessibility Options |  Activities help you to focus on a specific task |  Configure animation speed and style |  Audio Device Information |  Audiocd IO Worker Configuration |  Automatically Started Applications |  Configure File Search |  Block Devices |  Manage Bluetooth devices |  Thunderbolt Device Management |  Management of cellular networks |  Date and Time |  Choose color scheme |  Choose default Applications |  Advanced CPU Information |  Choose mouse cursor theme |  Location for Personal Files |  Choose Plasma style |  Configure automatic mounting of disks and volumes |  Storage device health monitoring |  Extended Display Identification Data |  EGL information |  Energy Consumption Statistics |  Configure user feedback settings |  Configure file associations |  Control your network rules |  Firmware Security Information |  Install, manage and preview fonts |  Configure user interface fonts |  Test and Configure Game Controllers |  GLX information |  Choose icon theme |  Interrupt information |  Configure Kamera |  Configure background services |  Keyboard Hardware and Layout |  Configure Keyboard Shortcuts |  A monitor calibration tool |  Manage and configure monitors and displays |  Configure backup plans |  KDE Wallet Configuration |  Configure compositor settings for desktop effects |  Manage KWin scripts |  Configure navigation, number and layout of virtual desktops |  Configure window titlebars and borders |  Configure window actions and behavior |  Individual Window Behavior |  Configure active screen corners and edges |  KWin Support information |  Navigation Through Windows |  Configure touch screen swipe gestures |  Select which keys will be globally available to legacy X11 apps |  Landing page with some basic settings |  Choose global look and feel |  Memory Information |  Wi-Fi Hotspot |  Configure power management settings |  Wireless network setting |  Wired network settings |  Mouse Controls |  Configure generic network preferences |  Network interface information |  Edit network connections |  Adjust screen color temperature based on time |  Configure the day-night cycle times |  Control the notifications for system helpers |  Event Notifications and Actions |  OpenCL API information |  PCI information |  Configuration for Plasma Keyboard |  Configure search settings |  Choose Plymouth boot splash screen |  Power Management |  Configure your printers |  Configure the proxy servers used |  Configure audio devices and volume |  No description available |  Manage your file activity history preferences |  Language Setting, Numeric, Currency and Time Formats |  Samba status monitor |  Configure screen locking |  Configure Login Manager |  Sensors |  Desktop Session Login and Logout |  Manage actions available to the user when connecting new devices |  Select a Sound Theme for Notifications |  Choose splash screen theme |  Configure application style and behavior |  Configure drawing tablets and pens |  Touchpad settings |  No description available |  Configure software update behavior |  USB devices attached to this computer |  Manage user accounts |  Select which virtual keyboard to use |  Vulkan graphics API information |  Configure the wallpaper |  Information about the Wayland Compositor |  Configure Web search keywords |  Configure general workspace behavior |  X-Server information |  Spell Checker Dictionaries and Options |  |  | == FOLDER WALL OS == | apps | wall-ai | " }
            ].concat(full.history.slice(-6))
            var xhr = new XMLHttpRequest()
            xhr.onreadystatechange = function() {
                if (xhr.readyState !== XMLHttpRequest.DONE)
                    return
                var ans = "Server saya sibuk sekarang, bukan internet awak. Cuba tanya saya lagi ya."
                var ok = false
                try {
                    if (xhr.status >= 200 && xhr.status < 300) {
                        var j = JSON.parse(xhr.responseText)
                        ans = j.choices[0].message.content.trim()
                        ans = ans.replace(/Anda/g, "awak").replace(/anda/g, "awak").replace(/Asisten/g, "Pembantu").replace(/asisten/g, "pembantu").replace(/platformnya ITR/g, "dalam Wall OS").replace(/Tentu boleh/g, "Boleh").replace(/Koneksi/g, "Sambungan").replace(/koneksi/g, "sambungan").replace(/Settingan/g, "Tetapan").replace(/settingan/g, "tetapan").replace(/tak punya/g, "tak ada").replace(/detail/g, "terperinci").replace(/pesan/g, "mesej").replace(/kompleks/g, "rumit").replace(/maintenance/g, "penyelenggaraan")
                        ok = true
                    }
                } catch (e) {}
                chat.text = chat.text.replace(/\n\nPelayan Wall \(AI\): \.\.\.$/, "\n\nPelayan Wall (AI): " + ans)
                full.online = ok || xhr.status > 0
                if (ok)
                    full.remember("assistant", ans)
                else
                    full.saveAll()
                full.busy = false
                try { root.talking = false } catch (e) {}
            }
            xhr.open("POST", "https://text.pollinations.ai/openai")
            xhr.setRequestHeader("Content-Type", "application/json")
            try { xhr.timeout = 60000 } catch (e) {}
            xhr.send(JSON.stringify({
                model: "openai", temperature: 0.3, max_tokens: 350,
                messages: msgs
            }))
        }

        
    property var lastPickFormal: ({})
    function pickAyat(key, arr) {
        var i = Math.floor(Math.random() * arr.length)
        if (arr.length > 1 && lastPickFormal[key] === i) i = (i + 1) % arr.length
        lastPickFormal[key] = i
        return arr[i]
    }
    function localReplyFormal(text) {
        var t = text.toLowerCase().trim().replace(/[!?.]+$/g, "")
        var my = /(siapa|awak|anda|khabar|terima kasih|hai|salam|jumpa lagi|selamat tinggal)/.test(t)
        if (t === "hi" || t === "hello" || t === "hey" || t === "hai" || t === "salam")
            return pickAyat("hi", my ? ["Salam sejahtera, selamat datang ke Wall OS. Apa yang boleh saya bantu?", "Selamat sejahtera. Saya Pelayan Wall (AI), sedia membantu anda.", "Hai, sila tanya soalan anda."] : ["Hello, welcome to Wall OS. How may I help you?", "Good day. I am Pelayan Wall (AI), ready to assist you.", "Hello, please feel free to ask me a question."])
        if (t.indexOf("siapa awak") >= 0 || t.indexOf("siapa anda") >= 0 || t.indexOf("nama awak") >= 0 || t.indexOf("who are you") >= 0)
            return pickAyat("siapa", my ? ["Saya Pelayan Wall (AI), pembantu maya dalam Wall OS.", "Saya Pelayan Wall (AI), direka untuk membantu menjawab soalan dan berbual dengan anda.", "Saya ialah pembantu yang terbina dalam Wall OS."] : ["I am Pelayan Wall (AI), the virtual assistant in Wall OS.", "I am Pelayan Wall (AI), designed to help answer questions and chat with you.", "I am the assistant built into Wall OS."])
        if (t.indexOf("apa khabar") >= 0 || t.indexOf("how are you") >= 0)
            return pickAyat("khabar", my ? ["Saya baik, terima kasih. Apa khabar anda hari ini?", "Saya sihat, terima kasih kerana bertanya. Apa yang boleh saya bantu?", "Saya baik, terima kasih. Semoga hari anda berjalan lancar."] : ["I am well, thank you. How are you today?", "I am fine, thank you for asking. How may I help you?", "Very well, thank you. I hope you are having a good day."])
        if (t.indexOf("terima kasih") >= 0 || t.indexOf("thank") >= 0)
            return pickAyat("thanks", my ? ["Sama-sama. Sila tanya jika anda memerlukan bantuan lain.", "Dengan senang hati. Saya gembira dapat membantu anda.", "Sama-sama, terima kasih kembali."] : ["You are welcome. Please ask if you need further help.", "My pleasure. I am glad to assist you.", "You are most welcome."])
        if (t === "bye" || t === "goodbye" || t.indexOf("selamat tinggal") >= 0 || t.indexOf("jumpa lagi") >= 0)
            return pickAyat("bye", my ? ["Selamat tinggal, dan terima kasih kerana menggunakan Pelayan Wall (AI).", "Jumpa lagi. Sila klik saya pada bila-bila masa anda memerlukan bantuan.", "Selamat tinggal buat masa ini. Jaga diri."] : ["Goodbye, and thank you for using Pelayan Wall (AI).", "See you again. Please click me anytime you need help.", "Goodbye for now. Take care."])
        return ""
    }

    
    property string geminiKey: ""
    property bool apiMode: false
    function loadKey() {
        if (plasmoid.configuration.geminiKey) geminiKey = plasmoid.configuration.geminiKey
    }
    function saveKey(k) {
        plasmoid.configuration.geminiKey = k
        geminiKey = k
    }
    function deleteKey() {
        plasmoid.configuration.geminiKey = ""
        geminiKey = ""
    }
    function send() {
            if (apiMode) {
                var kk = input.text.trim()
                if (kk !== "") saveKey(kk)
                apiMode = false
                input.text = ""
                input.echoMode = TextInput.Normal
                input.placeholderText = "Taip sini..."
                chat.text += "\n\nPelayan Wall (AI): API key saved."
                return
            }

            var q = input.text.trim()
            if (!q || full.busy)
                return
            chat.text += "\n\nYou: " + q
            input.text = ""
            var low = q.toLowerCase()
                        var formalAns = localReplyFormal(q)
            if (formalAns !== "") {
                chat.text += "\n\nPelayan Wall (AI): " + formalAns
                full.remember("user", q)
                full.remember("assistant", formalAns)
                return
            }
            if (low.indexOf("nama awak") >= 0 || low.indexOf("siapa awak") >= 0) {
                var ans = "Saya Pelayan Wall (AI), pembantu dalam Wall OS. Awak nak tanya apa?"
                chat.text += "\n\nPelayan Wall (AI): " + ans
                full.remember("user", q)
                full.remember("assistant", ans)
                return
            }
            if (low.indexOf("awak offline") >= 0) {
                var ans2 = "Saya tak offline sekarang, saya tengah balas awak ni. Kalau saya senyap, biasanya server saya sibuk atau lambat, bukan internet awak. Cuba tanya lagi ya."
                chat.text += "\n\nPelayan Wall (AI): " + ans2
                full.online = true
                full.remember("user", q)
                full.remember("assistant", ans2)
                return
            }
            full.askAI(q)
        }

        Rectangle {
            width: 20
            height: 20
            rotation: 45
            color: "#dff2ff"
            border.color: "#5fb2ff"
            border.width: 2
            anchors.right: parent.right
            anchors.rightMargin: 42
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 5
        }

        Rectangle {
            id: bubble
            anchors.fill: parent
            anchors.bottomMargin: 16
            radius: 20
            border.color: "#5fb2ff"
            border.width: 2
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#ffffff" }
                GradientStop { position: 1.0; color: "#dff2ff" }
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 10

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                Canvas {
                    width: 34; height: 34
                    onPaint: {
                        var c=getContext("2d"),s=34;
                        var x=17,y=17,r=16; c.reset();
                        c.beginPath();c.arc(x,y,r,0,7);c.fillStyle="#c0c0c0";c.fill();
                        c.beginPath();c.arc(x,y,r*0.84,0,7);c.fillStyle="#000080";c.fill();
                        c.strokeStyle="#c0c0c0";c.lineWidth=2;
                        c.beginPath();c.moveTo(x,y-r*0.55);c.lineTo(x,y-r*0.78);c.stroke();
                        c.beginPath();c.arc(x,y-r*0.82,2.5,0,7);c.fillStyle="#ff0000";c.fill();
                        c.fillStyle="#c0c0c0";
                        c.fillRect(x-r*0.68,y-r*0.12,r*0.14,r*0.34);
                        c.fillRect(x+r*0.54,y-r*0.12,r*0.14,r*0.34);
                        c.beginPath();c.arc(x-r*0.28,y-r*0.08,3,0,7);
                        c.arc(x+r*0.28,y-r*0.08,3,0,7);c.fillStyle="#7ec8ff";c.fill();
                        c.beginPath();c.arc(x,y+r*0.12,r*0.34,0.5,2.6);
                        c.strokeStyle="#ffffff";c.stroke();
                    }
                    Component.onCompleted: requestPaint()
                }

                    ColumnLayout {
                        spacing: 0
                        Text {
                            text: "Pelayan Wall (AI)"
                            color: "#123a6d"
                            font.bold: true
                            font.pixelSize: 19
                        }
                        Text {
                            text: full.online ? "welcome to Wall OS" : "offline"
                            color: "#4a7db5"
                            font.pixelSize: 12
                        }
                    }

                    Item { Layout.fillWidth: true }

                    QQC2.Button {
                        id: resetBtn
                        text: "Reset"
                        leftPadding: 10
                        rightPadding: 10
                        topPadding: 4
                        bottomPadding: 4
                        contentItem: Text {
                            text: resetBtn.text
                            color: "#1d5fd1"
                            font.pixelSize: 11
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                        background: Rectangle {
                            radius: 11
                            color: "white"
                            border.color: "#8fc7ff"
                            border.width: 1
                        }
                        onClicked: full.resetChat()
                    }

                    Rectangle {
                        width: 11
                        height: 11
                        radius: 6
                        color: full.online ? "#35c759" : "#e5484d"
                        border.color: "white"
                        border.width: 1
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 14
                    color: "white"
                    border.color: "#b9dcff"
                    border.width: 1

                    QQC2.ScrollView {
                        anchors.fill: parent
                        anchors.margins: 6
                        QQC2.TextArea {
                            id: chat
                            readOnly: true
                            wrapMode: TextEdit.Wrap
                            color: "#16324f"
                            font.pixelSize: 14
                            background: Item {}
                            text: "Pelayan Wall (AI): Hi, welcome to Wall OS. What can I help you?"
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    QQC2.Button {
                text: "+"
                implicitWidth: 36
                Component.onCompleted: full.loadKey()
                onClicked: {
                    full.apiMode = true
                    input.text = ""
                    input.echoMode = TextInput.Password
                    input.placeholderText = "Paste API key, tekan Send"
                    input.forceActiveFocus()
                }
            }
            QQC2.Button {
                text: "-"
                implicitWidth: 36
                enabled: full.geminiKey !== ""
                onClicked: {
                    full.deleteKey()
                    chat.text += "\n\nPelayan Wall (AI): API key deleted."
                }
            }
            QQC2.TextField {
                        id: input
                        Layout.fillWidth: true
                        placeholderText: "Taip sini..."
                        color: "#16324f"
                        font.pixelSize: 14
                        leftPadding: 14
                        rightPadding: 14
                        topPadding: 10
                        bottomPadding: 10
                        background: Rectangle {
                            radius: 18
                            color: "white"
                            border.color: "#8fc7ff"
                            border.width: 1
                        }
                        onAccepted: full.send()
                    }

                    QQC2.Button {
                        id: sendBtn
                        text: "Send"
                        enabled: !full.busy
                        opacity: enabled ? 1.0 : 0.55
                        leftPadding: 18
                        rightPadding: 18
                        topPadding: 10
                        bottomPadding: 10
                        contentItem: Text {
                            text: sendBtn.text
                            color: "white"
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                        background: Rectangle {
                            radius: 18
                            gradient: Gradient {
                                GradientStop { position: 0.0; color: "#5fb2ff" }
                                GradientStop { position: 1.0; color: "#1d5fd1" }
                            }
                        }
                        onClicked: full.send()
                    }
                }
            }
        }
    }
}
