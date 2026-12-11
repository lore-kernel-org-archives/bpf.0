Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031891;
	b=BVJOH8sZxmBLBh+Pgx3jV+1AX7laAK/gaCNNnpISUO5cMDW/8oGHjc5CiPbGFRPhHXhz
	 oHycta8rXPye+AMRqSc2C0X8qPxgaFWwo0rG7yAmTzjTICFkPMqi1+am41V/KRHLx99V+
	 Q6QJgtcP9d5CHe5kFoY2hatPKeRuYVqZa8U1UXaebXp4giWv4os/RtlXjLCHJBuvhsxcH
	 tSopokL93cZy2CKF61USswuCQ9ATxNSgs24ghBbl6SHMvRZNilLfeCUbD0a28qw7esP9e
	 oiSd15kRHFMBHKCwnSDWzSYprs6uUwNp/wHfjS1xrP8MsG5X2niVasy8RRMgwsZrM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G8NbSrQhyrZfN1mDapdsAXSBdZt8ArMErJVxrPWMne0=;
	b=rBXnxJOAYqzvQtGswN3DXc0KXfjLsfcMqgzzsBKphIA7iGN1OctyGhYI/K/1dc9v+r8A
	 aMsVEA/E2QZ89K6cGbe0z7zHTh9vAlXhA177Y6CwyQlK+EX6rQXqJeR/WFURc59HbXtmq
	 AgWqZPmbQOhVm0i9CpXUdJ2N8l0JXCx6QnUMfCNEEC7fYAi1jmOF0q3iiGFu9QJLfFV9F
	 ObE5U6fBHsPry8JJaiGjCDcotOPgTeSyugW5TFsIxOdapbjAqs79KOzP0qchoiKEwBycM
	 Cl5kT08E1Q88IHyg6i7a1Rz+8+zBAQHEaNj2bQpHjTvp65zIlYPQ0MJvYZfNCSRgdiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGvy0rGA;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBF0606A329
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGvy0rGA
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce18a820a28so906061a12.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031890; x=1797636690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8NbSrQhyrZfN1mDapdsAXSBdZt8ArMErJVxrPWMne0=;
        b=VGvy0rGAWdGn7ccZdUUdSWEnDXXMxl4Igmx7zK+GQsoMyKAM7oWZrtZJSaofNb019I
         EiFRvoEuZb5C27ffYO93siOCdbNY0uIlqgb9Pngq2QQ3n4LFrrE8DOmiQquijH2SRmn6
         l8qJJLFZgiyuDExlPvdSOwG6vBTQ/wOnRqdEEeW3P1rJf5iJDVC7gVIeJiROGicqQpbL
         DWuhxqKNacmlk2EA7bBtcL2s89rVr8dGZW7Q+Oa+aOu7mOM6StiT0LwplxrkmHX4Qf7M
         UBdEXZdtcmjbaUyYqq/PIiWZoteWXmpEj8lU17ods5wANTfs4Ga7XWXrTEgaHgNMckgr
         KH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031890; x=1797636690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8NbSrQhyrZfN1mDapdsAXSBdZt8ArMErJVxrPWMne0=;
        b=ZJKJ25mYQlNUC+9ixHmfl4APFHx2bB/hAPfj7LlLv6+Psycoz5M+y4U52HZnsSNa8I
         B6gOENFxVkUlHx7nUDyQS6KUoQYfOCpUB4xiKzOpDdX8GreWyobLbt76D1HbuF00x9rn
         WBwmtyVIYJpJ7eSXBkkm3wam65lR4I+Qv8MB+iCJ/+XsDPdatMWljTeMviRbU46aB3iE
         nQAGvPRGIPx5nN0hLRqbxV59kH/zpo8/0kiEyRZK0lWd6qyBLg3UJ0+GRYVW5CBjTPOP
         uiRWrXMlfBI/ISXwThhTVj7s69Q73nb0RF22LsZ2B1dRtogmCN1wBox0u2QmyO6uY5Yt
         kzjg==
