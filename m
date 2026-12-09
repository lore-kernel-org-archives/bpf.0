Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791353;
	b=sgnWBOzaLPoFaB2HHuPpF/m5q90Jmb0XCuxFtKZnHdDmKZIwmHlMLFiOOR8zvOYrk7fl
	 J+s8v1ewdqty+b4QxgV5k2V+bFgCIJ4npUHTivrJ8K340GykJDzGufzke/gA165B1JNG0
	 pcKNpDucLlcjSRV9YXXpXZy1oGT+R9J4ntHqMcPjouvpxSVgrrcHh4kE20TZ2N94zF39/
	 IyC/W5Zeu8gU/zSJTIlQf0I9USZlMxDHoRQIjCMMX+4p7RHxJ5Eq7mFyPQ/L4UoiKwESQ
	 iKMU48FBocmkGJmL2zIOVspg5eKWL51U5Vhxn6zElb2N0QuwVAGvZ/1Jc0b7otWo+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YSNcyGSHXg1es5HTBrvQ8QfY64cCL5QfOqjskZy2gr4=;
	b=vrRYCs3yFTN0ODJP8ygdhXktpWUI/SR+Db/eLBMJdZ9hM5braRuK9qSOwxQqGklfi9d3
	 7L6WlxGXoqlgpB6t+YgkY4qEc9I/MFBKcSEGIy7jU6786qqKaMpvZpD+PEVqZM5r45V4A
	 BPyXRcEe5foYm4HTU9IzNmkWrclfNk3CXD6XesdwTAnvi8dAB5rQm3tQ628P5/LRNMYts
	 BjSqMv3rwlX+YBeUmWb30gnohsj1oVSRTGNCAgKOkquPOBsrHyhu1c5nk2wqdGrZGkXX3
	 3dlbgUuSg9u6S35VAeHbxZ/ILuVcOQ3Ylv2Jcms0VFeViQSS2CCzgxl2M3VPKZkN7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mXHQOoE;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666BB606A320
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mXHQOoE
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f037bc348dso4425255ad.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791353; x=1797396153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YSNcyGSHXg1es5HTBrvQ8QfY64cCL5QfOqjskZy2gr4=;
        b=0mXHQOoEm5T1pZxevWrg/FJzVIremYbqAhdOvVIGruGejcZDFqmud+aCYk1A8l190C
         2Wsq5vE82Z8tpKaoLDJoKuidDDUEQiKK3JyezqugeK+11w0efOP42K8jKP8nHZfwwtSY
         i0Ukrge1jEu8iodXFjMnunQGdZbw58nUCgKhl4ciruxfIoNOHLs3E4Zszpt3aumNoafX
         OxKmcl6iKPfQsRgkGPfHOMdowFMX0AEEV0A8jBc2PDQmiNyWwWIqD2Wh8lwEOv6GNBxE
         s9T65macQj1IxG4guYm3nBbEQvdj32xDbWzxgpuYY4UCKZfZeXwFxGPLgaSP3ilnxuau
         bJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791353; x=1797396153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSNcyGSHXg1es5HTBrvQ8QfY64cCL5QfOqjskZy2gr4=;
        b=1TGyjUnnTYca8mLpZvrWgkYxyBWNmMXSSawSxcjqt0cqEjQTqEPRur1odCb33Q61rL
         hw1XR09NZWKy9SLrC98tDoo/PGqf3fkrTT0ZONwvZw5igNiuufQ/VOEJ0u9hB5aZn4kn
         ssd8qzkmBm4beBDuGvIabqoA/pz4u/rY3LGqw+qtuiFCciW6aglF3N3uXUqY1crJe1WE
         NQ4emO98XqxoBu0uvPn4mvvATB4Z6M4MS6vqo9cwIOQSMZjVL2cua8eN0zrAVvbl+rSO
         XLTNshas/ltCDSMB/Y2F4VsCOCooIWXmGGHe3tHAjFUPBQPnF2GG2cDO0JgMiIHAYWsy
         eCew==
X-Gm-Message-State: AB4q+uFCDdFTVWwc0VEf1ZizOPW7QmBdY7zgxLVmJjd0hIhbNZ++xzDx
	kw7lPDmQ+PiOH7V5rrM+FInqiFpPEWZvn7jR8vQo89N90HIIYjEvo+6lQnQmrA==
