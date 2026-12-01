Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100014;
	b=Uyp2RybzI+aiHalLS2E0o2dPXZpKLPk3ElL2Dfht9wjJDAnE+g59h61ps3uO/mLUiqMv
	 FTUhNcSTNWwiUnKRRrVcZA2Oize7/6sP9NI0OK1dSuscKkQzKh57a/RB0fVcvn/OIaZWA
	 R1RfTcCfVxw6uEque7ZKmTpChFIDa6CmDqddwvLnbl//LrLFN8VVmBn97eImaE23vO1by
	 iMbw+wYrFr+zeKFHNxAe/BA7eJx1+Yp9OO2Z1OIZnwwdnrKmF1ijLLsxSjGBSIjugdXmY
	 2nRjuBp+kMC6KKbp0C4ubzs1c1pQ0EiH3ymDqnmH7SLU3D3dnm92E9JhQq60G3oAJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=qE++vgIhYpxrJZud9BdqeG5r31A5A8YC9Bp+9lXDG8Q=;
	b=4aQpxCLbo7j11PB0O4e1pf+qB7UdfD0kLAEvtrKqA0mUsmmyDvuT1PzNBfFTCzdGzCsZ
	 Y+HZz/q3iJ0MeDdWTf+xPo7bOelJ7ztDfd7ySemB3ydGPjBChnngQypZ8iTIcuWiW3W9a
	 XUiZJOx3c4gJZOUKq5FeCW51QDRBNMKOUk2ZMBv7JRMHOWQfJXX3XeZr4UGVPqAnQ+l6i
	 5KG5B/f5Ii7n3a2f0lM7eYS0qfOKlVssKKtKUz9yQ598scwcFg4zB+YWaTIAYbP25fMMj
	 T2mW4CqHe/FlWIKlMFdPZ+J20M5yTg6GhPqxLhSO6CjC6TnSne0ZLrUmDfBlGO7B0cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03q6D2BP;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E758E606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E758E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03q6D2BP
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861ab2b429bso4772807a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100013; x=1796704813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qE++vgIhYpxrJZud9BdqeG5r31A5A8YC9Bp+9lXDG8Q=;
        b=03q6D2BPPMqYeFcmqcbQd4qeTcd9dZRgxOx8OjPoqeG1pLS67oH4tEiSNJ0kexdtXo
         TzKmFzZ6XatC9nj4VL3kJQKbHkd1kUVL8itl+wOZUPozKANr73Kl37umlONrGtrRoEDp
         lpzVG3E0/fvG19D1dUiY92dWscTotY9VU72ii6Chmas3fhTCrXvHD0syNrMefR4SfgWv
         RAKT6Svs7iwJBan9evvls3tcUzS+NPtwJwd8lfCjuSoLAj1dYRHlxl+JA+S56bI1VpOG
         qy1ZXthw+waNh1T0l0D52+hwH/u3BdRWWsYoVLjxx4C3RDhuzFRutyeN6BKChHOJX7Vu
         +xVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100013; x=1796704813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qE++vgIhYpxrJZud9BdqeG5r31A5A8YC9Bp+9lXDG8Q=;
        b=SlCzAPg0Blv7OsDbfW05ygmE8OFaz7MD8Yb3cadtghk2+PS/njlBL6jwWKxuq4Fdvu
         eSMCwpaDTVL4AhDSdn3684TPiDiP7oAod7FnPPtXv6cgBArfjHnFs3SszKC9nDzlrC3b
         FujqAtwGwVe05DQyHBiZ8JXRlsKVDRvaz737kUy5ZowuuSoMK3QaGxHRJJiH2hIK/xQb
         1CWPHciO5+aeN6smS1jjn/M7hyxnKSpa0V+vFy8vPQ6FXx/kNkLpA12Wk1EFwMdEmdBv
         pAWlcAmivPzpPorThT+fhLacxhWuu1YsIsRWtju4YeOkdDN4I9s5+Tl/KBD2vtQJO62q
         Y/9A==
X-Gm-Message-State: APuU4Z9Qtal8TjadQ+QqNbq1Xd3KFZKIC6Kp4/enbsdp1od/CmCm74M2
	mCWS1I0IBndW9q3/CEm1DxyB67AB3OHbSUADX5bMmqTAMsA4yim5gXQb8M6daE71aog=
