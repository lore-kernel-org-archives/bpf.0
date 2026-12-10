Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934672;
	b=maQdb5aczPsoGmHDikADBhkI/9tklyzPw9KYAVaXLZZLBP+lwCzrQYNVf4NmxG3qxtKb
	 GxVILCITEIUBhWcbZFG5WVYOzW8mbQ86jU0H6e6dV3r7mDtNrIu2AKhGIG7i/lf0fm12i
	 ilZQ6/0dRNGuFsXBI+1DX0SRK5RL+bzhrNMLG2hlJZDgak6GPw33byvcmgiOg5fRWgRGj
	 HGqurwECg99JAKezIZ7LRO45zlamdhiNbP23k7WC61I19kZY28H9Pj1CM/GMelh9+BC/o
	 HQkLsrDhAcr081+gyglZZlYwg451sfLxGkZj7UPmuHK4T/jFJifyR7rKA2iwxW/O8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1SYV7qC2bln9AYELB0NQ+HPatQA8fJmDgrIilxDdH4=;
	b=DRiLh6VmxvfnXhgZw6nBLeE81jSDgIv2J0jtvcd+SHS/TGK8BXn9xCUgnJ48A2jNiT4q
	 /xjsnwkwtvKnEtjJqPlZhG0aamkA6bomjqczdrUa+5b+Brmxbz3Sk8ODQ4kDmQgq2EAxX
	 7DaPDtl+VGd+A0ZRbYdK/qNI3EDP4GyXarKKmA5db5hbScamfHRYlkmyY3BKfbfEQhYRz
	 s1GNEEJFlEaFrN/rb/wYVUHAqFkZMM2HTfF4aNz/6QqucXdFMk4xHJ5erulx5EZvTamhk
	 stc5g8v7m8exZsTxoVmP+h2ZnCNAPNq0kM3qzoDWr/yJ1eFnibQ12y3unNrcfqsTvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=arHS0pBE;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9B5606A335
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=arHS0pBE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so158934a12.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934670; x=1797539470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1SYV7qC2bln9AYELB0NQ+HPatQA8fJmDgrIilxDdH4=;
        b=arHS0pBEH2mQ/cCw+mFf1THzggiBWXvj1uJff1x046EeixP9reqj5LSAOXBhPGLk6h
         Nxv6FIwNIYyMiN3cRAdxrRC1ltBNss2ycoBzERh23ihIhiRvLzsiIHt6Pk6gFwDna41p
         37aIGnkVmLYOoVGenfV5IGRuiksPBmaGFiBUXtJlfEPc6lvUtibxd3iC/3b+K8MDOzgy
         PjCGl308MZgKk4NvbcYl3JETvM06hlV5jI9rE1+jspVmjciaaXL2iTAs27AisKj8Z0f6
         365uo//c2h1CBjkRWtJORwBxhYvqADPP9HjLmMbV5k6MWO8yAkwkgCtXArfWjiVgviKS
         S/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934670; x=1797539470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1SYV7qC2bln9AYELB0NQ+HPatQA8fJmDgrIilxDdH4=;
        b=K9nvr2nE1AbaSKviYTy1yFE+zYX0IfdyYRrQftL9DtnaPgHo4A0rkmGIwXZ+dA8go+
         bH7rkPPbxIv+Bc4LUIrdJ9L0ZqRiUJ3eNPKdBeT+set15vM+epWq1GAvmUcgfqo9UvR8
         8Zmx/eXbf1h925J+P8I5qs12z6o1IvTxCYqytpRqBdDHM4QUHWgbSoRrSE1UmLZ7GREG
         hLY/FiGPZmcW9jIA0ar66pNilzZfcRVxyvP6Nk2vhSXxRce2y+3Iq6HFLYuuwSei72eR
         AHl8KntveFloEce+zlt9AIGyoZKXlm986/eloHIG166AyXXr4czJPJwWtUgfYHQc+3OM
         pH/A==
X-Forwarded-Encrypted: i=1; AL+hErEL9ZFKnr1d3BExflxJNhyjXxE5MSf0fn93kMsYhpEfjhV8b/0ToFWYXqnT2+AORGprm9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYCXK//tlSqVXMs5uk+8FmoNeHlURRqoQhOurJJOb/gfn+mf2a
	bpcTiTNYSTcDAO82LrUgE/c+jumvr+8rKAJT9lRzcS1dM+Vj47bbpfpBoY6xfQGUChc=
