Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857104;
	b=1QfMjClCTL3knxJJGyLnN8NDCku4PlB/F3cF2z5W+WLrI25zZ0Ox0sk0FwTSXEkyZult
	 0xWVFmylz8bUeQpwXCmjC8k3Wn27sCDnvzqU2ffeZgyC2Abkfw4aKQDA3Q0O+mxEcI1Sv
	 5pQ0GwDG/1mf/r3D07pprPnf3OnJ5WC+0WnnlL4ZkF57PIckwQiDaQdIhsaWPMNb3mWLx
	 lRH+t+BZO4LA6MCdj6xzeuVtwuzwQshEF7TY0vQDSW1a4oe58MKhbA2VE0OrkP0M3/J4a
	 /H9N3MnRWOtGv4I4pG995DMVRAvM66R5z+txUoV64sr/bwDCi/o1/wOVUw/eVx2HEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tDAbyKu6Mcm5a9LDMrUD2CyLjE2B4PJz/JOz4dgOFDA=;
	b=X8C09jCiBtkEO1GgTxmhObVpDSF/CXQQwW+ZSMgrVWVSED5XXSUrdhkBkYEKRaEN+WOB
	 yTm37BPBq3P+6lij/LODGbDq3kQfo2EIvrR5hh04aMrvhLs1hSk71H7/6yPBnxTbNTwX+
	 Qtqr8NfPPOpi/PtXkQn5nXXWtEZ1ycyQen5SgpoSOe2bva9Ggr29G6iGTRYugRvYoSKnM
	 QvTSt1kJ37fUiiDQE0vDmDPcXk2efB37tKzmn/aqgwb/T6jORnILivbGFJFDo8Rl/jFFk
	 RUaTFDWgMQoDcRcC1Ip8ub8SDZjrtbvNlPNvhbhMbi399bbMjPLpZPmKUzPcuSuSRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckdYzrfO;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92EE606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92EE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckdYzrfO
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso4803b3a.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857103; x=1797461903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDAbyKu6Mcm5a9LDMrUD2CyLjE2B4PJz/JOz4dgOFDA=;
        b=ckdYzrfO3TZk/nRovqyP1auE5SGsmnl/L0uG7NnxBGxRVHi5hdXgfhyGsV6DKn2vy9
         LBdbnSw9LF9p7jJkRjMRZeUOjZkCUVp7U5Ks458dRSY4nry6cjbQrBDxTw/o8UPkfAVN
         wDDh3LnvWj31syEsY/qY42PF18J3OUPwPYLLOy09k3/62iwlVD8myl4vJb1lGH4a+ny/
         SLLdvHOSetx1BpI4Oy+CkjnxXJ+3gFibOLHLMAjd5YsODs0LpMFnKDWxIszup5izpFKP
         mbifDqWHLEnnd0qqS7iDabMhxwuenwsdXKi2tPm9LXO7v9+axJazhzSy9wtuhBTCsFqS
         gLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857103; x=1797461903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDAbyKu6Mcm5a9LDMrUD2CyLjE2B4PJz/JOz4dgOFDA=;
        b=1yEtD9Cw2QS/+3Mpp+p9f4A3k54s4Aq7ObB7cMzZ7K6OyH48Tv3g/rPMT/MXtIR6xe
         DjaxSCCazNqu2FIj6GrCQU6+gcDyudCt92kcwZIFTOErTOtkMtVyU2fHsHPcsuAFK9Hr
         +sNzO6S/DuQUByWZ8zwj95Do9vO0AUnM04BfLbUUVr/0d46VR+xrn/fs0wT7HQa5DJA6
         ANQd+zXOuvt9+lp1qQ3/5IB525kfri8yjM5pOmdiZdeRltl3gpWEUXZTmymf2xoV6oQ3
         /yZZ5y7iHIaFW3Jv2mZ+iHIBBHQ7MIG7VF6AatBb/tun3/Ghu0oufIOB8pPYGoIxbN17
         gxUA==
X-Gm-Message-State: AB4q+uEUFz9mgRAfuqsFCEuy1qodTMIV5XKD0b2VXGJ0aspBTlCezMni
	VuXADd3a2xHoJGmC81viZv1l51ZwoiZ36BJB/89MHJgs+iQpjj60++qe6Q0j0g==