X-Gm-Gg: AZFdTZcbXuHl6/6WKanTcAdoCYGEqDkScmAfBqIhABEYIyWToAc83WkAfQhfHZMzSQB
	n+2sUpSO7YaQ9aG5feuM4UA5uEUWq2y84WqB/iVw8G3itEGGKpuJwmTHKlqrXTh1VeT8OblcZQx
	3cL3Nptb7ztLv49s6Z6PlAWQZuUUImD3oOrfD5jojqDRyo71ipt+tKD+6v3YbAcwmdh/1jI+e7g
	ZIZLtwWFx0TILTQFwpnPun8LAI7R+LsZCtRJlX/zdJCsrszt3OoLuQlducKNwnEe6y8iDeycmED
	UJL8Umm8KPMUF0EpjGs2ZDpKoJmMBa3dgYPpzS+LnKE7dNIXr3AE7KiU0voKazDOtJ5YLBIBWIy
	+P3teeRQiiHYG9ynNO2ilcj5t5Kg0XYPDkKCCBThzyXQsGxYhiKU8b7YsPKOyB9/qj+OftRDazy
	7Lzojf9biX+R1G4bqtUZC8d0dR2LQSgFPu6G9alEs+ohkUkKrhzoYQxnuW2G1ZHLA4mE+eVid/d
	k0BUNFyQB/leh8uIJhmtA1Ilbu9OJZCFQ7QEE0ytsV8O/Oq0DFUn7Z/QJgO+eK64dCMvv8XwkOj
	mxNpaYvdXxj+FbSi2rgM+nAScWkgkwn+JRRYtfyWgaYRaVQxIgH5VDAA0hsBkFHRhT4r7WIpQ5Q
	335naGVOmYhLRF+GnbGf1X9KGo49SHJHI5BchO0aUkLzbHkRTAwBosIX9yw==
X-Received: by 2002:a05:6820:c0cf:20b0:71a:f5b7:e0ce with SMTP id 006d021491bc7-71b39402c5fmr21273638eaf.24.1796100012757;
        Mon, 30 Nov 2026 20:40:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5b::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f784fsm25336680a34.16.2026.11.30.20.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:11 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 06/73] bpf, x86, arm64: Add landings that redo what follows a helper call
Date: Tue,  1 Dec 2026 05:38:33 +0100
Message-ID: <746f95b5a4d2a638263cb8b365312327c6538ba6.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14083; h=from:subject:message-id; bh=o4gvzFypXj5PmZEG8vz0HsyKAim6A6OgcEQZuKYjSAQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/ax9O0hq25Gn+vx3+I/V3zK1sYnW+U0TfdVLZvxpGdz Vc6SjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEzk3gKG/wW1r2f90hFiCImTVO2YVf nYV9G5SswvXcPoue2BiuMXzRgZ7p5ZV7D/plxomc251TuE3zRoHa7qOmHiOin/3swQ18QwBgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A helper that leaves through bpf_unwind_leave() returns to the target of
the unwind_goto after its call. It skips the code that the JIT emits after
the native call, which the program needs done before it continues at the
target:

- arm64: R0 is x8, so a call is 'bl foo; mov x8, x0'. After a subprog the
  mov is not missed, because the epilogue of the subprog leaves R0 in x8
  as well as in x0. A helper returns R0 in x0 alone.
- x86-64: the JIT emits 'pop r9' with a private stack, 'mov rsi, rdx'
  after a kfunc that returns a pair of registers, and in a program that
  has its stack in arena 'sub rsp, 8' after a kfunc with stack arguments
  and the reload of the arena stack pointer.

On x86-64 the helper would not even find the target. bpf_unwind_leave()
looks up the return address of the helper, but except for 'pop r9' the
JIT keys the exception table entry of unwind_goto at the end of all the
code of the call insn. The helper would return to the code after the call
as if the callback had returned, on a path that the verifier never
checked.

Add landings. A landing is native code that a JIT emits for an
unwind_goto. The exception table entry points to the landing, the landing
does again what follows the native call, and then it jumps to the target
of the unwind_goto. A landing is not a landing pad: it only repeats code
of the JIT and jumps on.

The x86-64 JIT already has a landing for 'pop r9', in line, which the
normal path jumps over. Make it general. The JIT keeps the bytes that it
emits after the native call, none of which depends on its address, and
emits them again in the landing:

  call foo      <- its last byte is the key of the table entry
  pop r9        <- foo returns here
  jmp 1f
  pop r9        <- the landing, the fixup of the table entry
  jmp target
  1:

