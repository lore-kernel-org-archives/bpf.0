Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648280;
	b=jZNuUGDO2/4hbySR1Z75dEcIFADpUPP7Sg7S70Tzpfkbj094KaN/y/crMvh1yWjMkCyE
	 iwJHcTKvhJONUu/18N5PjzqfdpIJWRGz4f90al+M+3TKy2MLnAcCFyTEfmPF3SLG7Z6sV
	 acbio9/K2rXIqyqPM2aR8h70mTdrZ4hvsn2oawbXq7yAUh+MJZrlq6BM/VQBLNGbAfRR6
	 S1tMi56hKvc35VwIOryFmxO+j7oEanv1HxRyfUdMrjWQL1p/sfpgBESX8iYON1O7hj31s
	 f9N0GrQZvMbPI5JMb8+cMKRCwocS8Qy8EAt2q5403k6vNsY6bAXOA0B08XyD3tAZlow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
	b=Rdjnk9JewDfWWI5zH3t8Hs9lI4TjJCvnoLHI5gY5r8Ta+jCP3Eq+Y6FemcbdH9NIIUcB
	 KBpNXxIN11xRTn3shN2GiibU25qE8G5u1d9lcQ+J7rqNKQ4EZg/8fomcGOk2ydfmRX58O
	 2oUzwCGGdllw/a/xS0B1GtRpRhxg+H+tEBwy5V9ept2HfwdAzcr2ITRScIAxehNqaNZfZ
	 ZWByZw8oFoOQxkyyJpb07idm1T2xbqcTTNplCD88TzaWFEoqP/18bVDc25GN+uOQV0E5J
	 FER8jVFyoqT+gHKUZczabM/rHNIK00U6EjUkDvfVT4Grq/rc8thfrOlp76eq/aiQGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=DM00w8VH;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6EB606A336
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=DM00w8VH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so3856213a12.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648278; x=1797253078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
        b=DM00w8VHX8jrsG9bFkzv9z0IYQTsCIC43uf+PPpbAL06m/XKY6BykUt0ddhrwuCqtj
         +03jnG/FSoomgkqd+jENeLI1IsNlaeUUDWIH6xjMZNUcMPK00th056yEtkdDIKCXRSAM
         dKaRVhj3mVKuIkKxJgF13KfeJP++ZPkU8OwbZ8aqN6mlvauZo0v8/VuqHS4tEGshomnU
         cTsmv0/1StKIQt8JGAPvPDmozvgB97ihPm+Q54ufXyY69Aer+dpm48FYYaq2WFcIXSqQ
         f7dGTNsD7QbV3dQMoWSi78vetr4k0fuX/z6sSPrqSfJqnNm2hDgNYVyXNmgGbzpItRj9
         lIJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648278; x=1797253078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZy/QUK4Sx8I6hw+A0VQS22iilXjx6ypsBQupMBltvA=;
        b=Whew/0xbt5d4UizIfHc73GI9aQlQ1VkVuCtCjx9hwj3rGsTx6wQO8W6z0hDnd1fBh7
         kwjw27HTnmb//TCdNVf5Xs4oxnluo7L6TCuUtMEI0H5EsCsnP2F3Hw6LowNiR6Ko485r
         hfVSXIt2LUAUxZEL17rRUIJ+9x8IomYdWgtD0ZVCTMpF4Rn8SxDO68MOdZo7L6/cynor
         psQjdwUrD0a/sVy+YnxY8TyV1QF9O1kwTF9PTKD7GRJMGVQyglbpgQpRoONQF/ue1bMH
         3CQAXJpz6paWnd+7PiFfgyZY0n792cR1BdnNWl8c41d5LRxmUuEEpTZSzQMVKpt8H+Ou
         3tfA==
X-Gm-Message-State: APuU4Z9D7eChdbaqBPWl8zjW/7WX00eAS3gBNe+rc6xe6nt8ammaqWSx
	t2MyyeWQeX/eFXBmf39KVdN1yl9rBWXCg0dEl+bByi1UkmIoSaMdhmv1O5Y2uBXbzHU=
