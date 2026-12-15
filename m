Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350885;
	b=ol2XwG+U2iSwP0SlDyjX2Rgo9Y8NzvGd8Dix7osYLuNvYiwp/Qz/apOZXq+Q0/lxWtMV
	 n7q2H3RscSZaUtT5hrXRQknlH0e3vw4yifnWGNtRw7G7TNPk8EP1XHALiHdEBV15LL7Zh
	 IzYUGvxWypigCR82/uBODKm9/tEETkzVrO3t3kM51zz7fhqdv8R0Bz0ZnTKovdDbxKVIS
	 B2WgFqceP10M0cY0yTDcKvgFjP7/pk8gzuApILBCv40DYFIfRybQvKlcyYLMunUlyAgOo
	 3NP9UKNio6um441CTN29xHzAlmwBw8D4Vmw5OXDyKvTc45GVf8W1GLXFCnQbnjrR6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350885;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=TBDjExkdxb9OJl0aQFIrjwAE01jkvH6qP6So/t+1Vew=;
	b=LuuunwZSVzrULF+JzLaZ2+745m0imXy9ArAuQVzrHsXqrYzIUw3avstGyo05V3ultt2J
	 gu8YS9GiBL78xn6IRCgTlKcG71RtRoTk+hISKi9XQqA8vLN16TVbLbqckPWmKirJxIapq
	 xRX934EeqmDsnuJ8fQ5/Mq1rdoMMkBTSByZcx8bODfFTjz2+HJw3yHW8rg9tSR5y/e8sh
	 dmE1cwrEv6fxNOLZhqXpwPXklnpslG0DwdB9BlVK91bX6KV8sMRrgcK1I98vCH8caH23O
	 h5JDS18Bdu/8Q56DB/O9mXzgwjpNVOR7rc59noODBGKjROSHt3R4b/gvU6MO+4EFlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eoHc3j1B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957F4606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eoHc3j1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797350883;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TBDjExkdxb9OJl0aQFIrjwAE01jkvH6qP6So/t+1Vew=;
	b=eoHc3j1BqLx74QM342ZagOs8yHSlQSnSqCc2ByNmSzVewrbByU2Ynj0TN/nLshr90P2IyR
	+8vA72TNufD2ukUUo4TmkKx8bbHF+uvZxD5aOVrR6oZ8RUbP3XHASfIHUZXCXYs/DIizqj
	xA6RajvKJG860q5moalD5fq7MQGYHTQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-101-FI0k2u7BOPem_tkyCmMjgg-1; Tue,
 15 Dec 2026 16:07:58 +0000
X-MC-Unique: FI0k2u7BOPem_tkyCmMjgg-1
X-Mimecast-MFC-AGG-ID: FI0k2u7BOPem_tkyCmMjgg_1797350877
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 48F00195606E;
	Tue, 15 Dec 2026 16:07:56 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0EAFC1800BFB;
	Tue, 15 Dec 2026 16:07:53 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Test reading user floating-point registers
Date: Tue, 15 Dec 2026 08:07:47 -0800
Message-ID: <20261215160747.3000160-3-deparker@redhat.com>
In-Reply-To: <20261215160747.3000160-1-deparker@redhat.com>
References: <20261215160747.3000160-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Test bpf_get_user_fpregs() on x86-64 and arm64, where the first eight
floating-point arguments are in XMM0-7 (struct fxregs_state) or V0-7
(struct user_fpsimd_state). A sleepable uprobe reads them and a
uretprobe reads the return value. The destination is 16 bytes longer
than the register set, to check that the kfunc returns the size of the
register set.