X-Gm-Message-State: AB4q+uHxy5A8YUzk0brkxxTG+8SdSDZY7qd/jjfWv2MfMV6q78WoyiBf
	etM8Zlxt9Acw2/3datFx8Jm/3az3gQMMhqxWI+y0Cf/Hbt9+A3pN3IgDIknupw==
X-Gm-Gg: AZFdTZdkbL1IQCkaMaI8DLF2kzGFOdkyJQmGUIWFcaMp64MTkaO0SvQG3CTwzDibzgB
	nYlIPHUPCYHiayE7JFdTPMplMoaYxe3UKzc1UtR5CH1H+d6yO9qEDBWsMpH8VQCWo+u8Xhsz4x+
	2cDdDYrZnMUKi7u6oDRpKbJn5gIJMQtPExIXsgiforPezMkiNbfC7lLREY9yrvUJUrhAJ9IlXUI
	kGqjnvuF99gq2m2oR70H/N3HwZ6ufoXaF+ZotJdtohao7bHbZpBljWUuYUL3bvVrfH4cZzG0oR1
	4xfvXKyKfZQERzb/5Amr4CWZi2hbqtdeEbWOUxBwiYQ00fM2nCMiG01S76E3spZF5j7PVKzhLg0
	6bKvGbImW+alWyDbZMXS/bDIWeQf5bmI8VxmxFhmtRCff1TX2YCT5vQ7+nEq4L/5mIn44nTYAiG
	tZbuo5yoj+oLzRmD2J6wUenyUjoTMuAKvDEx5DRi5FNUIoVzFjkkHS1hhZBj9eq2SFEydnrqEnG
	lGfxBnQvLyQhpeJTTatu1GpJcqdFGAwEl1U81mN8NNPtp0h0gJVHBddqeVdhnPwxwxunfxlzaQF
	wP5mTw9/2jlewBVErsVLeT1VmVv4FTERyj29OLa8kAhb2EsujZ+eHgAYlSBUZDrJwizE4RmG0Wi
	hoh4DyUO5bd+t1NhK3r/Ar0l5Odmyk3ielYr9jO/hQWrJJWlEfytNGuYQ36XJNokNwn67S/oJ9N
	aOB4hRNLY6NXTtJIYLjWRo
X-Received: by 2002:a17:90b:3e86:b0:3b5:29e:11b4 with SMTP id 98e67ed59e1d1-3b8e06d51d0mr112558a91.44.1797031889713;
        Fri, 11 Dec 2026 15:31:29 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm5767851a91.6.2026.12.11.15.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:31:29 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/2] bpf: Recover from misaligned atomics on PTR_TO_MEM
Date: Fri, 11 Dec 2026 23:31:26 +0000
Message-ID: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Alexei Starovoitov <ast@kernel.org>

The verifier checks that the offset of an atomic insn is aligned and
assumes that the base is aligned too. But the program chooses the base of
PTR_TO_MEM. This loads:

	__noinline int inc(u64 *p) /* global function */
	{
		return p ? __sync_fetch_and_add(p, 1) : 0;
	}

	inc((u64 *)(buf + 60));

So does an atomic on what bpf_dynptr_data() or bpf_dynptr_slice_rdwr()
returns. On arm64 it's an alignment fault and an oops. On x86 it's a split
lock, which is fatal in the kernel with split lock detection.

A run-time check would slow down valid programs, and the offset of a dynptr
is not known at load time. Give these insns an extable entry instead. JITed
code doesn't change. A misaligned insn that faults is skipped, a fetch
gives 0, and the report is in the stream of the program. The entry catches
page faults too. On x86 only locked insns get one.

exc_alignment_check() doesn't search extables, so x86 does that in a die
notifier. Without split lock detection the insn locks the bus as before.
Other JITs and the interpreter are not fixed.