X-Gm-Gg: AZFdTZdhcWus5LcNOAUqmjMRsq2zCvFrwmdYdlvRP0ewDshbmjbYO0EdQxHYtcqT2mv
	s21BdsszUAafGwhtRs7LgiUGre6D10QDr70gcc7Du60XnyO27aVIg1OK9nMErmzGLE2K0iZv712
	he5JajGojjOeIXNKASk7VxXLuP/SRt6PBCJs56UEsDFXc4FbFcrR+6hJ9pNqfQk5o108bDF02ZZ
	wX3x0084C9Eg7xey0fqQDLObXkzwC6TqlHjU0lq3YY05iMmFufVlFHdxh20PGK4oQIRyWqZwqWx
	3N9Q9PTFiFr5Gy2CWAfKYCYAARa57ZViRUv4Idm0vTsxN3dgcsCmu6KIdcsY+OlscWv+UK5XBPV
	9VjnhKRxsgOtSc5OG73g+F0ODmKa9+7TMkrUtAw4eWgMDmwQMjdOk5Cwfue7YF8Iw+6oGLJlPAe
	DA4yEjqVWAUtWvqUl3fbkdnEaoDIGXcqEQb2DVvQ+SPBeqzdOVhrgXXH9Ubmm5EFecg/PDr7AwY
	XYRDXbZ/aX0dJ+aHJhZQAr6WeQALdqeACcp7fqJ/LjjmslvYVWg8zoTXwUdKGUJ5TRgsUmkmA4U
	IK8vv8z4jun8UIUFImc/idjbsx7QG7XA8cSyfnsy55cQlfCrcfAC0UsnILpygogueIOVGB2EMfw
	UbY90NJGKWHUJ5OP0OJmArP3G3ksWZyc8ehJQgBJDgg2v
X-Received: by 2002:a17:907:2d13:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c5553ccab6cmr240828166b.38.1796648278477;
        Mon, 07 Dec 2026 04:57:58 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm424586966b.13.2026.12.07.04.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:58 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:42 +0100
Subject: [PATCH net-next v2 05/10] selftests/bpf: Test passing metadata to
 sock_ops and LSM hooks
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-5-2a3082d3420e@cloudflare.com>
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

Extend metadata cross-hook coverage to the TCP ingress path: attach a TC
ingress program on loopback that tags the skb with bpf_trace_skb(), and
read the stashed metadata back from a sock_ops program
(BPF_SOCK_OPS_PASSIVE_ESTABLISHED_CB, reaching the skb via
bpf_sock_ops_kern->skb) and from the LSM inet_conn_established hook.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../selftests/bpf/prog_tests/socket_helpers.h      |   1 +
 .../bpf/prog_tests/xdp_context_test_run.c          | 113 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  68 +++++++++++++
 3 files changed, 182 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
index 4a570998612d..1ed38628e431 100644
--- a/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
+++ b/tools/testing/selftests/bpf/prog_tests/socket_helpers.h
@@ -3,6 +3,7 @@
 #ifndef __SOCKET_HELPERS__
 #define __SOCKET_HELPERS__
 
+#include <error.h>
 #include <sys/un.h>
 #include <linux/vm_sockets.h>
 
diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index aa1935af1045..4d2ae0cb813c 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -3,6 +3,7 @@
 #include <network_helpers.h>
 #include <linux/ipv6.h>
 #include <arpa/inet.h>
+#include "socket_helpers.h"
 #include "test_xdp_context_test_run.skel.h"
 #include "test_xdp_meta.skel.h"
 
@@ -1081,6 +1082,114 @@ static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
 	netns_free(ns);
 }
 
