Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332170;
	b=dLgJbv4fvl+5Jg0AjqEhRIl+gDJUd3G3MrHVxA5J8tWDRpG2nYKXTEbonX2U2nn96lJU
	 mIIOKc+Zb6r7lV55joZEUmGBxVBwAV8LNLOb+o2sCtTmCpRat51KX1WDX/PxoYotVEf8n
	 C2uP64PiMmz5yLCYrliDmb3DwYt7ShuXcIjXuLse7YFmGy+B7sWpJFHpeT+yi3cA+Wl64
	 ECeeXy8rWerJDYVGAV22C3Fl/na5+kuavv8wLSsTfWpeKmXPRmM4sKFvcdHQjg1sLcxk4
	 uyXYoNJRBjWurbmenyHqIu59kthX7CvJ2DUiMrC30Vi06m5rZ23KgLAfnPP8jE/CnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
	b=NK4PCIypH7bWn9N1B6AsTxpP1OiquutegRitJCv5W9u+6SkuOyBuLD1EK0AeU/iLKYn0
	 IEoDa/pqvg5pLFJwj02mzJ8VubfCnSd0IRfU84IJXu7JVRzIbkcp3jHIisNqyaJ+WdnF9
	 h2P2A6oDTkosWwkRadTI/T/Uifb1wtJqviLuWsDCh+Vydw20rLhia91ThFBNUlWMAVFwi
	 yPphO3vOQ4/R6xFPhVC2zdUHsiZlxRfHxBPDecYW2Pu1gLVI4nOhpfu9kdnb6aK4djPXF
	 J26HNP3Dyf47jTp/cFTu2Bxx/sokcc9Poe3Uqvg2+FsYHtENY0SDs/DGRXrxK8gGq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bVl+2onH;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629EA60A2633
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629EA60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bVl+2onH
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so327431a91.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332168; x=1796936968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
        b=bVl+2onHlDMBVQIp0OMbJTJMI0gYa7JaRV6+xdK2GkaPd74FcsgGO870fOK/71sz03
         Z3WHBM1bZmBjnVN2HMyQitT1plvKkmDvPkGDJbwtVS57163NNeTIpoiEJ66c43GKXFgW
         dJT+xajJRkmJXxfv9CaT0wO2OGvvjQz4rjtMti5CnlrRyrlsHx8K4O7MHuWRPRuM23Pf
         PF/bxN8Kg2O4U69LACCt8VpWGwTFrivgKOAKa1b9fbo2Tv/4KLgxL4kPwUoSNo1a1kcg
         zQ1sPSsXDquuS0/UmWREtR858VQ1x/nWk8sENsp8i0bW/b+qg0QGpqyjYcFIwit+bCjk
         6qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332168; x=1796936968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWImy33VBYQsoZ3NPxxUQJK6Oy6rPA3GEmVNWjj8P10=;
        b=jCDDFME682/xGzZjs4Z9A5+jSgktZkXwiVyhT7dPreh3QKYZlXZVBLi1ZW38/CT67M
         5laZF+IhXf+dC5cN5kxkjN1gyReuXYTu0eWU+x36rRSsYHWmpWfUb9vYpYdTs+icO7VM
         MQY4PtoNAsPN7Rft69eX+zaw0QczF3M+TURHOPIXCo+ot8UImw2l+cLxf0C888PMi+VS
         40/4r52hAWw1rv8EFZfnxQOf29x6EN0R88LVexg1g6+hh2bUxQ4ethxByuzbA32RhK9L
         iFlWm6PsPDLj6pHlp8BPqO1BEzepTlGFFA+guKgOXofBLnTRYw3aTgwqM2/2VZ2gr5l/
         oaRQ==
X-Forwarded-Encrypted: i=1; AL+hErHxfiWXQF0NnwQkzLfA+O63gu69z9GTQWItdC8rPhdmttFTa4xtx9TfAcFDFMmyik67b8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aRN3Usq/ERziT9PVoam1ZqJl6mbRjkk8L89GsegPp9tdyQ3kF
	kY5Di8eOAkdmIjHb8/l1c0y4zp1Al/uK49OzC7dTVDz4bHWBAduGYPSUMlHyL1T+OcycD1Y+XTH
	+Hg==
X-Received: from pjli24.prod.google.com ([2002:a17:90a:7e18:b0:3b5:4000:6cdb])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3a45:b0:3ac:4e18:2390
 with SMTP id 98e67ed59e1d1-3b41c8528f4mr46974535a91.7.1796332168375; Thu, 03
 Dec 2026 13:09:28 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:19 +0000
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
Message-ID: <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
Subject: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable kTLS RX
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

Add an end-to-end devmem.py protocol regression test covering unreadable
net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
TLS_RX on a socket with queued unreadable devmem fragments rejects the
record cleanly with EFAULT.

