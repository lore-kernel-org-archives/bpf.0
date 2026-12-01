Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118691;
	b=HuZmPEd9CffFJZPGwvuHjVz0wn2Q2SHjEPhBXmlkIoZyiuU5ZHuNcv0mR/QbppkzyigE
	 mKD45c0RyDkKCAan4E6fzwt1wWOsO6PwVefyyXL9OlBPbulZXPuCaxoKZMYy+wn3Cnzuc
	 gHcDTTXR5BiIw6rVKmcxmpDYurAMYsk137tU9+/cXdfk79XRjgOhv6g3NG//EdWi/8uPn
	 9BL7EqEdr+weaPj7B+vc32QoR+HAgDIp6HGjWjgqm/fua/XfvyMny0UUYMbsdK3tTr+oN
	 12UmNjDTqmUwkOoVBJXjlUkr/EoyUpChqG8E9W7x/cezSydK/tyjl7UIQjLDLOOgcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118691;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mCGIg2Ueu5Khv3UfLgqu01Apb/3HY3rfDjzE37CujU8=;
	b=H1fy6Xqxbd/aVDIvbg9Txf9yeTvB6hVkZ+xu++HMUGCNBPH0qv1PIM18Xn4phyfVdsRY
	 DJ0O3sHNwGgz2spky6tzEVWAO/MCRNQmnQqXuM/NgkvZ85kv+R4+KCdC0WIbPTKDzhlhq
	 SexU718/5m3bVdGLJ/OtyC2EJG+lfZVDkTQbbvZJx02fBxSnxAgOthHVXn8l1sOVpXW6N
	 TvHZDloJMrbGIEKD/cq6aoNsFmm3fJwLErfeHQqxRZNSh0/9vSwYBNuVPB2lss8D2lt0l
	 GXlhfWTJx71Fsz0EQ43xy8fGyejmQsNpPx8stqr3bwSNY1a+F10uXh0hwfCG3OAUCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tKW3aDdd;
	arc=none smtp.remote-ip=91.218.175.91
Received: from mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A331606A33B
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 09:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A331606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tKW3aDdd
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mU1eSkRWIS8z4uusXoXORG950sJXF0AQ5ywR4aX9ib0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796118688; v=1; x=1796723488;
 b=tKW3aDddbZ9X8TQh61JU7ZtXm5QYSN5k6YorPPhUWOnoF6d6m1gghg1k+CPRvw3Nz9cQBxgG
 FZPXAw3dB6JtTkinoRimFMq7QjW7JR83WzsbMmqz+MHUJx3zXs5XkISALR6lcp5o1+qkpGh0Hz2
 WcqMSkX+kTsoAnBacW6X/7fQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4643da8e46948d37;
	Tue, 01 Dec 2026 09:51:28 +0000
X-Mizu-Trace-ID: 4643da8e46948d37
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/6] LoongArch: BPF: Allow programs 2 KiB of stack
Date: Tue,  1 Dec 2026 01:51:02 -0800
Message-ID: <20261201095106.468000-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095106.468000-1-dongtai.guo@linux.dev>
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

Currently, the LoongArch JIT allocates the whole frame of a program with
a single addi.d, and saves and restores the callee-saved registers at
$sp-relative offsets computed from the whole frame size. All of these
instructions take a signed 12-bit immediate, so the frame must stay
below 2 KiB, otherwise emit_insn() silently truncates the offsets. The
same applies to loading tcc_ptr from $sp and to adding the private stack
depth to the BPF frame pointer with addi.d.

To fix this, allocate the save area and the BPF stack separately. The
save area is still addressed with small offsets from $sp, and the BPF
stack below it is allocated with addi.d if its size fits the immediate,
otherwise with move_imm() and sub.d. The epilogue releases the BPF stack
by deriving $sp from $fp before restoring the registers. tcc_ptr is at a
fixed offset from $fp, so load it from $fp for tail calls, direct and
indirect bpf2bpf calls. Fold the depth of a private stack into the
per-CPU address of its top.