+enum tcp_reader_type {
+	READER_SKOPS,
+	READER_LSM,
+};
+
+/* Test metadata passing across TC ingress -> TCP reader hook */
+static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *name,
+					enum tcp_reader_type reader)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct bpf_link *reader_link = NULL, *copy_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int cgroup_fd;
+	int client_fd;
+	int conn_fd;
+	int port;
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
+	cgroup_fd = test__join_cgroup("/skb_ext_tcp");
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		goto cleanup_tp;
+
+	server_fd = start_server(AF_INET, SOCK_STREAM, "127.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_cgroup;
+
+	port = get_socket_local_port(server_fd);
+	if (!ASSERT_GE(port, 0, "get_port"))
+		goto cleanup_server;
+
+	skel->bss->target_port = port;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_server;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write_port);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	switch (reader) {
+	case READER_SKOPS:
+		reader_link = bpf_program__attach_cgroup(skel->progs.skops_meta_read,
+							 cgroup_fd);
+		if (!ASSERT_OK_PTR(reader_link, "attach_skops"))
+			goto cleanup_reader;
+		break;
+	case READER_LSM:
+		reader_link = bpf_program__attach_lsm(skel->progs.lsm_meta_read);
+		if (!ASSERT_OK_PTR(reader_link, "attach_lsm"))
+			goto cleanup_reader;
+		break;
+	}
+
+	client_fd = connect_to_fd(server_fd, 0);
+	if (!ASSERT_GE(client_fd, 0, "connect"))
+		goto cleanup_reader;
+
+	conn_fd = accept(server_fd, NULL, NULL);
+	if (!ASSERT_GE(conn_fd, 0, "accept"))
+		goto cleanup_client;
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
+	close(conn_fd);
+cleanup_client:
+	close(client_fd);
+cleanup_reader:
+	bpf_link__destroy(copy_link);
+	bpf_link__destroy(reader_link);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_cgroup:
+	close(cgroup_fd);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1093,6 +1202,10 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__udp(skel, "tc_to_cgrp_ingress", READER_CGRP_SKB);
 	if (test__start_subtest("tc_to_sk_filter"))
 		test_skb_trace__udp(skel, "tc_to_sk_filter", READER_SK_FILTER);
+	if (test__start_subtest("tc_to_lsm"))
+		test_skb_trace__tcp_ingress(skel, "tc_to_lsm", READER_LSM);
+	if (test__start_subtest("tc_to_skops"))
+		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index cb0fb53d9a30..dfaa181e1cb6 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -763,6 +763,74 @@ int cgrp_meta_read(struct __sk_buff *ctx)
 	return 1;
 }
 
+__be16 target_port;
+
+#define TCPV4_HDR_OFF	(sizeof(struct ethhdr) + sizeof(struct iphdr))
+#define TCPV4_SPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, source))
+#define TCPV4_DPORT_OFF	(TCPV4_HDR_OFF + offsetof(struct tcphdr, dest))
+
+/* Write metadata on TCP packets to/from target_port */
+SEC("tc")
+int tc_meta_write_port(struct __sk_buff *ctx)
+{
+	__be16 sport, dport;
+
+	if (ctx->protocol != __bpf_constant_htons(ETH_P_IP))
+		return TC_ACT_UNSPEC;
+	if (bpf_skb_load_bytes(ctx, TCPV4_SPORT_OFF, &sport, sizeof(sport)))
+		return TC_ACT_UNSPEC;
+	if (bpf_skb_load_bytes(ctx, TCPV4_DPORT_OFF, &dport, sizeof(dport)))
+		return TC_ACT_UNSPEC;
+	if (sport != target_port && dport != target_port)
+		return TC_ACT_UNSPEC;
+
+	write_meta(ctx, &meta_map);
+
+	return TC_ACT_UNSPEC;
+}
+
+/* Read stashed metadata from sock_ops passive established hook */
+SEC("sockops")
+int skops_meta_read(struct bpf_sock_ops *ctx)
+{
+	struct bpf_sock_ops_kern *kctx;
+	struct sk_buff *skb;
+	__u8 *meta_have;
+
+	if (ctx->op != BPF_SOCK_OPS_PASSIVE_ESTABLISHED_CB)
+		return 1;
+
+	kctx = bpf_cast_to_kern_ctx(ctx);
+	skb = kctx->skb;
+	if (!skb)
+		return 1;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return 1;
+	if (!check_metadata(meta_have))
+		return 1;
+
+	test_pass = true;
+	return 1;
+}
+
+/* Read stashed metadata from LSM inet_conn_established hook */
+SEC("lsm/inet_conn_established")
+int BPF_PROG(lsm_meta_read, struct sock *sk, struct sk_buff *skb)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &skb);
+	if (!meta_have)
+		return 0;
+	if (!check_metadata(meta_have))
+		return 0;
+
+	test_pass = true;
+	return 0;
+}
+
 /* Read skb_ext from socket filter -- tests TC -> sk_filter path */
 SEC("socket")
 int sk_filter_meta_read(struct __sk_buff *ctx)

-- 
2.43.0

