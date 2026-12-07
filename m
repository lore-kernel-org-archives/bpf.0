Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648279;
	b=pKdOieg+DX14mAqSPFcqXrA43MqaxPG0/JVSn4FyL7K7eJLgu/lAMTl64+g3omumSyas
	 pS5e+HeYTnQqT8perJ2F/c4DwjXk3gv8MCwYvw4/0Hjiwy33mnfj4B7SqKdva8u1WF3mP
	 NYXip0xyjfH9cn+iGzFEfGVeuFyie7tkbCMaoHnezInBB6E94sp3DgFL/gffrZ8Am/6zD
	 a2KImPf0CGOWgLBuL3ScwEsYfqrJMLJ0bJSMoPWOb1pWmoMz5L1bnkKHKJrUlzY/MW4nz
	 QrSOLcUPw1caX4O1DQkxL7YZBl88oATv86X/pnOPKn6z70EyKJ3EWz6EftPR5/f9tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/Q+txFFYy4mgfbboaDBM0hrDbRn+0+VLTb2nkN9Jht4=;
	b=vUrBApKmg+A+5plF2ruSN+lK1ZoiiJjzfRzJ37MbpesXRrVRxKEjdihk1BCcRmtkkRMi
	 grWvY79fqe8TMiIDd4Ny2emnWJgB4JZdcFaPYJgt0t4xrURUzghXsf7Smu5pVCuHqlm9H
	 eZoKw4BsPSKwBxn6gnqNcGWvkAo6QScueJFE6buj50Gr7VHRxrkaAEkFzyaWEeQxOxzo4
	 +PdWv70zPZOcCL0FzUWTX2hz3dGtrhPN0PuaA3WsUjZHGjtVg18UeljErsJ7e1bQwu4sr
	 kJXH1Nw9Buwj4qZnb2Oc8MXZmqOvzF9+1tFZQpAAvHmCDj6I1TG+DQ/RSZh+zynsljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QXgh93Nh;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3F4606A336
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3F4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QXgh93Nh
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3743932a12.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796648277; x=1797253077; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q+txFFYy4mgfbboaDBM0hrDbRn+0+VLTb2nkN9Jht4=;
        b=QXgh93NhVffVQdoXBxgG2IYtLn4JZ+lGgNYfGzwuog7v1OEP06qmfFd61katn72pcy
         kbX+0ORbGvoVxzuv9ILtGh4nZ79lM3RfM8filLJc8+3yYgiXPVN9QV/hl2CixuqoPDU2
         bwLxa1DJCwHmdAvtqPBB3dpotRALpuXXeYvPd927Qhpxhp5hT7fdknIvb+JKiF4nS69M
         wuH4JoJEjvu26VtFbS2DerZ4iWgoFtOtrH66IFu/u0jtFBEgupQDJSdp0qTwKdsdQ7ne
         WbtQiOrv5DHVYnIGpM931p7Sz9cYLur+KytJJTDHmCjzbKpYJGUfRWJUN4lYfcdsOIVK
         GKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648277; x=1797253077;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Q+txFFYy4mgfbboaDBM0hrDbRn+0+VLTb2nkN9Jht4=;
        b=MKMuEvxzJ6wlCeJJA4mqLqX97JBTKaEEzcnPGAPnBOcBoNjT0qIFpXW5SuV7zojvp/
         Ikb/S60UCdqIaJ4msLxIeCjUSrrvFR6cBX/ifs5WULu9Cu8qxIcc6Yj1hEfFwpJZvFHt
         aGqSy80tUaGvO1jsTdv7umWQL20czgNOCLObrGR71oMIchv5qBDqAkmr0G6lrHXnxp0x
         ATXDDGPFeVx//mbUXwCvD1F1gNTwY5YG7bVaU0w0MbGBAdYKGk3N1SJXgDEhKQQxYMEL
         2xHxoKl5qcOeAHNSNqd3CkljoxmLR89fFE2INj1RXpZBfnM2FOu+Tbn1o3gIeOgsio+A
         6Bug==
