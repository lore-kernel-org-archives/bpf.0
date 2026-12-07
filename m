Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648281;
	b=IocwV1iIIMCy0/W/jiPbXzdJiVGRnYG5AbtzDP89fNilcp7eLcGJMV719624DrXDUeoN
	 c/1wfbgU166wmXZjOe5DIeo9Uut9oo0JyhNU4d3E+vxjhfu7F1K+/OHQ6A5fRL0XAi6NM
	 g8MasTb6XopjNeM9DpN9FpB3JSLux9BfKZ4A426KNzAdQpeQNlVMQcKlRgawkVmtmGj7S
	 k5LI3J3K87qR3SUiWoIJjNmjvnf2ohkZVLTXu1vWSTFH0RC3OVi0TZ6oPZO+p2J93VsMu
	 KBpeG+2crj/YWC04NRjLf4OF+S0rRubEGuDwuve8tsWRQidoBD7sN4gQnDkM/jsWIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
	b=yrHrISk1gNVFYX47rhNmMW1j4jVV7SRHqihDZo2pFy13kXdCSMiBhe5VNEcZDanfdqD7
	 zehb5C4QmwV3sIHtr0qJssRzIjo0D02PBUp1xNbgFaoudJgSLBy7vA6NBb97mv376r1X0
	 gJmbtHGMTJjUyN9KsfvV8aGbrziDF2sqE3nK5xa81ccyNc2aWnQAaEKVrxXvsPtEvp1YO
	 FyaVLmlYV0GjDC7BVwCf7xGrntTNZGHELd6ZpVHsy+Dmr7c2MOOPGnzp3RuQlRtbEW58n
	 eqL7pF427YnsaQn9EsBdRKhihZLMMPBSLRnwY/EyBeDW1ZjUOe7CGsKy0C5qWGzxx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KN4NpfcI;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3624E606A68A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3624E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KN4NpfcI
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so538968066b.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648280; x=1797253080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
        b=KN4NpfcIGGp5lAaGr60rl8DGg9G9yETLLdNjVcLMmT4rwNTU7DEcrk23njYnz4zq4P
         Ui77QD0NybroRiFHxBXn0dnJ7mis3LKnwf1ZwUybmSyitjXs/RLQ12khldVm37T9uTL3
         GLb4dGscX/y+G9ZtzBZ/4Zv1xSQcfn9hwg7TFbOfpA9VJ9Q5V3lKG/bmY59YHwmg09fI
         1oyuJqJGva030PvBHKKPFxWU9yTD7TtfdvgCUnQIz7ZW/zEJGzJvP4ZbXSV8fgFt4g+H
         PxX5rBgN0ToR6269oSMewqm8QI5JkDkKtkUH+6JvM12xB1/p8F3Vtnn4nQtmhg7xs5kD
         biVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648280; x=1797253080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1th5I4DultPsbWiwPtkqEbVDx4p9F8/XokvJttNomlY=;
        b=JVM2tWHDD8Xqrip+Sst6pA/Tz5Q85hZvFuVesASPki8GfIVxp/BgXwHpX8FnbAQvE9
         hpVcpTacpska8POBe7r1XSYcQFtFlfjwC4+U5kD+/QIM/0CLaKKDo91EIV0SZsxfYAqS
         kK3sLQvBahbamCjRyy4hdPRXxXp04a3b2Et/pb59n/5rErH/goaAAxxhSS8Z0im93sqe
         5ZTL7IKrMseCvO+0b9tdkD4FaX7/uuLO4NPxLbJ4Wumova7VtWlt9vrj+nEPHGV961ev
         Y5dkZg4s29fL/ro4wBfKfZAf2nDD+DyFyqAfIJ/j4qjJsmXnNzLqS+qWfxQmY/8n5w9E
         86iQ==
X-Gm-Message-State: APuU4Z90JYO7zyciTGqednWiELKISPmPVS7QIf0yKLYZaTmU/FxuOp1V
	qbmCV9hehTfyJGxR0XmhvG9IYOEWE+A3gAsYlChlQVckouJQ/oqCEXX3OfrzfTrW/QA=
X-Gm-Gg: AZFdTZcW3XbaktAHgeGbeI6cHc2hKlcqzw+vjdvNzYRfPUXYHqG+cEOnrvhdehRYCYZ
	cYREzrw/oU1iXMAs70KduTxSOBtP5qjUqF0S/XRcXithUuP6xucFnVjh5Ddmwfyt0Y5PqauBAx8
	HpPGSklQJrNCwmD6LiZ+mZ1X1rp0i97YcWmG+adpCQtpfvypjOnMCiugLAa3Jpp3KJIZVcLnIjA
	QDfFJ5SKae0W1zh7oI/GYOzA20XHBp+Q/LZDk1Yho5Xr4h70MjGcMc+MavbiOE+WHEI49ueItVs
	97R1CEmpvn/kq5/6CsDOhzD/XrOq5nzc32JPYu8o0jXpgKvE2kLgIhsBfh4xGhto1FyBgOtQOBG
	C9TL+K5Wm9wKxDqnByC2FDivJ1vvhcBJthYp9JE+QdIINoUL4mOT0OfvsJeAHv8xqKS4Homk33v
	IbHs8wgY/R9A6tM28Lams2w2VAaEYLD8/6FnSrRB94cr5Rk9C2/SNoGW8Alv3aOfsHsNi+2OZ23
	SlHpXqB1E+hXOBMwlvTJpli1jtuZAxyiSUrhj2R4WlQwBR3I423Ay4zYJg7FcEv1CRbBDM1U7dL
	tlJksWgHiqgf0Z2muSFOEQEIyg1NJE7nWqU6d3XbU484g/bY3AxFFR0eD4mZvroRMJQ8oXP7yt4
	M+kelfCcUURpWm9+p0n7ecrutc3q9Yl9PTL7RT7SGMBsyFlLhVj7MKUfekOYjGjnG