X-Gm-Gg: AZFdTZfz24arJYjY8gNjh4eC3QzVSl1N5U62AZ2FpgzzCUISwMwRw26VnjMB+VS90R/
	0T4AUFiwLT1memCViwVlSv+yUYZwKX8lY73y1N8NwfErLHy1wb2UqKlN+mYfwpqkwdN1NyXAgZv
	FpFHHJCqRNwHF2QX//lzoUMwwvmgPp1Z8diHmmrKK4rKRjK/D8QKJN6dCkFJdtzhvdYwrM5ehQi
	hC+e0xMMr2Skd7NHAIOiMsZsJVEDHxsBdHD+TuYUb9U+g8KMk4K4DNhe85J1wWHA8CTotxHX8rA
	IaIVLMwBRpSK5u9cdTynSiu78Ef7bfD2t/4y8W5wVSWGo4IKNwWf8Ayv2RiA4yv4VTvZwK5i5Pg
	YAN01iexi+TaJELzzVhP+LdYVV9ztoZX+sWvGGEKO5pKLnFeYcrALhiKssF7aBGmXOnxi4Os0Xb
	22fDtURb/Qq74V9QvYUglXHwSLciP3zYNFtCBsLeF/PXg0p2OufgusqQCDFwfRUZXSR2rDgPUNe
	Nt8rMzQbL1qalotSmjYwGwa+EQYyheFBUfQjt3cN3SiavEHJf01WOt8/xXCr0FFkY1NtJlkU4Vx
	aMQ8Fm2LVvbYuhMbgXM8arigWgH6FkjLyJIJB5kv+j6iv3PfVMPShZedVgKQ6GyeFLV/XNeGnXM
	bF4k4aZ16IQH4/V/Zc+FMwQwtcHbylHokzxdL0VDuhV3lCZxhVJQbsUpNDNGURdc8Jfihg+QO7w
	==
X-Received: by 2002:a17:903:1aed:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f42c34aafemr16911715ad.1.1796791352400;
        Tue, 08 Dec 2026 20:42:32 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dce66sm7092595ad.44.2026.12.08.20.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:32 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 3/5] bpf, x86, arm64: Emit the CFI hash of a struct_ops member
Date: Wed,  9 Dec 2026 04:42:10 +0000
Message-ID: <20261209044212.1251242-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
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

A program that takes the arguments of a struct_ops member is going to be
called through a pointer that has the type of the member. Emit the hash of
that type in front of the program, like trampolines do.

