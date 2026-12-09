Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840782;
	b=1a2h6txWkZQ4OeRlj7MkbUv0h0uYdHYYm8T218gMrHumRiKIBVFxrj4vXscH/1H9Y9mR
	 dfFio7R/AOZqZTf48SlFJDltkyqIQFAsd77lTlBkkUOpooMuFFecBHO21bvOHaetBq87n
	 FKMSgxsXignzjqpJUoApsg8fEy+3iLE7fHjuWNRCe0tmn7WavVUWRIRS6o5XnSuZBfjQv
	 l9NvYPa4esviMH6f3oaQuspnr6ibbEQC3yMB1lk9jrHL0lYi+tdIv9ZEtw1hpiOxqfQLx
	 OYWtkAYniH9ZwWcKjjiKLlHBCycu48xFV2nUm7pIgFXZUU2OzLu1X5TeJlfn/zmOY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840782;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=sM2n+byXcKo8DPCFzlVKAk2ptxOlz9fKuZhirTK/qUw=;
	b=hE6vxQMZJRnx0AnUxmfN7gUXgACUOJLzp1RvB0+mrc341sBeVTbQZlKl+YAm9ufxU5b5
	 hI398qYKaBkwTMCWBs06aHnIR3bPH2LgGuIFuFnhNas1QxW2Ju3agBQNMirrkGlhwwejk
	 3ydf81zwcAvl7UedmhbbZSw9MgTVQXBGoOfAlSjd3OwEX3Wi/hEA8519RwAsLyjMomqWV
	 Ve4N+hxO9k0BhHdQwHm/+EZPRC9oLwuWBnuZCy4IynFxBsvpB+7reKhDrCvlxZ1smVPoI
	 Nf0dkvPenhTg/kxpI6fUXnFQFhfR/O4iqpiyhNPcIstXQkHLZWu2Z+RXEVeFz9f/Rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FUydKKKQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8806F606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8806F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FUydKKKQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796840781;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sM2n+byXcKo8DPCFzlVKAk2ptxOlz9fKuZhirTK/qUw=;
	b=FUydKKKQQknpU/i3+EeMbbts0StvbkB8uK433vFRN3H4I8kRFl170YLi8sbZqSTQjmJ6aS
	Hbg8mCoaGfq+rQzdtIWKdRd3nMwJ41u647wNIASuAg95JFebyfWnVP75SjmqAFFdlhWhiH
	+3ADYodOjzQn123++5SIZ5MubKtI+kY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-163-YmTCC1ixNEmlHWsDIEjQzw-1; Wed,
 9 Dec 2026 18:26:13 +0000
X-MC-Unique: YmTCC1ixNEmlHWsDIEjQzw-1
X-Mimecast-MFC-AGG-ID: YmTCC1ixNEmlHWsDIEjQzw_1796840772
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 29B3A1845529;
	Wed,  9 Dec 2026 18:26:12 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 389C61800669;
	Wed,  9 Dec 2026 18:26:10 +0000 (UTC)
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
Subject: [RFC PATCH bpf-next 2/2] selftests/bpf: Test reading user floating-point registers
Date: Wed,  9 Dec 2026 10:26:01 -0800
Message-ID: <20261209182601.2492487-3-deparker@redhat.com>
In-Reply-To: <20261209182601.2492487-1-deparker@redhat.com>
References: <20261209182601.2492487-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On x86-64 and arm64, read the registers of all eight floating-point
arguments in one call at uprobe entry, and the return value register at
return. Both architectures pass them in the low half of 16-byte
registers: XMM0-XMM7, in struct fxregs_state, and V0-V7, in struct
user_fpsimd_state. Check that a range past the end of the register set,
or one whose end wraps around, gives -EINVAL.

On every architecture, check that the kfunc returns -EOPNOTSUPP and
zeroes the destination in a kprobe and a kprobe.multi probe on the
getpgid syscall from the test thread, and returns -EAGAIN in a uprobe
with interrupts disabled.