X-Gm-Gg: AZFdTZfWkx2eHXA2PP3JRnrQRaesWzz3RSTMfJgLYj6reafQA6PecsICUUMu1GYV43U
	EWRUhy4yXnXMXZm6cwBptJbkitmNZa4DoDhbzu5OhjrmtuOc962R1D0oXPMskLeMae+VeDF6cA5
	zseR302abMb7YrKRI0uPpllPy/Xk8oq5oNliRMk+O3lyS2TITLjiEl/wGp7FOFrZr7DvOAHQXIf
	k+KOrHZXrhyIYUALItD5lYKTkCi4mluhD6RQSxhniuyIfpmnt6j5rLVzsTsmMLx8Gp2ImmtnTL3
	HyrfEOKtxBl1pX2WKe5b3HR8YV4iAtf+U+8Mq0lwGCV7Wv654/0eW71mpycLqFEJqzHsuRJCvxN
	orL4cBJfQSPSJs7A/lxmf+2IGWh+7Sv9ci/iQ2Mww2UaqX2NF7JtyN65i67weFP5lKSgmF/52iQ
	5zjuLTqqgfULlWIbcF+4/RuYydJDRXzwp/tJq3Sgn0LNjh/se9UvFIyVMHRD0h3tuGtYW+U5Y7/
	xwOLg2/KU6mBq6nH8GknPTPmwtlRHhmAQ4iUH5z4Sf0pVklGXPPb6WdtE4BTscu852eoPD1lZU6
	+UBK6bnM5ENf7gp6nff4FjsJhfrpv2hoa7DJxN/7jNNFutFyffdTpyo5WC72177xdQJRV3NgZEU
	mVFEizZD0dgrgussvVuUs1yoeEWo+gADGxFuaWSs84yMr8mGLlk7+ubzCZr8yHJ8Is3BLV419gw
	==
X-Received: by 2002:a17:90b:5111:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3b86f8571camr4116791a91.60.1796857102700;
        Wed, 09 Dec 2026 14:58:22 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm433880a91.7.2026.12.09.14.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:22 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 2/5] bpf: Let struct_ops programs take arguments
Date: Wed,  9 Dec 2026 22:58:04 +0000
Message-ID: <20261209225807.3515667-3-alexei.starovoitov@gmail.com>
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

A struct_ops program gets a pointer to an array of u64, which the
trampoline has filled with the arguments of the member:

  SEC("struct_ops")
  int BPF_PROG(foo_poll, struct foo *foo, struct foo_poll *poll)

  SEC(".struct_ops.link")
  struct foo_ops ops = {
	.poll = (void *)foo_poll,
  };

BPF_PROG() hides the array, and the cast hides from the compiler that the
types do not match. The array was needed when a BPF function had five
arguments at most. Now it can have more, and on x86-64 and arm64 they are
where C code passes them.

Add a flag to struct bpf_struct_ops. The programs of such a struct_ops are
C functions with the prototypes of the members:

  SEC("struct_ops")
  int foo_poll(struct foo *foo, struct foo_poll *poll)

	.poll = foo_poll,

The verifier takes the types of the arguments from the member, the same way
as for loads from ctx. It also emits what trampolines do with arguments and
return values:

 - Clang trusts the caller to extend narrow integers, but C code on arm64
   leaves garbage above them.
 - A pointer to arena is a kernel address.
 - Clang leaves garbage above the lowest bit of a bool that it returns.

There is no ctx, hence no tail calls. There is no private stack either,
since it relies on the trampoline to detect recursion.

The next patches make the kernel call such programs. No struct_ops sets the
flag yet.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h    | 14 +++++++
 include/linux/filter.h |  1 +
 kernel/bpf/core.c      | 16 ++++++++
 kernel/bpf/fixups.c    | 85 ++++++++++++++++++++++++++++++++++++------
 kernel/bpf/verifier.c  | 84 ++++++++++++++++++++++++++++++++++++-----
 5 files changed, 180 insertions(+), 20 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index befeb780476a..7ba54d5077a5 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2368,6 +2368,8 @@ struct btf_member;
  *                          regular rcu gp, before it is freed. It is usually
  *                          needed if the struct_ops has sleepable prog. A
  *                          struct_ops map always waits for both.
