Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791348;
	b=n/X17E1vHDmx3LxLBvtlRSflM7Drh6eIpRrYtJMUFxSYJxrxxD2WJxbF4vHWbOW14BfY
	 lhyfH4s3RwqoIrF7qYK9YevUX/xgLtCKz7I3G5lVLhYHAUbeSVIO74ad6Qd+pnsKp4fga
	 PiID3kVF2Vhb3iDBG2AFuZ88L0WIZa/I1tg2gdjf4u1eF6ZDDTLJEfThXjJ44ZYgils0/
	 YEojPKIXbtBOoC+UuJY3VxeDKKbmEs+I05x71vTHYjbpyLQVkGppI/eReyVYCFyc+X1Jd
	 /9X2yDBCkre5+N3J9OogkeAWv7GjPR7poTRlFOj5Zrw/VTZghKsPmEN0qyM63jBeMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ftb0mOcq7ggGzbSwmr2X68obitbTtAQdYng/j7DRDYU=;
	b=QaHPq+risBJra7JN+QhaHFex/k+fMkmeD0sGmEouJJ4ss8m8ZmIis5Kj9rOuS8VluAZK
	 OOw4ZA3Ukuh2OYzp6EoJZZtxhxZXVSGy0zUjO02GlH9PAGXxQfRqUVBlRhyprH2aH/DaD
	 1fDBQvJCNZ1q8Nrp6WN9j37J3Itbv+K3KPf+IP+KYiIFtb07c8pF5zxqyl8bqaZKJgmzx
	 nDUxP8wwt0OC4BlQRU/BQGCTHDCiTpO0msYGvR9Ex19wgymDVilEWrnDi6TwVjwSdTo2R
	 pJhhgXPyNQcQnGHnNoNXHMVgWHUP4p/Fyv863a9DvEWZcGQ9NZYYJQfguo9HwaaXb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PF6z6V8u;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6AA606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E6AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PF6z6V8u
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413997581so360571a91.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791347; x=1797396147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftb0mOcq7ggGzbSwmr2X68obitbTtAQdYng/j7DRDYU=;
        b=PF6z6V8uQ6Bi7Cu7GYw4m3ijK7NgRy8r/HTiTDa7MD341neGT4X37959ggS1UimN49
         0H1MG78rBCDTtsGfHA/Hmp07VmECl49KM7H7B+8sHeld4nIWCzWJUePEvDe1RwkuGdFY
         bNvRiBLKHKew0DMp056dD2H2Q54ZFjjDHwh+ohXRCkh6spW8u2Xx6sNFmrDiXLX7ugGJ
         dM7D+/7oeW7S3l/djxet8h1X/4Ji30cFx7rFq8rB2qUfrjyhgbbI3DEOZcmm+46Co+94
         KU2C1t2DpgFqOpEQP1fpvka/Q5i8eVvXbEM8Rdc47481pGpeLVaA4VtJOdMLF0kMoqN+
         JMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791347; x=1797396147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftb0mOcq7ggGzbSwmr2X68obitbTtAQdYng/j7DRDYU=;
        b=Ft1b/lKamASPQXSGC5VnRBGLSyuQcHf2p6M4O47oPHDOFMjT1sZcEffeh5UU2HdbG8
         iDS5/iS32QBnZhLKSIoY5oTuuRjWKY/DY9jN9YeWzri55vB4wNgCUno2ZniScjSy/EOd
         0wzLTKuQ4TGrKuUUOqOFcns+V+AclkycEWFz9j70QpbAN8s7N7oz9UiN6FiB6BCxZCry
         Y+O2sMbXKm0a+gKYIn+HGhwpXewOeRIOxuLA1NT84G/8M0sICnTrw/OPabsr16PcNHVf
         eSG6T13GDK0Z4UnzrPygwTuHwC1vLhZKSnCyaek9EfPvLphB7TZBG/ClfwEdhiXGqwen
         X1nw==
X-Gm-Message-State: AB4q+uHmuJo/C/2l73iMupoJxHqmoYcQSTEzuzop2NvZ5KvnKDFKfSQB
	Sw3To8fNpjWl3mAE+l/i2fq0QsqLxMmbvS4mAWxVTEf0T6uEb6YLDWFwD+7KDg==
X-Gm-Gg: AZFdTZcMArCtVdXE2pKkZuLVO68c/tEPDEP8eEkbq8/B9+G3Uk/yn9IO6v0N+74pP91
	WqLMZIjbO+fNo6yxeChO8s6rRgoVnEHm4RGpv81pHuknLP+H1Zcqb7yQisMJeuLdulrYDjE2OyB
	e5YPoHqWjM2eLv4EP0Ipsvt95687PsAsHJoby1IDP13KiYCrI2l77LBfqarDDDKhup+rbObwOOB
	i7hvq5erkyrKRTnXYD90ytle4hLmYQ1xFQKgscS7wSPWW04HpTFOkk5y69pwAR4PUleMbqjZn8/
	F09cXnAuowoprJtwo6fQ920Qlk9eUdZRqhDqM3la/M9GEg8tz+opr37mgbQ0b5gUbNZQpLEoNi+
	CGV84hj4Vyx/rYq/OI+AAwJ4AxPkxx6OnU4xQYlPPfPHKbw6Vyda5orEvgYjycbtS+ZWPvcQHA9
	oB2BHt87VBWdXh1FiT8iFzpDn+m7PNYCtIOTqdlsT+GYtPQ+Ah1ACUG6kFYzzlfsMaGun0CuC/S
	yGCF5hyBwB/XpRhyZHoFKsAh9ojKxO+2DFXSbAuq3hE0JBhF5xn/enr6S3IDoqzdlkSiD1pDQTM
	Kp+fnicBDYfD5VtVymx9vEw3p6pdh7iXvSnIozImDA87nmc9foZ6sZ0aZUVTNauzyHfeFRb/9ia
	9ISswLuMu3j6nE7mgRwgxBk5Npz0tNNPp1nOCGQSerakDdxcoraUSK3iMgSeWQS0wTNMEBK3xQZ
	Y=
X-Received: by 2002:a17:90b:50cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b86f1779b4mr1822184a91.3.1796791346583;
        Tue, 08 Dec 2026 20:42:26 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b6bfd9sm206524a91.9.2026.12.08.20.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/5] bpf: Let struct_ops programs take arguments
Date: Wed,  9 Dec 2026 04:42:09 +0000
Message-ID: <20261209044212.1251242-3-alexei.starovoitov@gmail.com>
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
index 4f8d419fd824..f4e74e3483a5 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2366,6 +2366,8 @@ struct btf_member;
  *                          regular rcu gp, before it is freed. It is usually
  *                          needed if the struct_ops has sleepable prog. A
  *                          struct_ops map always waits for both.
+ * @direct_call: Set to true if the members are called without trampolines. The
+ *		 programs are C functions with the arguments of the members.
  */
 struct bpf_struct_ops {
 	const struct bpf_verifier_ops *verifier_ops;
@@ -2389,8 +2391,20 @@ struct bpf_struct_ops {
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
index 66dcdc86240f..48cf3471c27b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1533,6 +1533,7 @@ struct bpf_jit_arg_move {
 	u8 src;
 };
 
+bool bpf_jit_has_native_args(const struct btf_func_model *fm);
 u32 bpf_jit_plan_arg_moves(const struct bpf_jit_arg_abi *abi,
 			   const struct btf_func_model *fm,
 			   struct bpf_jit_arg_move *moves);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 4249abbf6ae4..966e14f6e2f7 100644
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
index 58238249fce4..0baa57e15d42 100644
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
