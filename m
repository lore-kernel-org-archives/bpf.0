Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612734;
	b=ScWcPHkwDsgyNliEGuvSRdTFuF9c3GALA81v2yodydKPfYQ5trK/rG7VAUG1yKdmi8JR
	 4iJpMKiCseeOzszAvGmVa6XQLfuJ2tE4+Hszgqmz2jC2Ee6Lkjt++6AOp8t9M098NPwyi
	 im7ZVfGyqDiXUI8KNcN7WGNLsBaMRRtpm/fecPInfG5h1xE2zzLajVBQzZeGnfNxOhIAI
	 WC1jyiuOsMeMan28m/2yykENb/iHixIrHieMPeRDspzGIrJR2jL4XCskE+8s7JYtXE8nv
	 CEfPf1FmiZcE3aZwnoBvOJa98O9v/x9Ol/hHi3Xe8vH7+MuotIPMdG6S9GowIQnB4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Zsrpt5jyZuiMBpqyf78K8OwS48IDr2VEMk10cC28/c=;
	b=tIgdrb9ho+hG8OB5PW7n01u5eyxv6BiyOaPLIrt8tETbh1j/JAjXkmlV9HRV4LaGz+X2
	 2qvboLMFrCqlxfVw1VVqFDeAT7+vHV0ZIjIp6B9bUvFwr0HcSfnCOZMx+t7WO3HEU6h6C
	 HMSmv7xcDHFiIPlHWRf5X6OksXjY7bjyhbHWdMWBFMOMybB26Fcr0WR4jcXt9vKw1T1Vk
	 Hq9LkcnGiJStEXe6R3QDMibMpNJl8WuEr489Gactb0mh7STREdT12wsFPS2kjFRn2Vh3m
	 8nEe9Hf8Rbfi8KUuPDWwRHfe8jA7RXMlc8Qn1ZiaTUhwrUYiDgq7XCKQHkZzsHclSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjrE17XL;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3252606A324
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3252606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjrE17XL
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f11330e550so16940705ad.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612733; x=1797217533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Zsrpt5jyZuiMBpqyf78K8OwS48IDr2VEMk10cC28/c=;
        b=jjrE17XLsD5O0RKYZzN7WwZfeSs6wuqv9qdSFvXuHr6jEpccp6WXtRibbssPw0g+7k
         Y52UPqi0NMaYhm4wt9VoAllGKliDMUMxRSPnBOcC+YL7kreNRkWPap6Nfur+8hn1GKN1
         VkhqpNwP+mZqUybZEMXN/Td+IsNW+tR7JK8KwxChrQjl2z1mmZd2jt0iKZ9GMExoEH0N
         0fGjwD8PqwBb3fuZLOzbAKHhJllRdzWEYWlvAyZXE1tjXxM9Po7b4sM9gQQODTOFlEGE
         HkhokKVHFEyLdz2PU8cBLjlT4SwtYcb3BX7m4p4Y2NUr2JbnEh5Fs8GNIUlD9jIDeGwz
         AabA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612733; x=1797217533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Zsrpt5jyZuiMBpqyf78K8OwS48IDr2VEMk10cC28/c=;
        b=Supx5VOBQ9uRavfAgXaP6aam1miXF9hMgDnik3nJ5maaBW6ezHZBgmcRGlc5WL4F2H
         qEtQxuKOcoo9TPBqJtkA7GC6lp9e3JEekpmTjjWX5bjPTXzfaB9Y7OD5XWCzLJetR9ZR
         o05NRRHu8RrrVUYLL4klZfEck6rY9yW4LFLp1UgnJ8MDqOBCIdvextSITSjWzwTAeVBL
         XpbKu9Ot5Alo3ztttM60PFPOMKGsyEFEUr68mfMVoI88pPjC2q8V2DRrJx4pLmSNzpIt
         4GVrvRN3qjmpL7w7nKDrFDPbWOHKg/HmT3QC2z/JCW7aPP7gEV+X2e/zNdLi01Z05tvy
         rzxg==
X-Gm-Message-State: AB4q+uETzTFWndqCpzKiYK9iBYv0dSZ1rK5eYCcSeAz6bw3A8KmFJzhb
	wOKdclrB3SjXNRxVq3VAxTll2GemsjyBV9zaoFRI5UGQw6WioRkT9BUOJjPIwg==
