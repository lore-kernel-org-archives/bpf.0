Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808662;
	b=C3VJUPJohFsRMnrgCL0mJ6exw0SvAnE3AY8ThXQGMeBra4RQpWVAWyngIFN9x/V03hhW
	 hDPp2J00QzagmXWUYPKX3f+XOlbjFR0qVuHT3jPhkum0O/YOZoW7Mb7qtLqnnb7RbHlzA
	 WvzDZUOQ/91yrY19m/SDU3Wg81CCNhsHhGRJBRK6JmGXV5EfppnoUmo7y3bCifxHVlfJG
	 GYz9EiCXJc5d29xfl8cScw8PtPQvWUtei0rfsD0b6W04Gbp8a1lWxKzZxEfpPhzchULWC
	 TNQafnTRXkJO5zkgZHzlNVIUsj7XpVRTXPoaZYTcRO4m57Iy3LzPYEr2+zAxgc2lgzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Reds8QMkkfMgD/Q46RhWZUGrtFDomuxdJHYQPMkwkLA=;
	b=NYwVb52WZjCqR/NvUOiClZjEPFCx/EU7vJvZD/ZMS6Xiq9sFJQuQ8t3pTgMLX2gBBwH2
	 J546AHqZe5rLj6fXQprpjmfoyzF6Vg0pXF+10S2dOnNSDv/S57HUsagS9e/Lmxmt/2A/J
	 6ITgBE8hRw9lixZ/zSaMAYIwibmm55H/bt7tEqvRdL8gTSw+lRyXq5kCqBf6B601lItVT
	 pDdMl5S3PU/O6nOY9m9onoaqKxhhnTXnsANnpUU8OuCrTOdR0VUM+rdaFW6L+WMZIB4sq
	 XkZvhVLBjA249UgV4Y2vU0nr7R9xcEZG9YFA871l5/CQ80RH3p7naJMFR94KsUn2qkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EWGAypqU;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8FD606A681;
	Wed,  9 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8FD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EWGAypqU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Re
	ds8QMkkfMgD/Q46RhWZUGrtFDomuxdJHYQPMkwkLA=; b=EWGAypqUmvY9rmYL6x
	Kq84nSXGacS8z43x2D/E5VWuZsooHPZZKw/g4f3N3viI4/8k7YGhrzsYJdkdUA/L
	hiyLRxx738rqHQDHQqfU/cQymT+89NZERE4KDPhCq7crNujpDawDVqjEXiqSERCu
	HYUV+DJvCQPdSH9eRG23zv7YM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H66mHxlrCy3ENg--.65268S5;
	Wed, 09 Dec 2026 17:30:15 +0800 (CST)
From: Feng Yang <yangfeng59949@163.com>
To: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	cong.wang@bytedance.com,
	ast@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 3/3] selftests/bpf: Test empty UDP datagram through sockmap
Date: Wed,  9 Dec 2026 17:30:13 +0800
Message-Id: <20261209093013.813650-4-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209093013.813650-1-yangfeng59949@163.com>
References: <20261209093013.813650-1-yangfeng59949@163.com>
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
X-CM-TRANSID:_____wD3H66mHxlrCy3ENg--.65268S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr1fXrWDAryfKryxWFWrAFb_yoWxWFy5pa
	yvv3yjkF1xJr4YqwsYgF4xWr45Xr48A345KF47Wr15ArsIkFn3Wr4xKay5tFn3trZ7XF18
	urnxuayrtrW5GFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jg5r7UUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbCzwcSimsZH6d8dAAA3S

From: Feng Yang <yangfeng@kylinos.cn>

Cover both ways an empty datagram reaches a sockmap UDP socket.

Ingress, with a verdict program returning SK_PASS on the receiving
socket: recv() must report it as a zero length read, with and without
MSG_PEEK, and the socket must keep delivering the datagrams that follow
instead of failing with EFAULT forever.

Egress, with a verdict program redirecting to a second socket: the
redirect target must keep forwarding after the empty datagram, which
used to stop it with EPIPE and SK_PSOCK_TX_ENABLED cleared.

Signed-off-by: Feng Yang <yangfeng@kylinos.cn>
---
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 130 ++++++++++++++++++
 .../bpf/progs/test_sockmap_pass_prog.c        |   8 ++
 2 files changed, 138 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
index 1fef6ec2ba7a..14fdf92d28ae 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
@@ -1325,6 +1325,132 @@ static void test_sockmap_multi_channels(int sotype)
 	test_sockmap_pass_prog__destroy(skel);
 }
 
