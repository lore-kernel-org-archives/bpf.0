Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648276;
	b=QIm2V8yjzmtvkyCFDtUr84pDgasBWFwRlNUOxot7QpC5OeyLJ2iVt1z9zXl8MM/GVyrt
	 XuXzA3BSY/6tfip3rmdXc6ZysTbOMOkpw2oMvo4+ae1rHvNBLEtqWr/y9Tg3qEjl8qGGG
	 ga1Bcm5h/vuy25FdZ7px931bikhA+RSyHH1NIJNdktI7Vlhnny2i82dR6e+wycI8gTdHU
	 lRAnZoXZv/5ygPbw3N6hpaabaDwrQULiQ/UMBZN/PI91Dk/xzMu+MFxYxeYSNLdV2kK57
	 oLn4yrcYtKEYnhCAPHKCSVb9QfprNc0JubISCF4J8Egp2pevXV3RTzTTpJldejezTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
	b=1vvltSWlORpMjq4NydfOiwSRdpImj9ZR2mMFfHu/71pD2mw8yceHbccaGOhj3Up01Zkj
	 kiRJl/d1uthQJHeGqcSkg91gd+Lpe8cgtWq9R0AT654ouZx4Y7vpITUxWvInwEvm+pa6a
	 USuNcpfIlUxz7/QL9ICHGRGGhNJbGAS7iBnZ9ub+30pc6235Y5uAs3EszOPQU5kqTxIkr
	 1xTFyLcw3aTZPF9kHzBCoLVcOZE9ixW5ZqZbmBId3UiDVjTCmLUxcf1Wmd/TXZo/2TWqt
	 f6KX5xk7JpDIp8o7RHIQ7a7AQ7KK+/GSMs/c11hRF9g0ETT8EIeH879WMCvzqvicOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NCs0B2VP;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C2E606A684
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C2E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NCs0B2VP
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so489917466b.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648274; x=1797253074; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
        b=NCs0B2VPP+wBefWE2xR+jeIEiGxfdDQd9NaoBrBTcdVtgyJrPtAePDMMhsjp8z8hjs
         cQVOSIPAQVlC4mC+xveU3C7LHEP6MpytTVryeK1uyrqeS0RJqVrb8nEodQIMI2YqoYXw
         S9rTlSaprz0rNSJPpae9fDmh7GczMzfk6vX2N8+/W0qs8ebwY0PQy2ZYKOOr/ZNrF9hB
         +JQCiHwEylZovhWj5G947HZU47PqgOJ8x2EunL/cH1AYQhXwxrf9Ray5Pg4eQfM/VXCW
         EvUqbyQxaiLiDHEIClS6PuGreDIMGqhdzg3+i+4I/wB9orDGRIqACwwSD5sVtmCxyPSA
         Yrwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648274; x=1797253074;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftDawf3tKBv22M8mtzkgC8+ZDvkx6JNTAM56u7me46c=;
        b=K/nansKaJNWoOh1WCwb/mn1LyDueP25WeDaPk/295qMyfpvo8Ap3VdZcBjcd40+1sK
         dD4Ze1C0U6RhkgRQwptFpfVVoR2N3k68bCWq4MZSosGjo85L5K8+4jREuhzrdecfDRXY
         THc0bv+nFKzlMF1aUGg6IBcJnhMmwXlZ3yneaTOfJNc+feeleqBLsKCs1gNe3kUCl/9A
         3Os2ZhxRm1q9FdGyCxGMp5b6e5uzHO/WeWc/69BRoeR625KJz9j+ZDD8liILNruvmysS
         q4wKGpRWikLmtDMsgG6k8U2uwQlCGmVT/VzTSnaO2UBJT6k0TYnWkBVaXG3xa/y2Mmp8
         zPtA==
X-Gm-Message-State: AB4q+uGMT9qPvk9RsrxpvwmisjSPBDeRy8N9e+MHWAWD6sQbB8KgZsBu
	eA5BHnuf9ghlzQK3QNPhA/NMJqqiwBIVlJpXXmUlPCF+har2AneX84q/lba8hnjAhvM=
