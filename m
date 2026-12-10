Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897645;
	b=mQGArdhxI9JXBRN02TbCT4EOegkO4uUAZihfH4AELxRPkCfaOWF4eJ2dW4bjSn/kJJLr
	 sAes0wI39RagirjxEPg/UQDjpT/aEok7zhylvxVJDknSShwtHGxub5e2vz1BY5kFas9kQ
	 a/mA2leFYSvD9tjZ4EqzfgTU1iK1lmrgqczvEV04WqressTY62Sexx/bfhbBj512MAXQd
	 Q6MZJ9LCzydB3Ll3kAM53bf0Xa4f4UXGR7gn8GQ5aPGegYysLzYHkNsBsi8a5APakiI9D
	 Gw/vjNdlhii38t3xsGtowSW/q5dzLm9KYvOARFibnH7V/FoPjPxZYyobjnXT2/06OQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897645;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Q8a1n6nnTdUJO0tidcO4+TYJOPl+0o00blqfxnZKAwc=;
	b=a31RegAgX25YVkHRkalHwrZdVARJtHQisHqS/9ciPDJ7pwdqEfeLsrrEfSDIgYonu23I
	 Hxt6aQHsCaCl0b8irFEXk00tU9t1UxsqxxQpYqgOJeEh+peHKxnShKHwTD0+KzwYYqPUB
	 UBiwLerMFV0I0LcGeWH4I8QHYytj6hjwt0qvupFXGaXqTyOHyvfaVb+YpbmweJfFReQEb
	 zVNXnRg6biWfLNBdHs4pmyaAgJmXvNL+mQXoUwkONDpdgnHhKCYmA8nwoTnOlOtX3vFI5
	 jE/fCR+rsIcUC9PBRzPrMLJL/FHFGYSUiZvkqbybsVocMNQkqBPgzGFXAtk6Csyiy3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=EobIW5ah;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dHVWxzay;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C646D606A68B
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C646D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=EobIW5ah;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dHVWxzay
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0D705140016D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:14:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 05:14:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796897643; x=
	1796984043; bh=Q8a1n6nnTdUJO0tidcO4+TYJOPl+0o00blqfxnZKAwc=; b=E
	obIW5ahhEM4coHPDDbhS+mQhHI7mpyADpWPIEvvt/T2BWVhyhr0WguSJ9NLNR2Ap
	CtwReXUmH8B9oQEMuUYkKtuao9HFjXmWmHnwomjLZczkCmZVIjTKwJW/n5hsuddu
	L/sEongvVqV7lkpYpo0qAarqSMo/MKD+OqYjCRQ14J1Z6SzeYaFGZxUO5B2rPj0J
	Ped8wzHk2YKCyF0wqPyHgJ0rLD/PubMoOEF3/X+PSAPZwjpSMFJt+jU6x4jfbSEe
	gHyyyZVzyj7kUsBSDow0fQxjXgQXURdwYEeaajAEta1LmJaXXBKcPfjOOa8OHLK1
	GbWPs96Nuxg7TtcnC7Saw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796897643; x=1796984043; bh=Q
	8a1n6nnTdUJO0tidcO4+TYJOPl+0o00blqfxnZKAwc=; b=dHVWxzayyz/Cj4L/8
	vb8T4XBuvX7iunNLk4OL/nLBY+Ahcy+0HWmGIvIy1cX765VCs2UCc7zkhu+sDPWT
	qhCDxJy2PMjLtpl4KGS21r6fX9UymG6X1Zrf1sL5eQJ64nzO3Hjn3J5mnY6XtHJy
	B6w4AF+MqxUZoa3yj/hILtJbN7YbSGw453VnLUYdikAYq/w2zXAOb0Jxq5s5EVj4
	RMuE3wvtJs/CZIb89PgMvlazxDCgKexOpVDNyXZUPWB3wMloDP33OjV7x2EjiCpC
	QIQAWsyCQx/8q4T0dn9w2km/dDnt8pcDsXr4vT0QxgMTisdQU0kaZ8hRZ+aMvY5U
	L5YfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796897643; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iQplZt2I6uDOp8znKmmH5Z+Oh/gWEO0ZkyS2/u62ji2kGSr
	lu2BEYJhQ47jABcMsPIfEg99pAueXL0w9EsyimAhNwT9NapV5B2qI5e+4PtqE1fl
	SF+jBiIwOlk73Iq/d/vlfygfUwVBF8dmHDi9jlQ+E+TVcSOMyNicdm4joP9K5rSh
	gsEb+W3qsAP1mpjab4Vn+mBKu3nhZIvkYQsYmAMJrXdTpHujVnpi6l/SFjo4U1QC
	BC8EWf8WD7EsBY+ZUeaslENaDq/tp075KknEI2IsmaJ2AytfewsM7q1DvyLKvezI
	Q8gX1GLz7c6+IIvMBY/aC+l+fumTM9l2S3YwYhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MgGmo8p7712STl20GHW4IZUDQKCP2UJ5dW7GnJV1I9w=:yn7dXWh1FSyetwEkgJj4qNe2NFz16piqC8ZnzpdD01E=;