The frame layout does not change, and a program whose BPF stack is on
the kernel stack gets one more instruction in both the prologue and the
epilogue. Then make bpf_jit_supports_large_stack() return true to give
the JITed programs the same 2 KiB budget as on x86-64 and arm64. Since
LoongArch has 16 KiB kernel stacks, the worst case of a tail call chain
is the same as on x86-64, a little over 10 KiB.

This is similar to commit 1d5306c11da2 ("bpf, arm64: Allow programs
2 KiB of stack").

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 Documentation/bpf/bpf_design_QA.rst |  13 ++--
 arch/loongarch/net/bpf_jit.c        | 105 +++++++++++++++++-----------
 2 files changed, 72 insertions(+), 46 deletions(-)

diff --git a/Documentation/bpf/bpf_design_QA.rst b/Documentation/bpf/bpf_design_QA.rst
index 98d70b8a2533..cbedc56379c3 100644
--- a/Documentation/bpf/bpf_design_QA.rst
+++ b/Documentation/bpf/bpf_design_QA.rst
@@ -223,12 +223,13 @@ Q: How much stack space a BPF program uses?
 -------------------------------------------
 A: A program may use up to 2 KiB of stack, combined over its call
 chain, when the JIT of the architecture reports support for large
-stacks (currently x86-64 and arm64); a single function may use all of
-it, and every frame of a program running on a private stack gets the
-whole amount. Elsewhere, and for programs verified for the interpreter,
-the limit is 512 bytes; the interpreter itself never runs a frame
-larger than that. The verifier computes the actual amount of stack
-used and both interpreter and most JITed code consume necessary amount.
+stacks (currently x86-64, arm64 and LoongArch); a single function may
+use all of it, and every frame of a program running on a private stack
+gets the whole amount. Elsewhere, and for programs verified for the
+interpreter, the limit is 512 bytes; the interpreter itself never runs
+a frame larger than that. The verifier computes the actual amount of
+stack used and both interpreter and most JITed code consume necessary
+amount.
 
 Q: Can BPF be offloaded to HW?
 ------------------------------
diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 3ff15b64925f..eafa8e8d3e15 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -28,7 +28,8 @@
 
 #define REG_TCC		LOONGARCH_GPR_A6
 #define REG_ARENA	LOONGARCH_GPR_S6 /* For storing arena_vm_start */
-#define BPF_TAIL_CALL_CNT_PTR_STACK_OFF(stack) (round_up(stack, 16) - 80)
+/* tcc_ptr sits below $ra, $fp, $s0-$s5 and tcc, see the stack layout below */
+#define BPF_TAIL_CALL_CNT_PTR_FP_OFF	(-80)
 
 /* Memory size/value to protect private stack overflow/underflow */
 #define PRIV_STACK_GUARD_SZ	16
@@ -127,33 +128,31 @@ static void prepare_bpf_tail_call_cnt(struct jit_ctx *ctx, int *store_offset)
  *                            |        (optional)       |
  * current $sp -------------> +-------------------------+
  *                                        low
+ *
+ * The area from $ra down to the optional arena slot is allocated on its own
+ * and addressed with small offsets from $sp or $fp. The BPF stack below
+ * it can be up to MAX_BPF_STACK_JIT bytes plus the may_goto slots, which
+ * do not fit the 12-bit immediate of addi.d, ld.d and st.d.
  */
+static int jit_save_area_size(const struct jit_ctx *ctx)
+{
+	/* To store ra, fp, s0, s1, s2, s3, s4, s5, tcc and tcc_ptr */
+	int size = sizeof(long) * 10;
+
+	if (ctx->arena_vm_start)
+		size += sizeof(long);
+
+	return round_up(size, 16);
+}
+
 static void build_prologue(struct jit_ctx *ctx)
 {
-	int i, stack_adjust = 0, store_offset, bpf_stack_adjust;
+	int i, save_size, store_offset, bpf_stack_adjust;
 	const struct bpf_prog *prog = ctx->prog;
 	const bool is_main_prog = !bpf_is_subprog(prog);
 
 	bpf_stack_adjust = round_up(ctx->prog->aux->stack_depth, 16);
-
-	/* To store ra, fp, s0, s1, s2, s3, s4, s5 */
-	stack_adjust += sizeof(long) * 8;
-
-	/* To store tcc and tcc_ptr */
-	stack_adjust += sizeof(long) * 2;
-
-	if (ctx->arena_vm_start)
-		stack_adjust += sizeof(long);
-
-	stack_adjust = round_up(stack_adjust, 16);
-
-	/*
-	 * When a private stack is used the BPF stack lives in a per-CPU
-	 * allocation rather than on the kernel stack, so only the non-BPF
-	 * part is reserved here.
-	 */
-	if (!ctx->priv_sp_used)
-		stack_adjust += bpf_stack_adjust;
+	save_size = jit_save_area_size(ctx);
 
 	/*
 	 * Save the original return address to a temporary register to prevent
@@ -173,9 +172,9 @@ static void build_prologue(struct jit_ctx *ctx)
 	if (is_main_prog)
 		emit_insn(ctx, addid, REG_TCC, LOONGARCH_GPR_ZERO, 0);
 
-	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, -stack_adjust);
+	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, -save_size);
 
-	store_offset = stack_adjust - sizeof(long);
+	store_offset = save_size - sizeof(long);
 	emit_insn(ctx, std, LOONGARCH_GPR_RA, LOONGARCH_GPR_SP, store_offset);
 
 	store_offset -= sizeof(long);
@@ -206,31 +205,53 @@ static void build_prologue(struct jit_ctx *ctx)
 		emit_insn(ctx, std, REG_ARENA, LOONGARCH_GPR_SP, store_offset);
 	}
 
-	emit_insn(ctx, addid, LOONGARCH_GPR_FP, LOONGARCH_GPR_SP, stack_adjust);
+	emit_insn(ctx, addid, LOONGARCH_GPR_FP, LOONGARCH_GPR_SP, save_size);
+
+	ctx->stack_size = save_size;
 
 	if (ctx->priv_sp_used) {
-		/* Point the BPF frame pointer at the top of this CPU's private stack */
+		/*
+		 * Point the BPF frame pointer at the top of this CPU's private
+		 * stack. The BPF stack lives in that per-CPU allocation rather
+		 * than on the kernel stack, so nothing more is reserved here.
+		 */
 		void __percpu *priv_stack_ptr;
 
-		priv_stack_ptr = prog->aux->priv_stack_ptr + PRIV_STACK_GUARD_SZ;
+		priv_stack_ptr = prog->aux->priv_stack_ptr + PRIV_STACK_GUARD_SZ +
+				 bpf_stack_adjust;
 		emit_percpu_ptr(ctx, regmap[BPF_REG_FP], priv_stack_ptr);
-		emit_insn(ctx, addid, regmap[BPF_REG_FP], regmap[BPF_REG_FP], bpf_stack_adjust);
 	} else if (bpf_stack_adjust) {
-		emit_insn(ctx, addid, regmap[BPF_REG_FP], LOONGARCH_GPR_SP, bpf_stack_adjust);
+		/* The BPF stack starts right below the save area */
+		move_reg(ctx, regmap[BPF_REG_FP], LOONGARCH_GPR_SP);
+		if (is_signed_imm12(-bpf_stack_adjust)) {
+			emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP,
+				  -bpf_stack_adjust);
+		} else {
+			move_imm(ctx, LOONGARCH_GPR_T1, bpf_stack_adjust);
+			emit_insn(ctx, subd, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP,
+				  LOONGARCH_GPR_T1);
+		}
+		ctx->stack_size += bpf_stack_adjust;
 	}
 