X-Gm-Gg: AZFdTZc3oVWYo7NxUlHCexG8I8BYLlflRN9X3g0174ZeX3S9MbKKJUceOgfutW6T6dc
	47V4IZlmBFVCobgCR7PG3XiktVrexfgPaJx2T4QqWnDmnm6WLKCvSvOY59esewkGtFoBD2b+oWs
	jdi3kOkrHiS8rN0VQGw8OJBAsuP/Hn8AtJ8YeFo8qW06HHTzgjmNSJ6MStySDdRnkg1ogLvNIqs
	0SlddOGShYgLxc0ttephYZxx0aLevdAbDLsR+BaKamK8GuNAY+vrfRgmkDXSPUJR9ziTdIFUgcp
	PK3ohHPnaEcTQ30xKzZkaaKdmuAbYOdtJo4/js7iAsX5xzmF9I3fCUVs0L5vga3q2uBcoqui0Y7
	89hUJclIRUYR0NQXbFYrj6tiX3RkEl3q88CDsuh2WjvJcZedcyQf84TeM8BiVeCRBRhDtSXryE/
	2FCc/5Gg3fWpEy8QyHyk8ywZKhgMQwbz/BqcafPjaAPz5WXxHpGHybd5uLdawzs1YYsvJR67BRJ
	Gg2Kq6ncp286+N65jMY9+v/pGldERDbcrFOYkzZhuaPOR3FxCJsi2yLS4czjieqSS5+aDapO9Fw
	UXMoeZLWZcMUotPW3W3phBwr0AxAL2EpRZVSAkDI8WCOPvY=
X-Received: by 2002:a05:6402:c882:20b0:6bb:64cc:b969 with SMTP id 4fb4d7f45d1cf-6c16b360fe4mr240589a12.10.1796934670249;
        Thu, 10 Dec 2026 12:31:10 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.31.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:08 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 12/13] selftests: net: tx_extra_headroom: test the veth attribute
Date: Thu, 10 Dec 2026 20:30:15 +0000
Message-ID: <c1e3d5d5652b61be0151dde2a4732b3a9511b071.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Create a veth pair with VETH_INFO_TX_EXTRA_HEADROOM set to 62 bytes
through YNL and move the peer to another netns.

test_veth_info checks that both devices report 64, the value rounded
up to 4 bytes, and that tx_extra_headroom of the peer is 64.

test_veth_info_tag attaches a program with a tag at tcx egress of the
sending device. With a tag of 20, tx_extra_headroom must be 84. With a
tag of 512, it must be 512, because tcx limits its part so that the sum
stays at most 512 bytes. After the program is detached it must be 64
again.

test_veth_info_forward forwards the packet from the peer to a second
veth pair, where a program pushes 20 bytes at tcx egress. With the
attribute set to 20, the push does not reallocate skb->head. Without the
attribute, it does.

test_veth_info_above_max checks that a value above 512 is rejected.

The helpers leave the RtnlFamily socket to garbage collection, as
link_netns.py does.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Check the rounding. In a separate case, check the limit with a tag of
  512 and the value after the tagged program is detached, instead of
  the sum with XDP.
- Check the sum of the attribute and a tag of 20.
- Check a push on another device after forwarding.

v3:
- Check the value set at creation at tcx ingress of the peer (Sashiko).

v2:
- Test VETH_INFO_TX_EXTRA_HEADROOM with YNL only (Jakub). The IFLA
  tests of v1 4/8 are gone, so the patch no longer carries
  David Keogh's sign-off.
- Drop the VLAN case of v1 4/8. In v2 no code copies
  tx_extra_headroom to a stacked device.
---
 .../selftests/net/tx_extra_headroom.py        | 111 +++++++++++++++++-
 1 file changed, 107 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/testing/selftests/net/tx_extra_headroom.py
index 3974cea5ee6f..e0a54c7c881c 100755
--- a/tools/testing/selftests/net/tx_extra_headroom.py
+++ b/tools/testing/selftests/net/tx_extra_headroom.py
@@ -3,15 +3,17 @@
 
 """Tests for tx_extra_headroom."""
 
+import errno
 import socket
 import struct
 from pathlib import Path
 
-from lib.py import ksft_run, ksft_exit, ksft_eq, ksft_ge, ksft_gt
+from lib.py import ksft_run, ksft_exit, ksft_eq, ksft_ge, ksft_gt, ksft_raises
 from lib.py import KsftSkipEx, KsftFailEx
 from lib.py import ksft_busy_wait, ksft_variants, KsftNamedVariant
 from lib.py import cmd, defer, ip, bpftool, bpf_prog_map_ids
 from lib.py import NetNS, NetNSEnter
+from lib.py import Netlink, NlError, RtnlFamily
 
 BPF_OBJ = Path(__file__).parent / "tx_extra_headroom.bpf.o"
 XDP_OBJ = Path(__file__).parent / "lib/xdp_dummy.bpf.o"
@@ -38,9 +40,34 @@ def _setup_addrs(peer_ns, dev, peer):
         ip(f"neigh replace {addr} lladdr {peer_mac} dev {dev} nud permanent")
 
 
