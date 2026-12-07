Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640834;
	b=2PVD5AfLXNHGe3IPkG0QFiZ3GGrXElIsakn6+m1EpTXFdLGaGjFYahswqC/Z7XnMb0bw
	 /hmaTVnpOlekWO5VAoPd06hBFhDUCz6mPHlbOvyT8+5JbNebCCY9AgHsXsQdFZ1pq6w0g
	 PWY9CMotTMabSiTn+dhidmrx/xGbs3FuYgcgVjRbqRfBu8BP9ccCa1/ALgJFtoCD3WwpD
	 unzMjDJ5L/CkzfWq3VCbPipjUe1mmRBm2ovPxWfv4nXHq1Rp8iZR/zVk9/85fUuDXi1UN
	 PYlc5M5orlFO0ANfwUbGP5nYkF7iuUgIXY9OHH84MX8NYOV0ASN6GweJKb3CNJnbAzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640834;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lb38nMxOfAlLbtezAc3dRCaDpF4QbPhXFYzRnbMlPHM=;
	b=uA3yZzzxbuWOOuvFQA74vA9lNCKqB0JmmeULL0cu8TEHHiqWRO0L1y/hQi7rmAf/arwp
	 RkOukB4RlrmG//DBa5/2XRDNZ9GsUJxcHplKlA4z/HCvBBa2Tee/5WE04a0h+gInwnsXa
	 E6Ixh9Q21Pp7BhLgGDX0Yl9MvPRh02C/ZBpWIweZs+YUYAJFG9XqALFHti5zxM2Nx6FNU
	 Hh3Ax9r43m7OlSjz34q4exq9iiNDBgE5jOMziwSOMsGT4ZFx+hpgrMOaxQm/yh4fi1225
	 +2vQtiDDxahvRaCBzOe9r/O18swqozAFwpidunhyHfzkg+Lv/IjelMZW/hN+8AXKyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FKZ15oLN;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33BE606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 10:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FKZ15oLN
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JwIXtkgmQnvWYqCsXOrCGYCDMk1uEahCPH3Tnd+gNFQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796640831; v=1; x=1797245631;
 b=FKZ15oLNAgFAU19bI6BW6i5qhIhKNLEGMZAQSSRT8br1OanJNadSB4fygarlxeQL6f+yCYYo
 iUFDqPl+SofebJNZN4aS2hBMr5+UXhJope1sH5TtKXOYwf2l1BvhCaQ/Af04+zjPqCvhiyPr1iK
 OjmlVfPMjhhF9MUQ8bc5F4Cw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd73ae44f87320ff;
	Mon, 07 Dec 2026 10:53:51 +0000
X-Mizu-Trace-ID: dd73ae44f87320ff
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Leon Hwang <leon.hwang@linux.dev>,
	Junseo Lim <zirajs7@gmail.com>,
	Yuqiang Sun <izaiahsun@gmail.com>,
	Peter Oskolkov <posk@google.com>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 2/2] selftests/bpf: test lwt_xmit reroute of an IPv4-in-IPv6 encap
Date: Mon,  7 Dec 2026 18:52:43 +0800
Message-ID: <20261207105311.172384-2-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207105311.172384-1-jiayuan.chen@linux.dev>
References: <20261207105311.172384-1-jiayuan.chen@linux.dev>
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

Add a test where an lwt_xmit prog pushes an IPv6 header with a ::
source on an IPv4 packet and reroutes. On an unfixed kernel this
dereferences inet6_sk() of the IPv4 socket and crashes; here reaching
the end is the pass.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 .../selftests/bpf/prog_tests/lwt_reroute.c    | 20 ++++++++++++++--
 .../selftests/bpf/progs/test_lwt_reroute.c    | 24 +++++++++++++++++++
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_reroute.c b/tools/testing/selftests/bpf/prog_tests/lwt_reroute.c
index 6c50c0f63f43..01387c0f1b19 100644
--- a/tools/testing/selftests/bpf/prog_tests/lwt_reroute.c
+++ b/tools/testing/selftests/bpf/prog_tests/lwt_reroute.c
@@ -18,8 +18,8 @@
  *
  *    ip route add 10.0.0.0/24 encap bpf xmit <obj> sec "<section_N>" dev link_err
  *
