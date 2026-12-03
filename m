Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332171;
	b=4rDlaR83rKRZRJGUg3qREFdcLgO0u9ObCHVpo9frbXWHh1q2hRrDJXJOpwddrZhOh33W
	 1boI9PZJvgdpXpNnxy/dV4fMLhECWCx7N2LU7dFlHyRQ7Wb2IOzKw0vnEwt3JKsXHCD6L
	 7PtaR/zZAPLOOG3xxuuPwtEhGt3LVHRDkLlacXcNqmu+PP4+kdZ9PtDLxyFD/qxxMiCLH
	 ep74F/r34fo3MbShHGDtHvR5EX+ocePchq+bJylMlAsRKmncnBTb5vNtFRu6NB15WfLzh
	 xbS9o6JLMhihCGIznWvBhNfSwtKYwHouNm4yj3y3W9E/4GBJHhvAby6QJkWYZpH1cMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ag7bAE9fI9jsa0gBu45UjvLOyYJ7rGsc88ETuA9SPHU=;
	b=NFPQhUc5tqriHmjPhiYasLcURf0k4NqWC5FYeo17fMOMJl/RGVmuWl5IFYTMC8L8SWtD
	 Cuaeb6JTq8A4Vt05eFI3fEpy7od62NmgruK09Qo+AeYAkhh9hk74iyHz8rpTBiWdSHXI6
	 maGw4t+vuqo4/noF3Gimx1t3bZ6YHuFAjshU55gOZl3BjxnTtLIFHmd47RUQDlLWaTOGd
	 Ub11nYnnG2o6sRKOnN9lAL6jIHHrc2YDCuzk3VcZMgnzDZ/GWJmyB51dHy3m1F/0aspFT
	 9PQV484FPiYIGj14XGyGLC/oP2wUqB6SNjxz5Iwe0Q5D/mS4uybQryPgm+c0JJlhFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQ54BUQY;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3B260A2615
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3B260A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQ54BUQY
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so10833a12.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332169; x=1796936969; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ag7bAE9fI9jsa0gBu45UjvLOyYJ7rGsc88ETuA9SPHU=;
        b=gQ54BUQYZETuW6psBJCo8uWOytSUVf80hbso8jcJMWNXXB/vPWb0JdtikjWVFLWrbp
         2a4/2IbgUuDFA6/b+y6PiJWDm2bSXAT7qO7NwW+b1NdEWFZ6HakKWQIvzCKVHECVa3/P
         fBjNX+b3j0Fbxjk0jvs9X19IPyhyicgYNPKalE+LbyKUYnyyF5H2ERj5ApDu+ge3a7k6
         1Bhro9Uw5GR9gwRGGbwxzP882+VhzB6CD482T8acnJQlSv0fVWIuGi+Mk5Y4thg7F8Yd
         rXqqzpmnwdbC9MZpVtCk9G4gsWMeDje2UfUpq73T/3nxwi/6Lvj5mgDxm3U3MSKmcER+
         ALjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332169; x=1796936969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ag7bAE9fI9jsa0gBu45UjvLOyYJ7rGsc88ETuA9SPHU=;
        b=JOSxJa+GYr0beusp/VuawreyaSNhXpnQnImwAGR7CRmgZnbFBlFUtVE9EMZ9FiSy96
         aBKsEQ+BU4rS9zUmfAvEsSbxvC09bNA+IBDQ9LMK3NZGijFwEgp66L+V+shOY9qWqq4+
         NymoJb0rsiZtARZ6wKedWWdtWjKDoKrojVThB/E9wR+y9SVgXeslRit4y+1Q8VfOTWkC
         otBwQ012IAFOWs4Nw1DZjoWPqm3orJ1cwHftpUewurtF/3bjxzvA3Ayy503qFxBco6Y1
         rP5qgTNYDM0b3jT5fFMASFzfFP/1/AYGazyyrCP4rkNcwGd+HUk1AWnO3uNT7PPfE+Uq
         QLqA==
X-Forwarded-Encrypted: i=1; AL+hErGMRc7zwdYu9T4ukZGiA5TJN0P/SbdXRIYRGY0ToQ3YW8XaywhRa8oT3eKf78Lw0/w3KSs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZPsdka/Lss3rQv8C1CJYifobOgAydiAkKZ7YnK/eE8n0WVxbM
	pPOh0uk2Z/Q3FArCMP0qjuIpmpkeYwKH76Pa1BbvB6MX4E1tjElXZ86fuw/+gsfgbEZjez+qIkZ
	seA==