Bind the devmem RX queue directly from Python rather than via ncdevmem
so the test owns the TCP socket and can install TLS_RX while unreadable
devmem fragments are already queued.

Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 .../selftests/drivers/net/hw/devmem.py        |   9 +-
 .../selftests/drivers/net/hw/devmem_lib.py    | 210 +++++++++++++++++-
 .../drivers/net/hw/lib/py/__init__.py         |  11 +-
 3 files changed, 221 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/devmem.py b/tools/testing/selftests/drivers/net/hw/devmem.py
index 82c11ffc4add7..d15118060d261 100755
--- a/tools/testing/selftests/drivers/net/hw/devmem.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem.py
@@ -3,7 +3,7 @@
 
 from os import path
 from devmem_lib import (setup_test, run_rx, run_tx, run_tx_chunks, run_rx_hds,
-                        run_rx_large_niov)
+                        run_rx_large_niov, run_rx_tls)
 from lib.py import ksft_run, ksft_exit, ksft_disruptive
 from lib.py import NetDrvEpEnv
 
@@ -36,12 +36,17 @@ def check_rx_large_niov(cfg) -> None:
     run_rx_large_niov(cfg)
 
 
+def check_rx_tls(cfg) -> None:
+    """Run the unreadable kTLS RX test."""
+    run_rx_tls(cfg)
+
+
 def main() -> None:
     """Run the devmem test cases."""
     with NetDrvEpEnv(__file__) as cfg:
         setup_test(cfg, path.abspath(path.dirname(__file__) + "/ncdevmem"))
         ksft_run([check_rx, check_tx, check_tx_chunks, check_rx_hds,
-                  check_rx_large_niov],
+                  check_rx_large_niov, check_rx_tls],
                  args=(cfg,))
     ksft_exit()
 
diff --git a/tools/testing/selftests/drivers/net/hw/devmem_lib.py b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
index 71b916c161969..75199a01ca3fc 100644
--- a/tools/testing/selftests/drivers/net/hw/devmem_lib.py
+++ b/tools/testing/selftests/drivers/net/hw/devmem_lib.py
@@ -2,12 +2,18 @@
 # pylint: disable=invalid-name,too-many-arguments
 """Shared helpers for devmem TCP selftests."""
 
+import base64
+import errno
+import fcntl
 import os
 import re
+import socket
+import struct
+import termios
 
 from lib.py import (bkg, cmd, defer, ethtool, rand_port, wait_port_listen,
-                    ksft_eq, KsftSkipEx, NetNSEnter, EthtoolFamily,
-                    NetdevFamily)
+                    ksft_busy_wait, ksft_eq, ksft_raises, KsftSkipEx,
+                    CmdExitFailure, NetNSEnter, EthtoolFamily, NetdevFamily)
 
 
 RX_PAGE_SIZE_DEFAULT = 0
@@ -314,3 +320,203 @@ def run_rx_hds(cfg):
             cmd(f"dd if=/dev/zero bs={size} count=1 2>/dev/null | "
                 f"{socat}", host=cfg.remote, shell=True)
         ksft_eq(ncdevmem.ret, 0, f"HDS failed for payload size {size}")
