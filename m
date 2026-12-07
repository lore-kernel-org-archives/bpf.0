Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648283;
	b=WF39YFMGevMfqkb+9FH7Ii1O816tjwWsZNs3iin2McMtkHzL/u1Y1YqmrhgU4NHXhRJw
	 OCWDrnFQ04LIUkS3B1l8M11qQobznyxGCEOmifOTvKJCnhOc9cfFPUQ5C0I75ISWfflIH
	 K8AG6yZJS8WgqgSGh5NxZ/hczCv6u7YZFuKKV34egU/TIKibniDnNpsS8NrUhmJUVxVgv
	 nMKKA7+KpqZWdCPznNpA1GtRKKc2P2EDTw4FeubJJ+fcifN9l1W0099ZZfPgt67zrtN6q
	 ad/vhzyu7x0jRvIw6ILmQk3ofGbW5fkgMD/ldwUuFEquwV/9tPS0U48khnmoRznhusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
	b=kQj2ERL80FNgLhvbjsZ271GvP7gvVeE+DIexwjd8RJUB2pwbwFC1PjlHH9Q0xNt586od
	 ygmdOsAmRkpkrq8FTYf5pAUYimuvGj/b7eVLTF2kZiTdZoh8YVPMzw+u8klaUqBooIzj8
	 yRH3mcfJsTcdZbpWspcOo+WdePtdOVbfmMHu/Aa/ZWova28Bz5mRydiWvTLLLwcbtjnHu
	 hARM10hBo9PxdC/+UNG1tqF0tGOB3+vO3etf1HirZ+9c+UfmMv8uOK6WV2FuvQnYrbYqm
	 0/RQsAvTLhre5qavFw9CvHGjE6x2jZM8t1g8MWV4RiGjvjAyO4icrMN7KkFnDMxj9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yrs9mnrK;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61920606A68A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61920606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Yrs9mnrK
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so4740552a12.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648281; x=1797253081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
        b=Yrs9mnrK3ajXJZwCIRv1xTpBu67JS5QEXR8BLs1odjt9yb47pQofzw8sP87eLn1Ojx
         7A6M74Zck6SpQqBSrgjZHETfG+yC1TKcFHmLzyE3GjEoFHtIhHMPVniEfF4hZU0yG+b2
         Q2iHr+IpljDNjbXa4Pgg/qLd794EZXLo7W9c12lgm+TdaJJsl6tJqSYjNqq5SryQn+X4
         5K5/4ij0NnPcADA+2zm2Jn/t6CnOtH9koHkHeZtt/7WFNbnL6o/9ouDGhFF7ChOVc91R
         xKej4Bn4I6r1WLawEDKuHQ5prTY7diGIGLcWzO2a3NYNRkyYniT+7Z0jI256KgAr5gxC
         U4Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648281; x=1797253081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFeEUZU9zBZOe7LhTNJNb4jZNkY/CYpAPZONqUIELaA=;
        b=DtrrvlXS88t/T/UXsNWPk/s3IQI0sYGGm9UV9NDjSpZszIig7PhOVLNRRPwXFZesCI
         ALYnGkQPk9VtYZs509ZjSnVlCBgtXSmLYHsp2Tf8OXVMuani4kN/+k1tX2DIJGZD4WB8
         aFHw5YOFCZl6MrLFj/q9/5iBUOa8gXOPuMQ11U/xpWl4AmOEuUYJ3czZksi8Ia/WPE2u
         A3kW+cEnUJpKTt8ZfsKyi9scX9J19hvLSFY0M/NwShi9pqhU155L4tJ5Narh28X/yszX
         2u1BPZ82lv2aWBVV/z+K8IXlQZLtOXbWt73vgfIGBRYkpw0phQSbPaipObjkbevu+/19
         t7Fw==
X-Gm-Message-State: AB4q+uES/817IByjaRKjDJYgZUUFGcDji41jUFyRIVfyyRSAcBbbu4SW
	yw9jqmAGkT2l2seQMAPCxLcGT9Qbfq0LE7WyW59MK6AgHED9CoYGNqi/Ix0C53wNT9I=