X-Gm-Message-State: AB4q+uFw94fi0M8I6cbZyKcuaFenocYmQhiE/5uqUR3zX+QDv6yCnEJX
	L79xyQHIpiffO5wcSaFmp3WzaAkMMEbBI2qH6FsBbaxzcw5kZXR/xcXcpFsxMR/KWwE=
X-Gm-Gg: AZFdTZd+ljffVnc+oJ8OS5vnCNZF72vwFWYJvCvT2vUH8BlfZgGxOr3+qsNdQ89Yo2X
	/s6Zn0aFotkYGRRVImW4pw8CaAcJhC48EoQoMUSogR0EcUfrJ4PbuJZIo9lLiwPPcMnmr2U4wfv
	y6usD+0GGceqTFDrjYUe3D6C34d9HZMHvO41Yxq2BCzpq1bk+qVaDJd/SX4kV0ELOvYIXlL4k76
	TpBEqfXG67npsMYqbuEQfrDqEdsbH0DiRKKQa22CVPZacMWBCBFO8RmnQHZundOPsPIplO6q0z6
	4huMJC9udLTmFxySqedhUBK6ujWUnGWih/LD5KRqCPjxgYqZRXY+SiCzsltjov+NZtst0K2Wbyr
	5MjOfVeWpIZvf6F1YSdmdVtPmmDHV5Xy8jWa4m6WtJjx0tXAms4D2UJYYmjvnLejLQ2bT6osE1/
	hP9Bp0kgbe4khFj7yx1KLkVdfEX8mpSib7ICuOLwHzHn71FIwvWKkIa5ioZVRRtsuBjKf9YKUIq
	5J3RjbogkX/8LQuqmMtr+OvycjCU82pqqKvfmAAg/NKdlCDURoBz2D7AsFOYcoQ/WmPuNTbAth6
	lpwLB8W9/tE/MIuu2wWJoy9SONbOBqN+uyNk35C6OgW+oJGDAXFZvyT5Q51mlJ10dJqQfDwA7Ei
	/IK3l2jxA4JQZXbVpWEOROcB442R3YbRGUOj0uEKIoiFt
X-Received: by 2002:a05:6402:4447:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6bcc1d2059dmr5458162a12.31.1796648277244;
        Mon, 07 Dec 2026 04:57:57 -0800 (PST)
Received: from cloudflare.com (2a01-110f-4920-e500-bd49-b4c8-fe58-8735.aa.ipv6.supernova.orange.pl. [2a01:110f:4920:e500:bd49:b4c8:fe58:8735])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3355441a12.3.2026.12.07.04.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:57:56 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
Date: Mon, 07 Dec 2026 13:57:41 +0100
Subject: [PATCH net-next v2 04/10] selftests/bpf: Test metadata passing to
 cgroup_skb and sk_filter hooks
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
Message-Id: <20261207-bpf-meta-gated-tracepoints-v2-4-2a3082d3420e@cloudflare.com>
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

Extend metadata cross-hook coverage to UDP readers: attach a TC ingress
program on loopback that tags the skb, send a UDP datagram over loopback,
and read the stashed metadata back from a cgroup_skb/ingress program and
from a socket filter attached with SO_ATTACH_BPF.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
---
 .../bpf/prog_tests/xdp_context_test_run.c          | 140 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_xdp_meta.c  |  33 +++++
 2 files changed, 173 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
index c32b6e89d636..aa1935af1045 100644
--- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
@@ -956,3 +956,143 @@ void test_skb_trace_basic(void)
 
 	test_xdp_meta__destroy(skel);
 }
