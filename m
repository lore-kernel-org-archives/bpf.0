Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890082;
	b=BPOmdZOEsXcD0is/nrJBwte5GS+TGZzmnQgO/dl2s1P6U+i4DKdQcHa091T2HLwpYsZL
	 NgFBqOBwZeQCrGWaYeHvJnTiOLYNMG8AN3tsz+ef7q9kg0rmSRSE68GWW3/JzjUvuPI8c
	 DjjpTyLzpHJJlqObCbGssbbm21Bc9EJDAug4TyJ2O9nsp0aFssDjLyBPKMK98SLKaGrdX
	 Yw7T4iPuu14RriDuQb0DclVuv7NaPPexyNsJWhf8Ud9DrxHGFVPFEZOowc/iVDgGqiKQO
	 j4X0rM/wwyc5txLGXz3AZk8Y2gDnyG1bXOC2+dgWc+ElD7MBGcxY7u1ghQsNODwkJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890082;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=28mhrWX5SuifxXB6XMFJQEC63FQtmqYf/uhEH27gmxE=;
	b=YJyLAZn6Q9ivuM/+RSZ5O+1S/J1+VDa8/kyOsmTOrZWnmDD3RgrDVBUmO5BprSDNn5yk
	 yPl3UgQy5TgXhkcNg5/ffEM35ItrSb2Vwuo5Kg86FCUNoJZEpTxi7gmy/Ust7RTQxcLB1
	 bJQ2JROKpSeGiwWNF2nmaNvDswHcKEAzdN6o0GR8ZKr8VPDkaN9ItqFAA32KAIUbgvpY0
	 EnSV+dvBFNGBvQpEzKCZtYZhE/QPOWKu1iCylPdyUoznbWsiKjCGdXLLGnGlQQXSqat6F
	 1w+HuXjomZ20vjmYLkjUSE1tXPOfzVuYSiJrQCBlEeYzSBDR9SoW4OVYlEmiTloeJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YQbm9J1s;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE3E606A325;
	Thu, 10 Dec 2026 08:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE3E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YQbm9J1s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=28
	mhrWX5SuifxXB6XMFJQEC63FQtmqYf/uhEH27gmxE=; b=YQbm9J1s9v5Zkgdk6G
	mSTE2TehJ1ofcnJp0m1pkLnifjyZHPF6eL0oTrwlh1HUV2REqlnVND3kztmghnFe
	qoA+T0VfPxVoRfwEa0NSDTpB7gTCQF/DyPwW0erOfUdc5W7XUtOPymTvmNj7XOQ/
	699fPofzpPmlqeVXS3QAN8Yt8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UC1XRprNEd5LA--.29974S5;
	Thu, 10 Dec 2026 16:07:21 +0800 (CST)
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
Subject: [PATCH v2 3/3] selftests/bpf: Test empty UDP datagram through sockmap
Date: Thu, 10 Dec 2026 16:07:17 +0800
Message-Id: <20261210080717.714793-4-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210080717.714793-1-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com>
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
X-CM-TRANSID:PigvCgB39UC1XRprNEd5LA--.29974S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr1fXrWDAryfKryxWFWrAFb_yoWxWFyfpa
	yvv3yjkF1xJr4YqwsYgF47Wr45Xr48A345KF42gr15ArsIkFn3Wr4xKa98tFn3trZ7XF18
	urnxuayrtrW5GFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j74SrUUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbCzxnmX2saXbn7KQAA3o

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
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 131 ++++++++++++++++++
 .../bpf/progs/test_sockmap_pass_prog.c        |   8 ++
 2 files changed, 139 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
index 1fef6ec2ba7a..aaddb0daad05 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
@@ -1325,6 +1325,133 @@ static void test_sockmap_multi_channels(int sotype)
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
+		goto out;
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
+out:
+	test_sockmap_pass_prog__destroy(skel);
+}
+
 /* A socket in a sockmap without a verdict program keeps its ingress data
  * in sk_receive_queue: FIONREAD must account for it.
  */
@@ -1438,4 +1565,8 @@ void test_sockmap_basic(void)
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