X-Gm-Gg: AZFdTZeSJgfMl3m8kOxzB7Go1UXnmu08+oeV56VnQ2iCGuTtX4XkH+n4/+84FQqDemx
	qAmoiMbyXa0b3IiZwzDMTy6mn07/XX80CG9qN9j26Ma+KPN6Qzz4JOZqevhf+WPIBjzuyYNy4N3
	UWX397sbvKZO7f1cFy5hzjWMdli4q5rGMlnP/F5cR4qPk8a8U0JXPHrhErjfiqyKVd5jMxn+iE2
	TfftGEm3wHhubPMCY6Q8bVCtDJrKmqVIo03g8zucee+H1SBdi+mWWFFKg5+0FLfWn60P+CQ/tSH
	9Oz6FuPN/aR2pZJPuGO5OA5/Hrz5/g1TxMlXaPln57xS8oUYDBJoEzdFoq5Z5kqDf5dvA6oj/Hy
	nd+RKMlppDxndRHEoTkPM2LiiEWrY52+whXJWLjOzpHZr3GV4FiLikKzfQfL+ai/zwVJVlK+zKu
	x8WkSbD5kjJsy3R64RA3aQG4BRfD2O3YnOtB29sKV+pX/C+SDY4cnwDt1RzU2USvNkHfhqKWOQp
	JLQPhABlZhb0IlTIYbm5O3tEu8yQVh2gvj26Y64Ua8ddE1lwwVk9x++rLCY1L1nCi+Mkw5w2iOh
	qF1Up2jv8nFNifNlPvBgI6n8ufh4qijDQINp1T/KGk/YEJcyTvkn7vUG4RKgT87eCqFw0/j4Pgv
	kW0sWXHCR39axv5GDRwleUKV6LtrAoc2gY2D1pPsSNMSYCbRmEVaz2vFqsOdPNTSB7oEwawW4iQ
	==
X-Received: by 2002:a17:902:ce08:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f1ba21dabemr81413155ad.50.1796612733005;
        Sun, 06 Dec 2026 19:05:33 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm41536075ad.30.2026.12.06.19.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:32 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 6/7] bpf, arm64: Emit short frames for subprogs
Date: Mon,  7 Dec 2026 03:04:53 +0000
Message-ID: <20261207030454.1522917-7-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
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

The prologue of a subprog saves registers with one pre-indexed store per
pair, and each of them moves sp. It also saves the pointer to the tail
call counter and the BPF frame pointer, which most subprogs don't need.

