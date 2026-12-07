Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612704;
	b=iAvjM6qujUNlQrQWlZmZkEidKDMRaElOggIR9ow/DEcD0QuU4ktZGwc61sB0bFuQl6Ys
	 /zX+oFbaWb7KcjWoG5LIzh2pwWx9ftZ5stFidoN0kNgEn+Pp5q7LD4lOaj9W98cJAzO1I
	 eRhcWBfD9XJkj2BluLwaz606SG4BST7AHt0cqF9y9rXqnDlq656fRHw7fPmNxgk1e9dq7
	 8Uv8KJ54y9q58+8AcyEDaJiqK0dFJ+M4XCmv5+iPQPi40oko05JDW1QkxysFAAfKbvPkc
	 1Wk3BoNkSIc0dmtZtZfO8gLedDkdPR+RLcDpvhLqL3axTmGsGml6IEEVUE+Fy0bCNdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=23iQXycbGofGNrcK/EXUG75ILJkLRqHUR/JXyqlHwzs=;
	b=vNvA/I7MuelP9GOpjfk1RCCNX9TK51iV2E1VBHSEGGgO605lZCPZNkeV0FwmzNfKYVRa
	 JqQ9iaxn5Kq2Rz+rjPbfiHOZ0DFvcaKumdYibq6L/bgr4seVtUA8lQLnXbQddS8Ye2DbC
	 DMuvQcsjWEuY8Utpe+nfTh9Sev8nCQc4dhIjyXS36U6WRzRVns/az+PDYICgwovOQQj+b
	 fJyIyiTRHbfdRuOQx2bND5mXE5LbspwOeK73ddADXh16HKFWnDcDc5iYvWPdOHdZviFOl
	 S/BNNnbeH/CIXn9JMfXnEFSF4eU+zmidxz+JXvnboq5CPA9sIzkGhBw2jpQPAa8Pl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3y5UqBb;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25829606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25829606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3y5UqBb
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02f04a426so22087985ad.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612703; x=1797217503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23iQXycbGofGNrcK/EXUG75ILJkLRqHUR/JXyqlHwzs=;
        b=C3y5UqBbYAQfw7JDb0GeOvL2h4buk7tQAsSRiKfFLlPryCgw6Tdi2TP6rrIcBRVf4H
         LQ4Rle1MwgLAM6vi73UnPg11Fl3x+l4H2Ub4kK3CFPk5BdSVpFHSD2VW0K2rNMxybI14
         AixKEkzgvtZf6tt0kXoExR6zG+tCSmYJU4vAOjNqII78IYhVJ5Y2uaOSa2XxHxo/i2FO
         DgQoLBwvfrTyvAAlAIwkWEiC0K02Tq6vLcOr/28nHn26FvEVSFJspz96MNfAdU0F27A5
         4bX3w3BL5/7x30mXRBjgN+JvJvaxIzLc38lCCjndAQawE2x9jo+HEnEW1sNrdmdn/mlI
         AEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612703; x=1797217503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=23iQXycbGofGNrcK/EXUG75ILJkLRqHUR/JXyqlHwzs=;
        b=YYW0WHYAnotH9mzpmFuEA34JUFCH/iiTPEj+7+RmuI1Mx+VhcT29A5adOsuEBLWHzh
         iLsQYSlLbsXFXipdztOFdSIOd1yds0R0nY+SEJ1nLf7sYAfYQqvdNaRgb+mK66cVlO/B
         FrZmhDErR4/pvk2mPErdGRwatQNwnq14s9kxRKmZfq6uWiR+r2Oiiydr35eLIEaGmwIc
         KusHxcUwBiI5QgIZJBt/IOycmg0+0iIQgFIWTws9nV/dD+LnE2/6PaMH+SiEsqIJcTR1
         swmmBoSsXKUVDyHBxFArGT4knHEui1FZWcQnXQe/EirTnBtF+WmsTQ6/RycNYvHgbsQm
         GIWQ==
X-Gm-Message-State: AB4q+uE2N27G6SM5FibtwBQjFHtfk2cDoyhYtRxyk/agm/76bgzZShfL
	8RtyzoCD8h3L+e7ucz8ESFvuawBKhxbY8+WM9D/hObdi+MRZ5WCxaE2xnv4iAw==
