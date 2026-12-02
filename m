Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170609;
	b=gM2bgowDmHQ6OiGAAf9bAhLv9MNCR3joilRnAaR8MRT/BeEw56aigQiLLEs4YwuaGWgi
	 P/jQBa+Lagr/zI2MkKWVL7NTpFUcLVZ8ZANtj62CoGLGRXe6CejHIvULMRlEI6EumHqrv
	 G3ck9lrY424dqk8rmybBXQxm40nZX+XRnHzM8Zw9Ilu8C5DG7RQ/CgivwfnXkbpsujGvu
	 XWlNqjvqbr03UWJQmzQzgd01xsgHYlYsQ7NxgBVMjSyeamdyfQoDPe7P8/A6Wz7Y5aoAY
	 fNSCcW0HzZQJT5wzbipz8G4JB+rTR1ONgj3lar9BmPS3QfksGr+qIDoHCy6svrnvnXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2ZKiqCvsDdrPnWXjCDpuAPqIOLbAPi0+IVjz15pltuQ=;
	b=qIXW/83ERyorcczNv5cEs9iQF4yQF2V3Kmtnt0HEOF5tfTJpWjWp4mm1RWyzWazAeAo3
	 yuW/lT6h7YwQ07iwCG2HJqtHdsxibAo9Nok/VEeF3tYlLoGhr//9j5d88w9hIX3hk7SIP
	 7JJOUpEtVBI/ICuJDbdqfyvUm7Q6x8cmITY4x0SbNZ+yvCQ9srg//L8p18qWxCbpQvfxv
	 cga6LlxIsRiypL8LziU+TPfCDTQliqjb7j2CtWXzPTvL1PTsVSoiV7FTedt7h7bRkb9Ar
	 DUV9uv+G0p1Q37wCUAV7Q4UUOijet9cYQFAOQlpR8fmMS+IQpWcU9VlOS/4Lp4M1k2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swvn157v;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144BA606A331
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144BA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swvn157v
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso5650559a12.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170608; x=1796775408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ZKiqCvsDdrPnWXjCDpuAPqIOLbAPi0+IVjz15pltuQ=;
        b=Swvn157vuTu0Zja9keKDk1MF6MA8dfX9sE0qVN2twRxIkpPvvdp8UvnUBkjbACEkO5
         u7q3TpoKaQxdozmQW9g2ToEQ2rbOxgvEfZf3176f4w4sTdfztE8iyu1BGt3nGL/3U37L
         Hu2AAHq2ZrlRjgzzMc5AkPx/9Kw0NUNzTlEb+XAw5ZLxAXzNhnOtFtK/0JYvw8qvBe1M
         +EvZzNmX8mYJHbdigs3qKtaZD1RNUCZ13IST+tJa4ICJrQhIIh4/VrqmAV+0BCcNbaeh
         Zeh1JJeYwyajhn6LxAAKF/moOrvjCSza8SFGzPaGB3olaxzi760XuhTLJqXSVlWPA3fL
         4WHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170608; x=1796775408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ZKiqCvsDdrPnWXjCDpuAPqIOLbAPi0+IVjz15pltuQ=;
        b=FNIH10PKKW+PPr2FNUg4/IpHyAt/UMcgnGvDSY5U2h9JcH+O+RxOoNtFByzz+15xtp
         p6AjTXt4KVen10dd2BiRYuGAI3nHNQlkmdTYNQFgGlq24AUxa6engKBqclTSKGgFfOyN
         nkJSYqIgNskpxgEUo0r31+C9xGfZ13Z972tfomG+fl9QgpDSWaDmh89UGrbbugzynskV
         7Y4/lrgPStXQF1sHlAFsUA00ALOg5lzWYuzt8Ox+J11vnyX+hemvUAd6WZ0HBV2/MH8T
         b7lwB9Zqdp4VwPYgE3lIA/vQAxVtcxkhy0VLdP2GaePGiVbQB2G4GyYOOv+NANmZNkSQ
         hSHw==
X-Gm-Message-State: APuU4Z+OGuobJbrVNJcWuQ7tViJJjInvXGwCdFiIPA2YU49QtO4MJDR5
	PQ2cdvyIc7ZxUlaKjRXf8yM64FPn82jKK+YGqMfGCCNl9GoSsjJPfUVbcR7O7w==
X-Gm-Gg: AZFdTZcppI7S6Xs3Q9mCnyzlmt3FKXH+nwUwDGv1z0t3gT9kJi9JiK5RtF1AAoHiYr1
	MCdi5tCZoDqgUfQzSEUMvhe3mL3dRqRmPYaEGisDvU2MDQ4K5h7zxMms16pGxZmAIhluCEBv123
	Pd7Vb2enxjWazyKnh15rcKBbGDiPIdCNMvqIXHytwW5V8w7o5Gba5cPs7vCselw5JYPV8i7p61j
	PbGEwXlhKjCx7aCHVB/+Z0mKH8aiR4m4Y4gs5ANwNpIJKTUDy2QELNwNJ+3DpSdLJGqaA1zY0/L
	DPQOblEFjjAoHWAcRFeWsjq/vSbDEZkr0md1ra86ZAWV/P4JEngL88DIR8a7i2yPX01GTxp2gad
	XeFYAcYW4FurIun9AV245muO42/YCXSVL39TRrweZkPmPd9+j0OreSmz0aHQ86E7vzWQIu13mrs
	ATIOX3jSVfDTfBPtEh0w/bTxI6ZohkOeIJYYhVXcCgAHbTbm86q6laZrsnfGcjjkYWOganbheUM
	eX2haFuCiLhR8PZgdJ1Ilasl5KMPmCV0GceLS2il72iZlo+Zjw1njIRkXu1nsJz9Mv25xjv1dZD
	nV0FSFbOcJwNVGoddGwFMgAj3KGSqsNs0F0qu0hhEcLi5Hw3gXzKNf68mxkhRPk540CiEYnetwQ
	daUMKa2qcAaakB9nUS7ewZepb7yJPluJFttxzXiFV1MESKQAFEQcVtomZRuoIztiQbeCyYhqc1i
	SUV+kSspX7aW6M1eXF/Xk=