For a subprog with aux->direct_calls_only that doesn't reach a tail call
place the frame record and the registers below the BPF stack. Then the
first store allocates the whole frame:

  old: stp x29, x30, [sp, #-0x10]!   new: stp x29, x30, [sp, #-0x30]!
       mov x29, sp                        mov x29, sp
       stp x26, x26, [sp, #-0x10]!        stp x19, xzr, [sp, #0x10]
       stp x19, x25, [sp, #-0x10]!
       mov x25, sp
       sub sp, sp, #0x10

Access the BPF stack via sp. Set x25 only when r10 is an operand of
something other than a load, a store, an atomic or a move.

Subprogs with stack arguments or with private stack keep the old frame.

Such a subprog is not a target of indirect calls in the kernel. Emit 0
instead of the CFI hash. BTI stays, because a far call goes through a
register.

Add LDP and STP with signed offset to the insn encoder.

Nested calls on Neoverse V2, in ns:

  calls    before   after
      8      11.5     7.2
     24      34.4    21.5
     40      57.3    37.3

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/arm64/include/asm/insn.h                 |   2 +
 arch/arm64/lib/insn.c                         |  12 +-
 arch/arm64/net/bpf_jit.h                      |   3 +
 arch/arm64/net/bpf_jit_comp.c                 | 189 ++++++++++++++++--
 .../bpf/progs/verifier_private_stack.c        |   2 +-
 5 files changed, 187 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 55e6de8e7ad4..b14979eea922 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -190,6 +190,8 @@ enum aarch64_insn_ldst_type {
 	AARCH64_INSN_LDST_STORE_PAIR_PRE_INDEX,
 	AARCH64_INSN_LDST_LOAD_PAIR_POST_INDEX,
 	AARCH64_INSN_LDST_STORE_PAIR_POST_INDEX,
+	AARCH64_INSN_LDST_LOAD_PAIR_OFFSET,
+	AARCH64_INSN_LDST_STORE_PAIR_OFFSET,
 	AARCH64_INSN_LDST_LOAD_ACQ,
 	AARCH64_INSN_LDST_LOAD_EX,
 	AARCH64_INSN_LDST_LOAD_ACQ_EX,
diff --git a/arch/arm64/lib/insn.c b/arch/arm64/lib/insn.c
index e4bc21c0c2cc..09f994bc6676 100644
--- a/arch/arm64/lib/insn.c
+++ b/arch/arm64/lib/insn.c
@@ -634,6 +634,12 @@ u32 aarch64_insn_gen_load_store_pair(enum aarch64_insn_register reg1,
 	case AARCH64_INSN_LDST_STORE_PAIR_POST_INDEX:
 		insn = aarch64_insn_get_stp_post_value();
 		break;
+	case AARCH64_INSN_LDST_LOAD_PAIR_OFFSET:
+		insn = aarch64_insn_get_ldp_value();
+		break;
+	case AARCH64_INSN_LDST_STORE_PAIR_OFFSET:
+		insn = aarch64_insn_get_stp_value();
+		break;
 	default:
 		pr_err("%s: unknown load/store encoding %d\n", __func__, type);
 		return AARCH64_BREAK_FAULT;
@@ -666,9 +672,9 @@ u32 aarch64_insn_gen_load_store_pair(enum aarch64_insn_register reg1,
 	 * CONSTRAINED UNPREDICTABLE: LDP with Rt == Rt2, and a base written
 	 * back that is Rt or Rt2
 	 */
-	if ((reg1 == reg2 && (type == AARCH64_INSN_LDST_LOAD_PAIR_PRE_INDEX ||
-			      type == AARCH64_INSN_LDST_LOAD_PAIR_POST_INDEX)) ||
-	    (base != AARCH64_INSN_REG_SP && (reg1 == base || reg2 == base))) {
+	if ((reg1 == reg2 && aarch64_insn_is_load_pair(insn)) ||
+	    (base != AARCH64_INSN_REG_SP && (reg1 == base || reg2 == base) &&
+	     !aarch64_insn_is_ldp(insn) && !aarch64_insn_is_stp(insn))) {
 		pr_err("%s: overlapping registers %d, %d, %d\n", __func__,
 		       reg1, reg2, base);
 		return AARCH64_BREAK_FAULT;
diff --git a/arch/arm64/net/bpf_jit.h b/arch/arm64/net/bpf_jit.h
index 3bc88db350f7..127774a22928 100644
--- a/arch/arm64/net/bpf_jit.h
+++ b/arch/arm64/net/bpf_jit.h
@@ -97,6 +97,9 @@
 #define A64_PUSH(Rt, Rt2, Rn) A64_LS_PAIR(Rt, Rt2, Rn, -16, STORE, PRE_INDEX)
 /* Rt = Rn[0]; Rt2 = Rn[8]; Rn += 16; */
 #define A64_POP(Rt, Rt2, Rn)  A64_LS_PAIR(Rt, Rt2, Rn, 16, LOAD, POST_INDEX)
+/* Rn[offset] = Rt; Rn[offset + 8] = Rt2; */
+#define A64_STP(Rt, Rt2, Rn, offset) A64_LS_PAIR(Rt, Rt2, Rn, offset, STORE, OFFSET)
+#define A64_LDP(Rt, Rt2, Rn, offset) A64_LS_PAIR(Rt, Rt2, Rn, offset, LOAD, OFFSET)
 
 /* Load/store exclusive */
 #define A64_SIZE(sf) \
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 3167c0a2f1d6..286879714b22 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -95,8 +95,10 @@ struct jit_ctx {
 	__le32 *ro_image;
 	u32 stack_size;
 	u16 stack_arg_size;
+	u32 fp_off; /* BPF_FP - A64_SP */
 	u64 user_vm_start;
 	u64 arena_vm_start;
+	bool short_frame; /* see build_short_prologue() */
 	bool fp_used;
 	bool priv_sp_used;
 	bool write;
@@ -505,7 +507,7 @@ static void emit_ldst(const u8 code, const u8 rt, const u8 rn, const s32 off,
 			off_adj += ctx->stack_size;
 		} else {
 			rn_adj = A64_SP;
-			off_adj += ctx->stack_size + ctx->stack_arg_size;
+			off_adj += ctx->fp_off;
 		}
 	}
 
@@ -515,6 +517,10 @@ static void emit_ldst(const u8 code, const u8 rt, const u8 rn, const s32 off,
 	} else if (is_lsu_offset(off_adj)) {
 		type = a64_ldst_type(code, A64_LDST_UNSCALED);
 		emit(aarch64_insn_gen_load_store_unscaled(rt, rn_adj, off_adj, size, type), ctx);
+	} else if (rn_adj == A64_SP && ctx->short_frame) {
+		type = a64_ldst_type(code, A64_LDST_IMM);
+		emit(A64_ADD_I(1, tmp, A64_SP, off_adj), ctx);
+		emit(aarch64_insn_gen_load_store_imm(rt, tmp, 0, size, type), ctx);
 	} else {
 		type = a64_ldst_type(code, A64_LDST_REG);
 		emit_a64_mov_i(1, tmp, off, ctx);
@@ -804,6 +810,32 @@ static void prepare_bpf_tail_call_cnt(struct jit_ctx *ctx)
 		emit(A64_PUSH(ptr, ptr, A64_SP), ctx);
 }
 
+static bool insn_is_mov_fp(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) && insn->src_reg == BPF_REG_FP &&
+	       !insn->off && !insn->imm;
+}
+
+/* In a short frame A64_SP does for accesses to the stack and for copies of the pointer */
+static bool insn_needs_fp(const struct jit_ctx *ctx, const struct bpf_insn *insn)
+{
+	if (insn->dst_reg != BPF_REG_FP && insn->src_reg != BPF_REG_FP)
+		return false;
+	if (!ctx->short_frame)
+		return true;
+
+	switch (BPF_CLASS(insn->code)) {
+	case BPF_LDX:
+		return BPF_MODE(insn->code) != BPF_MEM && BPF_MODE(insn->code) != BPF_MEMSX;
+	case BPF_ST:
+		return BPF_MODE(insn->code) != BPF_MEM;
+	case BPF_STX:
+		return insn->src_reg == BPF_REG_FP ||
+		       (BPF_MODE(insn->code) != BPF_MEM && BPF_MODE(insn->code) != BPF_ATOMIC);
+	}
+	return !insn_is_mov_fp(insn);
+}
+
 static void find_used_callee_regs(struct jit_ctx *ctx)
 {
 	int i;
@@ -824,7 +856,7 @@ static void find_used_callee_regs(struct jit_ctx *ctx)
 		if (insn->dst_reg == BPF_REG_9 || insn->src_reg == BPF_REG_9)
 			reg_used |= 8;
 
-		if (insn->dst_reg == BPF_REG_FP || insn->src_reg == BPF_REG_FP) {
+		if (insn_needs_fp(ctx, insn)) {
 			ctx->fp_used = true;
 			reg_used |= 16;
 		}
@@ -927,6 +959,100 @@ static void emit_percpu_ptr(const u8 dst_reg, void __percpu *ptr,
 /* Tail call offset to jump into */
 #define PROLOGUE_OFFSET (BTI_INSNS + 2 + PAC_INSNS + 4)
 
+/* The most that the first pair of a short frame can take from A64_SP and give back */
+#define SHORT_FRAME_STEP	496
+#define SHORT_FRAME_REGS	(6 * 16)
+
+static void plan_short_frame(struct jit_ctx *ctx)
+{
+	const struct bpf_prog *prog = ctx->prog;
+	const struct bpf_insn *insn;
+	int i;
+
+	ctx->short_frame = prog->aux->direct_calls_only && !prog->aux->tail_call_reachable &&
+			   !ctx->priv_sp_used && !ctx->stack_arg_size &&
+			   round_up(prog->aux->stack_depth, 16) + SHORT_FRAME_REGS < SZ_4K;
+
+	for (i = 0, insn = prog->insnsi; i < prog->len; i++, insn++) {
+		/* The arguments of the caller are above the frame record */
+		if (insn->src_reg == BPF_REG_PARAMS)
+			ctx->short_frame = false;
+	}
+}
+
+/* The registers of a short frame, from A64_SP up. Returns how many pairs */
+static int short_frame_regs(const struct jit_ctx *ctx, u8 *regs)
+{
+	int i, n = 0;
+
+	regs[n++] = A64_FP;
+	regs[n++] = A64_LR;
+	for (i = 0; i < ctx->nr_used_callee_reg; i++)
+		regs[n++] = ctx->used_callee_reg[i];
+	if (n % 2)
+		regs[n++] = A64_ZR;
+	return n / 2;
+}
+
+/*
+ * For a subprog that only calls of its program enter, and that has nothing to
+ * do with tail calls and with arguments on the stack:
+ *
+ *                         high
+ * original A64_SP =>     +-----+ <= (BPF_FP)
+ *                        | ... | BPF prog stack
+ *                        +-----+
+ *                        | ... | callee saved registers
+ *                        +-----+
+ *                        |FP/LR|
+ * A64_SP, A64_FP =>      +-----+
+ *                          low
+ */
+static void build_short_prologue(struct jit_ctx *ctx)
+{
+	u8 regs[SHORT_FRAME_REGS / 8];
+	int i, pairs, step;
+
+	find_used_callee_regs(ctx);
+	pairs = short_frame_regs(ctx, regs);
+	ctx->fp_off = ctx->stack_size + pairs * 16;
+
+	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
+		emit(A64_PACIASP, ctx);
+
+	step = ctx->fp_off;
+	if (step > SHORT_FRAME_STEP) {
+		emit(A64_SUB_I(1, A64_SP, A64_SP, ctx->stack_size), ctx);
+		step -= ctx->stack_size;
+	}
+	emit(A64_LS_PAIR(regs[0], regs[1], A64_SP, -step, STORE, PRE_INDEX), ctx);
+	emit(A64_MOV(1, A64_FP, A64_SP), ctx);
+	for (i = 1; i < pairs; i++)
+		emit(A64_STP(regs[2 * i], regs[2 * i + 1], A64_SP, i * 16), ctx);
+
+	if (ctx->fp_used)
+		emit(A64_ADD_I(1, bpf2a64[BPF_REG_FP], A64_SP, ctx->fp_off), ctx);
+}
+
+/* All is as it was at the entry, but for the registers that the caller saves */
+static void leave_short_frame(struct jit_ctx *ctx)
+{
+	u8 regs[SHORT_FRAME_REGS / 8];
+	int i, pairs, step;
+
+	pairs = short_frame_regs(ctx, regs);
+	step = ctx->fp_off > SHORT_FRAME_STEP ? pairs * 16 : ctx->fp_off;
+
+	for (i = pairs - 1; i > 0; i--)
+		emit(A64_LDP(regs[2 * i], regs[2 * i + 1], A64_SP, i * 16), ctx);
+	emit(A64_LS_PAIR(regs[0], regs[1], A64_SP, step, LOAD, POST_INDEX), ctx);
+	if (ctx->fp_off > step)
+		emit(A64_ADD_I(1, A64_SP, A64_SP, ctx->fp_off - step), ctx);
+
+	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
+		emit(A64_AUTIASP, ctx);
+}
+
 static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 {
 	const struct bpf_prog *prog = ctx->prog;
@@ -967,7 +1093,11 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	 * (above the saved FP/LR pair pushed in the callee prologue).
 	 */
 
-	emit_kcfi(is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash, ctx);
+	/* The kernel has no pointer to it */
+	if (prog->aux->direct_calls_only)
+		emit_kcfi(0, ctx);
+	else
+		emit_kcfi(is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash, ctx);
 	const int idx0 = ctx->idx;
 
 	/* bpf function may be invoked by 3 instruction types:
@@ -981,6 +1111,15 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	emit(A64_MOV(1, A64_R(9), A64_LR), ctx);
 	emit(A64_NOP, ctx);
 
+	/* Stack must be multiples of 16B */
+	ctx->stack_size = round_up(prog->aux->stack_depth, 16);
+
+	if (ctx->short_frame) {
+		build_short_prologue(ctx);
+		return 0;
+	}
+	ctx->fp_off = ctx->stack_size + ctx->stack_arg_size;
+
 	/* Sign lr */
 	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
 		emit(A64_PACIASP, ctx);
@@ -1003,9 +1142,6 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	}
 	push_callee_regs(ctx);
 
-	/* Stack must be multiples of 16B */
-	ctx->stack_size = round_up(prog->aux->stack_depth, 16);
-
 	if (ctx->fp_used) {
 		if (ctx->priv_sp_used) {
 			/* Set up private stack pointer */
@@ -1118,6 +1254,19 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	return 0;
 }
 
+/* The register that has the address reg + off for an access without an offset */
+static u8 emit_atomic_addr(u8 reg, s32 off, const u8 tmp, struct jit_ctx *ctx)
+{
+	if (reg == bpf2a64[BPF_REG_FP] && !ctx->fp_used) {
+		emit(A64_ADD_I(1, tmp, A64_SP, ctx->fp_off + off), ctx);
+		return tmp;
+	}
+	if (!off)
+		return reg;
+	emit_a64_add_i(1, tmp, reg, tmp, off, ctx);
+	return tmp;
+}
+
 static int emit_atomic_ld_st(const struct bpf_insn *insn, struct jit_ctx *ctx)
 {
 	const s32 imm = insn->imm;
@@ -1156,9 +1305,8 @@ static int emit_atomic_ld_st(const struct bpf_insn *insn, struct jit_ctx *ctx)
 		}
 		emit(A64_ADD_UXTW(tmp2, base, reg), ctx);
 		reg = tmp2;
-	} else if (off) {
-		emit_a64_add_i(1, tmp, reg, tmp, off, ctx);
-		reg = tmp;
+	} else {
+		reg = emit_atomic_addr(reg, off, tmp, ctx);
 	}
 
 	switch (imm) {
@@ -1230,9 +1378,8 @@ static int emit_lse_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 		}
 		emit(A64_ADD_UXTW(tmp3, base, reg), ctx);
 		reg = tmp3;
-	} else if (off) {
-		emit_a64_add_i(1, tmp, reg, tmp, off, ctx);
-		reg = tmp;
+	} else {
+		reg = emit_atomic_addr(reg, off, tmp, ctx);
 	}
 
 	switch (insn->imm) {
@@ -1302,10 +1449,7 @@ static int emit_ll_sc_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 		return -EINVAL;
 	}
 
-	if (off) {
-		emit_a64_add_i(1, tmp, reg, tmp, off, ctx);
-		reg = tmp;
-	}
+	reg = emit_atomic_addr(reg, off, tmp, ctx);
 	/* The load of the old value must not clobber the address */
 	if (load_reg >= 0 && bpf2a64[load_reg] == reg) {
 		emit(A64_MOV(1, tmp, reg), ctx);
@@ -1479,6 +1623,12 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
 	const u8 r0 = bpf2a64[BPF_REG_0];
 	const u8 ptr = bpf2a64[TCCNT_PTR];
 
+	if (ctx->short_frame) {
+		emit(A64_MOV(1, A64_R(0), r0), ctx);
+		leave_short_frame(ctx);
+		goto ret;
+	}
+
 	if (ctx->stack_arg_size)
 		emit(A64_ADD_I(1, A64_SP, A64_SP, ctx->stack_arg_size), ctx);
 
@@ -1502,7 +1652,7 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
 	/* Authenticate lr */
 	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
 		emit(A64_AUTIASP, ctx);
-
+ret:
 	/* tmp is the offset of the pad, see emit_unwind_exit() */
 	if (unwind)
 		emit(A64_ADD(1, A64_LR, A64_LR, tmp), ctx);
@@ -2220,6 +2370,9 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 				emit(A64_MRS_TPIDR_EL1(tmp), ctx);
 			emit(A64_ADD(1, dst, dst, tmp), ctx);
 			break;
+		} else if (insn_is_mov_fp(insn) && !ctx->fp_used) {
+			emit(A64_ADD_I(1, dst, A64_SP, ctx->fp_off), ctx);
+			break;
 		}
 		switch (insn->off) {
 		case 0:
@@ -3076,6 +3229,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (priv_stack_ptr)
 		ctx.priv_sp_used = true;
 
+	plan_short_frame(&ctx);
+
 	/* Pass 1: Estimate the maximum image size.
 	 *
 	 * BPF line info needs ctx->offset[i] to be the offset of
diff --git a/tools/testing/selftests/bpf/progs/verifier_private_stack.c b/tools/testing/selftests/bpf/progs/verifier_private_stack.c
index 88525b13a84e..4f9a73711ef8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_private_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_private_stack.c
@@ -543,7 +543,7 @@ __msg("subprog 3 (subprog2) static {{.*}} stack 0")
 __arch_x86_64
 __jited("	subq	$0x100, %rsp")
 __arch_arm64
-__jited("	sub	sp, sp, #0x100")
+__jited("	stp	x29, x30, [sp, #-0x110]!")
 __arch_riscv64
 __jited("	addi	sp, sp, -0x120")
 __jited("...")
