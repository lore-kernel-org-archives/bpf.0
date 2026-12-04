Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391871;
	b=vc5KEvXPjZpFHzhLBDPzj1WhiRaWaeguEdOPmSTRqhDPLMvDpcq/waABtgNeJI0KxIkP
	 ILV7OeJIhy7BuT8Widco7uYBzjyhPzqVs+Ga6IbckxXy073iEd9c+wax4yoC2LnsFA6hf
	 VpJHKoRnvEbObe0Yfckr8QkI3k2QaBz2rDAN0N1QV22uhYQ62BfiXGRsOUFgew7IvFf5S
	 aEeoM0aHtdx5seQcAOoOu/Zn5KCLeBpDh71jjVcRwVfOPWkPtqrSRCEYK2hOEWjzfcTny
	 tUekpyYl7ZWDxr6Wj6UgETspWQiZI9sjzR49r9+mFuHmpFi9Ahnpf+aoMVWNog5Zkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391871;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=6Z3ChfOIZ5FOqdSOG1osLH0l+gJDiTBq/sOrBCPtkmA=;
	b=kTvPrfWreMbgjFtFb7XDMNGGSRaa6P8LK4lAnaSqi2VKaEf5UYnylaLwR2OXVlxstjU5
	 2prLZfZ40oCV+k3oXjh77ahdOIRjKk/CAorz8KTtyiVqc12AnLKWksip3PggDEhKDI0xi
	 0MyC8I4V1olYqnYbpv4P2TnPeAHVAzbK8RE1du9Nc/d9jJKNQBEDv7kpoNhJZFHdAvpvY
	 8MNzxQWINr+7ei6CTKrMOCEiJJOYcERUxIf+55rXBa5QQP926RHUr8mCGfQ7HFANgySW+
	 LswcZs8Jrsp6BdMt7qqhFVtG4ZwyIBxkIcR1gQt0S//6xN3VmI+Av+i9PjmjRMw+z+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pvvyo3li;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C568606A682
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 13:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C568606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pvvyo3li
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796391870;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6Z3ChfOIZ5FOqdSOG1osLH0l+gJDiTBq/sOrBCPtkmA=;
	b=Pvvyo3liKQ6BcOA3fc/cjsk9uqGeIUAdn9A6m2x1MpGZxrJreBrdEMx5k5Fd43psjGtTBQ
	VN8RCOExjGmrCB64eNMn+3DJbZllpC+cdG45nOKqNjhxskmJIXpS5REAJ1/qrgm6FyMR+t
	6kCRupnrsrITvnurmm1r8QPlgIvwjkk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-227-rcxvw2JoO5uYyEgrOewu6g-1; Fri,
 4 Dec 2026 13:44:22 +0000
X-MC-Unique: rcxvw2JoO5uYyEgrOewu6g-1
X-Mimecast-MFC-AGG-ID: rcxvw2JoO5uYyEgrOewu6g_1796391859
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C408188FE4B;
	Fri,  4 Dec 2026 13:44:19 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE7BC1955E80;
	Fri,  4 Dec 2026 13:44:12 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF program
Date: Fri,  4 Dec 2026 14:44:01 +0100
Message-ID: <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
In-Reply-To: <cover.1796391323.git.vmalik@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The BPF JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf:
Support for hardening against JIT spraying") and follow-ups flushes the
indirect branch predictors (IBPB on x86, via bpf_arch_pred_flush()) when
cBPF JIT memory is reused, to drop stale predictions trained by code
that previously occupied that memory. The flush is currently broadcast
to every online CPU with on_each_cpu(). On systems with isolated CPUs
running latency-sensitive workloads this is a serious regression: an
unprivileged cBPF load/free forces an IPI and an IBPB onto CPUs that
never run BPF, stealing time and wiping their branch predictors.

A flush is only ever needed on a CPU that has actually executed JITed
BPF code since the last flush - that is the only way a stale prediction
for a reused JIT chunk can exist there. Introduce a per-CPU flag,
bpf_prog_ran, recording that the CPU has executed a BPF program, so that
arch code can later target the flush at exactly those CPUs instead of
all of them.

The flag is set for any BPF program, not just cBPF: the flush is
triggered by a cBPF allocation, but the stale prediction being dropped
may have been trained by whatever previously occupied the reused chunk,
including an eBPF program.

The flag is set after the program executes (in __bpf_prog_run() and in
the trampoline exit helpers), so that a flush racing with the program
cannot clear the flag while predictions trained by that program are
still live. The mechanism is gated behind the bpf_pred_flush_enabled
static key, so there is no cost unless the mitigation is active.

This commit only introduces the flag; the x86 flush starts consuming it
in a follow-up change.

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 include/linux/filter.h  | 27 ++++++++++++++++++++++++++-
 kernel/bpf/core.c       |  8 ++++++++
 kernel/bpf/trampoline.c |  5 +++++
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 275c89ed7574..cb408ddbca2f 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -873,6 +873,31 @@ typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
 					  unsigned int (*bpf_func)(const void *,
 								   const struct bpf_insn *));
 
+DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
+DECLARE_PER_CPU(bool, bpf_prog_ran);
+
+/*
+ * When BPF JIT-spraying mitigation is in place, record, on the current CPU,
+ * that a JITed BPF program has just executed.
+ *
+ * The mitigation flushes the indirect branch predictors (IBPB on x86) when cBPF
+ * JIT memory is reused, to drop stale predictions from the code that previously
+ * occupied that memory. That flush is only ever needed on CPUs that have
+ * actually executed BPF since the last flush, so arch code consults this flag
+ * to target those CPUs.
+ */
+static __always_inline void bpf_prog_mark_ran(void)
+{
+	bool *ran;
+
+	if (!static_branch_unlikely(&bpf_pred_flush_enabled))
+		return;
+
+	ran = raw_cpu_ptr(&bpf_prog_ran);
+	if (!READ_ONCE(*ran))
+		WRITE_ONCE(*ran, true);
+}
+
 static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
 					  const void *ctx,
 					  bpf_dispatcher_fn dfunc)
@@ -898,6 +923,7 @@ static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
 	} else {
 		ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
 	}
+	bpf_prog_mark_ran();
 	return ret;
 }
 
@@ -1598,7 +1624,6 @@ typedef void (*bpf_jit_fill_hole_t)(void *area, unsigned int size);
  */
 void bpf_arch_pred_flush(void);
 DECLARE_STATIC_CALL(bpf_arch_pred_flush, bpf_arch_pred_flush);
-DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 
 void bpf_jit_fill_hole_with_zero(void *area, unsigned int size);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 143fa134fea5..d7f0aa01029f 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1204,6 +1204,14 @@ DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_arch_pred_flush);
  * static branch instead of repeatedly querying the static call target.
  */
 DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
+EXPORT_SYMBOL(bpf_pred_flush_enabled);
+
+/*
+ * Set on a CPU once it has executed a JITed BPF program since the last
+ * predictor flush; see bpf_prog_mark_ran() and bpf_arch_pred_flush().
+ */
+DEFINE_PER_CPU(bool, bpf_prog_ran);
+EXPORT_PER_CPU_SYMBOL(bpf_prog_ran);
 
 #define BPF_PROG_SIZE_TO_NBITS(size)	(round_up(size, BPF_PROG_CHUNK_SIZE) / BPF_PROG_CHUNK_SIZE)
 
diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index 619297eae8c1..43c1b2fb8839 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -1382,6 +1382,7 @@ static void notrace __bpf_prog_exit_recur(struct bpf_prog *prog, u64 start,
 					  struct bpf_tramp_run_ctx *run_ctx)
 	__releases(RCU)
 {
+	bpf_prog_mark_ran();
 	/* Before the exit, which can enable preemption: time off the CPU is not run time */
 	update_prog_stats(prog, start);
 	bpf_prog_exit_run_ctx(prog, &run_ctx->run_ctx);
@@ -1406,6 +1407,7 @@ static void notrace __bpf_prog_exit_lsm_cgroup(struct bpf_prog *prog, u64 start,
 					       struct bpf_tramp_run_ctx *run_ctx)
 	__releases(RCU)
 {
+	bpf_prog_mark_ran();
 	bpf_reset_run_ctx(run_ctx->run_ctx.saved_run_ctx);
 
 	rcu_read_unlock_migrate();
@@ -1430,6 +1432,7 @@ u64 notrace __bpf_prog_enter_sleepable_recur(struct bpf_prog *prog,
 void notrace __bpf_prog_exit_sleepable_recur(struct bpf_prog *prog, u64 start,
 					     struct bpf_tramp_run_ctx *run_ctx)
 {
+	bpf_prog_mark_ran();
 	update_prog_stats(prog, start);
 	bpf_prog_exit_run_ctx(prog, &run_ctx->run_ctx);
 	migrate_enable();
@@ -1451,6 +1454,7 @@ static u64 notrace __bpf_prog_enter_sleepable(struct bpf_prog *prog,
 static void notrace __bpf_prog_exit_sleepable(struct bpf_prog *prog, u64 start,
 					      struct bpf_tramp_run_ctx *run_ctx)
 {
+	bpf_prog_mark_ran();
 	bpf_reset_run_ctx(run_ctx->run_ctx.saved_run_ctx);
 
 	update_prog_stats(prog, start);
@@ -1473,6 +1477,7 @@ static void notrace __bpf_prog_exit(struct bpf_prog *prog, u64 start,
 				    struct bpf_tramp_run_ctx *run_ctx)
 	__releases(RCU)
 {
+	bpf_prog_mark_ran();
 	bpf_reset_run_ctx(run_ctx->run_ctx.saved_run_ctx);
 
 	update_prog_stats(prog, start);
-- 
2.56.1