X-Received: from pgbq38.prod.google.com ([2002:a63:5c26:0:b0:cd6:23e7:ad7a])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6300:220c:b0:3f9:6c37:4b47
 with SMTP id adf61e73a8af0-41562c0ecffmr16249637.60.1796332169135; Thu, 03
 Dec 2026 13:09:29 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:20 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <52f84807018ab3f05cc1b55e58aef6feeba01d50.1796329894.git.tavip@google.com>
Subject: [PATCH net 10/10] selftests: drv-net: devmem: test unreadable skbs on
 TCP-MD5 and TCP-AO
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add an end-to-end devmem.py regression test covering TCP-MD5 and TCP-AO
sockets, verifying that devmem TX sends on authenticated sockets and
adding TCP-MD5 or TCP-AO keys with unreadable TX skbs queued are both
rejected with EOPNOTSUPP, and incoming authenticated payload segments
landing in unreadable net_iov fragments are dropped while incrementing
TCPMD5Failure and TCPAOBad.

Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/devmem.py        |  12 +-
 .../selftests/drivers/net/hw/devmem_lib.py    | 245 +++++++++++++++++-
 3 files changed, 252 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index 081155bf7847f..e63d2bf5a2953 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -22,6 +22,8 @@ CONFIG_NET_IPIP=y
 CONFIG_NETKIT=y
 CONFIG_NET_SCH_INGRESS=y
 CONFIG_SYNC_FILE=y
+CONFIG_TCP_AO=y
+CONFIG_TCP_MD5SIG=y
 CONFIG_TLS=y
 CONFIG_TLS_DEVICE=y
 CONFIG_UDMABUF=y
diff --git a/tools/testing/selftests/drivers/net/hw/devmem.py b/tools/testing/selftests/drivers/net/hw/devmem.py
index d15118060d261..d7e3915e4ee36 100755
--- a/tools/testing/selftests/drivers/net/hw/devmem.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem.py
@@ -3,8 +3,8 @@
 
 from os import path
 from devmem_lib import (setup_test, run_rx, run_tx, run_tx_chunks, run_rx_hds,
-                        run_rx_large_niov, run_rx_tls)
-from lib.py import ksft_run, ksft_exit, ksft_disruptive
+                        run_rx_large_niov, run_rx_tls, run_tcp_auth)
+from lib.py import ksft_run, ksft_exit, ksft_disruptive, ksft_variants
 from lib.py import NetDrvEpEnv
 
 
@@ -41,12 +41,18 @@ def check_rx_tls(cfg) -> None:
     run_rx_tls(cfg)
 
 
+@ksft_variants(["md5", "ao"])
+def check_tcp_auth(cfg, mode) -> None:
+    """Run the TCP-MD5 or TCP-AO unreadable RX/TX test."""
+    run_tcp_auth(cfg, mode)
+
+
 def main() -> None:
     """Run the devmem test cases."""
     with NetDrvEpEnv(__file__) as cfg:
         setup_test(cfg, path.abspath(path.dirname(__file__) + "/ncdevmem"))
         ksft_run([check_rx, check_tx, check_tx_chunks, check_rx_hds,
-                  check_rx_large_niov, check_rx_tls],
+                  check_rx_large_niov, check_rx_tls, check_tcp_auth],
                  args=(cfg,))
     ksft_exit()
 
diff --git a/tools/testing/selftests/drivers/net/hw/devmem_lib.py b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
index 75199a01ca3fc..13dd2c9482683 100644
--- a/tools/testing/selftests/drivers/net/hw/devmem_lib.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
@@ -3,6 +3,7 @@
 """Shared helpers for devmem TCP selftests."""
 
 import base64
+import ctypes
 import errno
 import fcntl
 import os
@@ -12,8 +13,9 @@ import struct
 import termios
 
 from lib.py import (bkg, cmd, defer, ethtool, rand_port, wait_port_listen,
-                    ksft_busy_wait, ksft_eq, ksft_raises, KsftSkipEx,
-                    CmdExitFailure, NetNSEnter, EthtoolFamily, NetdevFamily)
+                    ksft_busy_wait, ksft_eq, ksft_ge, ksft_raises, KsftSkipEx,
+                    CmdExitFailure, NetNSEnter, EthtoolFamily,
+                    NetdevFamily)
 
 
 RX_PAGE_SIZE_DEFAULT = 0