+ * @direct_call: Set to true if the members are called without trampolines. The
+ *		 programs are C functions with the arguments of the members.
  */
 struct bpf_struct_ops {
 	const struct bpf_verifier_ops *verifier_ops;
@@ -2391,8 +2393,20 @@ struct bpf_struct_ops {
 	int cgroup_atype;
 	bool free_after_tasks_rcu_gp;
 	bool free_after_mult_rcu_gp;
+	bool direct_call;
 };
 
+/* The main program gets the arguments of the struct_ops member instead of ctx */
+static inline bool bpf_prog_has_args(const struct bpf_prog *prog)
+{
+	return prog->aux->st_ops && prog->aux->st_ops->direct_call;
+}
+
+static inline const struct btf_func_model *bpf_prog_args(const struct bpf_prog *prog)
+{
+	return &prog->aux->st_ops->func_models[prog->expected_attach_type];
+}
+
 /* Every member of a struct_ops type has an instance even a member is not
  * an operator (function pointer). The "info" field will be assigned to
  * prog->aux->ctx_arg_info of BPF struct_ops programs to provide the
diff --git a/include/linux/filter.h b/include/linux/filter.h
index e7395cf00e6f..6e5f70a33373 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1554,6 +1554,7 @@ struct bpf_jit_arg_move {
 	u8 src;
 };
 
+bool bpf_jit_has_native_args(const struct btf_func_model *fm);
 u32 bpf_jit_plan_arg_moves(const struct bpf_jit_arg_abi *abi,
 			   const struct btf_func_model *fm,
 			   struct bpf_jit_arg_move *moves);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d9d6e2b7db3b..46dc1aac7657 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3961,6 +3961,22 @@ u32 bpf_jit_place_args(const struct bpf_jit_arg_abi *abi,
 	return slot;
 }
 
+/* Are the arguments of a C function where a BPF function has its own? */
+bool bpf_jit_has_native_args(const struct btf_func_model *fm)
+{
+	const struct bpf_jit_arg_abi *abi = bpf_jit_arg_abi();
+	u8 pos_of_slot[MAX_BPF_FUNC_ARG_SLOTS];
+	u32 nslots, i;
+
+	if (!abi)
+		return false;
+	nslots = bpf_jit_place_args(abi, fm, pos_of_slot);
+	for (i = 0; i < nslots; i++)
+		if (pos_of_slot[i] != i)
+			return false;
+	return true;
+}
+
 u32 bpf_jit_plan_arg_moves(const struct bpf_jit_arg_abi *abi,
 			   const struct btf_func_model *fm,
 			   struct bpf_jit_arg_move *moves)
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 29942f0fc6a2..82eb9185c3a8 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -1472,22 +1472,22 @@ static struct bpf_insn *emit_arena_stack_percpu(struct bpf_verifier_env *env,
  * done:
  *
  * r0 and r6-r9 are not initialized when a function starts. Neither are r2-r5 in
- * the main program. A callback has arguments there.
+ * the main program that gets ctx. Other functions have arguments there.
  */
 static int insert_arena_stack_get(struct bpf_verifier_env *env, int s)
 {
 	int local = bpf_jit_supports_local_atomics() ? BPF_ATOMIC_LOCAL : 0;
 	struct bpf_subprog_info *sub = &env->subprog_info[s];
-	bool cb = !sub->main;
-	struct bpf_prog *prog = cb ? env->prog : bpf_subprog_main_prog(env, s);
+	struct bpf_prog *prog = sub->main ? bpf_subprog_main_prog(env, s) : env->prog;
+	bool args = !sub->main || bpf_prog_has_args(prog);
 	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)prog->aux) };
-	int ptr = cb ? BPF_REG_6 : BPF_REG_2, cnt = cb ? BPF_REG_7 : BPF_REG_3;
-	int size = cb ? BPF_REG_8 : BPF_REG_4;
+	int ptr = args ? BPF_REG_6 : BPF_REG_2, cnt = args ? BPF_REG_7 : BPF_REG_3;
+	int size = args ? BPF_REG_8 : BPF_REG_4;
 	struct bpf_insn *buf = env->insn_buf, *patch;
 	int jfree, jdone, jslow, slow, free, done, i;
 
 	/* the arguments wait in the frame, nothing is there yet */
-	if (cb)
+	if (args)
 		sub->stack_depth = max(sub->stack_depth, MAX_BPF_FUNC_REG_ARGS * BPF_REG_SIZE);
 
 	patch = emit_arena_stack_percpu(env, buf, ptr);
