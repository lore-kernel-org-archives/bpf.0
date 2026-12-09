Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857110;
	b=tYw7FyjJw28SkfIjkwuU5IX3Afml4gVPJ4lEOhVYSU2F9FXZamzcWAcfrRpa1lJFcMmi
	 ezRkrcFBEeb+7gPuBJG9CE7zhm20kd42tZ+E2M3+g8E/LksDzCYmHYJi6/lbJBwBxtAez
	 9BD6JoLI4F+D1Jd0B9IznTuJ7iSaV0sefzf0tRA4WL/CnuBEA/Y9tf39bpnyIdkok4nLl
	 puvw+ynIAplwQlEeSE8EKvJTro4CFx6Wvo9R5+SBI4SJbLq2XlL6K92g3HoH6cWOJkz3x
	 gmuRGD4NsVWqJxBi2UwHQ1/dZRooewyB5jHQMhJ+8mkZePDCA0IcO5xzI/rtcCO1Eyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ajApmT3vQjBEInO0KRERieNQN0ayng9KnrxNADCPUpM=;
	b=W3CG9bZQ40xs9FeSwlUQTO/5O+klO4dUAKr+NorF6nmZeyoBfLZKg8lgWuGF+ZSO8sMn
	 rEiB0pmTtxhvccoPH+TE792CT1px8oLDyV8xy/NQipwPHTVU/CAAIh2ahtDPTr0L2qaXG
	 O7p9iBGwLNdxK6R+rzENFAAN1lA+1FZaDjIh/fXCJ6GGv0w8BfjbaZm6mmdtapd+xEJJI
	 Q4fpFA8PuowjetvTQJtIxFVWSQQsZCx+138b3bJIZYE4I/nfXVCvJh9HaSWs/RINpRabc
	 K/0BAeVm+Jrlz24SHUtQr64l1lBV0TrgIJKN/dTaAmPb8a0CWeZ/v5jK5T6qSOq0O9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sys8m0ak;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE92606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sys8m0ak
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso304385ad.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857109; x=1797461909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajApmT3vQjBEInO0KRERieNQN0ayng9KnrxNADCPUpM=;
        b=sys8m0akz6AAYHuNzCABdfphZWKc/4Q4fgGI1XUETr/2tO6sx0BctSR/sxz6LTjHm+
         HgEyp9bagUDR4wQXCEzXJDU9/yW8ZeUSzERFthSBwaJZPqWMDpI4i/dELhJEhnqhr+CX
         jDOhmSYuNMzkhUDxhbGwpuysxa6Ps9ni6JxpwLVRTbnPCTDhz44SbWZb/t/gvRg5d5dt
         oLk66/fnfl0grO+XqUlQT3vndUO/fq9GjOK3rpaG7yWBtdLcIyzxYLGJQHK9W4DSGP9a
         l2t32PWbqAR9YJTcQL6ujI0ouUNMkuo/609Hn5aVa7nMqEf+CAZ9gY0ySu+nUPcAM4o6
         ALzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857109; x=1797461909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ajApmT3vQjBEInO0KRERieNQN0ayng9KnrxNADCPUpM=;
        b=HB93ZXvA+9UTxiH+4ggrL3kFwro3JjAo7wmUWrNobaWvJyJCWSzjYlocaJ2EFH3uKN
         ySIRn1VlXCoPFhexCcAceJC1/Ryax8AHp0a2kVrf5/qK8MldVh/OgsLrrNVNRaRcobNM
         xsjIfEMMnAdmPql1dIkUC9TugUdZmXv55APshOaiHSWcpOAdiobaKUAgOXO9DOO8FmYz
         RCvx3b/unjY8AyWlW+00vTUJQcP5ktII1J4qDxiDr7EjM6ZjwYb8f0NXPd/QP3BYcxkv
         xyXcO/IaRSqwJ9t2RM+RqMWH7IQhOSr1duP7nyypITpzQAGz6F+okMw/3JB6V4tgyfns
         urpg==
X-Gm-Message-State: AB4q+uHjGC6O0kytNWUUmueAUekU5ckC08ekjZSn2RvHbjutHM9Hogpm
	GaNGzv3Km49V8GuctEsaaAWIjT+TtziZRgEbzXu7KD7F2rYdRF4S4eeqJQuVtg==