+
+
+SOL_TLS = 282
+TLS_RX = 2
+TLS_1_2_VERSION = 0x0303
+TLS_CIPHER_AES_GCM_128 = 51
+TCP_ULP = 31
+UDMABUF_FLAGS_CLOEXEC = 0x01
+UDMABUF_CREATE = 0x40187542
+NUM_DEVMEM_PAGES = 16000
+
+
+class _Udmabuf:
+    """Small udmabuf wrapper for Python socket protocol tests."""
+
+    def __init__(self, size=None):
+        if size is None:
+            size = os.sysconf("SC_PAGE_SIZE") * NUM_DEVMEM_PAGES
+        self.size = size
+        self.dmabuf_fd = -1
+        self.devfd = -1
+        self.memfd = -1
+        try:
+            self.memfd = os.memfd_create("devmem-test", os.MFD_ALLOW_SEALING)
+            os.ftruncate(self.memfd, size)
+            fcntl.fcntl(self.memfd, fcntl.F_ADD_SEALS, fcntl.F_SEAL_SHRINK)
+            try:
+                self.devfd = os.open("/dev/udmabuf", os.O_RDONLY)
+            except OSError as e:
+                if e.errno in (errno.ENOENT, errno.ENODEV, errno.EACCES):
+                    raise KsftSkipEx(f"/dev/udmabuf unavailable: {e}") from e
+                raise
+            req = bytearray(struct.pack("IIQQ", self.memfd,
+                                        UDMABUF_FLAGS_CLOEXEC, 0, size))
+            self.dmabuf_fd = fcntl.ioctl(self.devfd, UDMABUF_CREATE, req)
+        except BaseException:
+            self.close()
+            raise
+
+    def close(self):
+        """Close file descriptors."""
+        for attr in ("dmabuf_fd", "devfd", "memfd"):
+            fd = getattr(self, attr, -1)
+            if fd >= 0:
+                os.close(fd)
+                setattr(self, attr, -1)
+
+
+def _restore_hds(ethnl, ifindex, orig_split, has_thresh, orig_thresh):
+    req = {'header': {'dev-index': ifindex}, 'tcp-data-split': 'unknown'}
+    if has_thresh:
+        req['hds-thresh'] = orig_thresh
+    ethnl.rings_set(req)
+    cur = ethnl.rings_get({'header': {'dev-index': ifindex}})
+    if cur.get('tcp-data-split') != orig_split:
+        ethnl.rings_set({'header': {'dev-index': ifindex},
+                         'tcp-data-split': orig_split})
+
+
+def _setup_devmem_rx_queue(cfg):
+    """Isolate and bind one devmem RX queue; return its queue ID."""
+    require_devmem(cfg)
+    ethnl = EthtoolFamily()
+    channels = ethnl.channels_get({'header': {'dev-index': cfg.ifindex}})
+    qcnt = channels.get('rx-count', 0) + channels.get('combined-count', 0)
+    if qcnt < 2:
+        raise KsftSkipEx("Test requires at least 2 RX queues")
+
+    rxq = qcnt - 1
+    ubuf = _Udmabuf()
+    defer(ubuf.close)
+
+    rings = ethnl.rings_get({'header': {'dev-index': cfg.ifindex}})
+    orig_split = rings.get('tcp-data-split', 'unknown')
+    has_thresh = 'hds-thresh' in rings
+    orig_thresh = rings.get('hds-thresh', 0)
+    req = {'header': {'dev-index': cfg.ifindex}, 'tcp-data-split': 'enabled'}
+    if has_thresh:
+        req['hds-thresh'] = 0
+    ethnl.rings_set(req)
+    defer(_restore_hds, ethnl, cfg.ifindex, orig_split, has_thresh,
+          orig_thresh)
+
+    ethtool(f"-X {cfg.ifname} equal {rxq}")
+    defer(ethtool, f"-X {cfg.ifname} default")
+
+    netdevnl = NetdevFamily()
+    netdevnl.bind_rx({
+        "ifindex": cfg.ifindex,
+        "fd": ubuf.dmabuf_fd,
+        "queues": [{"type": "rx", "id": rxq}],
+    })
+    defer(netdevnl.close)
+    return rxq
+
+
+def _steer_tcp_flow(cfg, port, rxq, src_port):
+    proto = f"tcp{cfg.addr_ipver}"
+    spec5 = (f"flow-type {proto} src-ip {cfg.remote_addr} dst-ip {cfg.addr} "
+             f"src-port {src_port} dst-port {port} queue {rxq}")
+    spec3 = (f"flow-type {proto} dst-ip {cfg.addr} dst-port {port} "
+             f"queue {rxq}")
+    try:
+        out = ethtool(f"-N {cfg.ifname} {spec5}").stdout
+    except CmdExitFailure:
+        out = ethtool(f"-N {cfg.ifname} {spec3}").stdout
+    rule_id = int(re.search(r"ID (\d+)", out).group(1))
+    defer(ethtool, f"-N {cfg.ifname} delete {rule_id}")
+    return rule_id
+
+
+def _remote_py(cfg, script, bg=False):
+    cfg.require_cmd("python3", local=False, remote=True)
+    b64 = base64.b64encode(script.encode("utf-8")).decode("ascii")
+    py_cmd = f"python3 -c 'import base64; exec(base64.b64decode(\"{b64}\"))'"
+    if bg:
+        return bkg(py_cmd, host=cfg.remote, exit_wait=True)
+    return cmd(py_cmd, host=cfg.remote)
+
+
+def _listen_tcp(cfg, port):
+    af = socket.AF_INET6 if cfg.addr_ipver == "6" else socket.AF_INET
+    srv = socket.socket(af, socket.SOCK_STREAM)
+    defer(srv.close)
+    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+    srv.settimeout(5.0)
+    srv.bind((cfg.addr, port))
+    srv.listen(1)
+    return srv, af
+
+
+def _tcp_inq(sock):
+    buf = fcntl.ioctl(sock.fileno(), termios.FIONREAD, b"\x00\x00\x00\x00")
+    return struct.unpack("i", buf)[0]
+
+
+def run_rx_tls(cfg):
+    """Verify kTLS RX rejects queued unreadable devmem skbs with EFAULT."""
+    rxq = _setup_devmem_rx_queue(cfg)
+    port = rand_port()
+    srv, af = _listen_tcp(cfg, port)
+
+    sender_script = f"""
+import socket
+s = socket.socket({int(af)}, socket.SOCK_STREAM)
+s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
+s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
+s.bind(("{cfg.remote_addr}", 0))
+s.connect(("{cfg.addr}", {port}))
+s.sendall(b"\\x17\\x03\\x03\\x00\\x20" + (b"\\x05" * 8))
+s.recv(1)
+s.sendall(b"\\x11" * 24)
+try:
+    s.recv(1)
+except OSError:
+    pass
+s.close()
+"""
+    with _remote_py(cfg, sender_script, bg=True):
+        conn, peer = srv.accept()
+        defer(conn.close)
+        conn.settimeout(5.0)
+
+        ksft_busy_wait(lambda: _tcp_inq(conn) >= 13, deadline=5,
+                       comment="Timed out waiting for TLS header")
+        ksft_eq(len(conn.recv(13, socket.MSG_PEEK)), 13)
+
+        _steer_tcp_flow(cfg, port, rxq, peer[1])
+        conn.sendall(b"G")
+
+        ksft_busy_wait(lambda: _tcp_inq(conn) >= 37, deadline=5,
+                       comment="Timed out waiting for devmem TLS payload")
+        ksft_eq(_tcp_inq(conn), 37)
+
+        try:
+            conn.setsockopt(socket.IPPROTO_TCP, TCP_ULP, b"tls\x00")
+        except OSError as e:
+            if e.errno in (errno.ENOENT, errno.EOPNOTSUPP):
+                raise KsftSkipEx("TLS ULP is not available") from e
+            raise
+
+        crypto_info = struct.pack("=HH8s16s4s8s",
+                                  TLS_1_2_VERSION,
+                                  TLS_CIPHER_AES_GCM_128,
+                                  b"\x01" * 8,
+                                  b"\x02" * 16,
+                                  b"\x03" * 4,
+                                  b"\x04" * 8)
+        try:
+            conn.setsockopt(SOL_TLS, TLS_RX, crypto_info)
+        except OSError as e:
+            if e.errno in (errno.ENOENT, errno.EOPNOTSUPP):
+                raise KsftSkipEx("TLS_CIPHER_AES_GCM_128 unavailable") from e
+            raise
+
+        with ksft_raises(OSError) as cm:
+            conn.recv(64)
+        ksft_eq(cm.exception.errno, errno.EFAULT)
+        ksft_eq(conn.getsockopt(socket.SOL_SOCKET, socket.SO_ERROR), 0)
+        conn.close()
diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
index 4077f5f1a1be3..1f7df889726aa 100644
--- a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
@@ -29,8 +29,9 @@ try:
     from net.lib.py import KsftSkipEx, KsftFailEx, KsftXfailEx
     from net.lib.py import ksft_disruptive, ksft_exit, ksft_pr, ksft_run, \
         ksft_setup, ksft_variants, KsftNamedVariant