Fixes: e5069b9c23b3 ("bpf: Support pointers in global func args")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/arm64/net/bpf_jit_comp.c | 48 +++++++++++++++----
 arch/x86/net/bpf_jit_comp.c   | 89 +++++++++++++++++++++++++++--------
 include/linux/bpf.h           |  2 +
 include/linux/bpf_verifier.h  |  1 +
 include/linux/filter.h        |  1 +
 kernel/bpf/core.c             | 29 ++++++++++++
 kernel/bpf/fixups.c           |  2 +
 kernel/bpf/verifier.c         |  4 ++
 8 files changed, 148 insertions(+), 28 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0b4c2d5601ea..ccab2abda0b8 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -87,6 +87,7 @@ struct jit_ctx {
 	int epilogue_offset;
 	int *offset;
 	int exentry_idx;
+	int ldxr_idx;		/* of the last LL/SC loop */
 	int *landing_ex;	/* the extable entry of each landing, see build_landings() */
 	int landing_idx;
 	int nr_used_callee_reg;
@@ -1461,6 +1462,7 @@ static int emit_ll_sc_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	if (imm == BPF_ADD || imm == BPF_AND ||
 	    imm == BPF_OR || imm == BPF_XOR) {
 		/* lock *(u32/u64 *)(dst_reg + off) <op>= src_reg */
+		ctx->ldxr_idx = ctx->idx;
 		emit(A64_LDXR(isdw, tmp2, reg), ctx);
 		if (imm == BPF_ADD)
 			emit(A64_ADD(isdw, tmp2, tmp2, src), ctx);
@@ -1482,6 +1484,7 @@ static int emit_ll_sc_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 		const u8 ax = bpf2a64[BPF_REG_AX];
 
 		emit(A64_MOV(isdw, ax, src), ctx);
+		ctx->ldxr_idx = ctx->idx;
 		emit(A64_LDXR(isdw, src, reg), ctx);
 		if (imm == (BPF_ADD | BPF_FETCH))
 			emit(A64_ADD(isdw, tmp2, src, ax), ctx);
@@ -1499,6 +1502,7 @@ static int emit_ll_sc_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	} else if (imm == BPF_XCHG) {
 		/* src_reg = atomic_xchg(dst_reg + off, src_reg); */
 		emit(A64_MOV(isdw, tmp2, src), ctx);
+		ctx->ldxr_idx = ctx->idx;
 		emit(A64_LDXR(isdw, src, reg), ctx);
 		emit(A64_STLXR(isdw, tmp2, reg, tmp3), ctx);
 		jmp_offset = -2;
@@ -1510,6 +1514,7 @@ static int emit_ll_sc_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 		const u8 r0 = bpf2a64[BPF_REG_0];
 
 		emit(A64_MOV(isdw, tmp2, r0), ctx);
+		ctx->ldxr_idx = ctx->idx;
 		emit(A64_LDXR(isdw, r0, reg), ctx);
 		emit(A64_EOR(isdw, tmp3, r0, tmp2), ctx);
 		jmp_offset = 4;
@@ -1670,9 +1675,9 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
  * Bit layout of `fixup` (32-bit):
  *
  * +-----------+--------+----------+---------+-------------+-----------+-----------+----------+
- * |   31-27   | 26-25  |    24    |    23   |      22     |     21    |   20-16   |   15-0   |
+ * |   31-27   |   25   |    24    |    23   |      22     |     21    |   20-16   |   15-0   |
  * |           |        |          |         |             |           |           |          |
- * | FIXUP_REG | Unused | MAY_GOTO | UNWINDS | ARENA_WRITE | ARENA_ACC | ARENA_REG |  OFFSET  |
+ * | FIXUP_REG | ATOMIC | MAY_GOTO | UNWINDS | ARENA_WRITE | ARENA_ACC | ARENA_REG |  OFFSET  |
  * +-----------+--------+----------+---------+-------------+-----------+-----------+----------+
  *
  * - OFFSET (16 bits): Offset used to compute address for Load/Store instruction.
@@ -1686,6 +1691,8 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
  *                    handler goes to prog->aux->fault_pad, the landing pad that all such
  *                    accesses of the function share.
  * - MAY_GOTO (1 bit): The state of may_goto is in its register.
+ * - ATOMIC (1 bit): An atomic outside of arena that can be misaligned. `data` is the number of
+ *                   insns to skip. Bit 26 is unused.
  * - FIXUP_REG (5 bits): Destination register for the load instruction (cleared on fault) or set to
  *                       DONT_CLEAR if the instruction does not read into a register.
  */
@@ -1696,6 +1703,7 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
 #define BPF_ARENA_WRITE            BIT(22)
 #define BPF_ARENA_UNWINDS          BIT(23)
 #define BPF_ARENA_MAY_GOTO         BIT(24)
+#define BPF_FIXUP_ATOMIC           BIT(25)
 #define BPF_FIXUP_REG_MASK	GENMASK(31, 27)
 #define DONT_CLEAR 5 /* Unused ARM64 register from BPF's POV */
 
@@ -1714,11 +1722,16 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 		addr = regs->regs[arena_reg] + off;
 		pad = bpf_arena_fault(is_write, addr, regs->pc, end,
 				      ex->fixup & BPF_ARENA_UNWINDS);
-		/* The access is skipped. The next may_goto reads the clock. */
-		if (pad == end && ex->fixup & BPF_ARENA_MAY_GOTO)
-			regs->regs[bpf2a64[MAY_GOTO_STATE]] &= BPF_MAY_GOTO_CNT_ONE - 1;
+	} else if (ex->fixup & BPF_FIXUP_ATOMIC) {
+		bpf_prog_report_misaligned(regs->pc);
+		end = regs->pc + ex->data * AARCH64_INSN_SIZE;
+		pad = end;
 	}
 
+	/* The access is skipped. The next may_goto reads the clock. */
+	if (pad == end && ex->fixup & BPF_ARENA_MAY_GOTO)
+		regs->regs[bpf2a64[MAY_GOTO_STATE]] &= BPF_MAY_GOTO_CNT_ONE - 1;
+
 	/*
 	 * Without a landing pad, skip the faulting instruction. A landing pad
 	 * gets the registers as they were before the access.
@@ -1736,6 +1749,8 @@ static int add_exception_handler(const struct bpf_verifier_env *env,
 				 struct jit_ctx *ctx,
 				 int dst_reg)
 {
+	bool misaligned = bpf_insn_maybe_misaligned(env, ctx->prog, insn - ctx->prog->insnsi);
+	int idx = ctx->idx - 1;
 	off_t ins_offset;
 	s16 off = insn->off;
 	bool is_arena, is_write;
@@ -1751,11 +1766,16 @@ static int add_exception_handler(const struct bpf_verifier_env *env,
 	    BPF_MODE(insn->code) != BPF_PROBE_MEMSX &&
 	    BPF_MODE(insn->code) != BPF_PROBE_MEM32 &&
 	    BPF_MODE(insn->code) != BPF_PROBE_MEM32SX &&
-	    BPF_MODE(insn->code) != BPF_PROBE_ATOMIC)
+	    BPF_MODE(insn->code) != BPF_PROBE_ATOMIC && !misaligned)
 		return 0;
 
+	if (misaligned && !bpf_atomic_is_load_store(insn) && !cpus_have_cap(ARM64_HAS_LSE_ATOMICS))
+		idx = ctx->ldxr_idx;
+
+	/* BPF_PROBE_MEM32SX has the value of BPF_ATOMIC */
 	is_arena = (BPF_MODE(insn->code) == BPF_PROBE_MEM32) ||
-		   (BPF_MODE(insn->code) == BPF_PROBE_MEM32SX) ||
+		   (BPF_MODE(insn->code) == BPF_PROBE_MEM32SX &&
+		    BPF_CLASS(insn->code) == BPF_LDX) ||
 		   (BPF_MODE(insn->code) == BPF_PROBE_ATOMIC);
 
 	if (!ctx->prog->aux->extable ||
@@ -1763,7 +1783,7 @@ static int add_exception_handler(const struct bpf_verifier_env *env,
 		return -EINVAL;
 
 	ex = &ctx->prog->aux->extable[ctx->exentry_idx];
-	pc = (unsigned long)&ctx->ro_image[ctx->idx - 1];
+	pc = (unsigned long)&ctx->ro_image[idx];
 
 	/*
 	 * This is the relative offset of the instruction that may fault from
@@ -1821,6 +1841,12 @@ static int add_exception_handler(const struct bpf_verifier_env *env,
 	}
 
 	ex->type = EX_TYPE_BPF;
+	if (misaligned) {
+		ex->fixup |= BPF_FIXUP_ATOMIC;
+		ex->data = ctx->idx - idx;
+		if (ctx->prog->aux->may_goto_in_reg)
+			ex->fixup |= BPF_ARENA_MAY_GOTO;
+	}
 
 	ctx->exentry_idx++;
 	return 0;
@@ -3014,7 +3040,8 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		if (ret)
 			return ret;
 
-		if (BPF_MODE(insn->code) == BPF_PROBE_ATOMIC) {
+		if (BPF_MODE(insn->code) == BPF_PROBE_ATOMIC ||
+		    bpf_insn_maybe_misaligned(env, ctx->prog, i)) {
 			/*
 			 * A load-acquire reads into dst_reg, and a read-modify-write
 			 * carrying BPF_FETCH reads the old value into src_reg, or into
@@ -3231,6 +3258,9 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (priv_stack_ptr)
 		ctx.priv_sp_used = true;
 
+	for (i = 0; i < prog->len; i++)
+		prog->aux->num_exentries += bpf_insn_maybe_misaligned(env, prog, i);
+
 	plan_short_frame(&ctx);
 
 	/* Pass 1: Estimate the maximum image size.
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 85bae9e98c2c..3469c7d82277 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -12,6 +12,7 @@
 #include <linux/bpf.h>
 #include <linux/bpf_unwind.h>
 #include <linux/bpf_verifier.h>
+#include <linux/kdebug.h>
 #include <linux/memory.h>
 #include <linux/sort.h>
 #include <linux/extable.h>
@@ -20,6 +21,7 @@
 #include <asm/set_memory.h>
 #include <asm/nospec-branch.h>
 #include <asm/text-patching.h>
+#include <asm/trapnr.h>
 #include <asm/unwind.h>
 #include <asm/cfi.h>
 
@@ -1842,8 +1844,8 @@ static int emit_atomic_ld_st_index(u8 **pprog, u32 atomic_op, u32 size,
  * in @dst_reg and @src_reg.
  *
  * Both the load and the CMPXCHG can fault when accessing the arena, so their
- * addresses are handed back in @fault[0] and @fault[1]. @fault is NULL for the
- * non-arena case, which needs no fixup. At a fault ex_handler_bpf() skips the
+ * addresses are handed back in @fault[0] and @fault[1]. Elsewhere only the
+ * CMPXCHG can, with a split lock. At a fault ex_handler_bpf() skips the
  * rest of the sequence and restores R0 itself, see FIXUP_ARENA_R0_IN_AX.
  */
 static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
@@ -1858,8 +1860,7 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
 	/* Load old value */
 	if (index_reg >= 0)
 		emit_arena_align_check(&prog, insn, dst_reg, aux);
-	if (fault)
-		fault[0] = prog;
+	fault[0] = prog;
 	if (index_reg < 0)
 		emit_ldx(&prog, BPF_SIZE(insn->code), BPF_REG_0, dst_reg, insn->off);
 	else
@@ -1876,8 +1877,7 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
 	      add_2reg(0xC0, aux, src_reg));
 
 	/* Attempt to swap in new value */
-	if (fault)
-		fault[1] = prog;
+	fault[1] = prog;
 	if (index_reg < 0)
 		err = emit_atomic_rmw(&prog, BPF_CMPXCHG, dst_reg, aux,
 				      insn->off, BPF_SIZE(insn->code));
@@ -1912,7 +1912,7 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
  * | ARENA_ACC | ARENA_WRITE | R0_IN_AX | UNWINDS | R11_PUSHED | ARENA_REG | DST_REG | INSN_LEN |
  * +-----------+-------------+----------+---------+------------+-----------+---------+----------+
  *
- * Bits 26-24 are unused.
+ * Bit 26 is ATOMIC. Bits 25-24 are unused.
  *
  * - INSN_LEN (8 bits): How far past the faulting insn the BPF insn ends. That is its own length
  *                      for a single-insn access, but the distance to the end of the whole
@@ -1934,6 +1934,8 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
  * - UNWINDS (1 bit): The frame holds nothing at the insn, and no unwind_goto follows it. The
  *                    handler goes to prog->aux->fault_pad, the landing pad that all such
  *                    accesses of the function share.
+ * - ATOMIC (1 bit): A locked insn outside of arena that can be misaligned. ARENA_OFFSET is the
+ *                   stack slot where the CMPXCHG loop has spilled the state of may_goto, or 0.
  * - R11_PUSHED (1 bit): The CMPXCHG loop pushed R11, the state of may_goto. The handler pops it.
  *
  * Bit layout of `data` (32-bit):
@@ -1952,6 +1954,7 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
 #define FIXUP_INSN_LEN_MASK	GENMASK(7, 0)
 #define FIXUP_REG_MASK		GENMASK(15, 8)
 #define FIXUP_ARENA_REG_MASK	GENMASK(23, 16)
+#define FIXUP_ATOMIC		BIT(26)
 #define FIXUP_ARENA_R11_PUSHED	BIT(27)
 #define FIXUP_ARENA_UNWINDS	BIT(28)
 #define FIXUP_ARENA_R0_IN_AX	BIT(29)
@@ -1993,6 +1996,13 @@ bool ex_handler_bpf(const struct exception_table_entry *x, struct pt_regs *regs)
 		}
 		if (pad == end)
 			may_goto_clear_cnt(regs);
+	} else if (x->fixup & FIXUP_ATOMIC) {
+		bpf_prog_report_misaligned(regs->ip);
+		off = FIELD_GET(DATA_ARENA_OFFSET_MASK, x->data);
+		if (off)
+			*(u64 *)(regs->bp + off) &= BPF_MAY_GOTO_CNT_ONE - 1;
+		else
+			may_goto_clear_cnt(regs);
 	}
 
 	/*
@@ -2008,11 +2018,32 @@ bool ex_handler_bpf(const struct exception_table_entry *x, struct pt_regs *regs)
 	return true;
 }
 
+/* A split lock raises #AC, and exc_alignment_check() does not search the exception tables */
+static int bpf_split_lock_notify(struct notifier_block *nb, unsigned long val, void *data)
+{
+	const struct exception_table_entry *x;
+	struct die_args *args = data;
+
+	if (val != DIE_TRAP || args->trapnr != X86_TRAP_AC || user_mode(args->regs))
+		return NOTIFY_DONE;
+	x = search_bpf_extables(args->regs->ip);
+	return x && ex_handler_bpf(x, args->regs) ? NOTIFY_STOP : NOTIFY_DONE;
+}
+NOKPROBE_SYMBOL(bpf_split_lock_notify);
+
+static int __init bpf_split_lock_init(void)
+{
+	static struct notifier_block nb = { .notifier_call = bpf_split_lock_notify };
+
+	return register_die_notifier(&nb);
+}
+arch_initcall(bpf_split_lock_init);
+
 /*
- * Record an arena access that may fault. @fault_ip is the address of the
+ * Record an arena access or an atomic that may fault. @fault_ip is the address of the
  * faulting insn in the RO image, @resume_off how far past it execution has to
  * resume: for a multi-insn lowering that is the end of the whole sequence, not
- * the end of the one insn. @flags are the FIXUP_ARENA_* bits of the entry.
+ * the end of the one insn. @flags are the FIXUP_* bits of the entry.
  */
 static int emit_arena_exentry(struct bpf_prog *bpf_prog, u8 *image, u8 *rw_image,
 			      int *excnt, u8 *fault_ip, u32 resume_off,
@@ -2039,11 +2070,17 @@ static int emit_arena_exentry(struct bpf_prog *bpf_prog, u8 *image, u8 *rw_image
 	ex->fixup = FIELD_PREP(FIXUP_INSN_LEN_MASK, resume_off) |
 		    FIELD_PREP(FIXUP_ARENA_REG_MASK, arena_reg) |
 		    FIELD_PREP(FIXUP_REG_MASK, fixup_reg) |
-		    FIXUP_ARENA_ACCESS | flags;
+		    (flags & FIXUP_ATOMIC ? 0 : FIXUP_ARENA_ACCESS) | flags;
 
 	return 0;
 }
 
+static bool may_split_lock(const struct bpf_verifier_env *env, const struct bpf_prog *prog, int i)
+{
+	return bpf_insn_maybe_misaligned(env, prog, i) &&
+	       !bpf_atomic_is_load_store(&prog->insnsi[i]);
+}
+
 static void detect_reg_usage(struct bpf_insn *insn, int insn_cnt,
 			     bool *regs_used)
 {
@@ -3785,7 +3822,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			u32 real_src_reg = src_reg;
 			u32 real_dst_reg = dst_reg;
 			bool is_atomic_fetch = is_atomic_fetch_op(insn);
-			u8 *old_prog;
+			int load_reg = bpf_atomic_load_reg(insn);
+			u8 *old_prog, *fault[2];
+			u32 flags = FIXUP_ATOMIC;
 
 			if (is_atomic_fetch) {
 				/* Will need RAX as a CMPXCHG operand so save R0 */
@@ -3807,15 +3846,11 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 						return err;
 				}
 			}
-			if (is_atomic_fetch) {
+			fault[1] = prog;
+			if (is_atomic_fetch)
 				err = emit_atomic_fetch_rmw(&prog, insn, real_dst_reg,
-							    real_src_reg, AUX_REG, -1, NULL);
-				if (err)
-					return err;
-				break;
-			}
-
-			if (bpf_atomic_is_load_store(insn))
+							    real_src_reg, AUX_REG, -1, fault);
+			else if (bpf_atomic_is_load_store(insn))
 				err = emit_atomic_ld_st(env, &prog, insn, ip,
 							dst_reg, src_reg,
 							accesses_stack_only);
