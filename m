Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648286;
	b=wyebcOCJjqn7HmGPbGt1nCt2pS6c6jihhesyU0+zDMY5wiw5EDNBzWXFHqBOFhyp32dh
	 Qj+V4ov9apj6cmk4Nt9t81PAEiIntWVqNAb3B9ZCGeFNz/AydzYQSCTZGwqGr+plm4/56
	 ukD3OXwaBlE4OEZ5q+q/W/rCXcvsDy4LeOEMPA8hfvsz340oV1Fi6fVKKn/KHAEzCmqo1
	 s7kT4sEk39jNrrkjnVKC/xP12KwxXYEx+U9+6YHHCtGTc4U3DZuMX6MAZf+Ss6DKWJcDH
	 o5pouQ9L9NYx4Od2nJP0ezNu7FGRi8iOxbu+GXSOIK+Npmoh1mpAir7+6fnOv/TEy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZZ/5R3lqS2lRFFW89gjm37a9cgdrsHm86Efweo/lbcs=;
	b=NHAZFYt6OGdBsUOLk58UdOkEIfF3mO94mvqcJFhoFfK5XXoRhlgjnbx4T4xWS+5w3bfO
	 NlWEvTh6y5DIrTXXWOK66xm9wD52+dY6Wo/4Oz487VvwVxMQskULmEXrNHWXHQkfFg4pS
	 LlOgn40HRRGHtBNULVGu+4D5w1kp0+FtSFOMssl4EiqkQJSdMyB9pe0LQJWNqxL0ZNm1z
	 iwEuftL+sjZdgiE6sOpEzxqs+gySRvUU5bbL4ldJM6gVG7Nn857o/tc+lLav+0fVjoMsn
	 9x/nU8Vwb/v0yAGBXW7FIoh9GL0bxNnLQWB0OW/D9NcpmlQCIBZT41h6OGLtf/ZJlZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EsjDUzCg;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1920160A261B
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1920160A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EsjDUzCg
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso515384266b.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648284; x=1797253084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZ/5R3lqS2lRFFW89gjm37a9cgdrsHm86Efweo/lbcs=;
        b=EsjDUzCgT/8iiUTtrNuEwkEhsZE3y3UrEmb7s4eFlYSgatTy9Ca9+f0tTAOeHFykdj
         aQLUk+rK+HP12wG0xAxYyy13WKJPUxrdWy6bFzQc4W4/ll+fkXmfV6GKmPvCo7KLVNHc
         5i8UgPNLwodUSDT1lh4Nti6WGGMbFHb1FUlFDj9v0UVZGUiA8okbjZ2KcyjuNUvnqFu0
         GIpGAsqZRS2yI/zd0Vnv/rBzB+M6ZrnJBZldUIMFgIz2sQ83pgtgqF8493PYwSkAJywc
         oGrTzfsO/Jw1U/OV59al6J17lFz2lLbEp+UEp6jlXz+8Juj+RpLkAIt/zxzZdFeM/M2y
         1UhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648284; x=1797253084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ/5R3lqS2lRFFW89gjm37a9cgdrsHm86Efweo/lbcs=;
        b=d4Pp21j93g4xOdp/P4ihrXqLACgZwC6e3w0R7TfluFXp+VfvqbBGngbxUHnTdPBjVG
         Qmpc1fbORH9tQm+3BHAilYufZ4LBYJiVXM/YkCRKn7LKvMmgtcvoa5KavqcE8EshgEjy
         0v9tENAJil3IP7OR/toDpripI/OMo/60c2C+i7qClCBvexVy3fbSHVaSYLF0U9rUa4DM
         07v1LWKfY9vJakkquG6fwdQNaZwaiMFPa3qyHn+11gsxTmR4NV03dsLuBk+AN4GhapPY
         woe3P8MJrcFCaXhePEL16lKHlo/uUy0vwpcU6ZNCIiGuX7K/Wm38hpcKXRDPsYwY7GEU
         AHnA==
X-Gm-Message-State: AB4q+uE7k1n/bt5QaQASm1EsENkEwM0Z3Ugua9g/bMZ66wkb+gIMLkMd
	j900OBkY4l7X1khh4rEA4KLZTzZZuzVXrTZh1AY+O15SnS5s5D+lAYJiXbaPw8rmhKU=
X-Gm-Gg: AZFdTZe30CA9T7utKNZqEyqH8AnWFWQnbBEL3k2ZegqgYjTOMNJJOXAfhIvw18twvdV
	KsaA1yQYa11KtI/+rIltS4TLFStoG2/eqcCWFbstMzj0EauMRUYMRmwpOrsdJ3ChzdjqFBibINl
	IsVKFgu+j4+vqUVrPq7u28b6guzjY2vxHBYt+a80LeYvCm214EVZEC3U9x43yHuth3rbEEJilnz
	Uc8A41Y86MOrnvCLziJcETN2UW8BL3JgW7v1DqF92UNUhSAik7H3qaq6USWMJPtFi0wqC/ZgQTe
	nDqTOy10+3sdLiOzpmIcLJKLLKY+h1vrOfbiCpPJr0Zo9ib4j/w1Q+A9qT68nq0XeBALjmnaPPs
	50TZ2ChhluKsIrboRyx7BSY83LotUpkAmvOfcmQ8pBSABRX68Gtp/uf2jk8DmpDZ4U5Q3nOSdMS
	ow9IkWhcns0YGR61ejaWLJOojYCNwlRR8JciIzDWLLGqBKXAVBB7S/ryAwvK1KOUBsNdwMWktAM
	xurA5x9LaYcKo4TDsGaWfUklEtBCVsBt7HipJPdft5Kq8SXx+q5AA8lF1ZkqC85YBIbimm9lbVL
	toTFKILdWlL/eiYHLFWHBSEZGVFVaaL16PzjtG41yjOek8Wn8al5NhT6rkRRWnSwu4+Sv1/5sKW
	+VtsKo6s1Jp9Q9ZeNjVkevAdSkEnKRoQQw0w77rGshzA=