-    from net.lib.py import ksft_eq, ksft_ge, ksft_in, ksft_is, ksft_lt, \
-        ksft_ne, ksft_not_in, ksft_raises, ksft_true, ksft_gt, ksft_not_none
+    from net.lib.py import ksft_busy_wait, ksft_eq, ksft_ge, ksft_in, \
+        ksft_is, ksft_lt, ksft_ne, ksft_not_in, ksft_raises, ksft_true, \
+        ksft_gt, ksft_not_none
     from drivers.net.lib.py import set_ethtool_feat
     from drivers.net.lib.py import GenerateTraffic, Remote, Iperf3Runner
     from drivers.net.lib.py import NetDrvEnv, NetDrvEpEnv, NetDrvContEnv
@@ -46,9 +47,9 @@ try:
                "KsftSkipEx", "KsftFailEx", "KsftXfailEx",
                "ksft_disruptive", "ksft_exit", "ksft_pr", "ksft_run",
                "ksft_setup", "ksft_variants", "KsftNamedVariant",
-               "ksft_eq", "ksft_ge", "ksft_in", "ksft_is", "ksft_lt",
-               "ksft_ne", "ksft_not_in", "ksft_raises", "ksft_true", "ksft_gt",
-               "ksft_not_none", "ksft_not_none",
+               "ksft_busy_wait", "ksft_eq", "ksft_ge", "ksft_in", "ksft_is",
+               "ksft_lt", "ksft_ne", "ksft_not_in", "ksft_raises", "ksft_true",
+               "ksft_gt", "ksft_not_none", "ksft_not_none",
                "NetDrvEnv", "NetDrvEpEnv", "NetDrvContEnv", "GenerateTraffic",
                "Remote", "Iperf3Runner", "set_ethtool_feat"]
 except ModuleNotFoundError as e:
-- 
2.56.1.915.g69d5ec7298-goog