X-Gm-Gg: AZFdTZcoidLrOe7gt5jkjJ65PkIEhV0i5h+etH7bzU9rrpQJtTsHrYqePyJciAi8Z8P
	Gadr6uMVbVn7727C3u/wmCULv70eVREzakr51Rh1ayoPHAabf98KOvqKJt8gdcHP36ohxniIt2E
	y/ZoYJkewYEAAP4R6BWbYMe7bl9F+Xs/ZIAKUxS4sbVEmJKaIxZ1+tjhJhf9Y/rhDxWbqC/KEM/
	xYnpNqtRq1/ORsRhjvs6jbNmH/rSIqg1m9k7h4QgQie3AjFkjjbo+/PPVNh3PszXSnksC3vjjU5
	WJJMjgY7wOX4yXkaeRWceh2KWL5pkHHZawE+LDqWO4pZw2Z6S/m4XCQHOEsNYe1HwEM8Ruw3yAd
	yvsQISgPn1ZA+tSkgHvtQgnlN+ez8SHAEAsdeaqmQAXS3wnZK54dtcdKVQrJu2KIotlaomHjK1n
	ij+BztuGAZphowLTeV8St//jBcrD7oA9+vyoIllGkxitbIV+wrBlGzOJPhtoxAchI84kmER9xcZ
	HTr5xmajfsRSW1Jmy80/+0tq+W/dEUGgVlbXCxi5JmmITy8UxhpoMY+BgjDpR8dlKGF6wFgA/AG
	CyTvaruEsXBPs+mHp6qrWWiLJPA/fxiz98KA9ecg22u3GC55KyDlaS/6FMx/BcMIQegFSjdjnL2
	1ewIinEktQDTirdpXyS/+OafhiRW9lIuj09151OfrLfhC9C1Px83/gokMMWZ1SLcM/KMzV7KzTr
	iwBaBBt6nQdBuWGEZUCJ4=
X-Received: by 2002:a17:902:d487:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f1b9e789b8mr98691585ad.2.1796612702936;
        Sun, 06 Dec 2026 19:05:02 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm41518025ad.74.2026.12.06.19.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:02 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 1/7] bpf: Load the arena base once per invocation
Date: Mon,  7 Dec 2026 03:04:48 +0000
Message-ID: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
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

Each function that accesses arena saves r12 on x86 or x28 on arm64,
loads the arena base into it and restores it on exit. A program that is
split into small functions pays for it in every call:

  main:                      main:
    call a                     push r12
  a:                           r12 = base
    push r12                   call a
    r12 = base               a:
    r0 = *(r12 + rdi)          r0 = *(r12 + rdi)
    call b                     call b
    pop r12                  b:
  b:                           r0 = *(r12 + rdi)
    push r12                 main:
    ...                        pop r12

The register is callee saved. It's enough to load it where the kernel
enters the program.

Add aux->direct_calls_only for subprogs that are entered by call insns of
their own program only. Callbacks, targets of callx and the exception
callback are not such subprogs, since the kernel can call them. Main
programs and the functions that are not direct_calls_only load the base
when any function of the program accesses arena. The rest inherit it.

8 nested calls of subprogs that access arena take 16.7 ns instead of
18.4 ns on Icelake, and 23.6 ns instead of 25.5 ns on Neoverse V2.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/arm64/net/bpf_jit_comp.c |  6 +++---
 arch/x86/net/bpf_jit_comp.c   | 21 +++++++++++----------
 include/linux/bpf.h           |  2 ++
 include/linux/filter.h        | 15 +++++++++++++--
 kernel/bpf/core.c             |  2 +-
 kernel/bpf/fixups.c           |  5 +++++
 6 files changed, 35 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 3ac287580d22..3167c0a2f1d6 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -857,7 +857,7 @@ static void find_used_callee_regs(struct jit_ctx *ctx)
 	if (reg_used & 32)
 		ctx->used_callee_reg[i++] = bpf2a64[MAY_GOTO_STATE];
 
-	if (ctx->arena_vm_start)
+	if (bpf_prog_sets_arena_base(prog))
 		ctx->used_callee_reg[i++] = bpf2a64[ARENA_VM_START];
 
 	/* subprogs get it from the caller and leave it as it was, unless the kernel calls them */