@@ -3824,6 +3859,20 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 						      insn->off, BPF_SIZE(insn->code));
 			if (err)
 				return err;
+			if (!may_split_lock(env, bpf_prog, i - 1))
+				break;
+
+			if (is_atomic_fetch) {
+				load_reg = real_src_reg;
+				flags |= FIXUP_ARENA_R0_IN_AX;
+			}
+			err = emit_arena_exentry(bpf_prog, image, rw_image, &excnt,
+						 image + proglen + (fault[1] - temp),
+						 prog - fault[1],
+						 load_reg < 0 ? DONT_CLEAR : reg2pt_regs[load_reg],
+						 0, flags, spill_off);
+			if (err)
+				return err;
 			break;
 		}
 		case BPF_STX | BPF_PROBE_ATOMIC | BPF_B:
@@ -5561,6 +5610,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		    is_atomic_fetch_op(insn))
 			prog->aux->num_exentries++;
 	}
+	for (i = 0; i < prog->len; i++)
+		prog->aux->num_exentries += may_split_lock(env, prog, i);
 
 	addrs = kvmalloc_objs(*addrs, prog->len + 1);
 	ctx.jmp_target = kvzalloc_objs(*ctx.jmp_target, 2 * BITS_TO_LONGS(prog->len + 1));
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4fe0aca..2b2d7df14575 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1737,6 +1737,8 @@ bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struc
 				 int insn_idx);
 bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 			    int insn_idx);