X-Gm-Gg: AZFdTZcsFKMoodTkPTW3M7yW3xnfdBwO15PPtn3bMTmeBU0oNjLnC/T6vdUDjie7ZCy
	3LYfBVnq3hKYULO28aRYokTgW9QUFCoRVBnym1EEDTLSUpQH1Ex0kisyUmdmhG37JSfGMlIa6Gx
	8M0EtnAsbYbOGsxjSVe9ly+Pn/XGpWKabbNznAz/WHolxoQyKi+UMc9WwQgA5rhgVpBgadFcjr6
	2qIRdh2fkniD2HcqAG4pdYQxLMcf+BIPI1pLT43u73p1Byfo4PYBRgTHr0nCebEfoLYcdeJchkz
	5/PdEHzh0nCrURWY2IKcOD4nwT7YCKdE8+6VCsXChEd2zKE/rdQW1f54mCkv2sA9DHpK59Y8wyB
	bldoPis0oW/lLA7Vwk6e+ycSBt7ThjR5s3yvKK7jDcuxjozdVPFfcCcFKAqhQogr17WJupO70ZD
	/JDS5MtQ8pWXng9JZhpXzf1oZapPRLTTnOmZXUPw69UmOG/TzFbqlcFbp6SFmr/WRPF2afE0xwR
	p4OhPd4vsKapXBpbR8e14RhKO+zn+OZ9EKrS7aNp0GH5new7lS77fLxQCUAK5n7aEtUQg1y0H0F
	VI7r7EHKQGrpBHUt1gG1Qy1ijRs4NxSb0SjlTSOw6qkR2N7bEp45ohr/y95X4Gy3Z6I6IZ8bXl3
	8vtraoI8mPQpudrcAICSNzmorluqxdI5ux5UpglnYyvVUx0HxOVU988TJkAyTvPyV
X-Received: by 2002:a05:6402:c745:b0:6b5:4baf:ad96 with SMTP id 4fb4d7f45d1cf-6bcc1f2a94amr5300046a12.17.1796648280890;
        Mon, 07 Dec 2026 04:58:00 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm3315069a12.31.2026.12.07.04.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:00 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:44 +0100
Subject: [PATCH net-next v2 07/10] selftests/bpf: Test passing metadata to
 netfilter hook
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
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

Add a TC -> netfilter cross-hook test for the metadata stash. A TC ingress
program tags the skb on loopback, and a netfilter program at
NF_INET_LOCAL_IN reads the stashed metadata.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 75 ++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 21 ++++++
 2 files changed, 96 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 8669753cf545..8ec4544586af 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -2,6 +2,7 @@
 #include <test_progs.h>
 #include <network_helpers.h>
 #include <linux/ipv6.h>
+#include <linux/netfilter.h>
 #include <arpa/inet.h>
 #include "socket_helpers.h"
 #include "test_xdp_context_test_run.skel.h"
@@ -1274,6 +1275,78 @@ static void test_cgrp_egress_to_kfree_skb(struct test_xdp_meta *skel)
 		close(cgroup_fd);
 }
 
+/* Test metadata passing across TC ingress -> netfilter hook */
+static void test_skb_trace__nf(struct test_xdp_meta *skel, const char *name)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	LIBBPF_OPTS(bpf_netfilter_opts, nf_opts,
+		    .pf = NFPROTO_IPV4,
+		    .hooknum = NF_INET_LOCAL_IN,
+		    .priority = 1);
+	struct bpf_link *reader_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	ns = netns_new(name, true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		return;
+
+	tp_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(tp_link, "tp_attach"))
+		goto cleanup_netns;
+
+	server_fd = start_server(AF_INET, SOCK_DGRAM, "127.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_tp;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_server;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	reader_link = bpf_program__attach_netfilter(skel->progs.nf_meta_read,
+						    &nf_opts);
+	if (!ASSERT_OK_PTR(reader_link, "attach_nf"))
+		goto cleanup_tc;
+
+	if (send_loopback_udp(server_fd))
+		goto cleanup_reader;
+
+	/* Poll every 10 msec up to 1 sec */
+	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
+		usleep(10000);
+	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
+
+	/* Wait for all tracked skbs to be freed */
+	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
+		usleep(10000);
+	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
+	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
+
+cleanup_reader:
+	bpf_link__destroy(reader_link);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1292,6 +1365,8 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
 	if (test__start_subtest("cgrp_egress_to_kfree_skb"))
 		test_cgrp_egress_to_kfree_skb(skel);
+	if (test__start_subtest("tc_to_nf"))
+		test_skb_trace__nf(skel, "tc_to_nf");
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 8fd45bbe5424..27f3039de36f 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -891,4 +891,25 @@ int BPF_PROG(tp_kfree_meta_read, struct sk_buff *skb)
 	return 0;
 }
 
+#define NF_ACCEPT 1
+
+SEC("netfilter")
+int nf_meta_read(struct bpf_nf_ctx *ctx)
+{
+	struct __sk_buff *skb = (struct __sk_buff *)ctx->skb;
+	__u8 *meta_have;
+
+	if (!skb)
+		return NF_ACCEPT;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return NF_ACCEPT;
+	if (!check_metadata(meta_have))
+		return NF_ACCEPT;
+
+	test_pass = true;
+	return NF_ACCEPT;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