With FineIBT+BHI the preamble also depends on the number of arguments. The
stub does not have it: clang counts only the arguments that a function uses,
and stubs are empty. Take the number from the function model.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/arm64/net/bpf_jit_comp.c | 11 +++++++----
 arch/x86/net/bpf_jit_comp.c   | 22 ++++++++++++++++++----
 include/linux/bpf.h           |  1 +
 kernel/bpf/core.c             | 11 +++++++++++
 4 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 3ac287580d22..3a8b0638f6b4 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -927,7 +927,7 @@ static void emit_percpu_ptr(const u8 dst_reg, void __percpu *ptr,
 /* Tail call offset to jump into */
 #define PROLOGUE_OFFSET (BTI_INSNS + 2 + PAC_INSNS + 4)
 
-static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
+static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf, void *cfi_stub)
 {
 	const struct bpf_prog *prog = ctx->prog;
 	const bool is_main_prog = !bpf_is_subprog(prog);
@@ -967,7 +967,10 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	 * (above the saved FP/LR pair pushed in the callee prologue).
 	 */
 
-	emit_kcfi(is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash, ctx);
+	if (cfi_stub)
+		emit_kcfi(cfi_get_func_hash(cfi_stub), ctx);
+	else
+		emit_kcfi(is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash, ctx);
 	const int idx0 = ctx->idx;
 
 	/* bpf function may be invoked by 3 instruction types:
@@ -3081,7 +3084,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	 * BPF line info needs ctx->offset[i] to be the offset of
 	 * instruction[i] in jited image, so build prologue first.
 	 */
-	if (build_prologue(&ctx, was_classic))
+	if (build_prologue(&ctx, was_classic, bpf_prog_cfi_stub(env, prog)))
 		goto out_off;
 
 	if (build_body(env, &ctx, extra_pass))
@@ -3128,7 +3131,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	ctx.landing_idx = 0;
 	ctx.write = true;
 
-	build_prologue(&ctx, was_classic);
+	build_prologue(&ctx, was_classic, bpf_prog_cfi_stub(env, prog));
 
 	/* Record exentry_idx and body_idx before first build_body */
 	exentry_idx = ctx.exentry_idx;
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 34d6fe93d78d..b591a417996e 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -536,11 +536,13 @@ static void emit_prologue_tail_call(u8 **pprog, bool is_subprog)
  * while jumping to another program
  */
 static void emit_prologue(u8 **pprog, u8 *ip, u32 stack_depth, bool ebpf_from_cbpf,
-			  bool tail_call_reachable, bool is_subprog)
+			  bool tail_call_reachable, bool is_subprog, void *cfi_stub, int arity)
 {
 	u8 *prog = *pprog;
 
-	if (is_subprog) {
+	if (cfi_stub) {
+		emit_cfi(&prog, ip, cfi_get_func_hash(cfi_stub), arity);
+	} else if (is_subprog) {
 		emit_cfi(&prog, ip, cfi_bpf_subprog_hash, 5);
 	} else {
 		emit_cfi(&prog, ip, cfi_bpf_hash, 1);
@@ -2216,6 +2218,14 @@ static const struct bpf_jit_arg_abi x86_arg_abi = {
 	.even_stack_align	= true,
 };
 
+/* The index in __bhi_args[]. The last one is for arguments on the stack. */
+static int x86_arity(const struct btf_func_model *fm)
+{
+	u8 pos_of_slot[MAX_BPF_FUNC_ARG_SLOTS];
+
+	return min(bpf_jit_place_args(&x86_arg_abi, fm, pos_of_slot), 7);
+}
+
 static const u8 x86_arg_reg[] = {
 	BPF_REG_1, BPF_REG_2, BPF_REG_3, BPF_REG_4, BPF_REG_5, X86_REG_R9,
 };
@@ -2691,8 +2701,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	u16 out_stack_arg_cnt, outgoing_rsp;
 	u64 arena_vm_start = 0, user_vm_start = 0;
 	void __percpu *priv_stack_ptr;
-	int i, excnt = 0;
+	int i, excnt = 0, arity = 0;
 	int ilen, moved, proglen = 0;
+	void *cfi_stub;
 	u8 *ip, *prog = temp;
 	u32 stack_depth;
 	/* R11 has the state of may_goto, so R10 is the temporary where one is enough */
@@ -2774,9 +2785,12 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 	detect_reg_usage(insn, insn_cnt, callee_regs_used);
 
+	cfi_stub = bpf_prog_cfi_stub(env, bpf_prog);
+	if (cfi_stub)
+		arity = x86_arity(bpf_prog_args(bpf_subprog_main_prog(env, bpf_prog->aux->func_idx)));
 	emit_prologue(&prog, image, stack_depth,
 		      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
-		      bpf_is_subprog(bpf_prog));
+		      bpf_is_subprog(bpf_prog), cfi_stub, arity);
 
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f4e74e3483a5..20aea13ebbc2 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1739,6 +1739,7 @@ bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf
 			    int insn_idx);
 int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
+void *bpf_prog_cfi_stub(struct bpf_verifier_env *env, const struct bpf_prog *prog);
 #else
 static inline int bpf_trampoline_link_prog(struct bpf_tramp_node *node,
 					   struct bpf_trampoline *tr,
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 966e14f6e2f7..ed154d86a0fe 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2043,6 +2043,17 @@ u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_p
 	sub = &env->subprog_info[prog->aux->func_idx];
 	return sub->stack_arg_cnt - bpf_in_stack_arg_cnt(sub);
 }
+
+/* The function that has the type of main prog @prog. NULL if all progs have that type. */
+void *bpf_prog_cfi_stub(struct bpf_verifier_env *env, const struct bpf_prog *prog)
+{
+	const struct bpf_prog_aux *aux;
+
+	if (!env || bpf_is_subprog(prog) || !bpf_prog_has_args(env->prog))
+		return NULL;
+	aux = bpf_subprog_main_prog(env, prog->aux->func_idx)->aux;
+	return *(void **)(aux->st_ops->cfi_stubs + aux->attach_st_ops_member_off);
+}
 #endif /* CONFIG_BPF_JIT */
 
 /* Base function for offset calculation. Needs to go into .text section,