@@ -322,11 +324,19 @@ def run_rx_hds(cfg):
         ksft_eq(ncdevmem.ret, 0, f"HDS failed for payload size {size}")
 
 
+MSG_ZEROCOPY = 0x4000000
+SO_ZEROCOPY = 60
+SCM_DEVMEM_DMABUF = 79
 SOL_TLS = 282
 TLS_RX = 2
 TLS_1_2_VERSION = 0x0303
 TLS_CIPHER_AES_GCM_128 = 51
+TCP_REPAIR = 19
+TCP_REPAIR_ON = 1
+TCP_REPAIR_OFF_NO_WP = -1
 TCP_ULP = 31
+TCP_MD5SIG_EXT = 32
+TCP_AO_ADD_KEY = 38
 UDMABUF_FLAGS_CLOEXEC = 0x01
 UDMABUF_CREATE = 0x40187542
 NUM_DEVMEM_PAGES = 16000
@@ -431,13 +441,13 @@ def _steer_tcp_flow(cfg, port, rxq, src_port):
     return rule_id
 
 
-def _remote_py(cfg, script, bg=False):
+def _remote_py(cfg, script, bg=False, fail=True):
     cfg.require_cmd("python3", local=False, remote=True)
     b64 = base64.b64encode(script.encode("utf-8")).decode("ascii")
     py_cmd = f"python3 -c 'import base64; exec(base64.b64decode(\"{b64}\"))'"
     if bg:
         return bkg(py_cmd, host=cfg.remote, exit_wait=True)
-    return cmd(py_cmd, host=cfg.remote)
+    return cmd(py_cmd, host=cfg.remote, fail=fail)
 
 
 def _listen_tcp(cfg, port):
@@ -520,3 +530,230 @@ s.close()
         ksft_eq(cm.exception.errno, errno.EFAULT)
         ksft_eq(conn.getsockopt(socket.SOL_SOCKET, socket.SO_ERROR), 0)
         conn.close()