-	ctx->stack_size = stack_adjust;
-
 	if (ctx->arena_vm_start)
 		move_imm(ctx, REG_ARENA, ctx->arena_vm_start);
 }
 
 static void __build_epilogue(struct jit_ctx *ctx, bool is_tail_call)
 {
-	int stack_adjust = ctx->stack_size;
+	int save_size = jit_save_area_size(ctx);
 	int load_offset;
 
-	load_offset = stack_adjust - sizeof(long);
+	/*
+	 * Release the BPF stack, if it is on the kernel stack, by deriving
+	 * $sp from $fp: unlike its size, the offset of the save area from
+	 * $fp always fits an immediate.
+	 */
+	if (ctx->stack_size != save_size)
+		emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_FP, -save_size);
+
+	load_offset = save_size - sizeof(long);
 	emit_insn(ctx, ldd, LOONGARCH_GPR_RA, LOONGARCH_GPR_SP, load_offset);
 
 	load_offset -= sizeof(long);
@@ -266,7 +287,7 @@ static void __build_epilogue(struct jit_ctx *ctx, bool is_tail_call)
 		emit_insn(ctx, ldd, REG_ARENA, LOONGARCH_GPR_SP, load_offset);
 	}
 
-	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, stack_adjust);
+	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, save_size);
 
 	if (!is_tail_call) {
 		/* Set return value */
@@ -301,7 +322,6 @@ bool bpf_jit_supports_far_kfunc_call(void)
 static int emit_bpf_tail_call(struct jit_ctx *ctx, int insn)
 {
 	int off, jmp_offset;
-	int tcc_ptr_off = BPF_TAIL_CALL_CNT_PTR_STACK_OFF(ctx->stack_size);
 	u8 a1 = LOONGARCH_GPR_A1;
 	u8 a2 = LOONGARCH_GPR_A2;
 	u8 t1 = LOONGARCH_GPR_T1;
@@ -329,7 +349,7 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx, int insn)
 	 * if ((*tcc_ptr)++ >= MAX_TAIL_CALL_CNT)
 	 *      goto out;
 	 */
-	emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_SP, tcc_ptr_off);
+	emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_FP, BPF_TAIL_CALL_CNT_PTR_FP_OFF);
 	emit_insn(ctx, ldd, t3, REG_TCC, 0);
 	emit_insn(ctx, addid, t2, LOONGARCH_GPR_ZERO, MAX_TAIL_CALL_CNT);
 	jmp_offset = ctx->image ? (ctx->offset[insn + 1] - ctx->idx) : 0;