In the verifier, check that dst__sz is bounded by the destination, that
a non-context first argument is rejected, and that other program types
can't call the kfunc.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 .../bpf/prog_tests/uprobe_user_fpregs.c       | 73 +++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../selftests/bpf/progs/uprobe_user_fpregs.c  | 90 +++++++++++++++++++
 .../bpf/progs/verifier_user_fpregs.c          | 41 +++++++++
 4 files changed, 206 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_fpregs.c

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
new file mode 100644
index 000000000000..0a260bfa1580
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
@@ -0,0 +1,73 @@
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
+static void subtest_uprobe(struct uprobe_user_fpregs *skel)
+{
+#if defined(__x86_64__) || defined(__aarch64__)
+	static const double in[8] = { 1, 2, 4, 8, 16, 32, 64, 128 };
+	double sum;
+	int i;
+
+	sum = user_fpregs_trigger_fp8(in[0], in[1], in[2], in[3],
+				      in[4], in[5], in[6], in[7]);
+	ASSERT_EQ(skel->bss->args_rc, 0, "args_rc");
+	/* Each argument is in the low half of its 16-byte register. */
+	for (i = 0; i < ARRAY_SIZE(in); i++)
+		ASSERT_MEMEQ(&skel->bss->args[2 * i], &in[i], sizeof(in[i]), "arg");
+	ASSERT_EQ(skel->bss->ret_rc, 0, "ret_rc");
+	ASSERT_MEMEQ(&skel->bss->ret_val, &sum, sizeof(sum), "ret_val");
+	ASSERT_EQ(skel->bss->past_end_rc, -EINVAL, "past_end_rc");
+	ASSERT_EQ(skel->bss->wrap_rc, -EINVAL, "wrap_rc");
+#else
+	test__skip();
+#endif
+}
+
+/* With interrupts disabled, the kfunc must not call the FP regset getters. */
+static void subtest_irqs_disabled(struct uprobe_user_fpregs *skel)
+{
+	skel->bss->irq_rc = 0;
+	user_fpregs_trigger_fp8(1, 2, 3, 4, 5, 6, 7, 8);
+	ASSERT_EQ(skel->bss->irq_rc, -EAGAIN, "irq_rc");
+}
+
+/* Kernel probes must not read user registers; the destination is zeroed. */
+static void subtest_kprobe_refused(struct uprobe_user_fpregs *skel)
+{
+	syscall(__NR_getpgid, 0);
+	ASSERT_EQ(skel->bss->kprobe_rc, -EOPNOTSUPP, "kprobe_rc");
+	ASSERT_EQ(skel->bss->kprobe_val, 0, "kprobe_val");
+	ASSERT_EQ(skel->bss->kmulti_rc, -EOPNOTSUPP, "kmulti_rc");
+	ASSERT_EQ(skel->bss->kmulti_val, 0, "kmulti_val");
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
+	skel->bss->tid = sys_gettid();
+	if (!ASSERT_OK(uprobe_user_fpregs__attach(skel), "attach"))
+		goto cleanup;
+
+	if (test__start_subtest("uprobe"))
+		subtest_uprobe(skel);
+	if (test__start_subtest("irqs_disabled"))
+		subtest_irqs_disabled(skel);
+	if (test__start_subtest("kprobe_refused"))
+		subtest_kprobe_refused(skel);
+
+cleanup:
+	uprobe_user_fpregs__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index f6bc573886b4..b0a380b860b8 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -156,6 +156,7 @@
 #include "verifier_unwind.skel.h"
 #include "verifier_unpriv_perf.skel.h"
 #include "verifier_uprobe_write_ctx.skel.h"
+#include "verifier_user_fpregs.skel.h"
 #include "verifier_value_adj_spill.skel.h"
 #include "verifier_value.skel.h"
 #include "verifier_value_illegal_alu.skel.h"
@@ -385,6 +386,7 @@ void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
 void test_verifier_unwind(void)               { RUN(verifier_unwind); }
 void test_verifier_unpriv_perf(void)          { RUN(verifier_unpriv_perf); }
 void test_verifier_uprobe_write_ctx(void)     { RUN(verifier_uprobe_write_ctx); }
+void test_verifier_user_fpregs(void)          { RUN(verifier_user_fpregs); }
 void test_verifier_value_adj_spill(void)      { RUN(verifier_value_adj_spill); }
 void test_verifier_value(void)                { RUN(verifier_value); }
 void test_verifier_value_illegal_alu(void)    { RUN(verifier_value_illegal_alu); }
diff --git a/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
new file mode 100644
index 000000000000..7b910bbb751f
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
@@ -0,0 +1,90 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+/*
+ * Where NT_PRFPREG keeps the 16-byte register of the nth FP argument, for the
+ * architectures the uprobe subtest runs on.
+ */
+#if defined(__TARGET_ARCH_x86)
+#define FP_ARG_OFFSET(n) (offsetof(struct fxregs_state, xmm_space) + 16 * (n))
+#define FPREGS_SIZE	sizeof(struct fxregs_state)
+#elif defined(__TARGET_ARCH_arm64)
+#define FP_ARG_OFFSET(n) (offsetof(struct user_fpsimd_state, vregs) + 16 * (n))
+#define FPREGS_SIZE	sizeof(struct user_fpsimd_state)
+#else
+#define FP_ARG_OFFSET(n) 0
+#define FPREGS_SIZE	0
+#endif
+
+int tid;
+
+__u64 args[16];		/* the 16-byte registers of the first 8 FP arguments */
+int args_rc;
+int past_end_rc;
+int wrap_rc;
+
+SEC("uprobe//proc/self/exe:user_fpregs_trigger_fp8")
+int BPF_UPROBE(handle_entry)
+{
+	__u64 buf[2];
+
+	args_rc = bpf_get_user_fpregs(ctx, args, sizeof(args), FP_ARG_OFFSET(0));
+	past_end_rc = bpf_get_user_fpregs(ctx, buf, sizeof(buf), FPREGS_SIZE - 8);
+	wrap_rc = bpf_get_user_fpregs(ctx, buf, sizeof(buf), 0xfffffff8);
+	return 0;
+}
+
+__u64 ret_val;
+int ret_rc;
+
+SEC("uretprobe//proc/self/exe:user_fpregs_trigger_fp8")
+int BPF_URETPROBE(handle_return)
+{
+	ret_rc = bpf_get_user_fpregs(ctx, &ret_val, sizeof(ret_val), FP_ARG_OFFSET(0));
+	return 0;
+}
+
+int irq_rc;
+
+SEC("uprobe//proc/self/exe:user_fpregs_trigger_fp8")
+int BPF_UPROBE(handle_irqs_off)
+{
+	unsigned long flags;
+	__u64 v;
+
+	bpf_local_irq_save(&flags);
+	irq_rc = bpf_get_user_fpregs(ctx, &v, sizeof(v), 0);
+	bpf_local_irq_restore(&flags);
+	return 0;
+}
+
+int kprobe_rc;
+__u64 kprobe_val;
+
+SEC("kprobe/" SYS_PREFIX "sys_getpgid")
+int kernel_probe(struct pt_regs *ctx)
+{
+	if ((__u32)bpf_get_current_pid_tgid() != tid)
+		return 0;
+	kprobe_val = 42;
+	kprobe_rc = bpf_get_user_fpregs(ctx, &kprobe_val, sizeof(kprobe_val), 0);
+	return 0;
+}
+
+int kmulti_rc;
+__u64 kmulti_val;
+
+SEC("kprobe.multi/" SYS_PREFIX "sys_getpgid")
+int kernel_multi_probe(struct pt_regs *ctx)
+{
+	if ((__u32)bpf_get_current_pid_tgid() != tid)
+		return 0;
+	kmulti_val = 42;
+	kmulti_rc = bpf_get_user_fpregs(ctx, &kmulti_val, sizeof(kmulti_val), 0);
+	return 0;
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c b/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c
new file mode 100644
index 000000000000..82744190ee3e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_user_fpregs.c
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+SEC("uprobe")
+__description("bpf_get_user_fpregs: dst__sz past the end of the stack is rejected")
+__failure __msg("R2 and R3 memory, len pair leads to invalid memory access")
+int user_fpregs_overflow(void *ctx)
+{
+	__u64 v = 0;
+
+	/* 16 bytes into an 8-byte stack variable */
+	bpf_get_user_fpregs(ctx, &v, 16, 0);
+	return 0;
+}
+
+SEC("uprobe")
+__description("bpf_get_user_fpregs: a non-context pointer is rejected")
+__failure __msg("R1 type=fp expected=ctx")
+int user_fpregs_fake_ctx(void *ctx)
+{
+	__u64 regs[32] = {};
+	__u64 v = 0;
+
+	bpf_get_user_fpregs((void *)regs, &v, sizeof(v), 0);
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
+	bpf_get_user_fpregs(ctx, &v, sizeof(v), 0);
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.1

