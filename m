Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648284;
	b=gthJq4bIVDe9lrT0eNidbArqia0qPDnxQX7+uAc0bvYWKJtQXI7qmmUMJg8wLbf1w/QQ
	 mdYITFeVT+y5Wz5pMihL5rUcG44re8fWvDz/MxG2xEt2673OruEVjo6yfg86kTzh/YLVc
	 oX+Rx0VF7eYok+YAuNi1wbrEYlns71zVp0XAkojLEyALtYyAj4SzvXw2pb+SKGeaeJVyp
	 mnR2PxgWhDEkcS85vxeZy6ePSBf9NsEvRbnaWws36lYLdib3JRsbyec8d3s2Ul7x5oJIR
	 YVtv8CIrMOO0vfPaw+5cufyRbRybb35Rjpu7om9GENo4bGnnOFzKCVCRhrejuv/YLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=leBqBswNfSMeUL9VP+Gd9hYKYTnRG/3Cntc5u5G3IH8=;
	b=VuuFgEwnE4CCgz1lG2enSRLHzUGA9r/Xm7ykWeJC5U1uf4p9uqkVWXusDo+yE91gutLU
	 1vCzGp91WIK3dYcGIUk4m71W3Ledxhx1KfnzkAMmVOX75aS/wvhQwUEr0fR0Pits3qCnD
	 mn0uTq9ufmuXgeggISqRjuQtpTIVwfgze2ZgT9HN1CpIsB162En2FT893U1YQQ+imIaG/
	 XR26HmEOyPo0phIK47GSFd6idYH19m6Dnxa2mnvXA/xkQMkeNC2R4oBpBSUYy3NLaCy9b
	 U02uwsWkKRZHKg47uP47bokS366wY74CaKN5ntLaZJTzVSy0fNNF4126Ea6C3Uf65gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ZOeFGeYT;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADECC606A6BB
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADECC606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ZOeFGeYT
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5329af5fa7so283523666b.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648282; x=1797253082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leBqBswNfSMeUL9VP+Gd9hYKYTnRG/3Cntc5u5G3IH8=;
        b=ZOeFGeYTxO4alx53kZROzdthMPoIR3mrN9546TSRelYuB4n4zYsSWpiv7o2it5ytaD
         dW84az3OJVzbOJzQGiYSjoS2UCrObg0PP3yTYP95vvFquSThnHPoMvEKk3NIKarU4QW6
         Mb2iv3gxEbZmImj21xorQutnsci4fdsXTxBPKqkOpCczJHt3pdkcGo3rMrronJ5ziMs2
         oLJvAXda6tYVSOaVbNWhmlZ8MY/ru3XlyxmDn5VtZr6Tx8VoyZjTDeYUmNAAyYd31gdt
         Xrkz14dwTZyOSXa5O/bFPnFIfhKJe7JyRGvEXlaD2I6DfC9cymhjgFdE8NvVbLA0ytg4
         Sasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648282; x=1797253082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leBqBswNfSMeUL9VP+Gd9hYKYTnRG/3Cntc5u5G3IH8=;
        b=fEpaUpJGD6hlgLLHIUGANXYLz773v1RBgbbvo8B6EvROeYBYq6EAn6PLb2qeULuvR3
         pwDiP5rWVfA2VkspqeemvSTe5QDTJYVegx/LGeC7WsCwp5zqYKujH5Rwt4Mf6oJOO7P1
         KiaFI5JyQoZOFpQqUGD/1u7behXZkVbFHLGcMTNXj83Lu6hPb53/SqZEtvTIkm3DieNU
         29SoK4TF3Eslfm14KFjKj3yD1EYhDzKZWqqe3tne4abKENwk+903TUTg6ZKHYfORMW+N
         grGnGApj30Ve8kMpvP5ZVC4KJ+9Fk1bFGOmla8YlegyVheiJwnAkcYvmVxa6KFsXBwdK
         3Jzw==