@@ -1496,18 +1496,18 @@ static int insert_arena_stack_get(struct bpf_verifier_env *env, int s)
 				 CPU_STACK_OFF(busy));
 	jfree = patch++ - buf;
 	slow = patch - buf;
-	if (!cb)
+	if (!args)
 		*patch++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
-	for (i = BPF_REG_1; cb && i <= BPF_REG_5; i++)
+	for (i = BPF_REG_1; args && i <= BPF_REG_5; i++)
 		*patch++ = BPF_STX_MEM(BPF_DW, BPF_REG_FP, i, -i * BPF_REG_SIZE);
 	*patch++ = ld_aux[0];
 	*patch++ = ld_aux[1];
 	*patch++ = BPF_MOV64_REG(BPF_REG_2, cnt);
 	*patch++ = BPF_EMIT_KERNEL_CALL(bpf_arena_stack_get);
 	*patch++ = BPF_MOV32_REG(BPF_REG_ARENA_SP, BPF_REG_0);
-	if (!cb)
+	if (!args)
 		*patch++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
-	for (i = BPF_REG_1; cb && i <= BPF_REG_5; i++)
+	for (i = BPF_REG_1; args && i <= BPF_REG_5; i++)
 		*patch++ = BPF_LDX_MEM(BPF_DW, i, BPF_REG_FP, -i * BPF_REG_SIZE);
 	jdone = patch++ - buf;
 	*patch++ = BPF_MOV64_IMM(BPF_REG_0, 0);
@@ -1774,6 +1774,37 @@ static int arena_member_fixup(struct bpf_verifier_env *env, int idx, struct bpf_
 	return cnt;
 }
 
+/*
+ * What @reg gets in argument slot @slot of main @prog comes from C code, which can leave
+ * garbage above a narrow integer and passes the kernel address of arena memory.
+ */
+static int fix_main_arg(const struct bpf_prog *prog, u32 slot, u8 reg, struct bpf_insn *buf)
+{
+	const struct btf_func_model *m = bpf_prog_args(prog);
+	u32 arg, size;
+	u8 flags;
+	int cnt = 0;
+
+	for (arg = 0; arg < m->nr_args && slot >= btf_func_model_arg_slots(m, arg); arg++)
+		slot -= btf_func_model_arg_slots(m, arg);
+	if (arg == m->nr_args)
+		return 0;
+	size = m->arg_size[arg];
+	flags = m->arg_flags[arg];
+
+	if (flags & BTF_FMODEL_ARENA_ARG) {
+		if (flags & BTF_FMODEL_NULLABLE_ARG)
+			buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, reg, 0, 1);
+		buf[cnt++] = BPF_ALU32_IMM(BPF_SUB, reg,
+					   (s32)bpf_arena_get_kern_vm_start(prog->aux->arena));
+	} else if (size < sizeof(u32)) {
+		buf[cnt++] = flags & BTF_FMODEL_SIGNED_ARG ?
+			     BPF_MOVSX64_REG(reg, reg, size * 8) :
+			     BPF_ALU32_IMM(BPF_AND, reg, BIT(size * 8) - 1);
+	}
+	return cnt;
+}
+
 static int insert_prologue(struct bpf_verifier_env *env, int s)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[s];
@@ -1781,7 +1812,7 @@ static int insert_prologue(struct bpf_verifier_env *env, int s)
 	const struct bpf_verifier_ops *ops = env->ops;
 	struct bpf_insn *epilogue_buf = env->epilogue_buf;
 	struct bpf_insn *insn_buf = env->insn_buf;
-	int cnt, ret, epilogue_cnt;
+	int i, cnt, ret, epilogue_cnt;
 
 	prog->insnsi[0] = env->prog->insnsi[sub->start];
 
@@ -1832,6 +1863,17 @@ static int insert_prologue(struct bpf_verifier_env *env, int s)
 				return ret;
 		}
 	}
+
+	if (bpf_prog_has_args(prog)) {
+		for (i = cnt = 0; i < MAX_BPF_FUNC_REG_ARGS; i++)
+			cnt += fix_main_arg(prog, i, BPF_REG_1 + i, &insn_buf[cnt]);
+		if (cnt) {
+			ret = bpf_patch_list_insert(env, sub->start, insn_buf, cnt);
+			if (ret)
+				return ret;
+			sub->prologue_len += cnt;
+		}
+	}
 	return 0;
 }
 