X-ME-Sender: <xms:ansaa3g01MUTcUhxCnYWNXYm3LHKrLecdesIOk-iDp76DJ11_OkWCA>
    <xme:ansaa6aliKPhF7jbgoZsplpN0ZwwHvFcI2pIX1dymVDNcF-Iqph4qjm6Y66Y-pw8d
    fwrs9IgqrWAjwr5zfg9bjTXBHgVHKRM6GdvOBtsJNnlXjX8Xr-dhqKD>
X-ME-Received: <xmr:ansaazXN-Ys1X4y0YTH0MAx8c_MNV68zqnOgxiaGZZ2JaC_oWzRi104y9SI42E6dDLgGWPusESY>
X-ME-Proxy-Cause: dmFkZTE0dG2BDEmT/WbU4rzDjDXsl+qvOU/DfZ7+16rqjIwmNX4EhPtqdaL73/vsH6E8JS
    /FlTM8bgHF/S5cdEFkWc0Dcl+/eUBxwonrLzdKNezoGFUD4NCyq3tEiPPcUTJrIEmS0PIG
    AyqcdVSlT4BOri1rkUc0Nuy7qaUvbvfJkbLslJpMiCCpoqK66zcM9lMEwEFBhHBAV4zb/m
    1R9LH1MxZ2uNFL9CJYob9cmgY2nwtCCHpBFfkxiNYP4O3ttjMg4E/UoBmUl9CiDEhrPyuB
    Z+iDf81uKyiVsNcdU36sm19B8CBGoK3RcUZsH2X5TPFcnkcmMER9rQFl/44uRaIJ2CudQi
    33FQnxIx8xqXSiihLbBotklrtWebxOuZJ/xogrtqfDh6rEJ7LKou1A9n55pGQO+KJP4GwI
    lHpaRvksMV1o0xcbsdWkh9LtiJHTIAi+5b6M1HmzHhQXALd4yT0tTIRpUDzKbIMzc5UPQ6
    CqVAwEH9T5FAutDeSxR7qzp/SuCIrmc5TKDM9ytHgLfnbNPjT9yFkYLyuYNeV818yptQaP
    80siY53AvJMTDx/GuXbpXjcqJk/kap/is/j7m01pjKF3vBFmN1Rh3L7omnTR2PesKYKtwp
    Xetw0bwQA4yvoI6F34INSXeXyb8asDcHZELY1Wle2q5KGWe2l3p/28l58kag
