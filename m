Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399828;
	b=akt6qqKeXRg92rJpwp/iZgi81tTbuTA5ZFPgZ1SL4EEtaBcknI+R9rje1haN4An2nqln
	 VNBDpSgFimKeSAWm5YLmCHHU+U6F4lz+CqQEQtNt2qyQUz5ZCRLaycdIIrKezhzXkgGJv
	 j2w8gJZYJ7vEAFJowwl/rXo8cEA0Ez6ewY2YhsfC9F0AcJHaH2ahi6vv1lHu4q/9hkKqD
	 /4idoVh3yiDl6iSmKgD909slddIcTtvMb6fvH7EEuKlhf2CLOX9sB4AXn4ETo4ASeb4OF
	 dg4chPGZtrnjZTlKWrUCcUCcXqKW8Dk6wZbN1QanztFppTipuHKLkyl//WlnCPmdmGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5yteV+CIAKH/E36ld+zmBo7OlfI3fY7xWnOGjrxchpo=;
	b=NADxoJOrM6WY5/Hbj3PeIea7hSP9g3YNC2nv4n/HT/AGdx5wvruf/1YCmhwRLgS15PCW
	 Gy9V+qc4GqfgTiEWypgqnBNd3wx42JNn3K2VNKX3lsdih+rJNbiuqgFe/H7Q4EnUfBlO+
	 I3Bv4cRUkdH8793J2rc4pdSHAVLtK4fAT5RGMxgqmdN14N5FClUJ8wTBBsj26e/+oTsXK
	 rh4gEA5cwAaNgdzEC04JnQE5lBZ1TkdQsXxS0rXEHJEfaYfpdiTtYPCNdMmdjK3vhelRv
	 3UCWtoLzNyuQ0LTdOVcSiLusA0GXD5b6xKTflCeh3EJnsE+CvRp+iW9tbEWl5xrpmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dzd5SjSS;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5936606A685
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5936606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dzd5SjSS
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso966636a12.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399827; x=1798004627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yteV+CIAKH/E36ld+zmBo7OlfI3fY7xWnOGjrxchpo=;
        b=Dzd5SjSSM+THFHruTNs+wOYyhJmaOf13vzwiD5h47puLxfCrzOyHdHylExlQKzuBrS
         wyKeiyaNLGsIQnlSDE1A8cJqBcIbGOxQ1EkOgQockzdFMP8TKKmIDxOehfnRagvNH121
         lhankVEu2xeu6OR+1GTDZtdzPVYQUi6ciC5fPTW3QC+c1UrVZN6XPV9NRgSwIV0W0+fI
         04nSbH6LWdRPjk+gaKqpYd9m0ivrIXrjPEkdBFUcxNolE4RXvP5yEW3NxK6LwJ69iwWr
         apC1XRpjQtCdYhNf8b7tvnMt0cuIavzUUDqvLA77oCOClLtULh0Ib0AGmng9IhDjGENY
         7Agw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399827; x=1798004627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yteV+CIAKH/E36ld+zmBo7OlfI3fY7xWnOGjrxchpo=;
        b=NY0Ia7pDKOxzl95Luo3e/oe3w+WtwHKHvdhRpbqvsj0kpwERLfmq4T0w9RqjH/eYyO
         E78GUxQQGDnA82VJ3scKIsYpEn81c9ueXY7vF2ztkmgvY5GzrY12m2XztIP0grt9kYyo
         nWdabGzTNS8YoKYKVDt5Lzqp6ApIfPzoyeBvHp+O/XhNyNkFBaNv5a/s0xbDsTJmo/c4
         hE43gkyux16yqnUKMTTHXUecuCa2xYchJ7lIs0+GZ+k94xqPMfYxF9NhfHWz6jwYP0w6
         8eOEYpOxu58yTCEKvoKpyrahl9nhfFVoix5CF7QEzEeopIMCWQIKYf80+IcdaJQeDXmZ
         GCpg==
X-Forwarded-Encrypted: i=1; AL+hErGIBDWLQYTN7EOcniZOEgU/2O+UMRIIneKmtIEgkBlgZHQNhkof//3kC01CEnEomYOVyLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSjuFpHG5G6Vtm6hYAkYN+m321pvrnv4Z+mnUI2Et35omCtb1a
	xjh3lKL0Lt43af0i5ukHCfulG/f7PprCxS07o6l3nMAGeGgJ8XhCnMqtanYLFU9jw0ByRCse2pC
	QsYhQ2w==