@@ -717,7 +737,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 	u64 func_addr;
 	bool func_addr_fixed, sign_extend;
 	int i = insn - ctx->prog->insnsi;
-	int ret, jmp_offset, tcc_ptr_off;
+	int ret, jmp_offset;
 	const u8 code = insn->code;
 	const u8 cond = BPF_OP(code);
 	const u8 t1 = LOONGARCH_GPR_T1;
@@ -1250,8 +1270,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 			return ret;
 
 		if (insn->src_reg == BPF_PSEUDO_CALL) {
-			tcc_ptr_off = BPF_TAIL_CALL_CNT_PTR_STACK_OFF(ctx->stack_size);
-			emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_SP, tcc_ptr_off);
+			emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_FP,
+				  BPF_TAIL_CALL_CNT_PTR_FP_OFF);
 			move_addr(ctx, t1, func_addr);
 			emit_insn(ctx, jirl, LOONGARCH_GPR_RA, t1, 0);
 			break;
@@ -1288,8 +1308,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 
 	/* indirect call to a bpf subprog via the address in dst */
 	case BPF_JMP | BPF_CALL | BPF_X:
-		tcc_ptr_off = BPF_TAIL_CALL_CNT_PTR_STACK_OFF(ctx->stack_size);
-		emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_SP, tcc_ptr_off);
+		emit_insn(ctx, ldd, REG_TCC, LOONGARCH_GPR_FP,
+			  BPF_TAIL_CALL_CNT_PTR_FP_OFF);
 		emit_insn(ctx, jirl, LOONGARCH_GPR_RA, dst, 0);
 		break;
 
@@ -2655,6 +2675,11 @@ bool bpf_jit_supports_subprog_tailcalls(void)
 	return true;
 }
 
+bool bpf_jit_supports_large_stack(void)
+{
+	return true;
+}
+
 bool bpf_jit_supports_timed_may_goto(void)
 {
 	return true;
-- 
2.53.0