Also test that a bpf_wq callback gets -EPERM, and that the verifier
rejects the kfunc in a kprobe, with interrupts disabled, past the end of
the destination, and in a non-KPROBE program. The bpf_wq subtest skips
where bpf_wq_init() fails with -ENOMEM, as on ppc64, which lacks the
cmpxchg_double that kmalloc_nolock() needs.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 .../bpf/prog_tests/uprobe_user_fpregs.c       | 79 +++++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../selftests/bpf/progs/uprobe_user_fpregs.c  | 86 +++++++++++++++++++
 .../bpf/progs/verifier_user_fpregs.c          | 54 ++++++++++++
 4 files changed, 221 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_fpregs.c

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
new file mode 100644
index 000000000000..e6f2f484b193
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "uprobe_user_fpregs.skel.h"
+
+/* __weak stops inlining and constant propagation into the arguments. */
+__weak double user_fpregs_trigger_fp8(double a, double b, double c, double d,
+				      double e, double f, double g, double h)
+{
+	return a + b + c + d + e + f + g + h;
+}
+
+__weak void user_fpregs_trigger_wq(void)
+{
+	asm volatile ("");
+}
+
+static void subtest_uprobe(struct uprobe_user_fpregs *skel)
+{
+#if defined(__x86_64__) || defined(__aarch64__)
+	static const double in[8] = { 1, 2, 4, 8, 16, 32, 64, 128 };
+	size_t size = sizeof(skel->bss->fpregs);
+	double sum;
+	int i;
+
+	sum = user_fpregs_trigger_fp8(in[0], in[1], in[2], in[3],
+				      in[4], in[5], in[6], in[7]);
+	if (!ASSERT_EQ(skel->bss->entry_rc, size - 16, "entry_rc"))
+		return;
+	/* Each argument is in the low half of its 16-byte register. */
+	for (i = 0; i < ARRAY_SIZE(in); i++)
+		ASSERT_MEMEQ(&skel->bss->args[2 * i], &in[i], sizeof(in[i]), "arg");
+
+	ASSERT_EQ(skel->bss->ret_rc, sizeof(skel->bss->ret_fpregs), "ret_rc");
+	ASSERT_MEMEQ(&skel->bss->ret_val, &sum, sizeof(sum), "ret_val");
+#else
+	test__skip();
+#endif
+}
+
+/* bpf_wq callbacks run in a kworker, not in the probed task. */
+static void subtest_async_cb(struct uprobe_user_fpregs *skel)
+{
+	int i;
+
+	user_fpregs_trigger_wq();
+	/* bpf_wq_init() needs kmalloc_nolock(), which fails without cmpxchg_double */
+	if (skel->bss->wq_init_rc == -ENOMEM) {
+		test__skip();
+		return;
+	}
+	for (i = 0; i < 10000; i++) {
+		if (__atomic_load_n(&skel->bss->wq_done, __ATOMIC_ACQUIRE))
+			break;
+		usleep(1000);
+	}
+	if (!ASSERT_EQ(skel->bss->wq_done, 1, "wq_done"))
+		return;
+	ASSERT_EQ(skel->bss->wq_rc, -EPERM, "wq_rc");
+}
+
+void test_uprobe_user_fpregs(void)
+{
+	struct uprobe_user_fpregs *skel;
+
+	skel = uprobe_user_fpregs__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	if (!ASSERT_OK(uprobe_user_fpregs__attach(skel), "attach"))
+		goto cleanup;
+
+	if (test__start_subtest("uprobe"))
+		subtest_uprobe(skel);
+	if (test__start_subtest("async_cb"))
+		subtest_async_cb(skel);
+
+cleanup:
+	uprobe_user_fpregs__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 2a96a3fb6e62..dcdc8299422e 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -158,6 +158,7 @@
 #include "verifier_unwind.skel.h"
 #include "verifier_unpriv_perf.skel.h"
 #include "verifier_uprobe_write_ctx.skel.h"
+#include "verifier_user_fpregs.skel.h"
 #include "verifier_value_adj_spill.skel.h"
 #include "verifier_value.skel.h"
 #include "verifier_value_illegal_alu.skel.h"
@@ -419,6 +420,7 @@ void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
 void test_verifier_unwind(void)               { RUN(verifier_unwind); }
 void test_verifier_unpriv_perf(void)          { RUN(verifier_unpriv_perf); }
 void test_verifier_uprobe_write_ctx(void)     { RUN(verifier_uprobe_write_ctx); }
+void test_verifier_user_fpregs(void)          { RUN(verifier_user_fpregs); }
 void test_verifier_value_adj_spill(void)      { RUN(verifier_value_adj_spill); }
 void test_verifier_value(void)                { RUN(verifier_value); }
 void test_verifier_value_illegal_alu(void)    { RUN(verifier_value_illegal_alu); }
diff --git a/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
new file mode 100644
index 000000000000..2998472a1bd5
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_experimental.h"
+
+char _license[] SEC("license") = "GPL";
+
+/*
+ * The size of NT_PRFPREG and where it keeps the 16-byte register of the
+ * nth FP argument, for the architectures the uprobe subtest runs on.
+ */
+#if defined(__TARGET_ARCH_x86)
+#define FP_ARG_OFFSET(n) (offsetof(struct fxregs_state, xmm_space) + 16 * (n))
+#define FPREGS_SIZE	sizeof(struct fxregs_state)
+#elif defined(__TARGET_ARCH_arm64)
+#define FP_ARG_OFFSET(n) (offsetof(struct user_fpsimd_state, vregs) + 16 * (n))
+#define FPREGS_SIZE	sizeof(struct user_fpsimd_state)
+#else
+#define FP_ARG_OFFSET(n) 0
+#define FPREGS_SIZE	512
+#endif
+
+/* 16 bytes longer than the register set, to check the size returned */
+__u8 fpregs[FPREGS_SIZE + 16];
+int entry_rc;
+__u64 args[16];		/* the 16-byte registers of the first 8 FP arguments */
+
+SEC("uprobe.s//proc/self/exe:user_fpregs_trigger_fp8")
+int handle_entry(void *ctx)
+{
+	entry_rc = bpf_get_user_fpregs(fpregs, sizeof(fpregs));
+	__builtin_memcpy(args, fpregs + FP_ARG_OFFSET(0), sizeof(args));
+	return 0;
+}
+
+__u8 ret_fpregs[FPREGS_SIZE];
+int ret_rc;
+__u64 ret_val;
+
+SEC("uretprobe.s//proc/self/exe:user_fpregs_trigger_fp8")
+int handle_return(void *ctx)
+{
+	ret_rc = bpf_get_user_fpregs(ret_fpregs, sizeof(ret_fpregs));
+	__builtin_memcpy(&ret_val, ret_fpregs + FP_ARG_OFFSET(0), sizeof(ret_val));
+	return 0;
+}
+
+struct elem {
+	struct bpf_wq w;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct elem);
+} wq_map SEC(".maps");
+
+int wq_init_rc;
+int wq_rc;
+int wq_done;
+
+static int wq_cb(void *map, int *key, void *value)
+{
+	__u64 val;
+
+	wq_rc = bpf_get_user_fpregs(&val, sizeof(val));
+	__sync_fetch_and_add(&wq_done, 1);
+	return 0;
+}
+
+SEC("uprobe.s//proc/self/exe:user_fpregs_trigger_wq")
+int handle_wq(void *ctx)
+{
+	struct elem *e;
+	int key = 0;
+
+	e = bpf_map_lookup_elem(&wq_map, &key);
+	if (!e)
+		return 0;
+	wq_init_rc = bpf_wq_init(&e->w, &wq_map, 0);
+	if (wq_init_rc || bpf_wq_set_callback(&e->w, wq_cb, 0))
+		return 0;
+	bpf_wq_start(&e->w, 0);
+	return 0;
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c b/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c
new file mode 100644
index 000000000000..29c17ecaa94d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+SEC("uprobe.s")
+__description("bpf_get_user_fpregs: dst__sz past the end of the stack is rejected")
+__failure __msg("R1 and R2 memory, len pair leads to invalid memory access")
+int user_fpregs_overflow(void *ctx)
+{
+	__u64 v = 0;
+
+	/* 16 bytes into an 8-byte stack variable */
+	bpf_get_user_fpregs(&v, 16);
+	return 0;
+}
+
+SEC("kprobe")
+__description("bpf_get_user_fpregs: not available to kprobes")
+__failure __msg("program must be sleepable to call sleepable kfunc bpf_get_user_fpregs")
+int user_fpregs_kprobe(void *ctx)
+{
+	__u64 v;
+
+	bpf_get_user_fpregs(&v, sizeof(v));
+	return 0;
+}
+
+SEC("uprobe.s")
+__description("bpf_get_user_fpregs: not available with interrupts disabled")
+__failure __msg("kernel func bpf_get_user_fpregs is sleepable within IRQ-disabled region")
+int user_fpregs_irqs_off(void *ctx)
+{
+	unsigned long flags;
+	__u64 v;
+
+	bpf_local_irq_save(&flags);
+	bpf_get_user_fpregs(&v, sizeof(v));
+	bpf_local_irq_restore(&flags);
+	return 0;
+}
+
+SEC("tc")
+__description("bpf_get_user_fpregs: not available to non-kprobe program types")
+__failure __msg("calling kernel function bpf_get_user_fpregs is not allowed")
+int user_fpregs_wrong_prog_type(void *ctx)
+{
+	__u64 v = 0;
+
+	bpf_get_user_fpregs(&v, sizeof(v));
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.1