X-Gm-Message-State: APuU4Z+3Jj0JQ/klofoYEqdSgwzaTY3x2rjNEISDuVvPw85MngMAq+aD
	xpJaEhsC8A4FfORilkZjVKh4tua1/hZ64Lq+RgQDbUXdsiZEUbFbs4BTjawxjZYW67o=
X-Gm-Gg: AZFdTZcB4ZDXr38Eyz8ehDgE0po55bw/oAj3LAN6YJDjZlTMsbVvoecGvt+AOY6L24f
	3mAZmzEqEf4VQgX+wLF/nYW+bN1/Zljv4HIBiBAQEz+rvglpMHR188QIzSTuo5B+AJanQzgiKC+
	KIiNjTOElM7FEF2lzRMEdwoDyyC39riZU+PxIFzFLKjWG3+6OjVnFErXJ+ZFoxZgYP5VIttQwqn
	+bnoeQIe1i324xB2mvjslMpA/MwA/1gG53/l1G2kcviJBbbyjYkqNbSqNSMuBO57AsThEIOPpgT
	67JltPj/M5waG4cO0WrMDEcIJTpbkMPPWvHDG7EwH6TSxvtM88frGbDf7+5OKhUFOMJoOZaMfcM
	lNNNsE4zPjuTP7T5UuIgZwCsiZjsLiEpQuSuxdOmVrbsTE6/rUb95BNZsdEFK5zKE+CWjPJVyu/
	yt6jPTG7KXtoztxnpKVlwDEHHohIa0GjVlC3r/3ddqsLgK+sgQKjpfab7LbhcfgXGMncQJHlMI1
	QlJPmYPixvJRXWhHZel/fjllUYYxT/UxZz2yyAW7Wfk7jmoZ8YlpErztJyMfFK/TchJz+z82KwS
	asOk/HFjISIbU/q58YYODWYLHrzDw5GNW26VRSYT/kZy1cjurKsljuQEAg5Fdes5djN+0oZjGQI
	msUQhdsmH8YZ0WU9PYmpdtdj7l8QoQE89wY17y+6HkDEr
X-Received: by 2002:a17:907:3ea1:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c5261a3b450mr637018666b.6.1796648282132;
        Mon, 07 Dec 2026 04:58:02 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm425580666b.23.2026.12.07.04.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:01 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:45 +0100
Subject: [PATCH net-next v2 08/10] selftests/bpf: Test passing metadata
 to/from LWT hooks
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-8-2a3082d3420e@cloudflare.com>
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

Add cross-hook tests for the metadata stash covering all generic LWT
program types. For lwt_in, a TC ingress program tags the skb on loopback
and the LWT program reads the stashed metadata. For lwt_out and lwt_xmit,
the LWT programs tag the skb on the output path and a TC ingress program
reads the metadata back after loopback.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 118 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  35 ++++++
 2 files changed, 153 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index 8ec4544586af..f722f91aaf20 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -1347,6 +1347,115 @@ static void test_skb_trace__nf(struct test_xdp_meta *skel, const char *name)
 	netns_free(ns);
 }
 