X-ME-Proxy: <xmx:ansaayGdA5D4J71aIQvR7uz9Pen_zD2gHtlPrOWYDZQfJJzl0LrtGQ>
    <xmx:ansaa9aXC6I9Z_YOvC2Z58uyZTaxz_xrmw6qt1BKVZacQ5HOGjp6LQ>
    <xmx:ansaaxE2TATMN-IfKcoavClVlDzPvH_NjuikuTEcTdWIVGMXPPfKUg>
    <xmx:ansaaz0uoFwck3jT26oeQjSZXK3Zo9887VXKHE1N3rN9Tn0iHP9Wvg>
    <xmx:a3saaxHpPXPai93oz_CPbCgmpbO7vttgSYzPfq2TnO-tPaNOxkwXSyao>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:14:00 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v2 4/4] selftests/bpf: Test the BPF program iterator
Date: Thu, 10 Dec 2026 11:13:43 +0100
Message-ID: <20261210101343.753227-5-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210101343.753227-1-martynas@pumputis.org>
References: <20261210101343.753227-1-martynas@pumputis.org>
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

A syscall program walks the programs, finds itself and reads its type,
and can call bpf_sys_bpf() in the middle of the walk. Without
CAP_SYS_ADMIN, new() fails with -EPERM and the walk is empty. It also
fails in a bpf_wq callback, even though the kworker has CAP_SYS_ADMIN.

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 .../testing/selftests/bpf/bpf_experimental.h  |  5 +
 .../testing/selftests/bpf/prog_tests/iters.c  | 79 +++++++++++++++
 .../selftests/bpf/progs/iters_bpf_prog.c      | 99 +++++++++++++++++++
 .../bpf/progs/iters_bpf_prog_failure.c        | 82 +++++++++++++++
 4 files changed, 265 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog.c
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c

diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 92ed34e8233f..8c0aa644666f 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -356,6 +356,11 @@ extern int bpf_iter_kmem_cache_new(struct bpf_iter_kmem_cache *it) __weak __ksym
 extern struct kmem_cache *bpf_iter_kmem_cache_next(struct bpf_iter_kmem_cache *it) __weak __ksym;
 extern void bpf_iter_kmem_cache_destroy(struct bpf_iter_kmem_cache *it) __weak __ksym;
 
+struct bpf_iter_bpf_prog;
+extern int bpf_iter_bpf_prog_new(struct bpf_iter_bpf_prog *it) __weak __ksym;
+extern struct bpf_prog *bpf_iter_bpf_prog_next(struct bpf_iter_bpf_prog *it) __weak __ksym;
+extern void bpf_iter_bpf_prog_destroy(struct bpf_iter_bpf_prog *it) __weak __ksym;
+
 struct bpf_iter_dmabuf;
 extern int bpf_iter_dmabuf_new(struct bpf_iter_dmabuf *it) __weak __ksym;
 extern struct dma_buf *bpf_iter_dmabuf_next(struct bpf_iter_dmabuf *it) __weak __ksym;
diff --git a/tools/testing/selftests/bpf/prog_tests/iters.c b/tools/testing/selftests/bpf/prog_tests/iters.c
index c0b6082f345a..104313bf5fcb 100644
--- a/tools/testing/selftests/bpf/prog_tests/iters.c
+++ b/tools/testing/selftests/bpf/prog_tests/iters.c
@@ -21,6 +21,9 @@
 #include "iters_css_task.skel.h"
 #include "iters_css.skel.h"
 #include "iters_task_failure.skel.h"
+#include "iters_bpf_prog.skel.h"
+#include "iters_bpf_prog_failure.skel.h"
+#include "cap_helpers.h"
 
 static void subtest_num_iters(void)
 {
@@ -295,6 +298,79 @@ static void subtest_css_iters(void)
 	iters_css__destroy(skel);
 }
 
