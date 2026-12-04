Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414694;
	b=yJmTtEQJ3gJgFJDVGWh4VhrG1mTjZy/qmdDkEKkTpUvm4Gqj1us5PqolanzKJ9NNql4A
	 jncdBBmXuMV0xJ11+HBBC+LOZRNDtRDdsqm+E/qk5V/pFSXhyWQlaU71l9z+mEUN3DMZ1
	 jrQX7Kq5GSkADGDmHYflwNKnLZ8JaBaxvn+/MVPt0j7AyPmVbJmM7qnca2sTLLIjm9vjo
	 mgrygA+RI3TXIQgtj+IQfo/8xk0fndxQsbdjiXlSr51E/8Ss43z6rncnqsOvBmmlaApEA
	 4KankRD8QfJWsGsJaKppMfWOfC6edp5m78wtvN0gB9x6ah5XxZa1B3VLo2Hi/zGqNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ztYF7OifKpRHkI7LjL0hXKjfT+uI/rJGFUe8t1QkVdc=;
	b=wf5NBGZbGL3RgtSQ/0E/kbKonJ7wEffdnFp/Hg5gBXEfZZhFfPDJdZD99Yrq+8WF5lqC
	 2Jez6Fp+sB1yD2vOaX/GqC5JHRL0wUgrrjaQaUPVPNrSHoyQDKpONhnNj+G8/8zjklcav
	 gM0pqB4bNyIH5Gs4h6KtwUu0iZmdhLLX5sYyzCjplc5CJzmxsQTIMWLrGeLgI2d3FAoZP
	 /w8HrP510KYWFnVbmBaou9/yf8HI3PY5ouyQsyNgB+rKk/dMrolLAXWH2qJLOtCI8YISU
	 v3LJPbn2iLj7qoJloMoG0v5B3ztgd+z0GgoZk4DLhBdff60uXzX3W4L+V4sEiGTR13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylQAysZS;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C030C606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 20:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C030C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylQAysZS
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4c685c751so11664527b3.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 12:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414693; x=1797019493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztYF7OifKpRHkI7LjL0hXKjfT+uI/rJGFUe8t1QkVdc=;
        b=ylQAysZSEk5gxm4QuJ/rzMtB+OGtstPSsKyGHBL0sbHjvN3yJF3V/B/mrTRQYIcGCR
         NpTOib9IbGM32iAjwdNO1/krUkHKkS2puCOhE4ADHIgWsb9sxP/FmMjrNJfQ6k77Z98t
         7cWdLIpYQf7s+mCfiqgxMjJ3PQJs8SsqRbbetlPewogAKbxk1nBryJPNq+BnNAs68ZIC
         r8JsC5Z/+y24zbyibL0Y3SwLRVwckHFXrxMjCbsPWYy7zMQ+WWuOZwWseVQ+OHZ8icHE
         0n5KN/PWjvls97UYmYM1DKf9Dl6BL5ISDE+HkQeHys/Dmxn4nrSU5rpiyGi9soiWhLba
         QyeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414693; x=1797019493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztYF7OifKpRHkI7LjL0hXKjfT+uI/rJGFUe8t1QkVdc=;
        b=NGeCgzoKOt3XPIX/Jf0Py2c8fUGeITcU6f43W6WADxbPXG3m5qwus2iTt1NeBEsSbN
         vCtH43Zs9ZY6GnY2rvJ2QD+jprzzFCa/pQNrsUvvFNn95frZnJZZZsnm057nL5O3BZZA
         gZHy0F3qp0B7z+VjjbtgHCURc740P5y9BwPvRO0PdVZi99nHKY6ehP+HTvXb/cVvt3CL
         Dd6UcXNFJKD9m5gf2jT2k4C/+ZhTtVoA5OhTiIiFJJ/0EvbMYVPwf6u/mh2LGwKUBKql
         eNwwBLnMwRRpAcPMpCEKSJdGKLtbgp5+TBTtLGjdS7vtqQ+bDElqpeTFL9GMLxuPfBnw
         vl5Q==
X-Gm-Message-State: AB4q+uEyoWcyYl29xrAL1/JG6YO9bc1KQ94VtyKlNO0i4Yb2nIIQxwWV
	Nq8INcxIgU6k5XBYAnMH1aFAZmpj7Un4TXH3f2JBQ4pJQRxoDJi1K53X