+
+
+def _read_netstat_tcpext(field):
+    with open("/proc/net/netstat", encoding="utf-8") as f:
+        lines = f.read().splitlines()
+    for i in range(0, len(lines) - 1, 2):
+        if (lines[i].startswith("TcpExt:") and
+                lines[i + 1].startswith("TcpExt:")):
+            keys = lines[i].split()[1:]
+            vals = [int(x) for x in lines[i + 1].split()[1:]]
+            return dict(zip(keys, vals)).get(field, 0)
+    return 0
+
+
+def _pack_sockaddr_storage(af, ip_str):
+    if af == socket.AF_INET6:
+        raw = struct.pack("=HHI16sI", socket.AF_INET6, 0, 0,
+                          socket.inet_pton(socket.AF_INET6, ip_str), 0)
+    else:
+        raw = struct.pack("=HH4s", socket.AF_INET, 0,
+                          socket.inet_pton(socket.AF_INET, ip_str))
+    return raw.ljust(128, b"\x00")
+
+
+def _pack_md5sig(af, peer_ip, key):
+    ss = _pack_sockaddr_storage(af, peer_ip)
+    return struct.pack("=128sBBHi80s", ss, 0, 0, len(key), 0,
+                       key.ljust(80, b"\x00"))
+
+
+class _TcpAoAdd(ctypes.Structure):
+    _fields_ = [
+        ("addr", ctypes.c_ubyte * 128),
+        ("alg_name", ctypes.c_char * 64),
+        ("ifindex", ctypes.c_int32),
+        ("set_current", ctypes.c_uint32, 1),
+        ("set_rnext", ctypes.c_uint32, 1),
+        ("reserved", ctypes.c_uint32, 30),
+        ("reserved2", ctypes.c_uint16),
+        ("prefix", ctypes.c_uint8),
+        ("sndid", ctypes.c_uint8),
+        ("rcvid", ctypes.c_uint8),
+        ("maclen", ctypes.c_uint8),
+        ("keyflags", ctypes.c_uint8),
+        ("keylen", ctypes.c_uint8),
+        ("key", ctypes.c_ubyte * 80),
+    ]
+
+
+def _pack_tcp_ao_add(af, peer_ip, key, sndid=100, rcvid=100):
+    ss = _pack_sockaddr_storage(af, peer_ip)
+    ao = _TcpAoAdd()
+    ctypes.memmove(ao.addr, ss, 128)
+    ao.alg_name = b"hmac(sha1)"
+    ao.set_current = 1
+    ao.set_rnext = 1
+    ao.prefix = 128 if af == socket.AF_INET6 else 32
+    ao.sndid = sndid
+    ao.rcvid = rcvid
+    ao.maclen = 12
+    ao.keylen = len(key)
+    ctypes.memmove(ao.key, key, len(key))
+    return bytes(ao)
+
+
+class _Iovec(ctypes.Structure):
+    _fields_ = [("iov_base", ctypes.c_void_p), ("iov_len", ctypes.c_size_t)]
+
+
+class _Msghdr(ctypes.Structure):
+    _fields_ = [
+        ("msg_name", ctypes.c_void_p),
+        ("msg_namelen", ctypes.c_uint32),
+        ("msg_iov", ctypes.POINTER(_Iovec)),
+        ("msg_iovlen", ctypes.c_size_t),
+        ("msg_control", ctypes.c_void_p),
+        ("msg_controllen", ctypes.c_size_t),
+        ("msg_flags", ctypes.c_int),
+    ]
+
+
+def _sendmsg_devmem_tx(sock, tx_dmabuf_id, length):
+    libc = ctypes.CDLL(None, use_errno=True)
+    libc.sendmsg.argtypes = [ctypes.c_int, ctypes.POINTER(_Msghdr),
+                             ctypes.c_int]
+    libc.sendmsg.restype = ctypes.c_ssize_t
+
+    iov = _Iovec(0, length)
+    cmsg_len = ctypes.sizeof(ctypes.c_size_t) + 8 + 4
+    cmsg_space = (cmsg_len + 7) & ~7
+    ctrl = (ctypes.c_char * cmsg_space)()
+    struct.pack_into("NiiI", ctrl, 0, cmsg_len, socket.SOL_SOCKET,
+                     SCM_DEVMEM_DMABUF, tx_dmabuf_id)
+
+    msg = _Msghdr()
+    msg.msg_iov = ctypes.pointer(iov)
+    msg.msg_iovlen = 1
+    msg.msg_control = ctypes.cast(ctrl, ctypes.c_void_p)
+    msg.msg_controllen = cmsg_space
+
+    ret = libc.sendmsg(sock.fileno(), ctypes.byref(msg), MSG_ZEROCOPY)
+    if ret < 0:
+        err = ctypes.get_errno()
+        raise OSError(err, os.strerror(err))
+    return ret
+
+
+def run_tcp_auth(cfg, mode):
+    """Verify TCP-MD5 or TCP-AO rejects unreadable devmem RX and TX skbs."""
+    require_devmem(cfg)
+    af = socket.AF_INET6 if cfg.addr_ipver == "6" else socket.AF_INET
+    key = b"devmem-auth-secret"
+
+    srv = socket.socket(af, socket.SOCK_STREAM)
+    defer(srv.close)
+    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+    try:
+        if mode == "md5":
+            opt = _pack_md5sig(af, cfg.remote_addr, key)
+            remote_opt = _pack_md5sig(af, cfg.addr, key)
+            opt_num = TCP_MD5SIG_EXT
+        else:
+            opt = _pack_tcp_ao_add(af, cfg.remote_addr, key)
+            remote_opt = _pack_tcp_ao_add(af, cfg.addr, key)
+            opt_num = TCP_AO_ADD_KEY
+        srv.setsockopt(socket.IPPROTO_TCP, opt_num, opt)
+    except OSError as e:
+        if e.errno in (errno.ENOPROTOOPT, errno.EOPNOTSUPP, errno.ENOENT):
+            raise KsftSkipEx(f"{mode} unsupported on local kernel") from e
+        raise
+
+    opt_hex = remote_opt.hex()
+    probe_script = (
+        f"import socket\n"
+        f"with socket.socket({int(af)}, socket.SOCK_STREAM) as s:\n"
+        f"    s.setsockopt(socket.IPPROTO_TCP, {opt_num}, "
+        f"bytes.fromhex('{opt_hex}'))\n"
+    )
+    if _remote_py(cfg, probe_script, fail=False).ret != 0:
+        raise KsftSkipEx(f"{mode} unsupported on remote kernel")
+
+    rxq = _setup_devmem_rx_queue(cfg)
+    tx_ubuf = _Udmabuf(64 * 1024)
+    defer(tx_ubuf.close)
+    tx_nl = NetdevFamily()
+    defer(tx_nl.close)
+    tx_rsp = tx_nl.bind_tx({"ifindex": cfg.ifindex, "fd": tx_ubuf.dmabuf_fd})
+    tx_dmabuf_id = tx_rsp["id"]
+
+    port = rand_port()
+    srv.settimeout(5.0)
+    srv.bind((cfg.addr, port))
+    srv.listen(1)
+
+    stat_name = "TCPMD5Failure" if mode == "md5" else "TCPAOBad"
+    bad_before = _read_netstat_tcpext(stat_name)
+    ao_good_before = _read_netstat_tcpext("TCPAOGood")
+    sender_script = f"""
+import socket, struct, time
+s = socket.socket({int(af)}, socket.SOCK_STREAM)
+s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
+s.setsockopt(socket.IPPROTO_TCP, {opt_num}, bytes.fromhex("{opt_hex}"))
+s.bind(("{cfg.remote_addr}", 0))
+s.connect(("{cfg.addr}", {port}))
+s.recv(1)
+s.sendall(b"authenticated-payload")
+time.sleep(0.15)
+s.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER, struct.pack("ii", 1, 0))
+s.close()
+"""
+    with _remote_py(cfg, sender_script, bg=True):
+        conn, peer = srv.accept()
+        defer(conn.close)
+        _steer_tcp_flow(cfg, port, rxq, peer[1])
+        conn.setsockopt(socket.SOL_SOCKET, SO_ZEROCOPY, 1)
+
+        with ksft_raises(OSError) as cm:
+            _sendmsg_devmem_tx(conn, tx_dmabuf_id, 64)
+        ksft_eq(cm.exception.errno, errno.EOPNOTSUPP)
+
+        conn.sendall(b"G")
+        ksft_busy_wait(
+            lambda: _read_netstat_tcpext(stat_name) > bad_before,
+            deadline=5,
+            comment=f"Timed out waiting for {stat_name}")
+        if mode == "ao":
+            ksft_ge(_read_netstat_tcpext("TCPAOGood") - ao_good_before, 1)
+
+        conn.setblocking(False)
+        with ksft_raises(BlockingIOError):
+            conn.recv(64)
+
+        conn.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER,
+                        struct.pack("ii", 1, 0))
+        conn.close()
+
+    cork_port = rand_port()
+    with bkg(socat_listen(cfg, cork_port), host=cfg.remote):
+        wait_port_listen(cork_port, host=cfg.remote)
+        conn = socket.socket(af, socket.SOCK_STREAM)
+        defer(conn.close)
+        conn.settimeout(5.0)
+        conn.bind((cfg.addr, 0))
+        conn.connect((cfg.remote_addr, cork_port))
+        conn.setsockopt(socket.SOL_SOCKET, SO_ZEROCOPY, 1)
+        conn.setsockopt(socket.IPPROTO_TCP, socket.TCP_CORK, 1)
+        ksft_eq(_sendmsg_devmem_tx(conn, tx_dmabuf_id, 64), 64)
+        if opt_num == TCP_AO_ADD_KEY:
+            with ksft_raises(OSError) as cm:
+                conn.setsockopt(socket.IPPROTO_TCP, opt_num, opt)
+            ksft_eq(cm.exception.errno, errno.EISCONN)
+            conn.setsockopt(socket.IPPROTO_TCP, TCP_REPAIR, TCP_REPAIR_ON)
+            try:
+                with ksft_raises(OSError) as cm:
+                    conn.setsockopt(socket.IPPROTO_TCP, opt_num, opt)
+                ksft_eq(cm.exception.errno, errno.EOPNOTSUPP)
+            finally:
+                conn.setsockopt(socket.IPPROTO_TCP, TCP_REPAIR,
+                                TCP_REPAIR_OFF_NO_WP)
+        else:
+            with ksft_raises(OSError) as cm:
+                conn.setsockopt(socket.IPPROTO_TCP, opt_num, opt)
+            ksft_eq(cm.exception.errno, errno.EOPNOTSUPP)
+        conn.setsockopt(socket.SOL_SOCKET, socket.SO_LINGER,
+                        struct.pack("ii", 1, 0))
+        conn.close()
-- 
2.56.1.915.g69d5ec7298-goog

