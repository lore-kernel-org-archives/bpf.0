Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972621;
	b=qQ50AvXeoZAt5XMgtAfiBFsnrS3FAW5wvh850TQkO2O+3hNCq9zqMJbrc8w3zVjJHH3E
	 7Um2Syi/vIhQrsulN1OMIQv6T4L4PJq/rS0ZEPxXFZL5vXmGGtxxdhluhKYd5QFZfP0IU
	 sLMucKfBEd+/l7snMbTxHHmuGbcAcX6sFKkxohyZR0Mjl8+ShGCPAT+O9M9RiRTBKrFaF
	 kaL91vv0izcebQQA9N/ck920efuhwk+gF49hLaPgsWWkXNWZrJxJi2YUBBfNHcgV4IP4e
	 +R+bxjBmCxgQe93X3tOMIsEafEJhnPky0WzZQXU546Ya/EvpiAKqjMSecNXnJqqnleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=;
	b=LC4/htRGMl7saEJk7vK5tm9ZYaVVokCFL6DVX05yuJFhGbG3jWA6pqDeAHVAYewIMLAF
	 LmLV+rsX0bz+VCQzdfqwdP50knOlbAoB0sG4GErxm7AONRUJnFz654Sv4M9D7aoBMAIks
	 /lXC+fb398+FLCn4n9LEdzB826jh1mVttMVnHWSbFJhA0IUVi3Q0sqO7h1pihtTBv/9PT
	 51CNsMK3ZbJK6ueSThtzzmA5YKP176Qn2MZOmgXDRXo5AtwLQCuzxtqty1I959DJv1vdz
	 vxXqjcLUAPVsfr3bAsZyBzuZHu6Esb4CCRUKUobOmoZUdrlHc6c41QPmA7UcroHzljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JILv5n69;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4A5606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 20:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JILv5n69
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1637249eec.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 12:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797972620; x=1798577420; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=;
        b=JILv5n69hidWTG/1co9qG7DtDMx4eAroJEqCpp344eiWJRnQ6TVyHFIc114q+DSIMK
         1ppdhaOzp+7MkuTbRZxPFLiN07To+0SiSSfp+60BK8lw4cXf3ydRM2cP21D5ntUhbHgV
         F8zOVoNWTtyH1Ou3U2H6Ub4dGP0pZjST5T9KkM2AU0Ybrdlw6DGpfe33lMsdbCQ07xX0
         gSqD/x3ws59As1sA0poNSIl9Vk+rivOu6HrGnEGFr59G6h5vZwoUzKy+ceTRgCnPrFe0
         dclBkGAT4K9j3bjULeLWfH70VZj7k1ICetApR1EzL+kmantuqK/Ra5U15d5kce9rKdBT
         6NlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972620; x=1798577420;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctCdRA2xBthKziH+8dizxfSs6Zpg+GlVgZIt6cs9o84=;
        b=A+QPqJqWhMTAIcCfN12ZRrMh7eMb3zJDuXAk3qc5koNk1W3t7zbDOwFbIatJaYp9QF
         CznPuWflG0tq+YkSFLyQCPDSopNrotuG54vO2RwtbH2DBgCPjzgc0pEaVpt3CUldqdMe
         dru1o0DIBjOh5dtW5ED5blw4xRw9r1IFSjfeqXUxFib4EFGGod3FZjovwxRxu9BVo9L0
         xTtoQTdE3ZyQDcsziilkBJt5eIoxlhR10etZEsW7OPZDqWzR+zX060qtaPeL2A+xPPRN
         aS3dIvdAPGdFOv3kI1qD2EYxJqwyXuBAaPxcASp8JIvoB/ZBxJesonZREEgj5iOouuRZ
         gPgw==
X-Forwarded-Encrypted: i=1; AL+hErGmjXTRtnoBS5rGeq3cDQBkvLRYxeYAX1oo6FHGUpoWhHBocyczBr+BpOTFM0+vSbx2Ezc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsCvXlFIaK5J0bnGceGJTUFelXMtL39y0mmrGwXAcLnhuzIs4J
	DENUmBpJeJiGgLuyCmc/QJ3K8sGGppC9qpKX2y3/AlRMOQfh4zV5IBenJxe8Dk3ZVihGjamT5wG
	YXB1wEg==