+bool bpf_insn_maybe_misaligned(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			       int insn_idx);
 int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 void *bpf_prog_cfi_stub(struct bpf_verifier_env *env, const struct bpf_prog *prog);
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index afb6fb2ba7ef..f82451f6e7d1 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1349,6 +1349,7 @@ struct bpf_insn_aux_data {
 	u64 non_arena_load:1;
 	u64 indirect_target:1; /* if it is an indirect jump target */
 	u64 non_stack_access:1; /* instruction can access non-stack memory */
+	u64 maybe_misaligned:1; /* an atomic insn, the alignment of its base is unknown */
 	/* a subprog returned here without a pointer to release, and its R0 may not be 0 */
 	u64 call_brings_nothing:1;
 	/* An access to arena, see check_arena_site() */
diff --git a/include/linux/filter.h b/include/linux/filter.h
index fdcfef533762..dde4f465fb6b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1595,6 +1595,7 @@ u64 arch_bpf_timed_may_goto(void);
 u64 bpf_may_goto_slowpath(u64 state);
 void bpf_may_goto_clear_cnt(const struct bpf_prog *prog);
 u64 bpf_prog_report_recursion(void);
+void bpf_prog_report_misaligned(unsigned long ip);
 u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux);
 void bpf_prog_cancelled_to_kernel(unsigned long ip);
 bool bpf_helper_changes_pkt_data(enum bpf_func_id func_id);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 5067aea52022..7dc55eac0571 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2059,6 +2059,16 @@ bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf
 	return env->insn_aux_data[insn_idx].fault_unwinds;
 }
 