X-Gm-Gg: AZFdTZdnbk8oSyd2XcdCyHMCW67i5WhpO3+1gdNiMfTaeu3SZ+uu/FU6PeGM4dnmSB1
	3yTdsO9LHizvBV3liJq8fctIKvhaNYQBHts5rM4TEPlcS0onrj1Kcp8pYHkFNum+XWHALM9wF7L
	oAd9wcarZBPrrDJGD9asxsKhejCXYMbruBLflpkPJkGDU0aOVmA4RBs1DF85YrdHBExI6E0R5Yg
	AZsVJCEWICCb5VcUjCIp9BKqsim0rhbWKFz0VIB5GrmTHRQrobwXiQiSWIkWDe+bQKZ8hBIKW4T
	o/+0W3iWHjXc8VryUguSF4iIHuKDPkRoiwFLEwScskpRwMva3NaQ1v49zinDq9q+ZPuDWBQOEyt
	5ig0me/Uz4sN5YcaEStHkvKc8UOljB7+0uq7UCguqyDNtMJoQsp23Ro3OVjs5miJ5M9yGUuB1TO
	kjdWLokcWkxISph/ROmj2uZ/MvMe4Kwwxb5QIjkxfp2Oc9bKeL9GH0kU8koem/RJGer+XjpFkJY
	1OYP1YV17WS+izZs4Ng5kzbu1nLkoNoCtPMWdwkFqKWCJP9j1NSMPgZlUa9MCvfjYM4Sf+9fOR/
	GxKDLZefAIu31x4Zk+IvTpeEPq2AaWrkRreWoy5UPqldrAsKl+bO5u9PDMAz4iXf1Gj7L5WVSMB
	sGNXVvgzi9HZymXe6/k5vX1M3dm5Vn+TvJ9VrO46CrRelE7lvI2HM0BMuZhIOx/Mr
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id a640c23a62f3a-c55518543aamr225875766b.11.1796648274347;
        Mon, 07 Dec 2026 04:57:54 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm421462266b.42.2026.12.07.04.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:53 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:39 +0100
Subject: [PATCH net-next v2 02/10] selftests/bpf: Basic tests for metadata
 passing with gated skb tracepoints
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
To: netdev@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org, kernel-team@cloudflare.com, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 "David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Eric Dumazet <edumazet@kernel.org>
X-Mailer: b4 0.16.0

Cover metadata passing where test programs stash per-packet metadata in a
hash map (meta_map) keyed by the skb address, tag packets as traced with
bpf_trace_skb(), and reclaim entries from the tp_btf/skb_release
tracepoint.

The write_read subtest stashes metadata at tap ingress, reads it back on
the same hook after a device round trip, and verifies the release
tracepoint drained the meta_map.

Make the accounting idempotent because skb_release can fire more than once
for the same shell: decrement tracked_count only when deleting an entry
actually succeeds.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 79 ++++++++++++++++++++--
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 58 ++++++++++++++++
 2 files changed, 132 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 448807676176..6adbe31cdf70 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -16,6 +16,7 @@
 #define DUMMY_NAME "dum0"
 #define TAP_NETNS "xdp_context_tuntap"
 #define LWT_NETNS "xdp_context_lwt"
+#define SKB_TRACE_NETNS "skb_trace_tuntap"
 
 #define TEST_PAYLOAD_LEN 32
 static const __u8 test_payload[TEST_PAYLOAD_LEN] = {
@@ -331,10 +332,11 @@ void test_xdp_context_veth(void)
 	netns_free(tx_ns);
 }
 