X-Received: from dldyr27-n1.prod.google.com ([2002:a05:701b:451b:10b0:1c6:431:4d81])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc05:10b0:1bc:def4:fde0
 with SMTP id a92af1059eb24-1c9b98bd919mr2962948c88.24.1797972619465; Tue, 22
 Dec 2026 12:50:19 -0800 (PST)
Date: Tue, 22 Dec 2026 20:50:16 +0000
In-Reply-To: <20261222001432.2966576-1-weihsu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222001432.2966576-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222205016.99056-1-weihsu@google.com>
Subject: [PATCH bpf-next v2] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
From: Wei-chung Hsu <weihsu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: Puranjay Mohan <puranjay@kernel.org>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wei-chung Hsu <weihsu@google.com>
Content-Type: text/plain; charset="UTF-8"

Implement BPF_STX | BPF_ATOMIC | BPF_W and BPF_STX | BPF_ATOMIC | BPF_DW
(BPF_ADD, BPF_AND, BPF_OR, BPF_XOR with and without BPF_FETCH, BPF_XCHG,
and BPF_CMPXCHG) in arch/arm/net/bpf_jit_32.c. Unhandled atomic opcodes
(such as BPF_LOAD_ACQ / BPF_STORE_REL) continue to fall through to
notyet.

Use C atomic32/atomic64 wrapper helpers matching the existing
jit_udiv64 / jit_mod64 helper pattern in arch/arm/net/bpf_jit_32.c (and
similar to MIPS32's emit_atomic_r64() helper calls). Dispatching via C
helpers covers all 32-bit ARM sub-architectures uniformly (ARMv5/ARMv6
with CONFIG_GENERIC_ATOMIC64, ARMv6K/ARMv7-A ldrex/strex and
ldrexd/strexd, SMP/UP barriers, OABI/EABI, and Thumb-2 interworking)
without duplicating sub-arch assembly loops in the JIT.

Non-fetching atomics (BPF_ADD/AND/OR/XOR without BPF_FETCH) dispatch to
atomic_*() / atomic64_*() instead of atomic*_fetch_*() to avoid
unnecessary full memory barriers (dmb ish) on counter updates.
jit_atomic64_cmpxchg() takes (u64 old, u64 new_val, atomic64_t *ptr) so
both 64-bit arguments occupy r0:r1 and r2:r3 and ptr sits at [sp+0]
identically under EABI and OABI while keeping sp 8-byte aligned.

Handle misaligned PTR_TO_MEM atomics flagged by
bpf_insn_maybe_misaligned() (such as bpf_dynptr_data() or global
function pointer arguments). On ARMv6/v7, ldrex/ldrexd fault on
unaligned addresses and arch/arm/mm/alignment.c does not emulate
exclusives. When maybe_misaligned is set, emit a runtime alignment
check (addr & (is_dw ? 7 : 3)); if misaligned, skip the atomic helper,
call bpf_prog_report_misaligned(pc), and zero any fetch destination
register (matching arm64/x86 recovery semantics). Statically aligned
atomics emit zero extra instructions.

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_BPF_JIT_ALWAYS_ON=y:
- Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
  negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
  aliasing, stacked registers, and aligned/misaligned PTR_TO_MEM
  atomics via bpf_dynptr_from_mem + bpf_dynptr_data (misaligned BPF_W
  at +1/+2 and BPF_DW at +4: no Oops, untouched memory, zeroed fetch
  result, and BPF_STDERR reporting when lockless SLUB kmalloc_nolock()
  is enabled) on bpf-next via BPF_PROG_TEST_RUN (37/37 passed).
- Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
  (basic ops, side effects, 32-bit src zext preservation, all register
  combinations, and all operand magnitudes): 148/148 jited:1 PASS.
- Compile-tested arch/arm/net/bpf_jit_32.o with W=1 across ARMv7 (ARM,
  Thumb-2, UP, CONFIG_FRAME_POINTER, CONFIG_BPF_SYSCALL=n) and ARMv5
  (multi_v5_defconfig with CONFIG_GENERIC_ATOMIC64=y).

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Handle misaligned PTR_TO_MEM atomics flagged by
  bpf_insn_maybe_misaligned() (per Sashiko AI review): store env in
  struct jit_ctx and emit a runtime alignment check only when
  maybe_misaligned is true, skipping the atomic op, reporting via
  bpf_prog_report_misaligned(pc), and zeroing any fetch result on
  misaligned access so ARMv6/v7 does not Oops in ldrex/ldrexd.
- Add 8 aligned/misaligned PTR_TO_MEM test cases via bpf_dynptr_from_mem
  + bpf_dynptr_data and compile-test with CONFIG_BPF_SYSCALL=n.
- Link to v1: https://lore.kernel.org/all/20261222001432.2966576-1-weihsu@google.com/

 arch/arm/net/bpf_jit_32.c | 290 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 289 insertions(+), 1 deletion(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435..7ba45cfba 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
  */
 
+#include <linux/atomic.h>
 #include <linux/bpf.h>
 #include <linux/bitops.h>
 #include <linux/compiler.h>
@@ -194,6 +195,7 @@ static const s8 bpf2a32[][2] = {
  */
 
 struct jit_ctx {
+	const struct bpf_verifier_env *env;
 	const struct bpf_prog *prog;
 	unsigned int idx;
 	unsigned int prologue_bytes;
@@ -256,6 +258,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
 	return dividend - q * divisor;
 }
 
+/* Wrappers for 32-bit and 64-bit eBPF atomic operations */
+static void jit_atomic32_add(u32 val, atomic_t *ptr)
+{
+	atomic_add(val, ptr);
+}
+
+static void jit_atomic32_and(u32 val, atomic_t *ptr)
+{
+	atomic_and(val, ptr);
+}
+
+static void jit_atomic32_or(u32 val, atomic_t *ptr)
+{
+	atomic_or(val, ptr);
+}
+
+static void jit_atomic32_xor(u32 val, atomic_t *ptr)
+{
+	atomic_xor(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_add(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_add(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_and(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_and(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_or(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_or(val, ptr);
+}
+
+static u32 jit_atomic32_fetch_xor(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_fetch_xor(val, ptr);
+}
+
+static u32 jit_atomic32_xchg(u32 val, atomic_t *ptr)
+{
+	return (u32)atomic_xchg(ptr, val);
+}
+
+static u32 jit_atomic32_cmpxchg(u32 old, u32 new_val, atomic_t *ptr)
+{
+	return (u32)atomic_cmpxchg(ptr, old, new_val);
+}
+
+static void jit_atomic64_add(u64 val, atomic64_t *ptr)
+{
+	atomic64_add(val, ptr);
+}
+
+static void jit_atomic64_and(u64 val, atomic64_t *ptr)
+{
+	atomic64_and(val, ptr);
+}
+
+static void jit_atomic64_or(u64 val, atomic64_t *ptr)
+{
+	atomic64_or(val, ptr);
+}
+
+static void jit_atomic64_xor(u64 val, atomic64_t *ptr)
+{
+	atomic64_xor(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_add(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_add(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_and(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_and(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_or(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_or(val, ptr);
+}
+
+static u64 jit_atomic64_fetch_xor(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_fetch_xor(val, ptr);
+}
+
+static u64 jit_atomic64_xchg(u64 val, atomic64_t *ptr)
+{
+	return (u64)atomic64_xchg(ptr, val);
+}
+
+/*
+ * Keep both u64 arguments first so old sits in r0:r1, new_val sits in
+ * r2:r3, and ptr is passed at [sp+0] identically under both EABI and OABI.
+ */
+static u64 jit_atomic64_cmpxchg(u64 old, u64 new_val, atomic64_t *ptr)
+{
+	return (u64)atomic64_cmpxchg(ptr, old, new_val);
+}
+
 static inline void _emit(int cond, u32 inst, struct jit_ctx *ctx)
 {
 	inst |= (cond << 28);
@@ -1490,6 +1597,180 @@ static inline void emit_push_r64(const s8 src[], struct jit_ctx *ctx)
 	emit(ARM_PUSH(reg_set), ctx);
 }
 
+static inline void patch_branch(struct jit_ctx *ctx, unsigned int from,
+				int cond, unsigned int to)
+{
+	if (ctx->target) {
+		u32 inst = ARM_B(to - from - 2) | (cond << 28);
+
+		ctx->target[from] = __opcode_to_mem_arm(inst);
+	}
+}
+
+static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s32 imm,
+			   bool is_dw, bool maybe_misaligned,
+			   struct jit_ctx *ctx)
+{
+	const s8 *tmp = bpf2a32[TMP_REG_1];
+	const s8 *tmp2 = bpf2a32[TMP_REG_2];
+	unsigned int jmp_misaligned_idx = 0;
+	const s8 *rs;
+	s8 rd32;
+	u32 fn;
+
+	switch (imm) {
+	case BPF_ADD:
+		fn = is_dw ? (u32)jit_atomic64_add : (u32)jit_atomic32_add;
+		break;
+	case BPF_ADD | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_add :
+			     (u32)jit_atomic32_fetch_add;
+		break;
+	case BPF_AND:
+		fn = is_dw ? (u32)jit_atomic64_and : (u32)jit_atomic32_and;
+		break;
+	case BPF_AND | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_and :
+			     (u32)jit_atomic32_fetch_and;
+		break;
+	case BPF_OR:
+		fn = is_dw ? (u32)jit_atomic64_or : (u32)jit_atomic32_or;
+		break;
+	case BPF_OR | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_or :
+			     (u32)jit_atomic32_fetch_or;
+		break;
+	case BPF_XOR:
+		fn = is_dw ? (u32)jit_atomic64_xor : (u32)jit_atomic32_xor;
+		break;
+	case BPF_XOR | BPF_FETCH:
+		fn = is_dw ? (u32)jit_atomic64_fetch_xor :
+			     (u32)jit_atomic32_fetch_xor;
+		break;
+	case BPF_XCHG:
+		fn = is_dw ? (u32)jit_atomic64_xchg : (u32)jit_atomic32_xchg;
+		break;
+	case BPF_CMPXCHG:
+		fn = is_dw ? (u32)jit_atomic64_cmpxchg :
+			     (u32)jit_atomic32_cmpxchg;
+		break;
+	default:
+		return -EFAULT;
+	}
+
+	rd32 = arm_bpf_get_reg32(dst_lo, tmp[1], ctx);
+	if (off != 0) {
+		int off_imm = off > 0 ? imm8m(off) : imm8m(-(s32)off);
+
+		if (off_imm >= 0) {
+			emit(off > 0 ? ARM_ADD_I(tmp[1], rd32, off_imm) :
+				       ARM_SUB_I(tmp[1], rd32, off_imm), ctx);
+		} else {
+			emit_a32_mov_i(tmp[0], off, ctx);
+			emit(ARM_ADD_R(tmp[1], rd32, tmp[0]), ctx);
+		}
+	} else if (rd32 != tmp[1]) {
+		emit(ARM_MOV_R(tmp[1], rd32), ctx);
+	}
+
+	if (is_dw) {
+		rs = arm_bpf_get_reg64(src, tmp2, ctx);
+		if (rs != tmp2) {
+			emit(ARM_MOV_R(tmp2[1], rs[1]), ctx);
+			emit(ARM_MOV_R(tmp2[0], rs[0]), ctx);
+		}
+	} else {
+		s8 rs32 = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
+
+		if (rs32 != tmp2[1])
+			emit(ARM_MOV_R(tmp2[1], rs32), ctx);
+	}
+
+	emit(ARM_PUSH(CALLER_MASK), ctx);
+
+	if (maybe_misaligned) {
+		emit(ARM_TST_I(tmp[1], is_dw ? 7 : 3), ctx);
+		jmp_misaligned_idx = ctx->idx;
+		_emit(ARM_COND_NE, ARM_B(0), ctx);
+	}
+
+	if (imm == BPF_CMPXCHG) {
+		if (is_dw) {
+			emit(ARM_MOV_R(ARM_R2, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R3, tmp2[0]), ctx);
+			/*
+			 * tmp[1] (r6) < tmp[0] (r7), so pushing both places
+			 * ptr at [sp+0] and keeps sp 8-byte aligned across
+			 * EABI and OABI.
+			 */
+			emit(ARM_PUSH(BIT(tmp[1]) | BIT(tmp[0])), ctx);
+		} else {
+			emit(ARM_MOV_R(ARM_R1, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
+		}
+	} else {
+		if (is_dw) {
+			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R1, tmp2[0]), ctx);
+			emit(ARM_MOV_R(ARM_R2, tmp[1]), ctx);
+		} else {
+			emit(ARM_MOV_R(ARM_R0, tmp2[1]), ctx);
+			emit(ARM_MOV_R(ARM_R1, tmp[1]), ctx);
+		}
+	}
+
+	emit_mov_i(ARM_IP, fn, ctx);
+	emit_blx_r(ARM_IP, ctx);
+	if (is_dw && imm == BPF_CMPXCHG)
+		emit(ARM_ADD_I(ARM_SP, ARM_SP, 8), ctx);
+
+	if (imm & BPF_FETCH) {
+		emit(ARM_MOV_R(tmp2[1], ARM_R0), ctx);
+		if (is_dw)
+			emit(ARM_MOV_R(tmp2[0], ARM_R1), ctx);
+		else if (!ctx->prog->aux->verifier_zext)
+			emit(ARM_MOV_I(tmp2[0], 0), ctx);
+	}
+
+	if (maybe_misaligned) {
+		unsigned int jmp_done_idx = ctx->idx;
+
+		emit(ARM_B(0), ctx);
+
+		/*
+		 * Misaligned PTR_TO_MEM atomic: skip the exclusive op (which
+		 * would trigger an unhandled alignment fault on ARMv6/v7),
+		 * report to the program stream, and zero any fetch result.
+		 */
+		patch_branch(ctx, jmp_misaligned_idx, ARM_COND_NE, ctx->idx);
+		emit(ARM_MOV_R(ARM_R0, ARM_PC), ctx);
+		emit_mov_i(ARM_IP, (u32)bpf_prog_report_misaligned, ctx);
+		emit_blx_r(ARM_IP, ctx);
+		if (imm & BPF_FETCH) {
+			emit(ARM_MOV_I(tmp2[1], 0), ctx);
+			if (is_dw || !ctx->prog->aux->verifier_zext)
+				emit(ARM_MOV_I(tmp2[0], 0), ctx);
+		}
+		patch_branch(ctx, jmp_done_idx, ARM_COND_AL, ctx->idx);
+	}
+
+	emit(ARM_POP(CALLER_MASK), ctx);
+
+	if (imm & BPF_FETCH) {
+		const s8 *ret_reg = (imm == BPF_CMPXCHG) ?
+				    bpf2a32[BPF_REG_0] : src;
+		if (is_dw) {
+			arm_bpf_put_reg64(ret_reg, tmp2, ctx);
+		} else {
+			arm_bpf_put_reg32(ret_reg[1], tmp2[1], ctx);
+			if (!ctx->prog->aux->verifier_zext)
+				arm_bpf_put_reg32(ret_reg[0], tmp2[0], ctx);
+		}
+	}
+
+	return 0;
+}
+
 static void build_prologue(struct jit_ctx *ctx)
 {
 	const s8 arm_r0 = bpf2a32[BPF_REG_0][1];
@@ -1866,7 +2147,13 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	/* Atomic ops */
 	case BPF_STX | BPF_ATOMIC | BPF_W:
 	case BPF_STX | BPF_ATOMIC | BPF_DW:
-		goto notyet;
+		if (emit_a32_atomic(dst, src, off, imm,
+				    BPF_SIZE(code) == BPF_DW,
+				    bpf_insn_maybe_misaligned(ctx->env,
+							      ctx->prog, i),
+				    ctx))
+			goto notyet;
+		break;
 	/* STX: *(size *)(dst + off) = src */
 	case BPF_STX | BPF_MEM | BPF_W:
 	case BPF_STX | BPF_MEM | BPF_H:
@@ -2123,6 +2410,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		return prog;
 
 	memset(&ctx, 0, sizeof(ctx));
+	ctx.env = env;
 	ctx.prog = prog;
 	ctx.cpu_architecture = cpu_architecture();
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