+bool bpf_insn_maybe_misaligned(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			       int insn_idx)
+{
+	/* sanitize_dead_code() can replace a marked insn with a jump */
+	if (!env || BPF_CLASS(prog->insnsi[insn_idx].code) != BPF_STX)
+		return false;
+	insn_idx += prog->aux->subprog_start;
+	return env->insn_aux_data[insn_idx].maybe_misaligned;
+}
+
 /* The first insn of the landing pad of @prog that releases nothing, or 0 if it has none */
 int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog)
 {
@@ -4202,6 +4212,25 @@ static noinline void bpf_prog_report_may_goto_violation(void)
 #endif
 }
 
+/* The atomic insn at @ip took a fault and is skipped */
+void bpf_prog_report_misaligned(unsigned long ip)
+{
+#ifdef CONFIG_BPF_SYSCALL
+	struct bpf_stream_stage ss;
+	struct bpf_prog *prog;
+
+	guard(rcu)();
+	prog = bpf_prog_ksym_find(ip);
+	if (!prog)
+		return;
+	prog = bpf_prog_find_main(prog);
+	bpf_stream_stage(ss, prog, BPF_STDERR, ({
+		bpf_stream_printk(ss, "ERROR: Misaligned or invalid atomic access\n");
+		bpf_stream_dump_stack(ss);
+	}));
+#endif
+}
+
 /* Called by a recursive subprog that finds no room, see bpf_insert_recursion_checks() */
 u64 bpf_prog_report_recursion(void)
 {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 82eb9185c3a8..2c5dd0cf880b 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -292,6 +292,8 @@ static void patch_list_adj_aux(struct bpf_prog *prog, struct bpf_insn_patch *p,
 			last->non_stack_access = false;
 			slot[i].fault_unwinds = last->fault_unwinds;
 			last->fault_unwinds = false;
+			slot[i].maybe_misaligned = last->maybe_misaligned;
+			last->maybe_misaligned = false;
 		} else if (bpf_is_mem_insn(&patch[i])) {
 			slot[i].non_stack_access = true;
 		}
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6f25a6bb9780..1046b162f52e 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -8041,6 +8041,10 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 	if (!err && bpf_is_mem_insn(&env->prog->insnsi[insn_idx]) && ptr_type != PTR_TO_STACK)
 		mark_non_stack_access(env, insn_idx);
 
+	/* check_ptr_alignment() has seen the offset. The program chooses the base of mem. */
+	if (!err && strict_alignment_once && size > 1 && base_type(ptr_type) == PTR_TO_MEM)
+		env->insn_aux_data[insn_idx].maybe_misaligned = true;
+
 	return err;
 }
 