-static void test_tuntap(struct bpf_program *xdp_prog,
-			struct bpf_program *tc_prio_1_prog,
-			struct bpf_program *tc_prio_2_prog,
-			bool *test_pass)
+static void __test_tuntap(const char *nsname,
+			  struct bpf_program *xdp_prog,
+			  struct bpf_program *tc_prio_1_prog,
+			  struct bpf_program *tc_prio_2_prog,
+			  bool *test_pass)
 {
 	LIBBPF_OPTS(bpf_tc_hook, tc_hook, .attach_point = BPF_TC_INGRESS);
 	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
@@ -345,7 +347,7 @@ static void test_tuntap(struct bpf_program *xdp_prog,
 
 	*test_pass = false;
 
-	ns = netns_new(TAP_NETNS, true);
+	ns = netns_new(nsname, true);
 	if (!ASSERT_OK_PTR(ns, "create and open ns"))
 		return;
 
@@ -396,6 +398,15 @@ static void test_tuntap(struct bpf_program *xdp_prog,
 	netns_free(ns);
 }
 
+static void test_tuntap(struct bpf_program *xdp_prog,
+			struct bpf_program *tc_prio_1_prog,
+			struct bpf_program *tc_prio_2_prog,
+			bool *test_pass)
+{
+	__test_tuntap(TAP_NETNS, xdp_prog, tc_prio_1_prog, tc_prio_2_prog,
+		      test_pass);
+}
+
 /* Write a packet to a tap dev and copy it to ingress of a dummy dev */
 static void test_tuntap_mirred(struct bpf_program *xdp_prog,
 			       struct bpf_program *tc_prog,
@@ -693,3 +704,61 @@ void test_xdp_context_lwt_encap(void)
 
 	test_xdp_meta__destroy(skel);
 }
+
+static bool is_map_empty(struct bpf_map *map)
+{
+	void *key;
+
+	return bpf_map_get_next_key(bpf_map__fd(map), NULL, &key) &&
+	       errno == ENOENT;
+}
+
+static void reset_skb_trace_test_state(struct test_xdp_meta *skel)
+{
+	int fd = bpf_map__fd(skel->maps.meta_map);
+	void *key;
+
+	while (!bpf_map_get_next_key(fd, NULL, &key))
+		bpf_map_delete_elem(fd, &key);
+
+	skel->bss->test_pass = false;
+	skel->bss->tracked_count = 0;
+	skel->bss->write_done = false;
+}
+
+static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
+{
+	struct bpf_link *link;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(link, "prog_attach"))
+		return;
+
+	__test_tuntap(SKB_TRACE_NETNS, NULL /* xdp */, skel->progs.tc_meta_write,
+		      skel->progs.tc_meta_read, &skel->bss->test_pass);
+
+	/* Wait for all tracked skbs to be freed */
+	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
+		usleep(10000);
+	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
+	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
+
+	bpf_link__destroy(link);
+}
+
+void test_skb_trace_basic(void)
+{
+	struct test_xdp_meta *skel = NULL;
+
+	skel = test_xdp_meta__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open and load skeleton"))
+		return;
+
+	if (test__start_subtest("write_read"))
+		test_skb_trace__tuntap(skel);
+
+	test_xdp_meta__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 08b03be0b891..2c841c7bd979 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -3,9 +3,11 @@
 
 #include <bpf/bpf_endian.h>
 #include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
 #include <errno.h>
 
 #include "bpf_kfuncs.h"
+#include "bpf_misc.h"
 #include "bpf_tracing_net.h"
 
 #define META_SIZE 32
@@ -689,4 +691,60 @@ int helper_skb_change_proto(struct __sk_buff *ctx)
 	return TC_ACT_SHOT;
 }
 
+struct {
+	__uint(type, BPF_MAP_TYPE_RHASH);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__uint(max_entries, 128);
+	__type(key, struct __sk_buff *);
+	__type(value, __u8[META_SIZE]);
+} meta_map SEC(".maps");
+
+bool write_done;
+int tracked_count;
+
+static void write_meta(struct __sk_buff *ctx, void *map)
+{
+	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
+		return;
+	if (bpf_trace_skb(ctx, 0))
+		return;
+	__sync_fetch_and_add(&tracked_count, 1);
+	write_done = true;
+}
+
+/* Stash test metadata in the meta_map, keyed by the skb address */
+SEC("tc")
+int tc_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return TC_ACT_SHOT;
+
+	write_meta(ctx, &meta_map);
+	return TC_ACT_UNSPEC;
+}
+
+/* Read test metadata stashed in the meta_map on the same hook */
+SEC("tc")
+int tc_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return TC_ACT_SHOT;
+	if (!check_metadata(meta_have))
+		return TC_ACT_SHOT;
+
+	test_pass = true;
+	return TC_ACT_UNSPEC;
+}
+
+SEC("tp_btf/skb_release")
+int BPF_PROG(skb_free, struct sk_buff *skb, void *location)
+{
+	if (!bpf_map_delete_elem(&meta_map, &skb))
+		__sync_fetch_and_sub(&tracked_count, 1);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

