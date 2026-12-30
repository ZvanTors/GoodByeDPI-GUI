.pragma library

// Ported from the Widgets UI (dialogs.py CUSTOM_ARGS_GUIDE).
// badge: "" | "recommended" | "dangerous" | "default"
var categories = [
    {
        name: "Presets", replace: true,
        items: [
            { flag: "-1", desc: "Legacy: most compatible mode",  insert: "-1", badge: "" },
            { flag: "-2", desc: "Legacy: better HTTPS speed",    insert: "-2", badge: "" },
            { flag: "-3", desc: "Legacy: HTTP + HTTPS",          insert: "-3", badge: "" },
            { flag: "-4", desc: "Legacy: best speed",            insert: "-4", badge: "" },
            { flag: "-5", desc: "Modern: auto-TTL, stable",      insert: "-5", badge: "recommended" },
            { flag: "-6", desc: "Modern: fake SEQ, fast",        insert: "-6", badge: "recommended" },
            { flag: "-7", desc: "Modern: fake checksum",         insert: "-7", badge: "" },
            { flag: "-8", desc: "Modern: fake SEQ + checksum",   insert: "-8", badge: "" },
            { flag: "-9", desc: "Modern: default in GoodbyeDPI", insert: "-9", badge: "default" }
        ]
    },
    {
        name: "Basic", replace: false,
        items: [
            { flag: "-p", desc: "Block passive DPI",                insert: "-p", badge: "" },
            { flag: "-q", desc: "Block QUIC / HTTP3",               insert: "-q", badge: "" },
            { flag: "-r", desc: "Replace Host with hoSt",           insert: "-r", badge: "" },
            { flag: "-s", desc: "Remove space after Host header",   insert: "-s", badge: "" },
            { flag: "-m", desc: "Mix Host header case",             insert: "-m", badge: "" },
            { flag: "-w", desc: "Find HTTP on all processed ports", insert: "-w", badge: "" },
            { flag: "--max-payload", desc: "Skip payloads > 1200 bytes", insert: "--max-payload", badge: "recommended" }
        ]
    },
    {
        name: "Fragmentation", replace: false,
        items: [
            { flag: "-f <n>", desc: "HTTP fragmentation value",              insert: "-f 2", badge: "" },
            { flag: "-k <n>", desc: "HTTP keep-alive fragmentation",         insert: "-k 2", badge: "" },
            { flag: "-n",     desc: "Don't wait for first ACK (needs -k)",   insert: "-n", badge: "" },
            { flag: "-e <n>", desc: "HTTPS fragmentation value",             insert: "-e 40", badge: "" },
            { flag: "--native-frag",  desc: "Split packets, don't shrink window", insert: "--native-frag", badge: "recommended" },
            { flag: "--reverse-frag", desc: "Send fragments in reverse order",    insert: "--reverse-frag", badge: "recommended" },
            { flag: "--frag-by-sni",  desc: "Fragment right before SNI value",    insert: "--frag-by-sni", badge: "" }
        ]
    },
    {
        name: "Fake Request", replace: false,
        items: [
            { flag: "--wrong-seq",      desc: "Fake packet with past SEQ/ACK",     insert: "--wrong-seq", badge: "recommended" },
            { flag: "--wrong-chksum",   desc: "Fake packet with bad TCP checksum", insert: "--wrong-chksum", badge: "" },
            { flag: "--set-ttl <n>",    desc: "Fake request with fixed TTL",       insert: "--set-ttl 5", badge: "dangerous" },
            { flag: "--auto-ttl",       desc: "Auto-detect TTL (safer than set-ttl)", insert: "--auto-ttl", badge: "dangerous" },
            { flag: "--min-ttl <n>",    desc: "Min TTL distance for fake request", insert: "--min-ttl 3", badge: "" },
            { flag: "--fake-gen <n>",   desc: "N random fake packets (max 30)",    insert: "--fake-gen 5", badge: "" },
            { flag: "--fake-resend <n>", desc: "Send each fake packet N times",    insert: "--fake-resend 2", badge: "" },
            { flag: "--fake-with-sni <d>", desc: "Fake Firefox TLS with given SNI", insert: "--fake-with-sni example.com", badge: "" }
        ]
    },
    {
        name: "Advanced", replace: false,
        items: [
            { flag: "--port <n>",       desc: "Fragment additional TCP port",        insert: "--port 443", badge: "" },
            { flag: "--ip-id <n>",      desc: "Handle additional IP ID",             insert: "--ip-id 1234", badge: "" },
            { flag: "--blacklist <f>",  desc: "Apply tricks only to hosts in file",  insert: "--blacklist blacklist.txt", badge: "" },
            { flag: "--allow-no-sni",   desc: "Apply tricks even if SNI not detected", insert: "--allow-no-sni", badge: "" },
            { flag: "--dns-addr <ip>",  desc: "Redirect UDP DNS to IP",              insert: "--dns-addr 1.1.1.1", badge: "" },
            { flag: "--dns-port <n>",   desc: "Redirect UDP DNS to port",            insert: "--dns-port 53", badge: "" },
            { flag: "--dnsv6-addr <ip>", desc: "Redirect UDPv6 DNS to IPv6",         insert: "--dnsv6-addr ::1", badge: "" },
            { flag: "--dnsv6-port <n>", desc: "Redirect UDPv6 DNS to port",          insert: "--dnsv6-port 53", badge: "" },
            { flag: "--dns-verb",       desc: "Verbose DNS redirection logs",        insert: "--dns-verb", badge: "" }
        ]
    }
]