@@ -1846,6 +1888,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 	struct bpf_insn *insn;
 	u32 target_size, size_default, off;
 	enum bpf_access_type type;
+	struct bpf_prog *main = NULL;
 	bool is_narrower_load;
 	int epilogue_idx = 0;
 
@@ -1878,6 +1921,14 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 				epilogue_cnt = ops->gen_epilogue(epilogue_buf,
 						bpf_subprog_main_prog(env, s),
 						-subprogs[s].stack_depth);
+			main = subprogs[s].main && bpf_prog_has_args(env->prog) ?
+			       bpf_subprog_main_prog(env, s) : NULL;
+			/* of a bool the compiler sets only the lowest bit */
+			if (main && bpf_prog_args(main)->ret_flags & BTF_FMODEL_BOOL_RET) {
+				epilogue_buf[0] = BPF_ALU32_IMM(BPF_AND, BPF_REG_0, 1);
+				epilogue_buf[1] = BPF_EXIT_INSN();
+				epilogue_cnt = 2;
+			}
 			s++;
 		}
 
@@ -1966,6 +2017,18 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			continue;
 		}
 
+		if (main && is_stack_arg_ldx(insn)) {
+			insn_buf[0] = *insn;
+			cnt = fix_main_arg(main, MAX_BPF_FUNC_REG_ARGS + insn->off / BPF_REG_SIZE - 1,
+					   insn->dst_reg, &insn_buf[1]);
+			if (cnt) {
+				insn = bpf_patch_list_add(env, i, insn_buf, cnt + 1);
+				if (IS_ERR(insn))
+					return PTR_ERR(insn);
+			}
+			continue;
+		}
+
 		if (type == BPF_WRITE &&
 		    env->insn_aux_data[i].nospec_result) {
 			/* nospec_result is only used to mitigate Spectre v4 and
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7aaa40917ede..6f25a6bb9780 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5799,7 +5799,9 @@ static enum priv_stack_mode bpf_enable_priv_stack(struct bpf_prog *prog)
 	case BPF_PROG_TYPE_PERF_EVENT:
 		return PRIV_STACK_ADAPTIVE;
 	case BPF_PROG_TYPE_STRUCT_OPS:
-		if (prog->aux->priv_stack_requested && !prog->sleepable)
+		/* it takes a trampoline to detect recursion */
+		if (prog->aux->priv_stack_requested && !prog->sleepable &&
+		    !bpf_prog_has_args(prog))
 			return PRIV_STACK_ADAPTIVE;
 		fallthrough;
 	default:
@@ -16339,21 +16341,21 @@ static bool try_btf_prepare_func_args(struct bpf_verifier_env *env, int subprog)
 	return !err;
 }
 