@@ -1025,8 +1025,8 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	if (ctx->stack_arg_size)
 		emit(A64_SUB_I(1, A64_SP, A64_SP, ctx->stack_arg_size), ctx);
 
-	if (ctx->arena_vm_start)
-		emit_a64_mov_i64(arena_vm_base, ctx->arena_vm_start, ctx);
+	if (bpf_prog_sets_arena_base(prog))
+		emit_a64_mov_i64(arena_vm_base, bpf_arena_get_kern_vm_start(prog->aux->arena), ctx);
 
 	return 0;
 }
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 34d6fe93d78d..8f7948e2fee8 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -862,7 +862,7 @@ static void emit_bpf_tail_call_indirect(struct bpf_prog *bpf_prog,
 	EMIT4(0x48, 0x83, 0x00, 0x01);            /* add qword ptr [rax], 1 */
 
 	pop_callee_regs(&prog, callee_regs_used);
-	if (bpf_prog_uses_arena_insns(bpf_prog))
+	if (bpf_prog_sets_arena_base(bpf_prog))
 		pop_r12(&prog);
 
 	/* Pop tail_call_cnt_ptr. */
@@ -923,7 +923,7 @@ static void emit_bpf_tail_call_direct(struct bpf_prog *bpf_prog,
 	EMIT4(0x48, 0x83, 0x00, 0x01);                /* add qword ptr [rax], 1 */
 
 	pop_callee_regs(&prog, callee_regs_used);
-	if (bpf_prog_uses_arena_insns(bpf_prog))
+	if (bpf_prog_sets_arena_base(bpf_prog))
 		pop_r12(&prog);
 
 	/* Pop tail_call_cnt_ptr. */
@@ -2689,7 +2689,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	u8 temp[BPF_MAX_INSN_SIZE + BPF_INSN_SAFETY];
 	void __percpu *priv_frame_ptr = NULL;
 	u16 out_stack_arg_cnt, outgoing_rsp;
-	u64 arena_vm_start = 0, user_vm_start = 0;
+	bool sets_arena_base = bpf_prog_sets_arena_base(bpf_prog);
+	u64 arena_vm_start, user_vm_start = 0;
 	void __percpu *priv_stack_ptr;
 	int i, excnt = 0;
 	int ilen, moved, proglen = 0;
@@ -2767,10 +2768,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	 *   [below]             BPF_REG_ARENA_SP, when it's used and there are calls
 	 *   [below]             outgoing args 7+ (= rsp)
 	 */
-	if (bpf_prog_uses_arena_insns(bpf_prog)) {
-		arena_vm_start = bpf_arena_get_kern_vm_start(bpf_prog->aux->arena);
+	if (bpf_prog_uses_arena_insns(bpf_prog))
 		user_vm_start = bpf_arena_get_user_vm_start(bpf_prog->aux->arena);
-	}
 
 	detect_reg_usage(insn, insn_cnt, callee_regs_used);
 
@@ -2781,13 +2780,13 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;
 
-	if (arena_vm_start)
+	if (sets_arena_base)
 		push_r12(&prog);
 	push_callee_regs(&prog, callee_regs_used);
 
 	/* Compute callee-saved register area size. */
 	callee_saved_size = 0;
-	if (arena_vm_start)
+	if (sets_arena_base)
 		callee_saved_size += 8; /* r12 */
 	for (i = 0; i < 4; i++)
 		if (callee_regs_used[i])
@@ -2822,9 +2821,11 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		outgoing_rsp = out_stack_arg_cnt * 8;
 	emit_sub_rsp(&prog, outgoing_rsp);
 
-	if (arena_vm_start)
+	if (sets_arena_base) {
+		arena_vm_start = bpf_arena_get_kern_vm_start(bpf_prog->aux->arena);
 		emit_mov_imm64(&prog, X86_REG_R12,
 			       arena_vm_start >> 32, (u32) arena_vm_start);
+	}
 
 	if (priv_frame_ptr)
 		emit_priv_frame_ptr(&prog, priv_frame_ptr);
@@ -4133,7 +4134,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			/* Deallocate outgoing args 7+ area and the slot of BPF_REG_ARENA_SP. */
 			emit_add_rsp(&prog, outgoing_rsp + (arena_sp_save ? 8 : 0));
 			pop_callee_regs(&prog, callee_regs_used);
-			if (arena_vm_start)
+			if (sets_arena_base)
 				pop_r12(&prog);
 			EMIT1(0xC9);         /* leave */
 			bpf_prog->aux->ksym.fp_ret = proglen + (prog - temp) - cfi_get_offset();
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f8d419fd824..befeb780476a 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1986,6 +1986,8 @@ struct bpf_prog_aux {
 	bool in_recursion;
 	/* has insns that work with the arena base, see bpf_prog_has_arena_insns() */
 	bool uses_arena_insns;
+	/* a subprog that is entered by call insns of its program only */
+	bool direct_calls_only;
 	/* one of the entries of main_prog_aux, or the func that has its code */
 	bool is_entry;
 	struct {
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 66dcdc86240f..05ddcb0b9391 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1329,16 +1329,27 @@ static inline unsigned int bpf_prog_size(unsigned int proglen)
 bool bpf_prog_has_arena_insns(const struct bpf_prog *prog);
 
 /*
- * Whether a JIT has to set up the arena base for @prog. A program bound to
+ * Whether @prog has insns that need the arena base. A program bound to
  * an arena need not touch it, libbpf binds the arena of an object to every
  * program in it. The flag caches bpf_prog_has_arena_insns() for the function
- * about to be JITed, see bpf_prog_jit_compile() and jit_subprogs().
+ * about to be JITed, see bpf_prog_jit_compile() and jit_subprogs(). The flag
+ * of aux->main_prog_aux is for all functions of the program.
  */
 static inline bool bpf_prog_uses_arena_insns(const struct bpf_prog *prog)
 {
 	return prog->aux->uses_arena_insns;
 }
 
+/*
+ * For JITs that keep the base in a callee saved register. The functions that the kernel
+ * or callx call load it for all that they call. Another prog, a trampoline or a helper
+ * that runs in between preserves it.
+ */
+static inline bool bpf_prog_sets_arena_base(const struct bpf_prog *prog)
+{
+	return prog->aux->main_prog_aux->uses_arena_insns && !prog->aux->direct_calls_only;
+}
+
 static inline bool bpf_prog_was_classic(const struct bpf_prog *prog)
 {
 	/* When classic BPF programs have been loaded and the arch
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 4249abbf6ae4..d9d6e2b7db3b 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3073,7 +3073,7 @@ static bool bpf_prog_select_interpreter(struct bpf_prog *fp)
 
 /*
  * Whether a function has an insn that works with the arena base, which a JIT
- * sets up in the prologue when bpf_prog_uses_arena_insns() says so. Decided on
+ * sets up in the prologue when bpf_prog_sets_arena_base() says so. Decided on
  * the final insns of the function: an access through an arena pointer has been
  * rewritten to a BPF_PROBE_MEM32 form by then, a cast to the user address
  * space keeps BPF_ADDR_SPACE_CAST, and a kfunc call with an __arena argument,
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 58238249fce4..29942f0fc6a2 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2209,6 +2209,8 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	int err, num_exentries;
 	bool main;
 
+	prog->aux->uses_arena_insns = bpf_prog_has_arena_insns(prog);
+
 	err = bpf_prog_alloc_jited_linfo(prog);
 	if (err)
 		goto out_done;
@@ -2309,6 +2311,9 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		func[i]->aux->arena_stack_size = prog->aux->arena_stack_size;
 		func[i]->aux->arena_stack_entry = env->subprog_info[i].arena_stack_entry;
 		func[i]->aux->uses_arena_insns = bpf_prog_has_arena_insns(func[i]);
+		/* callx, helpers and kfuncs call nothing but subprogs with addr_taken */
+		func[i]->aux->direct_calls_only = !main && !env->subprog_info[i].addr_taken &&
+						  !env->subprog_info[i].is_exception_cb;
 		func[i]->aux->used_maps = env->insn_array_maps;
 		func[i]->aux->used_map_cnt = env->insn_array_map_cnt;
 		num_exentries = 0;