X-Received: from pgbcv6.prod.google.com ([2002:a05:6a02:4206:b0:ce1:ab5e:525f])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:3c9f:b0:424:7416:6e14
 with SMTP id adf61e73a8af0-4285fda018cmr1302716637.34.1797399826785; Tue, 15
 Dec 2026 21:43:46 -0800 (PST)
Date: Wed, 16 Dec 2026 14:43:29 +0900
In-Reply-To: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216054342.1697307-4-kuniyu@google.com>
Subject: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Currently, no test covers the scenario that preceding commits fixed.

Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
Passive TFO can be parsed.

We could add the same test case for legacy SOCK_OPS later if really
needed.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++-
 1 file changed, 91 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
index 244605e69e40..4f7302422f4f 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
@@ -71,7 +71,97 @@ static void run_hdr_opt(void)
 	close(cgroup_fd);
 }
 
+static int wait_for_estab(int fd)
+{
+	struct tcp_info info;
+	socklen_t len;
+	int i;
+
+	for (i = 0; i < 100; i++) {
+		len = sizeof(info);
+		if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
+			return -1;
+		if (info.tcpi_state == TCP_ESTABLISHED)
+			return 0;
+		usleep(1000);
+	}
+
+	return -1;
+}
+
+static void run_hdr_opt_tfo(void)
+{
+	int cgroup_fd, lfd = -1, fd = -1, afd = -1;
+	struct bpf_tcp_ops_hdr *skel = NULL;
+	static const char data[] = "TFO";
+	struct bpf_link *link = NULL;
+	struct netns_obj *ns = NULL;
+	char buf[sizeof(data)] = {};
+
+	cgroup_fd = test__join_cgroup(CGROUP_PATH);
+	if (!ASSERT_GE(cgroup_fd, 0, "join_cgroup"))
+		return;
+
+	ns = netns_new(TEST_NETNS, true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		goto done;
+
+	if (!ASSERT_OK(write_sysctl("/proc/sys/net/ipv4/tcp_fastopen", "1543"),
+		       "write_sysctl"))
+		goto done;
+
+	skel = bpf_tcp_ops_hdr__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto done;
+
+	link = bpf_map__attach_cgroup_opts(skel->maps.test_hdr_ops, cgroup_fd, NULL);
+	if (!ASSERT_OK_PTR(link, "attach_cgroup"))
+		goto done;
+
+	lfd = start_server(AF_INET6, SOCK_STREAM, "::1", 0, 0);
+	if (!ASSERT_GE(lfd, 0, "start_server"))
+		goto done;
+
+	fd = fastopen_connect(lfd, data, sizeof(data), 0);
+	if (!ASSERT_OK_FD(fd, "fastopen_connect"))
+		goto done;
+
+	afd = accept(lfd, NULL, NULL);
+	if (!ASSERT_OK_FD(afd, "accept"))
+		goto done;
+
+	if (!ASSERT_EQ(recv(afd, buf, sizeof(buf), 0), sizeof(data), "recv"))
+		goto done;
+
+	if (!ASSERT_EQ(memcmp(buf, data, sizeof(data)), 0, "recv data"))
+		goto done;
+
+	if (!ASSERT_OK(wait_for_estab(afd), "wait_for_estab"))
+		goto done;
+
+	/* Parse hook ran on the 3WHS ACK in passive TFO and recovered our option. */
+	ASSERT_GT(skel->bss->parse_cnt, 0, "parse_cnt");
+	ASSERT_GT(skel->bss->found_cnt, 0, "found_cnt");
+	ASSERT_EQ(skel->bss->found_d0, TEST_OPT_D0, "found_d0");
+	ASSERT_EQ(skel->bss->found_d1, TEST_OPT_D1, "found_d1");
+
+done:
+	if (afd >= 0)
+		close(afd);
+	if (fd >= 0)
+		close(fd);
+	if (lfd >= 0)
+		close(lfd);
+	bpf_link__destroy(link);
+	bpf_tcp_ops_hdr__destroy(skel);
+	netns_free(ns);
+	close(cgroup_fd);
+}
+
 void test_bpf_tcp_ops_hdr(void)
 {
-	run_hdr_opt();
+	if (test__start_subtest("hdr_opt"))
+		run_hdr_opt();
+	if (test__start_subtest("hdr_opt_tfo"))
+		run_hdr_opt_tfo();
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