X-Gm-Gg: AZFdTZegWD9Udpa+SvKSd3MdpfAuyPjWY336X6p6lbL6XnNJnLxSIqkih1Bz/PF6ljt
	QrLAM0sCOXq2iU0onxGmz/NxGxUUHow00R2uSsGI9W8YcjjIpBZezgymnhPRCBVOwyKdXdLnqO5
	2VjDD0nIzs0e60oS3iWLiN4ukeaNuZuRIGnmNFTO+avyf9NyBJjZwiFelfsxCburmxf9u+bze4b
	ZlXH+0B3EwVmcxdpKWud50c5dQ/vkRpHUEj353OkVZ0dmlLkoB4gauD1b5VZBKveKe6yWSkqVx3
	eOE3UtvfTtihNXGR76BLD/zUGDdrpDMfjW+Jm/YxDyewf+8HtCu80EXbDv+a0FDjM4/a49si9e7
	WJv1LFxwj8oCcUBuDRE6h2WqxGWwuVji31SJd1vV7yT0s1grVzK2ydKEtWIGcEe6xOV+z0R32hX
	SyKoix/Rghd49KEITWTek2LehagACV6UYYnxg3piRZr36bV+nAlan/af2NT09C4afkmznskbtMi
	NAi3yZqguzGWJ3ycQVBvCW0D7kCQio238dwB/B/417om2m/qZKpL4vL/RddELwEBPfypEjoG33A
	zX8lUyYW5LQ3+NIdBL2mvwXCHpFwVO/rHHu3b1Fx9DM+U+1BEG4CvAB34UZramiIGfYk0fMy6pJ
	yuE3qcMKz0zcgIbDTNGjBYOG0C7M/8Ki34Z+4Oiz8LB33+hkyBqlZrFtEKcaWy/FNEo9h9Qc7kA
	==
X-Received: by 2002:a17:902:f78d:b0:2f1:7ce0:9f41 with SMTP id d9443c01a7336-2f42c4345ecmr45842235ad.35.1796857108618;
        Wed, 09 Dec 2026 14:58:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5eb3sm25610205ad.36.2026.12.09.14.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:28 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 3/5] bpf, x86, arm64: Emit the CFI hash of a struct_ops member
Date: Wed,  9 Dec 2026 22:58:05 +0000
Message-ID: <20261209225807.3515667-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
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
 arch/arm64/net/bpf_jit_comp.c |  8 +++++---
 arch/x86/net/bpf_jit_comp.c   | 22 ++++++++++++++++++----
 include/linux/bpf.h           |  1 +
 kernel/bpf/core.c             | 11 +++++++++++
 4 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 286879714b22..0b4c2d5601ea 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1053,7 +1053,7 @@ static void leave_short_frame(struct jit_ctx *ctx)
 		emit(A64_AUTIASP, ctx);
 }
 
-static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
+static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf, void *cfi_stub)
 {
 	const struct bpf_prog *prog = ctx->prog;
 	const bool is_main_prog = !bpf_is_subprog(prog);
@@ -1096,6 +1096,8 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	/* The kernel has no pointer to it */
 	if (prog->aux->direct_calls_only)
 		emit_kcfi(0, ctx);
+	else if (cfi_stub)
+		emit_kcfi(cfi_get_func_hash(cfi_stub), ctx);
 	else
 		emit_kcfi(is_main_prog ? cfi_bpf_hash : cfi_bpf_subprog_hash, ctx);
 	const int idx0 = ctx->idx;
@@ -3236,7 +3238,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	 * BPF line info needs ctx->offset[i] to be the offset of
 	 * instruction[i] in jited image, so build prologue first.
 	 */
-	if (build_prologue(&ctx, was_classic))
+	if (build_prologue(&ctx, was_classic, bpf_prog_cfi_stub(env, prog)))
 		goto out_off;
 
 	if (build_body(env, &ctx, extra_pass))
@@ -3283,7 +3285,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	ctx.landing_idx = 0;
 	ctx.write = true;
 
-	build_prologue(&ctx, was_classic);
+	build_prologue(&ctx, was_classic, bpf_prog_cfi_stub(env, prog));
 
 	/* Record exentry_idx and body_idx before first build_body */
 	exentry_idx = ctx.exentry_idx;
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index bbe9c0b8f751..85bae9e98c2c 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -555,11 +555,13 @@ static void emit_short_prologue(u8 **pprog, u32 stack_depth)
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
@@ -2238,6 +2240,14 @@ static const struct bpf_jit_arg_abi x86_arg_abi = {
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
@@ -2895,8 +2905,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	bool sets_arena_base = bpf_prog_sets_arena_base(bpf_prog);
 	u64 arena_vm_start, user_vm_start = 0;
 	void __percpu *priv_stack_ptr;
-	int i, excnt = 0;
+	int i, excnt = 0, arity = 0;
 	int ilen, moved, proglen = 0;
+	void *cfi_stub;
 	u8 *ip, *prog = temp;
 	u32 stack_depth;
 	/* R11 has the state of may_goto, so R10 is the temporary where one is enough */
@@ -2978,12 +2989,15 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 	detect_reg_usage(insn, insn_cnt, callee_regs_used);
 
+	cfi_stub = bpf_prog_cfi_stub(env, bpf_prog);
+	if (cfi_stub)
+		arity = x86_arity(bpf_prog_args(bpf_subprog_main_prog(env, bpf_prog->aux->func_idx)));
 	if (bpf_prog->aux->direct_calls_only && !tail_call_reachable)
 		emit_short_prologue(&prog, stack_depth);
 	else
 		emit_prologue(&prog, image, stack_depth,
 			      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
-			      bpf_is_subprog(bpf_prog));
+			      bpf_is_subprog(bpf_prog), cfi_stub, arity);
 
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 7ba54d5077a5..3e32821e80f5 100644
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
index 46dc1aac7657..29a5dc200028 100644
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