- *  Here <obj> is statically defined to test_lwt_reroute.bpf.o, and it contains
- *  a single test program entry. This program sets packet mark by last byte of
+ *  Here <obj> is statically defined to test_lwt_reroute.bpf.o.
+ *  The lwt_xmit program sets packet mark by last byte of
  *  the IPv4 daddr. For example, a packet going to 1.2.3.4 will receive a skb
  *  mark 4. A packet will only be marked once, and IP x.x.x.0 will be skipped
  *  to avoid route loop. We didn't use generated BPF skeleton since the
@@ -42,6 +42,7 @@
  * --------------------------------
  *  1. Reroute to a running tun device
  *  2. Reroute to a device where qdisc drop
+ *  3. Reroute an IPv4 packet with a pushed IPv6 header
  *
  *  For case 1, ping packets should be received by the tun device.
  *
@@ -241,11 +242,26 @@ static void test_lwt_reroute_qdisc_dropped(void)
 		close(tun_fd);
 }
 
+static void test_lwt_reroute_push6(void)
+{
+	SYS(out, "ip link add link_err type dummy");
+	SYS(out, "ip link set lo up");
+	SYS(out, "ip addr add dev lo " LOCAL_SRC "/32");
+	SYS(out, "ip link set link_err up");
+	SYS(out, "ip route add %s dev link_err encap bpf xmit obj %s sec push6_zerosrc",
+	    TEST_CIDR, BPF_OBJECT);
+
+	ping_once("10.0.0.2");
+out:
+	return;
+}
+
 static void *test_lwt_reroute_run(void *arg)
 {
 	netns_delete();
 	RUN_TEST(lwt_reroute_normal_xmit);
 	RUN_TEST(lwt_reroute_qdisc_dropped);
+	RUN_TEST(lwt_reroute_push6);
 	return NULL;
 }
 
diff --git a/tools/testing/selftests/bpf/progs/test_lwt_reroute.c b/tools/testing/selftests/bpf/progs/test_lwt_reroute.c
index 1dc64351929c..c969962926e6 100644
--- a/tools/testing/selftests/bpf/progs/test_lwt_reroute.c
+++ b/tools/testing/selftests/bpf/progs/test_lwt_reroute.c
@@ -4,7 +4,9 @@
 #include <bpf/bpf_endian.h>
 #include <bpf/bpf_helpers.h>
 #include <linux/if_ether.h>
+#include <linux/in.h>
 #include <linux/ip.h>
+#include <linux/ipv6.h>
 
 /* This function extracts the last byte of the daddr, and uses it
  * as output dev index.
@@ -33,4 +35,26 @@ int test_lwt_reroute(struct __sk_buff *skb)
 	return BPF_LWT_REROUTE;
 }
 
+SEC("push6_zerosrc")
+int test_lwt_reroute_push6(struct __sk_buff *skb)
+{
+	struct ipv6hdr h = {};
+
+	h.version = 6;
+	h.payload_len = bpf_htons(skb->len);
+	h.nexthdr = IPPROTO_IPIP;
+	h.hop_limit = 64;
+	/* 2001:db8::3, a fake address */
+	h.daddr.s6_addr[0] = 0x20;
+	h.daddr.s6_addr[1] = 0x01;
+	h.daddr.s6_addr[2] = 0x0d;
+	h.daddr.s6_addr[3] = 0xb8;
+	h.daddr.s6_addr[15] = 0x03;
+
+	if (bpf_lwt_push_encap(skb, BPF_LWT_ENCAP_IP, &h, sizeof(h)))
+		return BPF_DROP;
+
+	return BPF_LWT_REROUTE;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.43.0