+#define LWT_EXT_PIN_PATH "/sys/fs/bpf/skb_trace_lwt"
+
+/*
+ * Test metadata passing across LWT hooks on loopback.
+ *
+ * @lwt_prog:  BPF program to pin and attach via ip route encap
+ * @encap_dir: "in", "out", or "xmit"
+ * @writer:    true if lwt_prog tags the skb (reader on TC ingress),
+ *             false if lwt_prog reads the metadata (writer on TC ingress)
+ */
+static void test_skb_trace__lwt(struct test_xdp_meta *skel, const char *name,
+				struct bpf_program *lwt_prog,
+				const char *encap_dir, bool writer)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct sockaddr_in addr = {
+		.sin_family = AF_INET,
+	};
+	struct bpf_program *tc_prog;
+	struct bpf_link *tp_link = NULL;
+	char buf[TEST_PAYLOAD_LEN];
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int fd;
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
+	unlink(LWT_EXT_PIN_PATH);
+	ret = bpf_program__pin(lwt_prog, LWT_EXT_PIN_PATH);
+	if (!ASSERT_OK(ret, "pin lwt"))
+		goto cleanup_tp;
+
+	SYS(cleanup_pin, "ip addr add 10.0.0.1/32 dev lo");
+	SYS(cleanup_pin, "ip route replace table local local 10.0.0.1 "
+	     "encap bpf %s pinned " LWT_EXT_PIN_PATH " dev lo",
+	     encap_dir);
+
+	server_fd = start_server(AF_INET, SOCK_DGRAM, "10.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_pin;
+
+	ret = bpf_tc_hook_create(&tc_hook);
+	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
+		goto cleanup_server;
+
+	/* When LWT writes, TC ingress reads; when LWT reads, TC ingress writes */
+	tc_prog = writer ? skel->progs.tc_meta_read
+			 : skel->progs.tc_meta_write;
+	tc_opts.prog_fd = bpf_program__fd(tc_prog);
+	ret = bpf_tc_attach(&tc_hook, &tc_opts);
+	if (!ASSERT_OK(ret, "bpf_tc_attach"))
+		goto cleanup_tc;
+
+	port = get_socket_local_port(server_fd);
+	if (!ASSERT_GE(port, 0, "get_port"))
+		goto cleanup_tc;
+
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	if (!ASSERT_GE(fd, 0, "socket"))
+		goto cleanup_tc;
+
+	inet_pton(AF_INET, "10.0.0.1", &addr.sin_addr);
+	addr.sin_port = port;
+	ret = sendto(fd, test_payload, TEST_PAYLOAD_LEN, 0,
+		     (void *)&addr, sizeof(addr));
+	if (!ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "sendto"))
+		goto cleanup_fd;
+	ret = recvfrom(server_fd, buf, sizeof(buf), 0, NULL, NULL);
+	ASSERT_EQ(ret, TEST_PAYLOAD_LEN, "recvfrom");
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
+cleanup_fd:
+	close(fd);
+cleanup_tc:
+	bpf_tc_hook_destroy(&tc_hook);
+cleanup_server:
+	close(server_fd);
+cleanup_pin:
+	unlink(LWT_EXT_PIN_PATH);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
 void test_skb_trace_cross_hook(void)
 {
 	struct test_xdp_meta *skel = NULL;
@@ -1367,6 +1476,15 @@ void test_skb_trace_cross_hook(void)
 		test_cgrp_egress_to_kfree_skb(skel);
 	if (test__start_subtest("tc_to_nf"))
 		test_skb_trace__nf(skel, "tc_to_nf");
+	if (test__start_subtest("tc_to_lwt_in"))
+		test_skb_trace__lwt(skel, "tc_to_lwt_in",
+				    skel->progs.lwt_in_meta_read, "in", false);
+	if (test__start_subtest("lwt_out_to_tc"))
+		test_skb_trace__lwt(skel, "lwt_out_to_tc",
+				    skel->progs.lwt_out_meta_write, "out", true);
+	if (test__start_subtest("lwt_xmit_to_tc"))
+		test_skb_trace__lwt(skel, "lwt_xmit_to_tc",
+				    skel->progs.lwt_xmit_meta_write, "xmit", true);
 
 	test_xdp_meta__destroy(skel);
 }
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 27f3039de36f..5c7ff7464ecd 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -912,4 +912,39 @@ int nf_meta_read(struct bpf_nf_ctx *ctx)
 	return NF_ACCEPT;
 }
 
+SEC("lwt_in")
+int lwt_in_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return BPF_OK;
+	if (!check_metadata(meta_have))
+		return BPF_OK;
+
+	test_pass = true;
+	return BPF_OK;
+}
+
+SEC("lwt_out")
+int lwt_out_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return BPF_OK;
+	write_meta(ctx, &meta_map);
+
+	return BPF_OK;
+}
+
+SEC("lwt_xmit")
+int lwt_xmit_meta_write(struct __sk_buff *ctx)
+{
+	if (!is_test_packet_tc(ctx))
+		return BPF_OK;
+	write_meta(ctx, &meta_map);
+
+	return BPF_OK;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