On arm64 an unwind_goto after the call of a helper or a kfunc gets the
landing 'mov x8, x0; b target'. build_landings() emits the landings after
the epilogue, so the normal path is unchanged.

After a call that no code follows, and on arm64 after the call of a
subprog, unwind_goto emits no code, as before. The verifier accepts no
unwind_goto after the call of a helper yet.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 98 +++++++++++++++++++++++++++++++----
 arch/x86/net/bpf_jit_comp.c   | 27 +++++++---
 include/linux/bpf_unwind.h    |  4 +-
 3 files changed, 110 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0108b66b5619..fe41871e3d1c 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -84,6 +84,8 @@ struct jit_ctx {
 	int epilogue_offset;
 	int *offset;
 	int exentry_idx;
+	int *landing_ex;	/* the extable entry of each landing, see build_landings() */
+	int landing_idx;
 	int nr_used_callee_reg;
 	u8 used_callee_reg[8]; /* r6~r9, fp, arena_vm_start */
 	__le32 *image;
@@ -1695,19 +1697,24 @@ static int add_exception_handler(const struct bpf_insn *insn,
 	return 0;
 }
 
+/* unwind_goto after the call of a helper or a kfunc, which return r0 in x0 alone */
+static bool unwind_goto_after_helper(const struct bpf_insn *insn)
+{
+	const struct bpf_insn *call = insn - 1;
+
+	return call->code == (BPF_JMP | BPF_CALL) && call->src_reg != BPF_PSEUDO_CALL;
+}
+
 /*
  * There is no branch for unwind_goto, only an extable entry
- *   { .insn = ret_addr - 1, .fixup = pad - ret_addr }
- * where ret_addr is the return address of the call in front of it. unwind_exit
- * adds .fixup to its LR.
+ *   { .insn = ret_addr - 1, .fixup = target - ret_addr }
+ * where ret_addr is the return address of the call in front of it, and target
+ * the pad, or the way into it. unwind_exit adds .fixup to its LR.
  * ret_addr - 1, because what follows the call can have an entry of its own.
  * No insn starts there, so a fault cannot hit the entry.
- * 'bl foo; mov x8, x0' is in front of unwind_goto. The pad doesn't miss the mov:
- * r0 is x8 and the epilogue of the callee copies it to x0 and leaves x8 as it is.
  */
-static int add_unwind_exentry(struct jit_ctx *ctx, int pad)
+static int add_unwind_exentry(struct jit_ctx *ctx, int ret_addr, int target)
 {
-	int ret_addr = ctx->idx - 1;
 	struct exception_table_entry *ex;
 	off_t ins_offset;
 
@@ -1727,13 +1734,47 @@ static int add_unwind_exentry(struct jit_ctx *ctx, int pad)
 	/* switch ex to rw buffer for writing */
 	ex = (void *)ctx->image + ((void *)ex - (void *)ctx->ro_image);
 	ex->insn = ins_offset;
-	ex->fixup = (ctx->offset[pad] - ret_addr) * AARCH64_INSN_SIZE;
+	ex->fixup = (target - ret_addr) * AARCH64_INSN_SIZE;
 	ex->type = EX_TYPE_BPF;
 
 	ctx->exentry_idx++;
 	return 0;
 }
 
+/*
+ * The landings of the pads after the calls of helpers and kfuncs, past the
+ * epilogue, where nothing falls into them: 'mov x8, x0; b pad' each, see the
+ * unwind_goto case of build_insn(). They go in after the body, when the pads
+ * are placed and the entries are in, and each fills in the fixup of its entry.
+ */
+static int build_landings(struct jit_ctx *ctx)
+{
+	const struct bpf_prog *prog = ctx->prog;
+	int i, k = 0;
+
+	for (i = 1; i < prog->len; i++) {
+		const struct bpf_insn *insn = &prog->insnsi[i];
+		int ret_addr, jmp_offset;
+
+		if (!bpf_is_unwind_goto(insn) || !unwind_goto_after_helper(insn))
+			continue;
+		ret_addr = ctx->offset[i] - 1;
+		if (ctx->image) {
+			struct exception_table_entry *ex;
+
+			ex = &prog->aux->extable[ctx->landing_ex[k]];
+			ex = (void *)ctx->image + ((void *)ex - (void *)ctx->ro_image);
+			ex->fixup = (ctx->idx - ret_addr) * AARCH64_INSN_SIZE;
+		}
+		k++;
+		emit(A64_MOV(1, bpf2a64[BPF_REG_0], A64_R(0)), ctx);
+		jmp_offset = ctx->offset[i + 1 + insn->off] - ctx->idx;
+		check_imm26(jmp_offset);
+		emit(A64_B(jmp_offset), ctx);
+	}
+	return 0;
+}
+
 /*
  * The verifier made sure that unwind_goto follows a call in a prog. When the
  * kernel called an async callback, it's exit. A helper that calls a callback
@@ -2414,10 +2455,27 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		break;
 	/* unwind_goto. The verifier expanded may_goto. */
 	case BPF_JMP | BPF_JCOND:
-		ret = add_unwind_exentry(ctx, i + 1 + off);
+	{
+		int ret_addr = ctx->idx - 1;
+		int target = ctx->offset[i + 1 + off];
+
+		/*
+		 * 'bl foo; mov x8, x0' is in front. After the call of a subprog
+		 * the pad doesn't miss the mov: r0 is x8 in the subprog too, its
+		 * epilogue copies x8 to x0 and leaves x8 as it is. A helper that
+		 * leaves to the pad returns r0 in x0 alone, so the pad after its
+		 * call is entered through a landing past the epilogue, see
+		 * build_landings(), which fills in the fixup of the entry.
+		 */
+		if (unwind_goto_after_helper(insn)) {
+			ctx->landing_ex[ctx->landing_idx++] = ctx->exentry_idx;
+			target = ret_addr;
+		}
+		ret = add_unwind_exentry(ctx, ret_addr, target);
 		if (ret)
 			return ret;
 		break;
+	}
 	/* function return */
 	case BPF_JMP | BPF_EXIT:
 		if (bpf_is_unwind_exit(insn) && bpf_prog_can_unwind(ctx->prog)) {
@@ -2725,7 +2783,9 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	u8 *ro_image_ptr;
 	int body_idx;
 	int exentry_idx;
+	int nr_landings = 0;
 	int out_cnt;
+	int i;
 
 	if (!prog->jit_requested)
 		return prog;
@@ -2773,6 +2833,16 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (ctx.tb == NULL)
 		goto out_off;
 
+	for (i = 1; i < prog->len; i++)
+		if (bpf_is_unwind_goto(&prog->insnsi[i]) &&
+		    unwind_goto_after_helper(&prog->insnsi[i]))
+			nr_landings++;
+	if (nr_landings) {
+		ctx.landing_ex = kvzalloc_objs(int, nr_landings);
+		if (ctx.landing_ex == NULL)
+			goto out_off;
+	}
+
 	if (bpf_prog_uses_arena_insns(prog)) {
 		ctx.user_vm_start = bpf_arena_get_user_vm_start(prog->aux->arena);
 		ctx.arena_vm_start = bpf_arena_get_kern_vm_start(prog->aux->arena);
@@ -2803,6 +2873,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 
 	ctx.epilogue_offset = ctx.idx;
 	build_epilogue(&ctx, was_classic, false);
+	if (build_landings(&ctx))
+		goto out_off;
 	build_plt(&ctx);
 
 	extable_align = __alignof__(struct exception_table_entry);
@@ -2836,6 +2908,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 skip_init_ctx:
 	ctx.idx = 0;
 	ctx.exentry_idx = 0;
+	ctx.landing_idx = 0;
 	ctx.write = true;
 
 	build_prologue(&ctx, was_classic);
@@ -2851,6 +2924,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 
 	ctx.epilogue_offset = ctx.idx;
 	ctx.exentry_idx = exentry_idx;
+	ctx.landing_idx = 0;
 	ctx.idx = body_idx;
 	ctx.write = true;
 
@@ -2860,6 +2934,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		goto out_free_hdr;
 
 	build_epilogue(&ctx, was_classic, false);
+	if (build_landings(&ctx))
+		goto out_free_hdr;
 	build_plt(&ctx);
 
 	/* Extra pass to validate JITed code. */
@@ -2901,8 +2977,6 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	prog->jited_len = prog_size - cfi_get_offset();
 
 	if (!prog->is_func || extra_pass) {
-		int i;
-
 		/* offset[prog->len] is the size of program */
 		for (i = 0; i <= prog->len; i++)
 			ctx.offset[i] *= AARCH64_INSN_SIZE;
@@ -2921,6 +2995,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		}
 		kvfree(ctx.offset);
 		kvfree(ctx.tb);
+		kvfree(ctx.landing_ex);
 out_priv_stack:
 		kfree(jit_data);
 		prog->aux->jit_data = NULL;
@@ -4024,6 +4099,7 @@ void bpf_jit_free(struct bpf_prog *prog)
 			bpf_jit_binary_pack_finalize(jit_data->ro_header, jit_data->header);
 			kvfree(jit_data->ctx.offset);
 			kvfree(jit_data->ctx.tb);
+			kvfree(jit_data->ctx.landing_ex);
 			kfree(jit_data);
 		}
 		prog->bpf_func = (void *)prog->bpf_func - cfi_get_offset();
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 5558dbc80669..4a934bab9c79 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2455,6 +2455,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	/* it has to be saved around calls of helpers and kfuncs */
 	bool arena_sp_save = arena_sp && calls_clobber_arena_sp(bpf_prog);
 	s32 arena_sp_off = 0;
+	/* the bytes emitted after the native call of the last call insn */
+	u8 after_call[16], *ret_addr;
+	int after_call_len = 0;
 	int err;
 
 	stack_depth = bpf_prog->aux->stack_depth;
@@ -3443,6 +3446,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			ip += x86_call_depth_emit_accounting(&prog, func, ip);
 			if (emit_call(&prog, func, ip))
 				return -EINVAL;
+			ret_addr = prog;
 			if (priv_frame_ptr)
 				pop_r9(&prog);
 			if (arena_sp_args)
@@ -3457,6 +3461,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			 */
 			if (fm && fm->ret_size > 8)
 				emit_mov_reg(&prog, true, BPF_REG_2, BPF_REG_3);
+			after_call_len = prog - ret_addr;
+			if (WARN_ON_ONCE(after_call_len > sizeof(after_call)))
+				return -EFAULT;
+			memcpy(after_call, ret_addr, after_call_len);
 			break;
 		}
 
@@ -3474,13 +3482,16 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			}
 			if (emit_indirect_call(&prog, insn->dst_reg, ip))
 				return -EINVAL;