+
+/* Send test_payload over loopback UDP to recv_fd */
+static int send_loopback_udp(int recv_fd)
+{
+	struct sockaddr_in addr = {
+		.sin_family = AF_INET,
+		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
+	};
+	char buf[TEST_PAYLOAD_LEN];
+	int ret = -1;
+	int fd = -1;
+	int port;
+
+	port = get_socket_local_port(recv_fd);
+	if (!ASSERT_GE(port, 0, "get_port"))
+		goto out;
+
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	if (!ASSERT_GE(fd, 0, "socket"))
+		goto out;
+
+	addr.sin_port = port;
+	sendto(fd, test_payload, TEST_PAYLOAD_LEN, 0,
+	       (void *)&addr, sizeof(addr));
+	recvfrom(recv_fd, buf, sizeof(buf), 0, NULL, NULL);
+	ret = 0;
+out:
+	if (fd >= 0)
+		close(fd);
+	return ret;
+}
+
+enum udp_reader_type {
+	READER_CGRP_SKB,
+	READER_SK_FILTER,
+};
+
+/* Test metadata passing across TC ingress -> UDP reader hook */
+static void test_skb_trace__udp(struct test_xdp_meta *skel, const char *name,
+				enum udp_reader_type reader)
+{
+	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
+		    .ifindex = 1 /* IFINDEX_LO */,
+		    .attach_point = BPF_TC_INGRESS);
+	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
+	struct bpf_link *reader_link = NULL;
+	struct bpf_link *tp_link = NULL;
+	struct netns_obj *ns = NULL;
+	int server_fd;
+	int cgroup_fd;
+	int filter_fd;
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
+	cgroup_fd = test__join_cgroup("/skb_ext_udp");
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		goto cleanup_tp;
+
+	server_fd = start_server(AF_INET, SOCK_DGRAM, "127.0.0.1", 0, 0);
+	if (!ASSERT_GE(server_fd, 0, "start_server"))
+		goto cleanup_cgroup;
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
+	switch (reader) {
+	case READER_CGRP_SKB:
+		reader_link = bpf_program__attach_cgroup(skel->progs.cgrp_meta_read,
+							 cgroup_fd);
+		if (!ASSERT_OK_PTR(reader_link, "attach_cgroup"))
+			goto cleanup_tc;
+		break;
+	case READER_SK_FILTER:
+		filter_fd = bpf_program__fd(skel->progs.sk_filter_meta_read);
+		ret = setsockopt(server_fd, SOL_SOCKET, SO_ATTACH_BPF,
+				 &filter_fd, sizeof(filter_fd));
+		if (!ASSERT_OK(ret, "attach_socket_filter"))
+			goto cleanup_tc;
+		break;
+	}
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
+cleanup_cgroup:
+	close(cgroup_fd);
+cleanup_tp:
+	bpf_link__destroy(tp_link);
+cleanup_netns:
+	netns_free(ns);
+}
+
+void test_skb_trace_cross_hook(void)
+{
+	struct test_xdp_meta *skel = NULL;
+
+	skel = test_xdp_meta__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open and load skeleton"))
+		return;
+
+	if (test__start_subtest("tc_to_cgrp_ingress"))
+		test_skb_trace__udp(skel, "tc_to_cgrp_ingress", READER_CGRP_SKB);
+	if (test__start_subtest("tc_to_sk_filter"))
+		test_skb_trace__udp(skel, "tc_to_sk_filter", READER_SK_FILTER);
+
+	test_xdp_meta__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
index 2c841c7bd979..cb0fb53d9a30 100644
--- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
+++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
@@ -747,4 +747,37 @@ int BPF_PROG(skb_free, struct sk_buff *skb, void *location)
 	return 0;
 }
 
+/* Read skb_ext from cgroup/skb ingress -- tests cross-hook survival */
+SEC("cgroup_skb/ingress")
+int cgrp_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		return 1;
+	if (!check_metadata(meta_have))
+		return 1;
+
+	test_pass = true;
+	return 1;
+}
+
+/* Read skb_ext from socket filter -- tests TC -> sk_filter path */
+SEC("socket")
+int sk_filter_meta_read(struct __sk_buff *ctx)
+{
+	__u8 *meta_have;
+
+	meta_have = bpf_map_lookup_elem(&meta_map, &ctx);
+	if (!meta_have)
+		goto out;
+	if (!check_metadata(meta_have))
+		goto out;
+
+	test_pass = true;
+out:
+	return ctx->len;
+}
+
 char _license[] SEC("license") = "GPL";

-- 
2.43.0