+static void run_walk_progs(struct iters_bpf_prog *skel)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	int err;
+
+	skel->bss->new_ret = 1;
+	skel->bss->nr_progs = 0;
+	skel->bss->found_self = 0;
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.walk_progs), &opts);
+	ASSERT_OK(err, "test_run");
+}
+
+static void subtest_bpf_prog_iters(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct bpf_prog_info info = {};
+	__u32 info_len = sizeof(info);
+	struct iters_bpf_prog *skel;
+	int err, fd, ret = 1;
+	__u64 old_caps;
+
+	skel = iters_bpf_prog__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	err = bpf_prog_get_info_by_fd(bpf_program__fd(skel->progs.walk_progs),
+				      &info, &info_len);
+	if (!ASSERT_OK(err, "prog_get_info"))
+		goto cleanup;
+	skel->bss->self_id = info.id;
+
+	run_walk_progs(skel);
+	ASSERT_EQ(skel->bss->new_ret, 0, "new_ret");
+	ASSERT_GE(skel->bss->nr_progs, 2, "nr_progs");
+	ASSERT_EQ(skel->bss->found_self, 1, "found_self");
+	ASSERT_EQ(skel->bss->found_type, BPF_PROG_TYPE_SYSCALL, "found_type");
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.open_while_held), &opts);
+	ASSERT_OK(err, "test_run_open");
+	fd = skel->data->self_fd;
+	if (ASSERT_OK_FD(fd, "self_fd")) {
+		struct bpf_prog_info fd_info = {};
+
+		info_len = sizeof(fd_info);
+		ASSERT_OK(bpf_prog_get_info_by_fd(fd, &fd_info, &info_len), "fd_get_info");
+		ASSERT_EQ(fd_info.id, info.id, "fd_prog_id");
+		close(fd);
+	}
+
+	/* Without CAP_SYS_ADMIN the walk is empty, as with BPF_PROG_GET_NEXT_ID. */
+	if (!ASSERT_OK(cap_disable_effective(1ULL << CAP_SYS_ADMIN, &old_caps),
+		       "cap_disable_effective"))
+		goto cleanup;
+	run_walk_progs(skel);
+	ASSERT_EQ(skel->bss->new_ret, -EPERM, "unpriv_new_ret");
+	ASSERT_EQ(skel->bss->nr_progs, 0, "unpriv_nr_progs");
+	ASSERT_OK(cap_enable_effective(old_caps, NULL), "cap_enable_effective");
+
+	/* In a bpf_wq callback, new() refuses, though the kworker is capable. */
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.start_wq_walk), &opts);
+	if (!ASSERT_OK(err, "test_run_wq") || !ASSERT_OK(opts.retval, "start_wq_walk"))
+		goto cleanup;
+	for (int i = 0; i < 1000; i++) {
+		ret = __atomic_load_n(&skel->data->async_new_ret, __ATOMIC_RELAXED);
+		if (ret != 1)
+			break;
+		usleep(1000);
+	}
+	ASSERT_EQ(ret, -EPERM, "async_new_ret");
+cleanup:
+	iters_bpf_prog__destroy(skel);
+}
+
 void test_iters(void)
 {
 	RUN_TESTS(iters_state_safety);
@@ -319,5 +395,8 @@ void test_iters(void)
 		subtest_css_task_iters();
 	if (test__start_subtest("css"))
 		subtest_css_iters();
+	if (test__start_subtest("bpf_prog"))
+		subtest_bpf_prog_iters();
 	RUN_TESTS(iters_task_failure);
+	RUN_TESTS(iters_bpf_prog_failure);
 }
diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
new file mode 100644
index 000000000000..a894007154d6
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+#include "errno.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u32 self_id;
+int new_ret;
+int nr_progs;
+int found_self;
+int found_type;
+int self_fd = -1;
+
+SEC("syscall")
+int walk_progs(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+	struct bpf_prog *p;
+
+	new_ret = bpf_iter_bpf_prog_new(&it);
+	while ((p = bpf_iter_bpf_prog_next(&it))) {
+		nr_progs++;
+		if (p->aux->id != self_id)
+			continue;
+
+		found_self = 1;
+		found_type = p->type;
+	}
+	bpf_iter_bpf_prog_destroy(&it);
+	return 0;
+}
+
+/* No lock is held between next() calls, so the walk can call bpf_sys_bpf(). */
+SEC("syscall")
+int open_while_held(void *ctx)
+{
+	union bpf_attr attr = {};
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+		if (p->aux->id != self_id)
+			continue;
+		attr.prog_id = p->aux->id;
+		self_fd = bpf_sys_bpf(BPF_PROG_GET_FD_BY_ID, &attr,
+				      offsetofend(union bpf_attr, open_flags));
+		break;
+	}
+	return 0;
+}
+
+/*
+ * In a bpf_wq callback, current is a kworker, whose capabilities are not
+ * those of the task that scheduled it: new() refuses.
+ */
+struct wq_value {
+	struct bpf_wq work;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct wq_value);
+} wq_map SEC(".maps");
+
+/* new() returns 0 or -EPERM: 1 means the callback has not run yet. */
+int async_new_ret = 1;
+
+static int walk_in_wq(void *map, int *key, void *value)
+{
+	struct bpf_iter_bpf_prog it;
+
+	async_new_ret = bpf_iter_bpf_prog_new(&it);
+	bpf_iter_bpf_prog_destroy(&it);
+	return 0;
+}
+
+SEC("syscall")
+int start_wq_walk(void *ctx)
+{
+	struct wq_value *value;
+	__u32 key = 0;
+	int err;
+
+	value = bpf_map_lookup_elem(&wq_map, &key);
+	if (!value)
+		return -ENOENT;
+	err = bpf_wq_init(&value->work, &wq_map, 0);
+	if (err)
+		return err;
+	err = bpf_wq_set_callback(&value->work, walk_in_wq, 0);
+	if (err)
+		return err;
+	return bpf_wq_start(&value->work, 0);
+}
diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c
new file mode 100644
index 000000000000..982de391a338
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+
+char _license[] SEC("license") = "GPL";
+
+/* The kfuncs are registered for syscall programs only. */
+SEC("?fentry.s/" SYS_PREFIX "sys_getpgid")
+__failure __msg("calling kernel function bpf_iter_bpf_prog_new is not allowed")
+int BPF_PROG(iter_bpf_prog_not_syscall)
+{
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+	}
+	return 0;
+}
+
+/* KF_SLEEPABLE keeps them out of bpf_timer callbacks. */
+struct timer_value {
+	struct bpf_timer timer;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct timer_value);
+} timer_map SEC(".maps");
+
+static int walk_in_timer(void *map, int *key, struct bpf_timer *timer)
+{
+	struct bpf_prog *p;
+
+	bpf_for_each(bpf_prog, p) {
+	}
+	return 0;
+}
+
+SEC("?syscall")
+__failure __msg("program must be sleepable to call sleepable kfunc bpf_iter_bpf_prog_new")
+int iter_bpf_prog_in_timer_cb(void *ctx)
+{
+	struct timer_value *value;
+	__u32 key = 0;
+
+	value = bpf_map_lookup_elem(&timer_map, &key);
+	if (!value)
+		return 0;
+	bpf_timer_init(&value->timer, &timer_map, 1 /* CLOCK_MONOTONIC */);
+	bpf_timer_set_callback(&value->timer, walk_in_timer);
+	return 0;
+}
+
+/* destroy() drops the reference on the last program and ends the walk. */
+SEC("?syscall")
+__failure __msg("expected an initialized iter_bpf_prog")
+int iter_bpf_prog_next_after_destroy(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+
+	bpf_iter_bpf_prog_new(&it);
+	bpf_iter_bpf_prog_destroy(&it);
+	bpf_iter_bpf_prog_next(&it);
+	return 0;
+}
+
+/* Every new() must be paired with destroy(). */
+SEC("?syscall")
+__failure __msg("Unreleased reference")
+int iter_bpf_prog_no_destroy(void *ctx)
+{
+	struct bpf_iter_bpf_prog it;
+
+	bpf_iter_bpf_prog_new(&it);
+	bpf_iter_bpf_prog_next(&it);
+	return 0;
+}
-- 
2.43.0