+			ret_addr = prog;
 			if (priv_frame_ptr)
 				pop_r9(&prog);
+			after_call_len = prog - ret_addr;
+			memcpy(after_call, ret_addr, after_call_len);
 			break;
 
 			/* unwind_goto. The verifier expanded may_goto. */
 		case BPF_JMP | BPF_JCOND:
-			if (!priv_frame_ptr) {
+			if (!after_call_len) {
 				err = add_unwind_exentry(bpf_prog, image, rw_image, &excnt,
 							 addrs[i - 1], addrs[i + insn->off]);
 				if (err)
@@ -3488,8 +3499,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				break;
 			}
 			/*
-			 * 'pop r9' after the call has to be done on the way to
-			 * the pad too:
+			 * What follows the native call, like 'pop r9', has to be
+			 * done on the way to the pad too:
 			 *   call foo
 			 *   pop r9      <- exit returns here
 			 *   jmp 1f
@@ -3498,12 +3509,14 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			 * 1:
 			 */
 			err = add_unwind_exentry(bpf_prog, image, rw_image, &excnt,
-						 addrs[i - 1] - 2, addrs[i - 1] + 2);
+						 addrs[i - 1] - after_call_len, addrs[i - 1] + 2);
 			if (err)
 				return err;
-			EMIT2(0xEB, 7);
-			pop_r9(&prog);
-			EMIT1_off32(0xE9, addrs[i + insn->off] - (addrs[i - 1] + 9));
+			EMIT2(0xEB, after_call_len + 5);
+			memcpy(prog, after_call, after_call_len);
+			prog += after_call_len;
+			EMIT1_off32(0xE9, addrs[i + insn->off] -
+					  (addrs[i - 1] + 2 + after_call_len + 5));
 			break;
 
 		case BPF_JMP | BPF_TAIL_CALL:
diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
index 097e540b1844..2a3bb47e2b10 100644
--- a/include/linux/bpf_unwind.h
+++ b/include/linux/bpf_unwind.h
@@ -209,7 +209,9 @@ do {										\
 
 /*
  * See x86-64 above. The return address is the second word of the frame record. A missing target
- * is a bug: the helper would return as if the callback had returned.
+ * is a bug: the helper would return as if the callback had returned. It shows as a target that
+ * is the return address itself, which no unwind_goto gives here, because after the call of a
+ * helper the JIT emits a landing for it.
  *
  * With pointer authentication the return address is signed with the stack pointer at entry, so
  * the new one is signed the same way. pacia1716 is a hint, a nop without pointer authentication,
-- 
2.53.1-Meta

