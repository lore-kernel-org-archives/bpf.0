Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898484;
	b=vIo3gGLjDt7ucF1GzOTXMsQCdJ5P2zsEg6x8kHddlKoQwp4Xhxmz2QjNE1T2vsRrJfcb
	 JG4DBswugCgJsCrV8Shb3fBIoeKi2m3mROm94pn7cHMImhLx1Xt49ZKtmi/EXBRGXSVVY
	 vcnvifsbss7YBJSX5igBN//AUAKrKuKRKGtLOQS8a/0Vve9H3UPpbFTo0DCkgLJC/21Mr
	 ap3dI/cFFdRF3Y1OX+ipymTOBplUBRR8DgufbQH8rpr4n3vRYotitL9cthPSaGDCujUw6
	 xorQoyFeKLFkfbo6pCzDirxeWbxycoKB8LNK/oJNusQRANp4J2HjtcvLvVLopuWayug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uY+FX4J1KOzKauXGbIpi5vYzbXI3D72R6ouc1MXz7uE=;
	b=T766ZqvFJRIJJNmJljFEQuP6gvNX8xGINDDFIHPu4GbPZazjYrP2ARHReD8GPSYtBIdq
	 rfaZElamq7pDL3fzIK0vlRjaw/ZnobqT5hNEgAjlygAjOMZ/qX0xeJPTVtKJ4Z6hXKSQ/
	 JYRd3cMmw1CIworFB3wHpaFZgOns5g/ytYgsPgjHZupG3jQ68TX82VrA0ELH4LeszaAL3
	 dF79POhU7XQVIkk7yInzRvLDjHfZctr8eDcQJ8FD48gk8AgWWyOGPpLf4fSDOH2FeHGuL
	 rh97Wqsk/putIGAz+re9AAnEgDRPdT9pNsUyckiwH7BHLE0mYYUF4OCIDpmL6yqw4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lH+qu3KE;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE49606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 00:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lH+qu3KE
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38acecf9349so670403eec.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 16:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797898482; x=1798503282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uY+FX4J1KOzKauXGbIpi5vYzbXI3D72R6ouc1MXz7uE=;
        b=lH+qu3KEwrTH5KTDXlY5z2TFoDORqVzsnvwufM9W/Qpq819n7gh+JSMAlvVoAWygKY
         oJBcFPUbblUkIfVq+EK10fQoJ76t3eBJdaAPB3/zgwaGeKSpGSfu70l++LS+s0BFxCAT
         l5WxXmwM5cKwMoiZLExNgMDsvVp4HknCBzgoLiAc9rKYgK5Z5lULCfH5iNtrLSxhx3eZ
         aw9VIOtpZn/AjYIQbBbXuOx1b2fuA+KSsLJJKXGfDbsn10e20Q5G2Stzxy9wJQSlc1pE
         3wjuwmn0J8OyDq2dfw3pvrkt+4J/dPchu9ytU+0TjVn1Doxqjz6aaZqBu02wvheuc8Tw
         KT2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898482; x=1798503282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uY+FX4J1KOzKauXGbIpi5vYzbXI3D72R6ouc1MXz7uE=;
        b=PBzEtRt5aOtepJIJ3SFCdfDj6moIVQqFe2/JcyTURjUcOd2q+YMRQUqexgG+Kv+gcj
         Ci5i25lK/5LolUaRHIPiyL0xDAQRLKRGrYKjo+aPzTGmlFbZBzeNunq0Yy46fqsSS0eF
         myfvAtf2yhKhSGfRRQEC5Vhw7hnyP5626cEF6AnPL2t1SPBJEHgScEN+B0eVa7ltoe/+
         2mFqfDBnZlmFR4M0khzLTRl/OxgQ4yPiGErnysHPjMKtG0KfS4lMqD1KMcb+GDfl1SAY
         NSCYytt/MZe505trloUIsVCW27mnaULN76ZF33Jxs+Pf6FCITY6zu4BJH+hkJtW28jm8
         eb0w==
X-Forwarded-Encrypted: i=1; AL+hErEG/4Egeo6uRFfhoDSLfAhQYFwp+ToDjtMkMcISJo7hEO7K9qi+xjcFpihJGs/WxD9S+3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgfAlMuufogcFXBlugjUxgB4dwtYDsB0Mg5OhIvMW8V/YxCDdG
	cozuTXMs4VVIRoJ7qQocNLxrmlpT3PFMPJqmJVxrBml9YkPeHZ0hsoEl7UxMqmPrWl3r05Lu99x
	wcJPu8Q==
X-Received: from dybox2.prod.google.com ([2002:a05:7300:ec82:b0:38b:145c:ef56])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:df02:b0:38a:b414:e20a
 with SMTP id 5a478bee46e88-38b278d04fbmr269629eec.22.1797898481844; Mon, 21
 Dec 2026 16:14:41 -0800 (PST)
Date: Tue, 22 Dec 2026 00:14:31 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001432.2966576-1-weihsu@google.com>
Subject: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT
From: Wei-chung Hsu <weihsu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: Puranjay Mohan <puranjay@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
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

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_BPF_JIT_ALWAYS_ON=y:
- Verified all 20 32-bit and 64-bit BPF_ATOMIC operations, positive and
  negative imm8m offsets (+16, -8), non-imm8m offset (+1032), R0
  aliasing, and stacked registers on bpf-next via BPF_PROG_TEST_RUN
  (29/29 passed).
- Also verified all 148 BPF_ATOMIC vectors in Linux 7.3's test_bpf.ko
  (basic ops, side effects, 32-bit src zext preservation, all register
  combinations, and all operand magnitudes): 148/148 jited:1 PASS.
- Compile-tested arch/arm/net/bpf_jit_32.o with W=1 across ARMv7 (ARM,
  Thumb-2, UP, CONFIG_FRAME_POINTER) and ARMv5 (multi_v5_defconfig with
  CONFIG_GENERIC_ATOMIC64=y).

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/net/bpf_jit_32.c | 245 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 244 insertions(+), 1 deletion(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435..b728cf41c 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2011 Mircea Gherzan <mgherzan@gmail.com>
  */
 
+#include <linux/atomic.h>
 #include <linux/bpf.h>
 #include <linux/bitops.h>
 #include <linux/compiler.h>
@@ -256,6 +257,111 @@ static s64 jit_smod64(s64 dividend, s64 divisor)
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
@@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[], struct jit_ctx *ctx)
 	emit(ARM_PUSH(reg_set), ctx);
 }
 
+static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s32 imm,
+			   bool is_dw, struct jit_ctx *ctx)
+{
+	const s8 *tmp = bpf2a32[TMP_REG_1];
+	const s8 *tmp2 = bpf2a32[TMP_REG_2];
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
@@ -1866,7 +2106,10 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	/* Atomic ops */
 	case BPF_STX | BPF_ATOMIC | BPF_W:
 	case BPF_STX | BPF_ATOMIC | BPF_DW:
-		goto notyet;
+		if (emit_a32_atomic(dst, src, off, imm,
+				    BPF_SIZE(code) == BPF_DW, ctx))
+			goto notyet;
+		break;
 	/* STX: *(size *)(dst + off) = src */
 	case BPF_STX | BPF_MEM | BPF_W:
 	case BPF_STX | BPF_MEM | BPF_H:
-- 
2.98.0.rc2.307.g244b56dba8-goog