X-Received: by 2002:a17:907:d402:b0:c4d:4be1:4197 with SMTP id a640c23a62f3a-c52626727e1mr676118266b.41.1796648279643;
        Mon, 07 Dec 2026 04:57:59 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm417440366b.82.2026.12.07.04.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:59 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:43 +0100
Subject: [PATCH net-next v2 06/10] selftests/bpf: Test passing metadata to
 kfree_skb tracepoint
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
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

Tag the skb at cgroup/skb egress, send UDP to a closed loopback port so the
packet is dropped, and read the stashed metadata back from a
tp_btf/kfree_skb program.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 86 ++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 43 +++++++++++
 2 files changed, 129 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 4d2ae0cb813c..8669753cf545 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -1190,6 +1190,90 @@ static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *
 	netns_free(ns);
 }
 
+/*
+ * Test skb_ext survival until skb free: cgroup/skb egress -> kfree_skb.
+ * Send UDP to a closed port. The packet is dropped, triggering kfree_skb.
+ */
+static void test_cgrp_egress_to_kfree_skb(struct test_xdp_meta *skel)
+{
+	struct sockaddr_in addr = {
+		.sin_family = AF_INET,
+		.sin_port = htons(4321),
+		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
+	};
+	struct bpf_link *cg_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct bpf_link *put_link = NULL;
+	struct netns_obj *ns = NULL;
+	int cgroup_fd = -1;
+	char buf[1];
+	int fd = -1;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	put_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(put_link, "put_attach"))
+		return;
+
+	cgroup_fd = test__join_cgroup("/cgrp_to_kfree");
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		goto cleanup;
+
+	ns = netns_new("cgrp_to_kfree", true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		goto cleanup;
+
+	cg_link = bpf_program__attach_cgroup(skel->progs.cgrp_meta_write,
+					     cgroup_fd);
+	if (!ASSERT_OK_PTR(cg_link, "attach_cgroup"))
+		goto cleanup;
+
+	tp_link = bpf_program__attach_trace(skel->progs.tp_kfree_meta_read);
+	if (!ASSERT_OK_PTR(tp_link, "attach_tp"))
+		goto cleanup;
+
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	if (!ASSERT_GE(fd, 0, "socket"))
+		goto cleanup;
+
+	ret = connect(fd, (void *)&addr, sizeof(addr));
+	if (!ASSERT_OK(ret, "connect"))
+		goto cleanup;
+
+	ret = send(fd, test_payload, TEST_PAYLOAD_LEN, 0);
+	if (!ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "send"))
+		goto cleanup;
+
+	/* Wait for ICMP error -- confirms the packet was freed */
+	ret = recv(fd, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(ret, -1, "recv"))
+		goto cleanup;
+	ASSERT_EQ(errno, ECONNREFUSED, "recv_econnrefused");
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
+cleanup:
+	if (fd >= 0)
+		close(fd);
+	bpf_link__destroy(tp_link);
+	bpf_link__destroy(cg_link);
+	bpf_link__destroy(put_link);
+	netns_free(ns);
+	if (cgroup_fd >= 0)
+		close(cgroup_fd);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1206,6 +1290,8 @@ void test_skb_trace_cross_hook(void)
 		test_skb_trace__tcp_ingress(skel, "tc_to_lsm", READER_LSM);
 	if (test__start_subtest("tc_to_skops"))
 		test_skb_trace__tcp_ingress(skel, "tc_to_skops", READER_SKOPS);
+	if (test__start_subtest("cgrp_egress_to_kfree_skb"))
+		test_cgrp_egress_to_kfree_skb(skel);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index dfaa181e1cb6..8fd45bbe5424 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -848,4 +848,47 @@ int sk_filter_meta_read(struct __sk_buff *ctx)
 	return ctx->len;
 }
 
+/* Write skb_ext from cgroup/skb egress */
+SEC("cgroup_skb/egress")
+int cgrp_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return 1;
+
+	write_meta(ctx, &meta_map);
+
+	return 1;
+}
+
+bool write_once_done;
+
+/* Write skb_ext from cgroup/skb egress -- only the first matching packet */
+SEC("cgroup_skb/egress")
+int cgrp_meta_write_once(struct __sk_buff *ctx)
+{
+	if (write_once_done || !is_test_packet_tc(ctx))
+		return 1;
+
+	write_meta(ctx, &meta_map);
+	write_once_done = true;
+
+	return 1;
+}
+
+/* Read skb_ext from tp_btf/kfree_skb -- tests survival until skb free */
+SEC("tp_btf/kfree_skb")
+int BPF_PROG(tp_kfree_meta_read, struct sk_buff *skb)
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
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