X-Received: by 2002:a05:6402:1cc9:b0:6b8:9727:7dda with SMTP id 4fb4d7f45d1cf-6bcc0615508mr5669974a12.6.1796648284613;
        Mon, 07 Dec 2026 04:58:04 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm421522466b.43.2026.12.07.04.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:04 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:47 +0100
Subject: [PATCH net-next v2 10/10] selftests/bpf: Test passing metadata to
 sk_skb stream verdict hook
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-10-2a3082d3420e@cloudflare.com>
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

Tag the packet with bpf_trace_skb() from TC on loopback and stash metadata
in a BPF map keyed by the skb address; the verdict program reads the entry
on skb delivery to a socket in the sockmap.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 98 ++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  | 16 ++++
 2 files changed, 114 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 90811cbe763f..7c68532be4dc 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -1643,6 +1643,102 @@ static void test_skb_trace__seg6local(struct test_xdp_meta *skel)
 	unlink(SEG6_PIN_PATH);
 }
 
+/*
+ * Test metadata passing across TC ingress -> sk_skb verdict hook.  TC ingress
+ * tags the skb on loopback; the verdict program reads the metadata stashed
+ * for it on skb delivery to a socket in the sockmap.
+ */
+static void test_skb_trace__sk_skb(struct test_xdp_meta *skel)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct bpf_link *verdict_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct sockaddr_in addr;
+	socklen_t addr_len = sizeof(addr);
+	struct netns_obj *ns = NULL;
+	char buf[TEST_PAYLOAD_LEN];
+	int c1, p1;
+	int map, zero = 0;
+	ssize_t n;
+	int ret;
+	int i;
+
+	reset_skb_trace_test_state(skel);
+
+	ns = netns_new("tc_to_sk_skb", true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		return;
+
+	tp_link = bpf_program__attach(skel->progs.skb_free);
+	if (!ASSERT_OK_PTR(tp_link, "tp_attach"))
+		goto cleanup_netns;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_tp;
+
+	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write_port);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	map = bpf_map_create(BPF_MAP_TYPE_SOCKMAP, NULL, sizeof(int),
+			     sizeof(int), 1, NULL);
+	if (!ASSERT_GE(map, 0, "bpf_map_create"))
+		goto cleanup_tc;
+
+	verdict_link = bpf_program__attach_sockmap(skel->progs.sk_skb_meta_read,
+						   map);
+	if (!ASSERT_OK_PTR(verdict_link, "attach_sockmap"))
+		goto cleanup_map;
+
+	if (!ASSERT_OK(create_pair(AF_INET, SOCK_STREAM, &c1, &p1), "create_pair"))
+		goto cleanup_verdict;
+
+	if (!ASSERT_OK(bpf_map_update_elem(map, &zero, &c1, BPF_NOEXIST), "map_update"))
+		goto cleanup_pair;
+
+	if (!ASSERT_OK(getsockname(c1, (struct sockaddr *)&addr, &addr_len),
+		       "getsockname"))
+		goto cleanup_pair;
+	skel->bss->target_port = addr.sin_port;
+
+	n = send(p1, test_payload, TEST_PAYLOAD_LEN, 0);
+	if (!ASSERT_EQ(n, TEST_PAYLOAD_LEN, "send"))
+		goto cleanup_pair;
+
+	n = recv_timeout(c1, buf, sizeof(buf), MSG_DONTWAIT, IO_TIMEOUT_SEC);
+	ASSERT_EQ(n, TEST_PAYLOAD_LEN, "recv");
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
+cleanup_pair:
+	close(c1);
+	close(p1);
+cleanup_verdict:
+	bpf_link__destroy(verdict_link);
+cleanup_map:
+	close(map);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1674,6 +1770,8 @@ void test_skb_trace_cross_hook(void)
 				    skel->progs.lwt_xmit_meta_write, "xmit", true);
 	if (test__start_subtest("tc_to_seg6local"))
 		test_skb_trace__seg6local(skel);
+	if (test__start_subtest("tc_to_sk_skb"))
+		test_skb_trace__sk_skb(skel);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index a21cf1ad73cd..e90bbf40445c 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -963,4 +963,20 @@ int seg6local_meta_read(struct __sk_buff *ctx)
 	return BPF_OK;
 }
 
+/* Read stashed metadata from sk_skb stream verdict hook */
+SEC("sk_skb/stream_verdict")
+int sk_skb_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return SK_PASS;
+	if (!check_metadata(meta_have))
+		return SK_PASS;
+
+	test_pass = true;
+	return SK_PASS;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