X-Gm-Gg: AZFdTZfLKdseWJ4M0+xE3RQTvMwfOL+49vWt+jkfwEP0HL6AtCH61S8GJtEPAZTD/JX
	DodKXoW+dX6yonGwbqRUnJXeuFDiu/wCZiAxdXFXCMPccot01NeKKytUzzffxTTp/TUm+IN+flC
	nyKydCzUTsH4ZOqzizvtcl3EvQ8NqR9X5xC+hyFzVjn+4EQbcPq/Bddk5fARfd2fwAc2uoO8Xd9
	R7cpCsn69hHhzuxGHPsZS2MqowuC8iMeOK5y1v6IcRZZ/gAz6WGvimrjg/LmZiF8KV2+EeM3HBa
	94sDVP99P0/zJ9u7DDAmIKoEfjDcoaYRJPmVQ42+O+aEFPATq81YgxG+gVmjfQMmjDEC7yaFUPh
	bqGZgyGkQeHqqah4Dy7pqnnyHlzdk3W6eBa/3PCxKekH7Cf4UgilX6ItnzGsCxQMvJR9KGQ/TGf
	6PvUW7fycIEV23QooT+JuEau9cmiYeBFG/HxE9/C8ZTFMYkK5aFn1IFwQtsLL/bd0ehAQUE5dto
	qceMcFBm+D/CquGtsMTGGgrf4SgtSkx0p8ncKnEDxdCJSPS7U7iC3J00X2pXkC2hxpzGNzvlC3Z
	UVDLoj/MDXu52qe/3qQ=
X-Received: by 2002:a05:690c:9689:b0:8b3:5fd6:a544 with SMTP id 00721157ae682-8b660d3e543mr12651957b3.58.1796414692751;
        Fri, 04 Dec 2026 12:04:52 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:4::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db4df7sm14007287b3.32.2026.12.04.12.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:04:52 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Fri, 04 Dec 2026 12:03:56 -0800
Subject: [PATCH bpf-next 5/5] selftests/bpf: Test sk storage lookups during
 TCP transmit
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
Message-Id: <20261204-sk_storage_prefetch-v1-5-ea52fb48b52b@meta.com>
References: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
In-Reply-To: <20261204-sk_storage_prefetch-v1-0-ea52fb48b52b@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com, 
 memxor@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796414679; l=6459;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=EfYSCDvt8OwGo+G0pWX5ZaFQAfEkulQLMkHnUpcHVTs=;
 b=f9gIasFUN/kwUh+JgaEDLrG+DckRel+tXcFZ2xA7jBfbucxjVpC8qgLkF2iWFn0kY2JWD1Yo4
 yMXy6ZCXeIZBEcxltUoN3DfnjdODyPMt65prn1ZCOioam8KQsOCQ17x
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

The transmit hooks read the storage and the elements of a socket while
another thread can delete them. Test this under traffic, so that KASAN
and lockdep can find a use-after-free or a lock problem.

A cgroup egress program looks up two sk storage maps on each packet,
while user space deletes the elements of the client socket. Then the
test frees the maps under traffic and loads them again.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 .../selftests/bpf/prog_tests/sk_storage_xmit.c     | 153 +++++++++++++++++++++
 .../testing/selftests/bpf/progs/sk_storage_xmit.c  |  46 +++++++
 2 files changed, 199 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