-def _setup_veth(peer_ns):
+def _add_veth(tx_extra_headroom):
+    """Create veth0 and veth1 with VETH_INFO_TX_EXTRA_HEADROOM through YNL."""
+    # Without names, the peer is created first and becomes veth0.
+    rtnl = RtnlFamily()
+    rtnl.newlink(
+        {
+            "linkinfo": {
+                "kind": "veth",
+                "data": {"tx-extra-headroom": tx_extra_headroom},
+            },
+        },
+        flags=[Netlink.NLM_F_CREATE, Netlink.NLM_F_EXCL],
+    )
+
+
+def _veth_tx_extra_headroom(name):
+    """Return VETH_INFO_TX_EXTRA_HEADROOM of veth device name."""
+    rtnl = RtnlFamily()
+    link = rtnl.getlink({"ifname": name})
+    return link["linkinfo"]["data"]["tx-extra-headroom"]
+
+
+def _setup_veth(peer_ns, tx_extra_headroom=None):
     """Create veth0 in the current netns and its peer veth1 in peer_ns."""
-    ip("link add veth0 type veth peer name veth1")
+    if tx_extra_headroom is None:
+        ip("link add veth0 type veth peer name veth1")
+    else:
+        _add_veth(tx_extra_headroom)
     ip(f"link set veth1 netns {peer_ns}")
     _setup_addrs(peer_ns, "veth0", "veth1")
 
@@ -361,6 +388,78 @@ def test_tag_max() -> None:
     ksft_eq(bss_xdp["headroom"], bss["headroom"])
 
 
+def test_veth_info() -> None:
+    """Check VETH_INFO_TX_EXTRA_HEADROOM on both devices of the pair."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns, 62)
+        map_id = _load_progs()
+        # 62 is rounded up to 4 bytes.
+        ksft_eq(_veth_tx_extra_headroom("veth0"), 64)
+        with NetNSEnter(str(peer_ns)):
+            ksft_eq(_veth_tx_extra_headroom("veth1"), 64)
+            _attach_tcx("veth1", "ingress", "record")
+        _send_udp4()
+        ksft_busy_wait(lambda: _read_bss(map_id)["count"] == 1)
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["tx_extra_headroom"], 64)
+
+
+@ksft_variants([
+    KsftNamedVariant("sum", "push_tagged", 64 + PUSH_LEN),
+    KsftNamedVariant("limit", "tag_max", TX_EXTRA_HEADROOM_MAX),
+])
+def test_veth_info_tag(prog, tx_extra_headroom) -> None:
+    """Check that a tag adds to VETH_INFO_TX_EXTRA_HEADROOM until detach."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns, 62)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        _attach_tcx("veth0", "egress", prog)
+        _send_udp4()
+        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], tx_extra_headroom)
+        bpftool("net detach tcx_egress dev veth0")
+        _send_udp4()
+        ksft_eq(_read_bss(map_id)["tx_extra_headroom"], 64)
+
+
+@ksft_variants([
+    KsftNamedVariant("default", None, True),
+    KsftNamedVariant("attribute", PUSH_LEN, False),
+])
+def test_veth_info_forward(tx_extra_headroom, reallocated) -> None:
+    """Check that the attribute leaves room for a push on another device."""
+    with NetNS() as send_ns, NetNS() as fwd_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(fwd_ns, tx_extra_headroom)
+        ip("route add 198.51.100.0/24 via 192.0.2.2")
+        map_id = _load_progs()
+        with NetNSEnter(str(fwd_ns)):
+            with open("/proc/sys/net/ipv4/ip_forward", "w",
+                      encoding="utf-8") as f:
+                f.write("1")
+            ip("link add veth2 type veth peer name veth3")
+            ip("addr add 198.51.100.1/24 dev veth2")
+            ip("link set veth2 up")
+            ip("link set veth3 up")
+            ip("neigh add 198.51.100.2 lladdr 02:00:00:00:00:03 dev veth2 "
+               "nud permanent")
+            _attach_tcx("veth2", "egress", "push_untagged")
+        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
+            s.sendto(b"x", ("198.51.100.2", PORT))
+        ksft_busy_wait(lambda: _read_bss(map_id)["pushes"] == 1)
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["pushes"], 1)
+    ksft_eq(bss["reallocated"], reallocated)
+
+
+def test_veth_info_above_max() -> None:
+    """Check that a value above the maximum is rejected."""
+    with NetNS() as ns, NetNSEnter(str(ns)), ksft_raises(NlError) as cm:
+        _add_veth(TX_EXTRA_HEADROOM_MAX + 1)
+    ksft_eq(cm.exception.error, errno.ERANGE)
+
+
 def main() -> None:
     """Run all test cases."""
     if "/sys/fs/bpf type bpf" not in cmd("mount").stdout:
@@ -375,7 +474,11 @@ def main() -> None:
               test_push_detach,
               test_push_peer_xdp,
               test_push_two_progs,
-              test_tag_max])
+              test_tag_max,
+              test_veth_info,
+              test_veth_info_tag,
+              test_veth_info_forward,
+              test_veth_info_above_max])
     ksft_exit()
 
 
-- 
2.56.0