+static void test_sockmap_udp_empty_datagram(void)
+{
+	int map, err, sent, recvd, zero = 0, srv = -1, cli = -1;
+	struct test_sockmap_pass_prog *skel = NULL;
+	char buf[8] = "01234567", rcv[8];
+
+	skel = test_sockmap_pass_prog__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = create_pair(AF_INET, SOCK_DGRAM | SOCK_NONBLOCK, &srv, &cli);
+	if (!ASSERT_OK(err, "create_pair()"))
+		goto end;
+
+	map = bpf_map__fd(skel->maps.sock_map_rx);
+
+	err = bpf_prog_attach(bpf_program__fd(skel->progs.prog_skb_verdict),
+			      map, BPF_SK_SKB_STREAM_VERDICT, 0);
+	if (!ASSERT_OK(err, "bpf_prog_attach verdict"))
+		goto end;
+
+	err = bpf_map_update_elem(map, &zero, &srv, BPF_ANY);
+	if (!ASSERT_OK(err, "bpf_map_update_elem(srv)"))
+		goto end;
+
+	sent = xsend(cli, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(sent, sizeof(buf), "xsend(baseline)"))
+		goto end;
+
+	recvd = recv_timeout(srv, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, sizeof(buf), "recv(baseline)") ||
+	    !ASSERT_OK(memcmp(buf, rcv, recvd), "baseline data mismatch"))
+		goto end;
+
+	sent = xsend(cli, buf, 0, 0);
+	if (!ASSERT_EQ(sent, 0, "xsend(empty)"))
+		goto end;
+
+	recvd = recv_timeout(srv, rcv, sizeof(rcv), MSG_PEEK, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, 0, "recv(empty datagram, MSG_PEEK)"))
+		goto end;
+
+	recvd = recv_timeout(srv, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, 0, "recv(empty datagram)"))
+		goto end;
+
+	sent = xsend(cli, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(sent, sizeof(buf), "xsend(data)"))
+		goto end;
+
+	recvd = recv_timeout(srv, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, sizeof(buf), "recv(data after empty datagram)") ||
+	    !ASSERT_OK(memcmp(buf, rcv, recvd), "data mismatch"))
+		goto end;
+end:
+	if (srv >= 0)
+		close(srv);
+	if (cli >= 0)
+		close(cli);
+	test_sockmap_pass_prog__destroy(skel);
+}
+
+static void test_sockmap_udp_empty_datagram_redir(void)
+{
+	int map, err, sent, recvd, zero = 0, one = 1;
+	int c0 = -1, c1 = -1, p0 = -1, p1 = -1;
+	struct test_sockmap_pass_prog *skel = NULL;
+	char buf[8] = "01234567", rcv[8];
+
+	skel = test_sockmap_pass_prog__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = create_socket_pairs(AF_INET, SOCK_DGRAM | SOCK_NONBLOCK,
+				  &c0, &c1, &p0, &p1);
+	if (!ASSERT_OK(err, "create_socket_pairs()"))
+		goto end;
+
+	map = bpf_map__fd(skel->maps.sock_map_rx);
+
+	err = bpf_prog_attach(bpf_program__fd(skel->progs.prog_skb_verdict_egress),
+			      map, BPF_SK_SKB_STREAM_VERDICT, 0);
+	if (!ASSERT_OK(err, "bpf_prog_attach verdict"))
+		goto end;
+
+	err = bpf_map_update_elem(map, &zero, &p0, BPF_ANY);
+	if (!ASSERT_OK(err, "bpf_map_update_elem(p0)"))
+		goto end;
+
+	err = bpf_map_update_elem(map, &one, &p1, BPF_ANY);
+	if (!ASSERT_OK(err, "bpf_map_update_elem(p1)"))
+		goto end;
+
+	sent = xsend(c0, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(sent, sizeof(buf), "xsend(baseline)"))
+		goto end;
+
+	recvd = recv_timeout(c1, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, sizeof(buf), "recv(baseline via redirect)") ||
+	    !ASSERT_OK(memcmp(buf, rcv, recvd), "baseline data mismatch"))
+		goto end;
+
+	sent = xsend(c0, buf, 0, 0);
+	if (!ASSERT_EQ(sent, 0, "xsend(empty)"))
+		goto end;
+
+	sent = xsend(c0, buf, sizeof(buf), 0);
+	if (!ASSERT_EQ(sent, sizeof(buf), "xsend(data)"))
+		goto end;
+
+	recvd = recv_timeout(c1, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
+	if (!ASSERT_EQ(recvd, sizeof(buf), "recv on the redirect target") ||
+	    !ASSERT_OK(memcmp(buf, rcv, recvd), "data mismatch"))
+		goto end;
+end:
+	if (c0 >= 0)
+		close(c0);
+	if (c1 >= 0)
+		close(c1);
+	if (p0 >= 0)
+		close(p0);
+	if (p1 >= 0)
+		close(p1);
+	test_sockmap_pass_prog__destroy(skel);
+}
+
 /* A socket in a sockmap without a verdict program keeps its ingress data
  * in sk_receive_queue: FIONREAD must account for it.
  */
@@ -1438,4 +1564,8 @@ void test_sockmap_basic(void)
 		test_sockmap_multi_channels(SOCK_STREAM);
 	if (test__start_subtest("sockmap udp multi channels"))
 		test_sockmap_multi_channels(SOCK_DGRAM);
+	if (test__start_subtest("sockmap udp empty datagram"))
+		test_sockmap_udp_empty_datagram();
+	if (test__start_subtest("sockmap udp empty datagram redir"))
+		test_sockmap_udp_empty_datagram_redir();
 }
diff --git a/tools/testing/selftests/bpf/progs/test_sockmap_pass_prog.c b/tools/testing/selftests/bpf/progs/test_sockmap_pass_prog.c
index ef9edca184ea..dd3cb7524e21 100644
--- a/tools/testing/selftests/bpf/progs/test_sockmap_pass_prog.c
+++ b/tools/testing/selftests/bpf/progs/test_sockmap_pass_prog.c
@@ -52,6 +52,14 @@ int prog_skb_verdict_ingress(struct __sk_buff *skb)
 	return bpf_sk_redirect_map(skb, &sock_map_rx, one, BPF_F_INGRESS);
 }
 
+SEC("sk_skb/stream_verdict")
+int prog_skb_verdict_egress(struct __sk_buff *skb)
+{
+	int one = 1;
+
+	return bpf_sk_redirect_map(skb, &sock_map_rx, one, 0);
+}
+
 SEC("sk_skb/stream_parser")
 int prog_skb_verdict_ingress_strp(struct __sk_buff *skb)
 {
-- 
2.25.1

