\set ON_ERROR_STOP on
\o /tmp/pcap_idx.tmp
SELECT relname, seq_scan
FROM pg_stat_user_tables
WHERE relname LIKE 'pcap_%' AND seq_scan > 500 AND idx_scan = 0;
\o
\! mv -f /tmp/pcap_idx.tmp /tmp/pcap_idx.out
\! test ! -s /tmp/pcap_idx.out || (cat /tmp/pcap_idx.out >&2; exit 1)