-/* Prepare argument metadata for liveness; the main program is handled separately. */
+/* Prepare argument metadata for liveness; R1-R5 of the main program are handled separately. */
 static void prepare_subprog_args(struct bpf_verifier_env *env)
 {
 	struct bpf_subprog_info *sub;
 	struct bpf_insn *insn;
 	int i, j, cnt;
 
-	for (i = 1; i < env->subprog_cnt; i++) {
+	for (i = 0; i < env->subprog_cnt; i++) {
 		sub = &env->subprog_info[i];
-		if (sub->main)
+		if (sub->main && !bpf_prog_has_args(env->prog))
 			continue;
-		if (!try_btf_prepare_func_args(env, i) && bpf_subprog_is_global(env, i))
+		if (!sub->main && !try_btf_prepare_func_args(env, i) && bpf_subprog_is_global(env, i))
 			/* Keep all argument registers live if the prototype is unavailable. */
 			sub->arg_slot_cnt = MAX_BPF_FUNC_REG_ARGS;
-		if (bpf_subprog_is_global(env, i))
+		if (!sub->main && bpf_subprog_is_global(env, i))
 			continue;
 		cnt = 0;
 		for (j = sub->start; j < (sub + 1)->start; j++) {
@@ -24559,6 +24561,45 @@ static u64 func_failing_path_budget(struct bpf_verifier_env *env)
 	return env->failing_path_budget / 2;
 }
 
+/*
+ * The arguments of a main prog that is called without a trampoline. Their types are
+ * those of loads from the ctx that a trampoline would make of them.
+ */
+static int init_main_args(struct bpf_verifier_env *env, struct bpf_func_state *state)
+{
+	const struct btf_func_model *m = bpf_prog_args(env->prog);
+	u32 arg, n, size, slot = 0;
+	struct bpf_reg_state *reg;
+	int err;
+
+	n = bpf_in_stack_arg_cnt(subprog_info(env, state->subprogno));
+	err = grow_stack_arg_slots(env, state, n);
+	if (err)
+		return err;
+	for (arg = 0; arg < m->nr_args; arg++) {
+		size = m->arg_size[arg];
+		for (n = btf_func_model_arg_slots(m, arg); n; n--, slot++) {
+			struct bpf_insn_access_aux info = { .reg_type = SCALAR_VALUE };
+
+			if (slot >= MAX_BPF_FUNC_REG_ARGS + state->out_stack_arg_cnt ||
+			    !env->ops->is_valid_access(slot * BPF_REG_SIZE, BPF_REG_SIZE, BPF_READ,
+						       env->prog, &info))
+				continue;
+			reg = get_func_arg_reg(state, state->regs, slot);
+			mark_ctx_reg(env, reg, &info);
+			/* See fix_main_arg() */
+			if (size >= sizeof(u32))
+				continue;
+			if (m->arg_flags[arg] & BTF_FMODEL_SIGNED_ARG)
+				reg_set_srange64(reg, -BIT(size * 8 - 1), BIT(size * 8 - 1) - 1);
+			else
+				reg_set_urange64(reg, 0, BIT(size * 8) - 1);
+			reg_bounds_sync(reg);
+		}
+	}
+	return 0;
+}
+
 static int do_check_common(struct bpf_verifier_env *env, int subprog,
 			   enum bpf_func_context context)
 {
@@ -24689,6 +24730,8 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 		 */
 		if (subprog && (env->log.level & BPF_LOG_LEVEL))
 			verbose(env, "Validating entry %s() func#%d...\n", sub->name, subprog);
+		if (aux->func_info_aux && bpf_prog_has_args(env->prog))
+			aux->func_info_aux[subprog].unreliable = true;
 		if (aux->func_info_aux && !aux->func_info_aux[subprog].unreliable) {
 			ret = btf_prepare_func_args(env, subprog);
 			if (ret || sub->arg_slot_cnt != 1 ||
@@ -24698,9 +24741,11 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 			}
 		}
 
-		/* 1st arg to a function */
-		regs[BPF_REG_1].type = PTR_TO_CTX;
-		mark_reg_known_zero(env, regs, BPF_REG_1);
+		if (!bpf_prog_has_args(env->prog)) {
+			/* 1st arg to a function */
+			regs[BPF_REG_1].type = PTR_TO_CTX;
+			mark_reg_known_zero(env, regs, BPF_REG_1);
+		}
 	}
 
 	/* Acquire references for struct_ops program arguments tagged with "__ref" */
@@ -24719,6 +24764,12 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 		}
 	}
 
+	if (sub->main && bpf_prog_has_args(env->prog)) {
+		ret = init_main_args(env, state->frame[0]);
+		if (ret)
+			goto out;
+	}
+
 	state->insn_idx = sub->start;
 	if (env->path_sensitive)
 		env->failing_path_max_cost = env->cost + func_failing_path_budget(env);
@@ -25814,6 +25865,21 @@ static int check_struct_ops_btf_id(struct bpf_verifier_env *env)
 		return -EACCES;
 	}
 
+	if (st_ops->direct_call) {
+		if (!bpf_jit_has_native_args(&st_ops->func_models[member_idx])) {
+			verbose(env, "JIT cannot pass arguments of member %s of struct %s\n",
+				mname, st_ops->name);
+			return -EOPNOTSUPP;
+		}
+		/* bpf_arena_stack_get() is called before the program loads them */
+		if (env->uses_arena_sp && btf_proto_slots(btf, func_proto) > MAX_BPF_FUNC_REG_ARGS) {
+			verbose(env, "program with more than %d arguments cannot use R%d\n",
+				MAX_BPF_FUNC_REG_ARGS, BPF_REG_ARENA_SP);
+			return -EOPNOTSUPP;
+		}
+		prog->jit_required = 1;
+	}
+
 	arg_info = &st_ops_desc->arg_info[member_idx];
 	for (i = 0; i < arg_info->cnt; i++) {
 		const struct bpf_ctx_arg_aux *info = &arg_info->info[i];