new file mode 100644
index 0000000000000..9e80011e6630c
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#define _GNU_SOURCE
+#include <sched.h>
+#include <pthread.h>
+#include <test_progs.h>
+#include "network_helpers.h"
+#include "sk_storage_xmit.skel.h"
+
+/* Round trips in each phase: the hint needs a few rounds of 256 transmits */
+#define NR_TRIPS	1000
+#define TIMEOUT_NS	(10ULL * 1000 * 1000 * 1000)
+
+struct pair {
+	int cli;
+	int srv;
+};
+
+static bool stop;
+static int trips;
+static int pp_err;
+
+/* A round trip sends a data segment from cli and one from srv */
+static bool round_trip(struct pair *p)
+{
+	char c = 0;
+
+	return send(p->cli, &c, 1, 0) == 1 && recv(p->srv, &c, 1, 0) == 1 &&
+	       send(p->srv, &c, 1, 0) == 1 && recv(p->cli, &c, 1, 0) == 1;
+}
+
+static void *ping_pong(void *arg)
+{
+	struct pair *p = arg;
+	cpu_set_t set;
+
+	/* Keep all transmits on one CPU, so that its slots become hot */
+	CPU_ZERO(&set);
+	CPU_SET(sched_getcpu(), &set);
+	sched_setaffinity(0, sizeof(set), &set);
+	while (!READ_ONCE(stop)) {
+		if (!round_trip(p)) {
+			WRITE_ONCE(pp_err, errno ?: EIO);
+			break;
+		}
+		WRITE_ONCE(trips, trips + 1);
+	}
+	WRITE_ONCE(stop, true);
+	return NULL;
+}
+
+static struct sk_storage_xmit *load(int cg)
+{
+	struct sk_storage_xmit *skel;
+
+	skel = sk_storage_xmit__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return NULL;
+	skel->links.egress = bpf_program__attach_cgroup(skel->progs.egress, cg);
+	if (!ASSERT_OK_PTR(skel->links.egress, "attach_cgroup")) {
+		sk_storage_xmit__destroy(skel);
+		return NULL;
+	}
+	return skel;
+}
+
+/* Delete the elements of cli for NR_TRIPS round trips */
+static void churn(struct sk_storage_xmit *skel, struct pair *p)
+{
+	struct bpf_map *a = skel->maps.sk_a, *b = skel->maps.sk_b;
+	__u64 end = get_time_ns() + TIMEOUT_NS;
+	int done = READ_ONCE(trips) + NR_TRIPS;
+	int deleted = 0;
+
+	while (!READ_ONCE(stop) && READ_ONCE(trips) < done &&
+	       get_time_ns() < end) {
+		deleted += !bpf_map__delete_elem(a, &p->cli, sizeof(p->cli), 0);
+		deleted += !bpf_map__delete_elem(b, &p->cli, sizeof(p->cli), 0);
+	}
+	ASSERT_GT(deleted, 0, "deleted");
+}
+
+static __u64 value_of(const struct bpf_map *map, int fd)
+{
+	__u64 v = 0;
+
+	ASSERT_OK(bpf_map__lookup_elem(map, &fd, sizeof(fd), &v, sizeof(v), 0),
+		  bpf_map__name(map));
+	return v;
+}
+
+static void check_values(struct sk_storage_xmit *skel, struct pair *p)
+{
+	char c = 0;
+
+	/* One more send makes the elements of cli again */
+	ASSERT_EQ(send(p->cli, &c, 1, 0), 1, "send");
+	ASSERT_EQ(recv(p->srv, &c, 1, 0), 1, "recv");
+	ASSERT_GE(value_of(skel->maps.sk_a, p->cli), 1, "sk_a value");
+	ASSERT_GE(value_of(skel->maps.sk_b, p->cli), 1, "sk_b value");
+}
+
+void serial_test_sk_storage_xmit(void)
+{
+	struct pair p = { .cli = -1, .srv = -1 };
+	struct sk_storage_xmit *skel = NULL;
+	pthread_t thread;
+	int cg, lfd;
+
+	WRITE_ONCE(stop, false);
+	WRITE_ONCE(trips, 0);
+	WRITE_ONCE(pp_err, 0);
+	cg = test__join_cgroup("/sk_storage_xmit");
+	if (!ASSERT_OK_FD(cg, "join_cgroup"))
+		return;
+	lfd = start_server(AF_INET6, SOCK_STREAM, "::1", 0, 0);
+	if (!ASSERT_OK_FD(lfd, "start_server"))
+		goto out;
+	p.cli = connect_to_fd(lfd, 0);
+	if (!ASSERT_OK_FD(p.cli, "connect_to_fd"))
+		goto out;
+	p.srv = accept(lfd, NULL, NULL);
+	if (!ASSERT_OK_FD(p.srv, "accept"))
+		goto out;
+	skel = load(cg);
+	if (!skel)
+		goto out;
+	if (!ASSERT_OK(pthread_create(&thread, NULL, ping_pong, &p),
+		       "pthread_create"))
+		goto out;
+	churn(skel, &p);
+	/* Free the maps under traffic, and load them again */
+	sk_storage_xmit__destroy(skel);
+	skel = load(cg);
+	if (skel)
+		churn(skel, &p);
+	WRITE_ONCE(stop, true);
+	pthread_join(thread, NULL);
+	ASSERT_OK(pp_err, "ping_pong");
+	ASSERT_GE(trips, 2 * NR_TRIPS, "round trips");
+	if (skel)
+		check_values(skel, &p);
+out:
+	sk_storage_xmit__destroy(skel);
+	if (p.srv >= 0)
+		close(p.srv);
+	if (p.cli >= 0)
+		close(p.cli);
+	if (lfd >= 0)
+		close(lfd);
+	close(cg);
+}
diff --git a/tools/testing/selftests/bpf/progs/sk_storage_xmit.c b/tools/testing/selftests/bpf/progs/sk_storage_xmit.c
new file mode 100644
index 0000000000000..7a46c9abadf40
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/sk_storage_xmit.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_SK_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, __u64);
+} sk_a SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_SK_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, __u64);
+} sk_b SEC(".maps");
+
+static __always_inline void count(void *map, struct bpf_sock *sk)
+{
+	__u64 *v;
+
+	v = bpf_sk_storage_get(map, sk, 0, BPF_SK_STORAGE_GET_F_CREATE);
+	if (v)
+		__sync_fetch_and_add(v, 1);
+}
+
+/* Its lookups mark the slots of sk_a and sk_b for the transmit hooks */
+SEC("cgroup_skb/egress")
+int egress(struct __sk_buff *skb)
+{
+	struct bpf_sock *sk = skb->sk;
+
+	if (!sk)
+		return 1;
+	sk = bpf_sk_fullsock(sk);
+	if (!sk)
+		return 1;
+	count(&sk_a, sk);
+	count(&sk_b, sk);
+	return 1;
+}

-- 
2.53.1-Meta