X-Received: by 2002:a17:90b:2790:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b41c95b3e3mr36458372a91.44.1796170607658;
        Tue, 01 Dec 2026 16:16:47 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm63098529a91.16.2026.12.01.16.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:16:47 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/6] bpf: Prepare for many main programs in one load
Date: Wed,  2 Dec 2026 00:16:34 +0000
Message-ID: <20261202001639.2301557-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202001639.2301557-1-alexei.starovoitov@gmail.com>
References: <20261202001639.2301557-1-alexei.starovoitov@gmail.com>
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

The next patch lets one BPF_PROG_LOAD have many main programs that share
the functions that they call. Today the verifier assumes that subprog 0
is the only main program. Remove the assumption:

- Mark the main program in subprog_info and test the mark.
- Group the fields of struct bpf_prog_aux that describe the attach point,
  and the fields that the verifier computes for attach and run. The first
  group will be swapped, the second one copied. It's not struct_group(),
  since that is a union, and a pointer that a tracing program reads from
  a union is not trusted.
- Split bpf_prog_alloc_attr() out of bpf_prog_load().
- Emit prologue, epilogue and the setup of the stack in arena for a given
  subprog.

No functional change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h          |  65 ++++++++++++----------
 include/linux/bpf_verifier.h |  22 +++++++-
 kernel/bpf/btf.c             |  10 ++--
 kernel/bpf/failing_path.c    |   2 +-
 kernel/bpf/fixups.c          | 104 ++++++++++++++++++++++-------------
 kernel/bpf/syscall.c         |  42 +++++++++-----
 kernel/bpf/verifier.c        |  52 +++++++++++-------
 7 files changed, 192 insertions(+), 105 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 0fef8e2f43cc..a4e3ba8bf582 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1908,25 +1908,54 @@ struct bpf_prog_aux {
 	atomic64_t refcnt;
 	u32 used_map_cnt;
 	u32 used_btf_cnt;
-	u32 max_ctx_offset;
-	u32 max_pkt_offset;
-	u32 max_tp_access;
-	u32 stack_depth;
 	u32 id;
 	u32 func_cnt; /* used by non-func prog as the number of func progs */
 	u32 real_func_cnt; /* includes hidden progs, only used for JIT and freeing progs */
 	u32 func_idx; /* 0 for non-func prog, the index in func array for func prog */
+	u32 subprog_start;
+	/*
+	 * Up to recursion_detected: where the prog is attached, all that check_attach_btf_id()
+	 * writes for types that can have entries. Each entry has its own, see enter_main().
+	 */
 	u32 attach_btf_id; /* in-kernel BTF type id to attach to */
 	u32 attach_st_ops_member_off;
 	u32 ctx_arg_info_size;
+	bool attach_btf_trace; /* true if attaching to BTF-enabled raw tp */
+	bool priv_stack_requested;
+	struct btf *attach_btf;
+	struct bpf_ctx_arg_aux *ctx_arg_info;
+	/* BTF_KIND_FUNC_PROTO for valid attach_btf_id */
+	const struct btf_type *attach_func_proto;
+	/* function name for valid attach_btf_id */
+	const char *attach_func_name;
+	const struct bpf_struct_ops *st_ops;
+	/* callback if recursion is detected */
+	void (*recursion_detected)(struct bpf_prog *prog);
+	/*
+	 * Up to cgroup_storage: what the verifier has found in the insns, for those who attach
+	 * and run the prog. An entry gets it from its owner, see finish_entry().
+	 */
+	u32 max_ctx_offset;
+	u32 max_pkt_offset;
+	u32 max_tp_access;
 	u32 max_rdonly_access;
 	u32 max_rdwr_access;
 	/* [min, max): the bytes of a rdwr buffer that may be written */
 	u32 min_rdwr_write;
 	u32 max_rdwr_write;
-	u32 subprog_start;
-	struct btf *attach_btf;
-	struct bpf_ctx_arg_aux *ctx_arg_info;
+	u32 stack_depth;
+	/*
+	 * The size of the stack in arena that the program needs, a multiple of
+	 * the page size. 0 when r12 is not used.
+	 */
+	u32 arena_stack_size;
+	bool sleepable_async_cb; /* has a bpf_wq or bpf_task_work callback */
+	bool tail_call_reachable;
+	bool jits_use_priv_stack;
+	bool changes_pkt_data;
+	bool might_sleep;
+	bool kprobe_write_ctx;
+	struct bpf_map *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
 	void __percpu *priv_stack_ptr;
 	struct mutex dst_mutex; /* protects dst_* pointers below, *after* prog becomes visible */
 	struct bpf_prog *dst_prog;
@@ -1937,25 +1966,17 @@ struct bpf_prog_aux {
 	bool verifier_zext; /* Zero extensions has been inserted by verifier. */
 	bool dev_bound; /* Program is bound to the netdev. */
 	bool offload_requested; /* Program is bound and offloaded to the netdev. */
-	bool attach_btf_trace; /* true if attaching to BTF-enabled raw tp */
 	bool attach_tracing_prog; /* true if tracing another tracing program */
 	bool tramp_linked; /* true if it was ever linked to a trampoline */
-	bool sleepable_async_cb; /* has a bpf_wq or bpf_task_work callback */
 	bool func_proto_unreliable;
-	bool tail_call_reachable;
 	bool xdp_has_frags;
 	bool exception_cb;
 	bool exception_boundary;
-	bool jits_use_priv_stack;
-	bool priv_stack_requested;
-	bool changes_pkt_data;
 	bool has_prologue;
-	bool might_sleep;
 	bool might_throw;
 	bool can_unwind;
 	/* frames of recursive subprogs can be on the stack when it is called */
 	bool in_recursion;
-	bool kprobe_write_ctx;
 	/* has insns that work with the arena base, see bpf_prog_has_arena_insns() */
 	bool uses_arena_insns;
 	struct {
@@ -1966,18 +1987,8 @@ struct bpf_prog_aux {
 	u64 prog_array_member_cnt; /* counts how many times as member of prog_array */
 	struct mutex ext_mutex; /* mutex for freplace_link_cnt and prog_array_member_cnt */
 	struct bpf_arena *arena;
-	/*
-	 * The size of the stack in arena that the program needs, a multiple of
-	 * the page size. 0 when r12 is not used.
-	 */
-	u32 arena_stack_size;
-	/* a callback that takes a stack in arena, like the main program does */
+	/* the main program or a callback, it takes a stack in arena */
 	bool arena_stack_entry;
-	void (*recursion_detected)(struct bpf_prog *prog); /* callback if recursion is detected */
-	/* BTF_KIND_FUNC_PROTO for valid attach_btf_id */
-	const struct btf_type *attach_func_proto;
-	/* function name for valid attach_btf_id */
-	const char *attach_func_name;
 	struct bpf_prog **func;
 	struct bpf_prog_aux *main_prog_aux;
 	/* main prog: there when the prog has timed may_goto */
@@ -1992,7 +2003,6 @@ struct bpf_prog_aux {
 #endif
 	struct bpf_ksym ksym;
 	const struct bpf_prog_ops *ops;
-	const struct bpf_struct_ops *st_ops;
 	struct bpf_map **used_maps;
 	struct mutex used_maps_mutex; /* mutex for used_maps and used_map_cnt */
 	struct btf_mod_pair *used_btfs;
@@ -2001,7 +2011,6 @@ struct bpf_prog_aux {
 	u64 load_time; /* ns since boottime */
 	u32 verified_insns;
 	int cgroup_atype; /* enum cgroup_bpf_attach_type */
-	struct bpf_map *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
 	char name[BPF_OBJ_NAME_LEN];
 	u64 (*bpf_exception_cb)(u64 cookie, u64 sp, u64 bp, u64, u64);
 	u16 stack_arg_sp_adjust;
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 50b3f8ab9720..c0a5cf642caf 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1169,6 +1169,9 @@ struct bpf_subprog_info {
 	struct bpf_iarray *jt; /* jump table shared by all gotox of this subprogram */
 	u32 deepest_insn; /* the insn that set stack_depth */
 	u32 first_exit; /* see bpf_flow_exit() */
+	u32 main; /* 1 + index in env->mains, 0 if it's not a main prog */
+	u8 prologue_len;
+	bool has_epilogue: 1;
 	u16 stack_depth; /* max. stack depth used by this function */
 	u16 stack_extra;
 	u16 arena_stack_depth; /* size of the frame in the stack in arena */
@@ -1206,7 +1209,7 @@ struct bpf_subprog_info {
 	bool changes_pkt_data: 1;
 	bool might_sleep: 1;
 	bool uses_arena_sp: 1;
-	/* a callback that takes a stack in arena, like the main program does */
+	/* the main program or a callback, it takes a stack in arena */
 	bool arena_stack_entry: 1;
 	u8 arg_slot_cnt:4;
 
@@ -1234,6 +1237,11 @@ struct bpf_subprog_info {
 	u16 max_out_stack_arg_cnt;
 };
 
+struct bpf_main_prog {
+	struct bpf_prog *prog;
+	u32 subprog; /* until dead code is removed */
+};
+
 static inline u16 bpf_in_stack_arg_cnt(const struct bpf_subprog_info *sub)
 {
 	if (sub->stack_args_from_code)
@@ -1378,6 +1386,8 @@ struct bpf_verifier_env {
 	struct bpf_prog *prog;		/* eBPF program being verified */
 	const struct bpf_verifier_ops *ops;
 	struct module *attach_btf_mod;	/* The owner module of prog->aux->attach_btf */
+	struct bpf_main_prog *mains;
+	u32 main_cnt;
 	struct bpf_verifier_stack_elem *head; /* stack of verifier states to be processed */
 	bool strict_alignment;		/* perform strict pointer alignment checks */
 	bool test_reg_invariants;	/* fail verification on register invariants violations */
@@ -2206,6 +2216,16 @@ static inline int bpf_head_guard_target(const struct bpf_verifier_env *env, int
 }
 bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
 
+static inline bool bpf_subprog_is_main(const struct bpf_verifier_env *env, int subprog)
+{
+	return env->subprog_info[subprog].main;
+}
+
+static inline struct bpf_prog *bpf_subprog_main_prog(struct bpf_verifier_env *env, int subprog)
+{
+	return env->main_cnt > 1 ? env->mains[env->subprog_info[subprog].main - 1].prog : env->prog;
+}
+
 /* The first field that ends behind 'off'. The fields are sorted and do not overlap. */
 static inline u32 btf_record_first_field(const struct btf_record *rec, s64 off)
 {
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 0e70ae5282ad..b7b1cf948c5f 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -8795,6 +8795,8 @@ static void btf_scan_type_tags(const struct btf *btf, u32 type_id, u32 *tags)
 static int btf_validate_return_type(struct bpf_verifier_env *env, struct btf *btf,
 		const struct btf_type *t, int subprog, bool is_global)
 {
+	bool main = bpf_subprog_is_main(env, subprog);
+
 	t = btf_type_skip_modifiers(btf, t->type, NULL);
 
 	/*
@@ -8802,7 +8804,7 @@ static int btf_validate_return_type(struct bpf_verifier_env *env, struct btf *bt
 	 * General arena variables are not allowed, since it makes no sense to return by value
 	 * a variable that's on the heap in the first place.
 	 */
-	if (subprog && btf_type_is_arena_ptr(btf, t))
+	if (!main && btf_type_is_arena_ptr(btf, t))
 		return 0;
 
 	/* We always accept void or scalars. */
@@ -8822,10 +8824,10 @@ static int btf_validate_return_type(struct bpf_verifier_env *env, struct btf *bt
 		 * back into. A local function is verified inline, so its caller
 		 * receives the real register state and any member is fine.
 		 */
-		bool local_func = subprog && !is_global;
+		bool local_func = !main && !is_global;
 		u32 member_kinds = BTF_MEMBER_SCALAR;
 
-		if (subprog)
+		if (!main)
 			member_kinds |= BTF_MEMBER_ARENA_PTR;
 
 		if (local_func || btf_struct_is_composed_of(env, btf, t, member_kinds))
@@ -8931,7 +8933,7 @@ int btf_prepare_func_args(struct bpf_verifier_env *env, int subprog)
 	if (err) {
 		if (is_global) {
 			/* Only a subprogram may return arena pointers. */
-			const char *supported = subprog ?
+			const char *supported = !bpf_subprog_is_main(env, subprog) ?
 				"void, scalar, arena pointer, or a struct/union of "
 				"scalars and arena pointers" :
 				"void, scalar, or a scalar-only struct/union";
diff --git a/kernel/bpf/failing_path.c b/kernel/bpf/failing_path.c
index 677ec4236226..e3b809aba27b 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -187,7 +187,7 @@ static bool selects_path_again(struct bpf_verifier_env *env, int idx)
 
 	if (env->insn_aux_data[idx].calls_callback)
 		return true;
-	if (idx < env->subprog_info[1].start && bpf_loop_at_index(env, idx) < 0)
+	if (bpf_find_containing_subprog(env, idx)->main && bpf_loop_at_index(env, idx) < 0)
 		return false;
 	return bpf_insn_is_cond_jump(insn->code) || insn_is_gotox(insn) ||
 	       (bpf_calls_function(env, idx) && !bpf_pseudo_call(insn));
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index a7116e2cb7d6..68425dc04848 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -980,16 +980,18 @@ static struct bpf_insn *emit_arena_stack_percpu(struct bpf_verifier_env *env,
  */
 static int insert_arena_stack_get(struct bpf_verifier_env *env, int s)
 {
-	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)env->prog->aux) };
 	int local = bpf_jit_supports_local_atomics() ? BPF_ATOMIC_LOCAL : 0;
-	int ptr = s ? BPF_REG_6 : BPF_REG_2, cnt = s ? BPF_REG_7 : BPF_REG_3;
-	int size = s ? BPF_REG_8 : BPF_REG_4;
 	struct bpf_subprog_info *sub = &env->subprog_info[s];
+	bool cb = !sub->main;
+	struct bpf_prog *prog = cb ? env->prog : bpf_subprog_main_prog(env, s);
+	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)prog->aux) };
+	int ptr = cb ? BPF_REG_6 : BPF_REG_2, cnt = cb ? BPF_REG_7 : BPF_REG_3;
+	int size = cb ? BPF_REG_8 : BPF_REG_4;
 	struct bpf_insn *buf = env->insn_buf, *patch;
 	int jfree, jdone, jslow, slow, free, done, i;
 
 	/* the arguments wait in the frame, nothing is there yet */
-	if (s)
+	if (cb)
 		sub->stack_depth = max(sub->stack_depth, MAX_BPF_FUNC_REG_ARGS * BPF_REG_SIZE);
 
 	patch = emit_arena_stack_percpu(env, buf, ptr);
@@ -998,18 +1000,18 @@ static int insert_arena_stack_get(struct bpf_verifier_env *env, int s)
 				 CPU_STACK_OFF(busy));
 	jfree = patch++ - buf;
 	slow = patch - buf;
-	if (!s)
+	if (!cb)
 		*patch++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
-	for (i = BPF_REG_1; s && i <= BPF_REG_5; i++)
+	for (i = BPF_REG_1; cb && i <= BPF_REG_5; i++)
 		*patch++ = BPF_STX_MEM(BPF_DW, BPF_REG_FP, i, -i * BPF_REG_SIZE);
 	*patch++ = ld_aux[0];
 	*patch++ = ld_aux[1];
 	*patch++ = BPF_MOV64_REG(BPF_REG_2, cnt);
 	*patch++ = BPF_EMIT_KERNEL_CALL(bpf_arena_stack_get);
 	*patch++ = BPF_MOV32_REG(BPF_REG_ARENA_SP, BPF_REG_0);
-	if (!s)
+	if (!cb)
 		*patch++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
-	for (i = BPF_REG_1; s && i <= BPF_REG_5; i++)
+	for (i = BPF_REG_1; cb && i <= BPF_REG_5; i++)
 		*patch++ = BPF_LDX_MEM(BPF_DW, i, BPF_REG_FP, -i * BPF_REG_SIZE);
 	jdone = patch++ - buf;
 	*patch++ = BPF_MOV64_IMM(BPF_REG_0, 0);
@@ -1067,7 +1069,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 			if (subprogs[cur].arena_stack_depth)
 				*patch++ = BPF_ALU32_IMM(BPF_ADD, BPF_REG_ARENA_SP,
 							 -(int)subprogs[cur].arena_stack_depth);
-			if (!cur || subprogs[cur].arena_stack_entry) {
+			if (subprogs[cur].arena_stack_entry) {
 				/* r1-r5 are free */
 				*patch++ = BPF_JMP32_IMM(BPF_JSET, BPF_REG_ARENA_SP,
 							 BPF_ARENA_STACK_SLOW, 5);
@@ -1091,7 +1093,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 				return PTR_ERR(insn);
 		}
 		/* Not before the insn is rewritten: the list takes a copy of it. */
-		if (subprogs[cur].start == i && (!cur || subprogs[cur].arena_stack_entry)) {
+		if (subprogs[cur].start == i && subprogs[cur].arena_stack_entry) {
 			err = insert_arena_stack_get(env, cur);
 			if (err)
 				return err;
@@ -1257,35 +1259,31 @@ static int arena_member_fixup(struct bpf_verifier_env *env, int idx, struct bpf_
 	return cnt;
 }
 
-int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
+static int insert_prologue(struct bpf_verifier_env *env, int s)
 {
-	struct bpf_subprog_info *subprogs = env->subprog_info;
+	struct bpf_subprog_info *sub = &env->subprog_info[s];
+	struct bpf_prog *prog = bpf_subprog_main_prog(env, s);
 	const struct bpf_verifier_ops *ops = env->ops;
-	int i, cnt, size, ctx_field_size, ret, epilogue_cnt = 0, first = 0;
 	struct bpf_insn *epilogue_buf = env->epilogue_buf;
 	struct bpf_insn *insn_buf = env->insn_buf;
-	bool nospec, nospec_next = false;
-	struct bpf_insn *insn;
-	u32 target_size, size_default, off;
-	enum bpf_access_type type;
-	bool is_narrower_load;
-	int epilogue_idx = 0;
+	int cnt, ret, epilogue_cnt;
+
+	prog->insnsi[0] = env->prog->insnsi[sub->start];
 
 	if (ops->gen_epilogue) {
-		epilogue_cnt = ops->gen_epilogue(epilogue_buf, env->prog,
-						 -(subprogs[0].stack_depth + 8));
+		epilogue_cnt = ops->gen_epilogue(epilogue_buf, prog, -(sub->stack_depth + 8));
 		if (epilogue_cnt >= INSN_BUF_SIZE) {
 			verifier_bug(env, "epilogue is too long");
 			return -EFAULT;
 		} else if (epilogue_cnt) {
 			/* Save the ARG_PTR_TO_CTX for the epilogue to use */
-			subprogs[0].stack_depth += 8;
-			insn_buf[0] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_1,
-						  -subprogs[0].stack_depth);
-			ret = bpf_patch_list_insert(env, 0, insn_buf, 1);
+			sub->stack_depth += 8;
+			insn_buf[0] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_1, -sub->stack_depth);
+			ret = bpf_patch_list_insert(env, sub->start, insn_buf, 1);
 			if (ret)
 				return ret;
-			first++;
+			sub->prologue_len++;
+			sub->has_epilogue = true;
 
 			ret = add_kfunc_in_insns(env, epilogue_buf, epilogue_cnt - 1);
 			if (ret < 0)
@@ -1298,28 +1296,49 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			verifier_bug(env, "gen_prologue is null");
 			return -EFAULT;
 		}
-		cnt = ops->gen_prologue(insn_buf, env->seen_direct_write,
-					env->prog);
+		cnt = ops->gen_prologue(insn_buf, env->seen_direct_write, prog);
 		if (cnt >= INSN_BUF_SIZE) {
 			verifier_bug(env, "prologue is too long");
 			return -EFAULT;
 		} else if (cnt) {
-			env->prog->aux->has_prologue = true;
+			prog->aux->has_prologue = true;
 			/* the prologue ends with the first insn of the program */
-			if (verifier_bug_if(memcmp(&insn_buf[cnt - 1], env->prog->insnsi,
+			if (verifier_bug_if(memcmp(&insn_buf[cnt - 1], prog->insnsi,
 						   sizeof(*insn_buf)), env,
 					    "prologue doesn't end with the first insn"))
 				return -EFAULT;
-			ret = bpf_patch_list_insert(env, 0, insn_buf, cnt - 1);
+			ret = bpf_patch_list_insert(env, sub->start, insn_buf, cnt - 1);
 			if (ret)
 				return ret;
-			first += cnt - 1;
+			sub->prologue_len += cnt - 1;
 
 			ret = add_kfunc_in_insns(env, insn_buf, cnt - 1);
 			if (ret < 0)
 				return ret;
 		}
 	}
+	return 0;
+}
+
+int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *subprogs = env->subprog_info;
+	const struct bpf_verifier_ops *ops = env->ops;
+	int i, s, cnt, size, ctx_field_size, ret, epilogue_cnt = 0;
+	struct bpf_insn *epilogue_buf = env->epilogue_buf;
+	struct bpf_insn *insn_buf = env->insn_buf;
+	bool nospec, nospec_next = false;
+	struct bpf_insn *insn;
+	u32 target_size, size_default, off;
+	enum bpf_access_type type;
+	bool is_narrower_load;
+	int epilogue_idx = 0;
+
+	for (s = 0; s < env->subprog_cnt; s++) {
+		ret = subprogs[s].main ? insert_prologue(env, s) : 0;
+		if (ret)
+			return ret;
+	}
 
 	/*
 	 * The loop below rewrites some insns in place. No insn may have a queued
@@ -1332,11 +1351,21 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 	if (bpf_prog_is_offloaded(env->prog->aux))
 		return 0;
 
-	for (i = first; i < env->prog->len; i++) {
+	for (i = 0, s = 0; i < env->prog->len; i++) {
 		bpf_convert_ctx_access_t convert_ctx_access;
 		enum bpf_reg_type ptr_type;
 		u8 mode;
 
+		if (i == subprogs[s].start) {
+			i += subprogs[s].prologue_len;
+			epilogue_cnt = epilogue_idx = 0;
+			if (subprogs[s].has_epilogue)
+				epilogue_cnt = ops->gen_epilogue(epilogue_buf,
+						bpf_subprog_main_prog(env, s),
+						-subprogs[s].stack_depth);
+			s++;
+		}
+
 		insn = &env->prog->insnsi[i];
 
 		/* A call or an atomic gets its nospec in front of the next insn */
@@ -1397,8 +1426,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 				return PTR_ERR(insn);
 			continue;
 		} else if (insn->code == (BPF_JMP | BPF_EXIT) &&
-			   epilogue_cnt &&
-			   i < subprogs[1].start) {
+			   epilogue_cnt) {
 			/* Generate epilogue for the main prog */
 			if (epilogue_idx) {
 				/* jump back to the earlier generated epilogue */
@@ -1660,6 +1688,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	struct bpf_insn *insn;
 	void *old_bpf_func;
 	int err, num_exentries;
+	bool main;
 
 	err = bpf_prog_alloc_jited_linfo(prog);
 	if (err)
@@ -1686,6 +1715,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 			goto out_free;
 		memcpy(func[i]->insnsi, &prog->insnsi[subprog_start],
 		       len * sizeof(struct bpf_insn));
+		main = env->subprog_info[i].main;
 		func[i]->type = prog->type;
 		func[i]->len = len;
 		for (j = 0, insn = func[i]->insnsi; j < len; j++, insn++) {
@@ -1785,7 +1815,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		func[i]->aux->can_unwind = env->subprog_info[i].can_unwind;
 		func[i]->aux->in_recursion = env->subprog_info[i].in_recursion;
 		func[i]->aux->token = prog->aux->token;
-		if (!i)
+		if (main)
 			func[i]->aux->exception_boundary = env->seen_exception;
 		func[i] = bpf_int_jit_compile(env, func[i]);
 		if (!func[i]->jited) {
@@ -3117,7 +3147,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	for (i = 0; i < env->subprog_cnt; i++) {
 		int stack_slots = subprogs[i].stack_extra / 8;
 		/* an invocation begins, see bpf_timed_may_goto_save() for async callbacks */
-		bool main_prog = tmg && !i;
+		bool main_prog = tmg && subprogs[i].main;
 		/* only a helper calls it, in a loop that ends when it returns 1 */
 		bool loop_cb = tmg && i && subprogs[i].is_loop_cb && !subprogs[i].is_called &&
 			       !subprogs[i].is_other_cb && !subprogs[i].is_async_cb;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 801175b809e7..1d8783622a94 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2953,7 +2953,7 @@ BTF_ID_LIST_GLOBAL_SINGLE(bpf_multi_func_btf_id, func, bpf_multi_func)
 /* last field in 'union bpf_attr' used by this command */
 #define BPF_PROG_LOAD_LAST_FIELD keyring_id
 
-static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_attr *attr_log)
+static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr)
 {
 	enum bpf_prog_type type = attr->prog_type;
 	struct bpf_prog *prog, *dst_prog = NULL;
@@ -2964,9 +2964,6 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	char license[128];
 	bool multi_func;
 
-	if (CHECK_ATTR(BPF_PROG_LOAD))
-		return -EINVAL;
-
 	if (attr->prog_flags & ~(BPF_F_STRICT_ALIGNMENT |
 				 BPF_F_ANY_ALIGNMENT |
 				 BPF_F_TEST_STATE_FREQ |
@@ -2976,14 +2973,14 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 				 BPF_F_XDP_DEV_BOUND_ONLY |
 				 BPF_F_TEST_REG_INVARIANTS |
 				 BPF_F_TOKEN_FD))
-		return -EINVAL;
+		return ERR_PTR(-EINVAL);
 
 	bpf_prog_load_fixup_attach_type(attr);
 
 	if (attr->prog_flags & BPF_F_TOKEN_FD) {
 		token = bpf_token_get_from_fd(attr->prog_token_fd);
 		if (IS_ERR(token))
-			return PTR_ERR(token);
+			return ERR_CAST(token);
 		/* if current token doesn't grant prog loading permissions,
 		 * then we can't use this token, so ignore it and rely on
 		 * system-wide capabilities checks
@@ -3176,6 +3173,30 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	if (err < 0)
 		goto free_prog;
 
+	return prog;
+
+free_prog:
+	free_uid(prog->aux->user);
+	if (prog->aux->attach_btf)
+		btf_put(prog->aux->attach_btf);
+	bpf_prog_free(prog);
+put_token:
+	bpf_token_put(token);
+	return ERR_PTR(err);
+}
+
+static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_attr *attr_log)
+{
+	struct bpf_prog *prog;
+	int err;
+
+	if (CHECK_ATTR(BPF_PROG_LOAD))
+		return -EINVAL;
+
+	prog = bpf_prog_alloc_attr(attr, uattr);
+	if (IS_ERR(prog))
+		return PTR_ERR(prog);
+
 	/* run eBPF verifier */
 	err = bpf_check(&prog, attr, uattr, attr_log);
 	if (err < 0)
@@ -3221,15 +3242,6 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	 */
 	__bpf_prog_put_noref(prog, prog->aux->real_func_cnt);
 	return err;
-
-free_prog:
-	free_uid(prog->aux->user);
-	if (prog->aux->attach_btf)
-		btf_put(prog->aux->attach_btf);
-	bpf_prog_free(prog);
-put_token:
-	bpf_token_put(token);
-	return err;
 }
 
 #define BPF_OBJ_LAST_FIELD path_fd
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 2e3be7c11221..15a73e3991f9 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -453,7 +453,7 @@ static int bpf_compute_subprog_ret_regs(struct bpf_verifier_env *env)
 	 */
 	for (subprog = 1; subprog < env->subprog_cnt; subprog++) {
 		type = subprog_ret_type(env, subprog);
-		if (!type || btf_type_is_void(type))
+		if (!type || btf_type_is_void(type) || bpf_subprog_is_main(env, subprog))
 			continue;
 		if (verifier_bug_if(IS_ERR(btf_resolve_size(btf, type, &size)), env,
 				    "cannot size return type of subprog %d", subprog))
@@ -3202,6 +3202,11 @@ static int add_subprogs(struct bpf_verifier_env *env)
 	 */
 	subprog[cnt].start = insn_cnt;
 
+	env->mains = kvzalloc_objs(*env->mains, 1, BPF_VERIFIER_GFP);
+	if (!env->mains)
+		return -ENOMEM;
+	subprog[0].main = env->main_cnt = 1;
+
 	if (ex_cb_insn) {
 		env->exception_callback_subprog = bpf_find_subprog(env, ex_cb_insn);
 		bpf_mark_subprog_exc_cb(env, env->exception_callback_subprog);
@@ -5533,7 +5538,7 @@ static int build_call_graph(struct bpf_verifier_env *env, struct bpf_call_graph
 	bpf_call_graph_sort(cg, 0);
 
 	for (s = 0; s < cnt; s++)
-		if (!s || si[s].is_async_cb)
+		if (si[s].main || si[s].is_async_cb)
 			cg->marks[s] = CG_LIVE;
 	bpf_call_graph_mark_callees(cg, CG_LIVE);
 	for_each_marked_subprog(cg, s, CG_LIVE)
@@ -5720,6 +5725,10 @@ static void mark_arena_stack_entries(struct bpf_verifier_env *env, struct bpf_ca
 	bpf_call_graph_mark_callers(cg, CG_ARENA_SP, CG_CB);
 	for_each_marked_subprog(cg, s, CG_CB)
 		env->subprog_info[s].arena_stack_entry = cg->marks[s] & CG_ARENA_SP;
+	for (s = 0; s < env->subprog_cnt; s++)
+		if (bpf_subprog_is_main(env, s))
+			env->subprog_info[s].arena_stack_entry =
+				env->main_cnt == 1 || (cg->marks[s] & CG_ARENA_SP);
 }
 
 /* temporary state used for call frame depth calculation */
@@ -6007,7 +6016,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				 * The first insns of the main prog are for the kernel. A call from
 				 * an async callback is on no cycle.
 				 */
-				if (!j && bpf_pseudo_call(&insn[i])) {
+				if (si[j].main && bpf_pseudo_call(&insn[i])) {
 					verbose(env, "recursive call of the main program\n");
 					err = -EINVAL;
 					goto out;
@@ -6048,7 +6057,8 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 		if (plain_callx && si[s].addr_taken)
 			si[s].plain_call = true;
 		si[s].bail_unwinds = si[s].can_unwind ||
-				     (s && !si[s].plain_call && !bpf_subprog_is_global(env, s) &&
+				     (!si[s].main && !si[s].plain_call &&
+				      !bpf_subprog_is_global(env, s) &&
 				      bpf_jit_supports_unwind() &&
 				      !bpf_prog_is_offloaded(env->prog->aux));
 	}
@@ -6059,7 +6069,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 		if (!bpf_call_graph_recursive(&cg, s))
 			continue;
 		err = -EINVAL;
-		if (!s) {
+		if (si[s].main) {
 			verbose(env, "recursive call of the main program\n");
 			break;
 		}
@@ -11960,7 +11970,8 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		 * while it is verified.
 		 */
 		if (!env->subprog_info[subprog].changes_pkt_data &&
-		    (state->frame[0]->subprogno || holds_pkt_pointers(env)))
+		    (!bpf_subprog_is_main(env, state->frame[0]->subprogno) ||
+		     holds_pkt_pointers(env)))
 			sub_aux->called_with_pkt_ptrs = true;
 
 		/*
@@ -15591,6 +15602,8 @@ static void prepare_subprog_args(struct bpf_verifier_env *env)
 
 	for (i = 1; i < env->subprog_cnt; i++) {
 		sub = &env->subprog_info[i];
+		if (sub->main)
+			continue;
 		if (!try_btf_prepare_func_args(env, i) && bpf_subprog_is_global(env, i))
 			/* Keep all argument registers live if the prototype is unavailable. */
 			sub->arg_slot_cnt = MAX_BPF_FUNC_REG_ARGS;
@@ -19629,7 +19642,7 @@ static int check_ld_imm(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		 * to hold a real function address. Assume that no usable program
 		 * combines e.g. main and timer callback and just reject here.
 		 */
-		if (subprogno == 0) {
+		if (bpf_subprog_is_main(env, subprogno)) {
 			verbose(env, "callback function cannot be the main program\n");
 			return -EINVAL;
 		}
@@ -20573,7 +20586,7 @@ static int process_bpf_exit_full(struct bpf_verifier_env *env,
 	 * Exit from async callback implies return code restrictions
 	 * that depend on async scheduling mechanism.
 	 */
-	if (cur_frame->subprogno &&
+	if (!bpf_subprog_is_main(env, cur_frame->subprogno) &&
 	    !cur_frame->in_async_callback_fn &&
 	    !cur_frame->in_exception_callback_fn)
 		err = check_global_subprog_return_code(env);
@@ -21414,8 +21427,8 @@ static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 		return false;
 	/* the kernel called it: either exit ends it */
 	top = !st->curframe && !st->callers_unknown &&
-	      (!frame->subprogno || frame->in_async_callback_fn);
-	if (top && !frame->subprogno && !zero_is_valid_retval(env))
+	      (sub->main || frame->in_async_callback_fn);
+	if (top && sub->main && !zero_is_valid_retval(env))
 		return false;
 	return top || sub->bail_unwinds || or_exit;
 }
@@ -23214,7 +23227,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	state->speculative = false;
 	state->in_sleepable = context == BPF_FUNC_CTX_SLEEPABLE;
 	/* nobody knows what the callers of a global function or of an extension hold */
-	state->callers_unknown = subprog || env->prog->type == BPF_PROG_TYPE_EXT;
+	state->callers_unknown = !sub->main || env->prog->type == BPF_PROG_TYPE_EXT;
 	env->no_rcu_read_lock = context == BPF_FUNC_CTX_NO_RCU_LOCK;
 	state->frame[0] = kzalloc_obj(struct bpf_func_state, BPF_VERIFIER_GFP);
 	if (!state->frame[0]) {
@@ -23229,7 +23242,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	state->last_insn_idx = -1;
 
 	regs = state->frame[state->curframe]->regs;
-	if (subprog || env->prog->type == BPF_PROG_TYPE_EXT) {
+	if (state->callers_unknown) {
 		const char *sub_name = bpf_subprog_name(env, subprog);
 		struct bpf_subprog_arg_info *arg;
 		struct bpf_reg_state *reg;
@@ -23321,11 +23334,11 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 		 * it's matching expected signature, and otherwise mark BTF
 		 * info for main program as unreliable
 		 */
-		if (env->prog->aux->func_info_aux && !env->prog->aux->func_info_aux[0].unreliable) {
-			ret = btf_prepare_func_args(env, 0);
+		if (aux->func_info_aux && !aux->func_info_aux[subprog].unreliable) {
+			ret = btf_prepare_func_args(env, subprog);
 			if (ret || sub->arg_slot_cnt != 1 ||
 			    sub->args[0].arg_type != ARG_PTR_TO_CTX) {
-				env->prog->aux->func_info_aux[0].unreliable = true;
+				aux->func_info_aux[subprog].unreliable = true;
 				sub->arg_slot_cnt = 1;
 			}
 		}
@@ -23336,7 +23349,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	}
 
 	/* Acquire references for struct_ops program arguments tagged with "__ref" */
-	if (!subprog && env->prog->type == BPF_PROG_TYPE_STRUCT_OPS) {
+	if (sub->main && env->prog->type == BPF_PROG_TYPE_STRUCT_OPS) {
 		for (i = 0; i < aux->ctx_arg_info_size; i++) {
 			ret = aux->ctx_arg_info[i].refcounted ? acquire_reference(env, 0, 0) : 0;
 			if (ret < 0)
@@ -23571,7 +23584,7 @@ static int check_after_pass(struct bpf_verifier_env *env)
 		return err;
 	for (i = 0; i < env->subprog_cnt; i++, sub++) {
 		/* the caller would get r12 of the callee back */
-		if (env->uses_arena_sp && (!i || sub->arena_stack_entry) && sub->is_called) {
+		if (env->uses_arena_sp && (sub->main || sub->arena_stack_entry) && sub->is_called) {
 			verbose(env, "%s() uses R%d and is both called and a callback\n",
 				bpf_subprog_name(env, i), BPF_REG_ARENA_SP);
 			return -EINVAL;
@@ -23913,7 +23926,7 @@ static void add_insns_of_callees(struct bpf_verifier_env *env)
 	/* callees first */
 	for (i = 0; i < env->subprog_cnt; i++) {
 		s = env->subprog_topo_order[i];
-		if (!s || bpf_subprog_is_global(env, s))
+		if (si[s].main || bpf_subprog_is_global(env, s))
 			continue;
 		for (j = si[s].start; j < si[s + 1].start; j++) {
 			if (!bpf_pseudo_call(&insn[j]))
@@ -23943,7 +23956,7 @@ static void print_verification_stats(struct bpf_verifier_env *env)
 
 			if (!name || !name[0])
 				name = "<unknown>";
-			kind = i == 0 ? "main" :
+			kind = bpf_subprog_is_main(env, i) ? "main" :
 			       bpf_subprog_is_global(env, i) ? "global" : "static";
 			verbose(env, "subprog %d (%s) %s insns_self %d insns_total %d stack %d\n",
 				i, name, kind, env->subprog_info[i].insns_self,
@@ -26145,6 +26158,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	kvfree(env->idoms);
 	kvfree(env->subprog_info);
 	kvfree(env->subprog_topo_order);
+	kvfree(env->mains);
 	kvfree(env);
 	return ret;
 }
-- 
2.55.0

