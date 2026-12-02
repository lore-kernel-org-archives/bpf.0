Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246873;
	b=pi61tZkTni7gR2agzd1VcOBRIrX97Xi2FSx2SpNv2OyaJvU4RGMC6CwrVg3BFwqxfTJn
	 gQO4A9MWC1LS1NitcKTvjqvjURt7deiPrFBBkB3FNFGCFjpyzWlsfymeV0rd8zUjYUs0h
	 /DXSu/UvbUbbKNA0NL0D4Yr5f0ojDXNtdMirn50xZP5aUR+MsKAO0JHzCrdC9J3MX0z+C
	 bVXsEjQP7sgdJlTyaBK5JhnRcHRlKj3TOHqNe2vKuyAUqbJxPpKuss+2cBMAq25acmo0z
	 4O76ZPaxM2OfYPIjsf5Ps/0xzxqWsrchVfXWLJ9msdzd633oyr0x9+GqD/CvsSUfPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TsNFOxdDNvauU8iRdYGRHfu9SkGVARefPqWRCqZppSI=;
	b=y2nkQBL5JeyOU2NqksqhpEqsiybLBor7B8dVe9qVdqPwzo1ngHjYN/ZvnuJH8S+HYKD1
	 HIxOyCd2dDyAVPqNSQNHAw4bpiSdJmmyRcSsPM3rbgyjDAeydASBg9njysoNk0iftHw95
	 rBjR91sa4zlTgwlGT/t0qPDotEI3bo8LH68Xkq2OjzTvjS4UdSvOYK9oK756Itl4Wj8av
	 OqX+if805xWbf6lrjyZEx2To+6PtItL/srj/t41U0+KqHIT+xZx8rBDBve69Pd0zCjNT/
	 IPi8saW4Bg/haryLZlBVQq8R+bIfV47hFDD9/CKHfMwsvp1r9XuOJNlKgT1BGYxsMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO81pgMV;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B14606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO81pgMV
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7685011a91.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246872; x=1796851672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TsNFOxdDNvauU8iRdYGRHfu9SkGVARefPqWRCqZppSI=;
        b=mO81pgMVHn48++vEsuY4rDvcsa8Zfif6AfQteyGtYItev/wGwjkubpFxhqWfKZTkxu
         4jw3KeKpg/g4LlNaYu4TtL6JWpmuThII1suu1jTu+y34CuKk+jDs3OF7jnxB2EN18Eb2
         5DZDANXtSiLW63hLzk9L1cySCSpoJdHDP7/iZd56LJllMz7w+pTZblphsX6iFXV1AeYj
         OHoVWzX5LrVco2UQ1GkdQWxcbkt7ZDKlcOjogMOgAPvtYvaBMUzsirdF2hua2gkbG9R+
         pq93Yee7mAWkhTEWnnLx9qTVSGG0cs2akPPuudsHeH8j1MraCWlQC2bjh16/92F2WjMo
         t2Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246872; x=1796851672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TsNFOxdDNvauU8iRdYGRHfu9SkGVARefPqWRCqZppSI=;
        b=qfqrHg4th5CUVPl3+Uyj9KNJsUtL9/8blnXkvvitswj/T4A5fBhDY8DKHGQGZFOhrk
         BsCEh9OTdBzKRLddHluj7CgOdy3cz1UNxZ3r+BlGqRbIaxN4AnEEzZbc6mxheNhWHDua
         2Y3prfKF4G+mlv6LoTEoYOxWNDOZCFyJcC817BcxCtqCd+tPPiCp0q4jdrC/ZLIdz+n6
         Ft5BTS22g9QyLiYSlWkFfsyzqUFkRZALAcBFByldZLtD1ijaOgsu7LyqPM1w5Ftw6oZA
         SV2W/h37+LMIzDN4vwuPzapSPOMvdNebiSRx9Uyg8idiizzBh1Ywt5I7CY1jryENpXyK
         xwtg==
X-Gm-Message-State: APuU4Z/ko4gIsx8vDhwRBpkkzInAJqa0vjmAsDdVbi+GAooMc/vvd7eo
	t4xqR/PNEMg3tB6te4QGq7UMV9npscQQIJNFQPoxQstBMANIZ6EKeuEEI56M5A==
X-Gm-Gg: AZFdTZdjb+PMfjw7GtI6Ziz43q0pYx6b571jHOiWuX1fJIfPH4BOsWZPV02LDxAVYac
	zYiy3V9blMSlIQUQd/3r40kbPKohwxgDYF1wHLVQQJq+gM1Z7vJ3C1AtyFQDJ573JCl3b0mmo8x
	dx+dA+GCRr8nDZKh9mvacTMFhZ4zoHL/AOHkhiE+KfSAcQEfRCStFfiC4ud2d2D0Dc1RxwXeMeb
	4d5xvHZpepEWiJRZbtBr7B86qNPNOQjWLTgVAOUULBvT31NheyY9ayweZMvENAuHzaUiAPJxb1x
	jm6dDDZij00Z+DpZfeWH4OkUpA5GJy69X9HC3K9ii7KC082gq1tyiJUfAaFbZplJCcQtck90Cma
	E4lLrXKHbg5d66zmHgoq8OXHcTnH/p8kIA+UYVS1L3SftJHbOeiRxrsuN9ZMRv0RQUnwL82OFDr
	WHtp7ojvAHq1Xyz2NdnoBZxGr/7MVZB+ZSr7kD7vvkOqgRi3VnaaL4JV8L58RJvHi00wHUm0LXF
	Toa4NgK92/4y57GV/8WrYe/juBKutFr1IY4INuTdvVsvxAJDbhqssQaXnuMLIM1CIIT+0u7U4Cj
	TjvvokrrAUy8OO9h4CTRPz9fcT9q5qzb5Gf1Z4dc5zpRjHH7OdFHgIsXvwFkQUvRxmu6UiBgdgx
	X6hamQgHBL39ctRf+Vuq7QRbu+OfV6ByJ7tYC2rTrAtnj41wJUDhXiE7WaSJWPXSJIWxvjkHEyw
	==
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr43609194a91.5.1796246871491;
        Wed, 02 Dec 2026 13:27:51 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm871919a91.5.2026.12.02.13.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:27:51 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 1/7] bpf: Prepare for many main programs in one load
Date: Wed,  2 Dec 2026 21:27:37 +0000
Message-ID: <20261202212743.647706-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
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
 include/linux/bpf.h          |  66 ++++++++++++---------
 include/linux/bpf_verifier.h |  30 ++++++++--
 kernel/bpf/btf.c             |  10 ++--
 kernel/bpf/failing_path.c    |   2 +-
 kernel/bpf/fixups.c          | 107 ++++++++++++++++++++++-------------
 kernel/bpf/pads.c            |   6 +-
 kernel/bpf/syscall.c         |  42 +++++++++-----
 kernel/bpf/verifier.c        |  74 ++++++++++++++----------
 8 files changed, 213 insertions(+), 124 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 0e21ecbc43e8..9eccf86ea6e7 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -295,6 +295,7 @@ struct bpf_map_owner {
 	enum bpf_prog_type type;
 	bool jited;
 	bool xdp_has_frags;
+	bool has_prologue;
 	bool sleepable;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
@@ -1913,25 +1914,54 @@ struct bpf_prog_aux {
 	atomic64_t refcnt;
 	u32 used_map_cnt;
 	u32 used_btf_cnt;
-	u32 max_ctx_offset;
-	u32 max_pkt_offset;
-	u32 max_tp_access;
-	u32 stack_depth;
 	u32 id;
 	u32 func_cnt; /* used by non-func prog as the number of func progs */
 	u32 exception_callback_subprog; /* index in func[], 0 if there is none */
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
@@ -1942,22 +1972,14 @@ struct bpf_prog_aux {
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
-	bool jits_use_priv_stack;
-	bool priv_stack_requested;
-	bool changes_pkt_data;
 	bool has_prologue;
-	bool might_sleep;
 	bool can_unwind;
 	/* frames of recursive subprogs can be on the stack when it is called */
 	bool in_recursion;
-	bool kprobe_write_ctx;
 	/* has insns that work with the arena base, see bpf_prog_has_arena_insns() */
 	bool uses_arena_insns;
 	struct {
@@ -1968,18 +1990,8 @@ struct bpf_prog_aux {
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
@@ -1994,7 +2006,6 @@ struct bpf_prog_aux {
 #endif
 	struct bpf_ksym ksym;
 	const struct bpf_prog_ops *ops;
-	const struct bpf_struct_ops *st_ops;
 	struct bpf_map **used_maps;
 	struct mutex used_maps_mutex; /* mutex for used_maps and used_map_cnt */
 	struct btf_mod_pair *used_btfs;
@@ -2003,7 +2014,6 @@ struct bpf_prog_aux {
 	u64 load_time; /* ns since boottime */
 	u32 verified_insns;
 	int cgroup_atype; /* enum cgroup_bpf_attach_type */
-	struct bpf_map *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
 	char name[BPF_OBJ_NAME_LEN];
 	u16 freplace_link_cnt; /* counts freplace links extending this prog */
 #ifdef CONFIG_SECURITY
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 975a746c7f46..f6d54ca7cfed 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1523,6 +1523,9 @@ struct bpf_subprog_info {
 	struct bpf_iarray *jt; /* jump table shared by all gotox of this subprogram */
 	u32 deepest_insn; /* the insn that set stack_depth */
 	u32 first_exit; /* see bpf_flow_exit() */
+	u32 main; /* 1 + index in env->mains, 0 if it's not a main prog */
+	u8 prologue_len;
+	bool has_epilogue: 1;
 	u16 stack_depth; /* max. stack depth used by this function */
 	u16 stack_extra;
 	u16 arena_stack_depth; /* size of the frame in the stack in arena */
@@ -1547,7 +1550,7 @@ struct bpf_subprog_info {
 	bool might_throw: 1; /* it calls bpf_throw(), or what it calls does, see may_not_return() */
 	/*
 	 * It has an unwind_exit, or a landing pad of it leaves with one, see
-	 * bpf_mark_subprogs_that_unwind(). Subprog 0 has the bit for such a site, for freplace.
+	 * bpf_mark_subprogs_that_unwind(). A main prog has the bit for such a site, for freplace.
 	 */
 	bool can_unwind: 1;
 	/* the same for cancel_exit: it has a site at which the kernel cancels it */
@@ -1581,7 +1584,7 @@ struct bpf_subprog_info {
 	bool changes_pkt_data: 1;
 	bool might_sleep: 1;
 	bool uses_arena_sp: 1;
-	/* a callback that takes a stack in arena, like the main program does */
+	/* the main program or a callback, it takes a stack in arena */
 	bool arena_stack_entry: 1;
 	u8 arg_slot_cnt:4;
 
@@ -1737,6 +1740,11 @@ static inline u32 bpf_stack_depth_of_prog(const struct bpf_subprog_info *sub)
 	return sub->stack_depth - sub->hidden_words * BPF_REG_SIZE;
 }
 
+struct bpf_main_prog {
+	struct bpf_prog *prog;
+	u32 subprog; /* until dead code is removed */
+};
+
 static inline u16 bpf_in_stack_arg_cnt(const struct bpf_subprog_info *sub)
 {
 	if (sub->stack_args_from_code)
@@ -1885,6 +1893,8 @@ struct bpf_verifier_env {
 	struct bpf_prog *prog;		/* eBPF program being verified */
 	const struct bpf_verifier_ops *ops;
 	struct module *attach_btf_mod;	/* The owner module of prog->aux->attach_btf */
+	struct bpf_main_prog *mains;
+	u32 main_cnt;
 	struct bpf_verifier_stack_elem *head; /* stack of verifier states to be processed */
 	bool strict_alignment;		/* perform strict pointer alignment checks */
 	bool test_reg_invariants;	/* fail verification on register invariants violations */
@@ -2437,7 +2447,7 @@ static inline bool bpf_pad_rethrows(const struct bpf_verifier_env *env, int subp
 {
 	const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
 
-	return kind == BPF_SITE_CALL && subprog && !sub->is_exception_cb && sub->bail_unwinds;
+	return kind == BPF_SITE_CALL && !sub->main && !sub->is_exception_cb && sub->bail_unwinds;
 }
 
 /*
@@ -2472,7 +2482,9 @@ static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, int su
 static inline bool bpf_pad_cancel_exits(const struct bpf_verifier_env *env, int subprog,
 					enum bpf_site_kind kind)
 {
-	return bpf_site_is_cancel(kind) && subprog && env->subprog_info[subprog].bail_unwinds;
+	const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+
+	return bpf_site_is_cancel(kind) && !sub->main && sub->bail_unwinds;
 }
 
 /* The register that has the value when the landing pad of a site of @kind is entered */
@@ -2863,6 +2875,16 @@ bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id);
 int bpf_iter_slots_valid_init(const struct bpf_func_state *state, int spi, const struct btf *btf,
 			      u32 btf_id, int nr_slots);
 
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
index 104f936e28f4..3597ba1b5594 100644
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
index 1d5a5782835d..cac1ed2f8331 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -189,7 +189,7 @@ static bool selects_path_again(struct bpf_verifier_env *env, int idx)
 
 	if (env->insn_aux_data[idx].calls_callback)
 		return true;
-	if (idx < env->subprog_info[1].start && bpf_loop_at_index(env, idx) < 0)
+	if (bpf_find_containing_subprog(env, idx)->main && bpf_loop_at_index(env, idx) < 0)
 		return false;
 	return bpf_insn_is_cond_jump(insn->code) || insn_is_gotox(insn) ||
 	       (bpf_calls_function(env, idx) && !bpf_pseudo_call(insn));
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 7a913f5b5df6..fd297b475576 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -633,7 +633,7 @@ static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_pl
 	int n = 0;
 
 	n += bpf_pad_insns(env, plan, s, buf + n, aux + n);
-	if (!s && cb) {
+	if (bpf_subprog_is_main(env, s) && cb) {
 		bool cancels = bpf_subprog_cancels(&env->subprog_info[cb]);
 
 		buf[n++] = BPF_CALL_REL(0);
@@ -715,7 +715,8 @@ int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 		for (k = 0; k < env->subprog_cnt; k++) {
 			s = env->subprog_topo_order[k];
 			sub = &env->subprog_info[s];
-			if ((sub->can_unwind && sub->can_cancel) || (s && !sub->bail_unwinds))
+			if ((sub->can_unwind && sub->can_cancel) ||
+			    (!sub->main && !sub->bail_unwinds))
 				continue;
 			unwinds = sub->can_unwind;
 			cancels = sub->can_cancel;
@@ -1490,16 +1491,18 @@ static struct bpf_insn *emit_arena_stack_percpu(struct bpf_verifier_env *env,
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
@@ -1508,18 +1511,18 @@ static int insert_arena_stack_get(struct bpf_verifier_env *env, int s)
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
@@ -1577,7 +1580,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 			if (subprogs[cur].arena_stack_depth)
 				*patch++ = BPF_ALU32_IMM(BPF_ADD, BPF_REG_ARENA_SP,
 							 -(int)subprogs[cur].arena_stack_depth);
-			if (!cur || subprogs[cur].arena_stack_entry) {
+			if (subprogs[cur].arena_stack_entry) {
 				/*
 				 * r1-r5 are free, except R2 before cancel_exit: it is 0 there, see
 				 * bpf_pad_insns(), and stays 0 on both paths.
@@ -1607,7 +1610,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 				return PTR_ERR(insn);
 		}
 		/* Not before the insn is rewritten: the list takes a copy of it. */
-		if (subprogs[cur].start == i && (!cur || subprogs[cur].arena_stack_entry)) {
+		if (subprogs[cur].start == i && subprogs[cur].arena_stack_entry) {
 			err = insert_arena_stack_get(env, cur);
 			if (err)
 				return err;
@@ -1786,35 +1789,31 @@ static int arena_member_fixup(struct bpf_verifier_env *env, int idx, struct bpf_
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
@@ -1827,28 +1826,49 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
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
@@ -1861,11 +1881,21 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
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
@@ -1930,8 +1960,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 				return PTR_ERR(insn);
 			continue;
 		} else if (insn->code == (BPF_JMP | BPF_EXIT) &&
-			   epilogue_cnt &&
-			   i < subprogs[1].start) {
+			   epilogue_cnt) {
 			/* Generate epilogue for the main prog */
 			if (epilogue_idx) {
 				/* jump back to the earlier generated epilogue */
@@ -2575,7 +2604,7 @@ int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 				    "cancel_goto at insn %d follows no call", i))
 			return -EFAULT;
 		if (bpf_is_cancel_exit(insn) &&
-		    verifier_bug_if(i < env->subprog_info[1].start, env,
+		    verifier_bug_if(bpf_find_containing_subprog(env, i)->main, env,
 				    "cancel_exit at insn %d of the main program", i))
 			return -EFAULT;
 		if (env->insn_aux_data[i].unwind_goto_follows && can_have_unwind_goto(insn) &&
@@ -3706,7 +3735,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	for (i = 0; i < env->subprog_cnt; i++) {
 		int stack_slots = subprogs[i].stack_extra / 8;
 		/* an invocation begins, see bpf_timed_may_goto_save() for async callbacks */
-		bool main_prog = tmg && !i;
+		bool main_prog = tmg && subprogs[i].main;
 		/* only a helper calls it, in a loop that ends when it returns 1 */
 		bool loop_cb = tmg && i && subprogs[i].is_loop_cb && !subprogs[i].is_called &&
 			       !subprogs[i].is_other_cb && !subprogs[i].is_async_cb;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 7ff259811a62..70a972716385 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2315,7 +2315,7 @@ static bool pad_reports(const struct bpf_verifier_env *env, int subprog)
 
 	if (!st_ops || !st_ops->cancelled || sub->is_exception_cb)
 		return false;
-	return !subprog || (sub->is_async_cb && !sub->bail_unwinds);
+	return sub->main || (sub->is_async_cb && !sub->bail_unwinds);
 }
 
 /*
@@ -2354,7 +2354,7 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	int class, i, n = 0;
 
 	/* the main program hands the value to the exception callback */
-	if (!subprog && env->exception_callback_subprog)
+	if (bpf_subprog_is_main(env, subprog) && env->exception_callback_subprog)
 		dst = BPF_REG_1;
 	if (plan_saves_value(env, plan, subprog)) {
 		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, src, value_off);
@@ -2573,7 +2573,7 @@ static int sites_of_subprogs(struct bpf_verifier_env *env)
 
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
-		sub->left_at = sub->can_unwind && s ? LEFT_AT_UNWIND_EXIT : 0;
+		sub->left_at = sub->can_unwind && !sub->main ? LEFT_AT_UNWIND_EXIT : 0;
 	}
 	do {
 		changed = false;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index f090a7ab72ba..2bff30bb3669 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2958,7 +2958,7 @@ BTF_ID_LIST_GLOBAL_SINGLE(bpf_multi_func_btf_id, func, bpf_multi_func)
 /* last field in 'union bpf_attr' used by this command */
 #define BPF_PROG_LOAD_LAST_FIELD keyring_id
 
-static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_attr *attr_log)
+static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr)
 {
 	enum bpf_prog_type type = attr->prog_type;
 	struct bpf_prog *prog, *dst_prog = NULL;
@@ -2969,9 +2969,6 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	char license[128];
 	bool multi_func;
 
-	if (CHECK_ATTR(BPF_PROG_LOAD))
-		return -EINVAL;
-
 	if (attr->prog_flags & ~(BPF_F_STRICT_ALIGNMENT |
 				 BPF_F_ANY_ALIGNMENT |
 				 BPF_F_TEST_STATE_FREQ |
@@ -2981,14 +2978,14 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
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
@@ -3181,6 +3178,30 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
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
@@ -3226,15 +3247,6 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	 */
 	__bpf_prog_put_noref(prog, prog->aux->func_cnt);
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
index 8021afe783b6..b753d6c7a00b 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -459,7 +459,7 @@ static int bpf_compute_subprog_ret_regs(struct bpf_verifier_env *env)
 	 */
 	for (subprog = 1; subprog < env->subprog_cnt; subprog++) {
 		type = subprog_ret_type(env, subprog);
-		if (!type || btf_type_is_void(type))
+		if (!type || btf_type_is_void(type) || bpf_subprog_is_main(env, subprog))
 			continue;
 		if (verifier_bug_if(IS_ERR(btf_resolve_size(btf, type, &size)), env,
 				    "cannot size return type of subprog %d", subprog))
@@ -3240,6 +3240,11 @@ static int add_subprogs(struct bpf_verifier_env *env)
 	 */
 	subprog[cnt].start = insn_cnt;
 
+	env->mains = kvzalloc_objs(*env->mains, 1, BPF_VERIFIER_GFP);
+	if (!env->mains)
+		return -ENOMEM;
+	subprog[0].main = env->main_cnt = 1;
+
 	if (ex_cb_insn) {
 		env->exception_callback_subprog = bpf_find_subprog(env, ex_cb_insn);
 		mark_subprog_exc_cb(env, env->exception_callback_subprog);
@@ -5761,7 +5766,7 @@ static int build_call_graph(struct bpf_verifier_env *env, struct bpf_call_graph
 	bpf_call_graph_sort(cg, 0);
 
 	for (s = 0; s < cnt; s++)
-		if (!s || si[s].is_async_cb)
+		if (si[s].main || si[s].is_async_cb)
 			cg->marks[s] = CG_LIVE;
 	bpf_call_graph_mark_callees(cg, CG_LIVE);
 	for_each_marked_subprog(cg, s, CG_LIVE)
@@ -5953,6 +5958,10 @@ static void mark_arena_stack_entries(struct bpf_verifier_env *env, struct bpf_ca
 	bpf_call_graph_mark_callers(cg, CG_ARENA_SP, CG_CB);
 	for_each_marked_subprog(cg, s, CG_CB)
 		env->subprog_info[s].arena_stack_entry = cg->marks[s] & CG_ARENA_SP;
+	for (s = 0; s < env->subprog_cnt; s++)
+		if (bpf_subprog_is_main(env, s))
+			env->subprog_info[s].arena_stack_entry =
+				env->main_cnt == 1 || (cg->marks[s] & CG_ARENA_SP);
 }
 
 /* temporary state used for call frame depth calculation */
@@ -6244,7 +6253,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				 * The first insns of the main prog are for the kernel. A call from
 				 * an async callback is on no cycle.
 				 */
-				if (!j && bpf_pseudo_call(&insn[i])) {
+				if (si[j].main && bpf_pseudo_call(&insn[i])) {
 					verbose(env, "recursive call of the main program\n");
 					err = -EINVAL;
 					goto out;
@@ -6296,7 +6305,8 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	 */
 	for (s = 0; s < cnt; s++) {
 		si[s].bail_unwinds = si[s].can_unwind ||
-				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
+				     (!si[s].main && env->prog->jit_requested &&
+				      bpf_jit_supports_unwind() &&
 				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
 				      (cg.marks[s] & CALLED));
 		si[s].bail_unwinds_at_first = si[s].bail_unwinds;
@@ -6316,7 +6326,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 		if (!bpf_call_graph_recursive(&cg, s))
 			continue;
 		err = -EINVAL;
-		if (!s) {
+		if (si[s].main) {
 			verbose(env, "recursive call of the main program\n");
 			break;
 		}
@@ -12538,7 +12548,8 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		 * while it is verified.
 		 */
 		if (!env->subprog_info[subprog].changes_pkt_data &&
-		    (state->frame[0]->subprogno || holds_pkt_pointers(env)))
+		    (!bpf_subprog_is_main(env, state->frame[0]->subprogno) ||
+		     holds_pkt_pointers(env)))
 			sub_aux->called_with_pkt_ptrs = true;
 
 		/*
@@ -13345,11 +13356,11 @@ static bool st_ops_returns_ptr(const struct bpf_prog *prog)
 }
 
 /* What leaves frame 0 gets to the caller of the program */
-static bool returns_to_kernel(const struct bpf_verifier_state *state)
+static bool returns_to_kernel(const struct bpf_verifier_env *env)
 {
-	const struct bpf_func_state *frame = state->frame[0];
+	const struct bpf_func_state *frame = env->cur_state->frame[0];
 
-	return !frame->subprogno || frame->in_exception_callback_fn;
+	return bpf_subprog_is_main(env, frame->subprogno) || frame->in_exception_callback_fn;
 }
 
 static int check_reference_leak(struct bpf_verifier_env *env)
@@ -13370,7 +13381,7 @@ static int check_reference_leak(struct bpf_verifier_env *env)
 		 */
 		if (reg->id == state->refs[i].id &&
 		    env->prog->insnsi[env->insn_idx].code == (BPF_JMP | BPF_EXIT) &&
-		    st_ops_returns_ptr(env->prog) && returns_to_kernel(state))
+		    st_ops_returns_ptr(env->prog) && returns_to_kernel(env))
 			continue;
 		verbose(env, "Unreleased reference id=%d alloc_insn=%d\n",
 			state->refs[i].id, state->refs[i].insn_idx);
@@ -14142,7 +14153,7 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 		}
 		/* It can return a reference. The caller of a subprog takes r0 for a scalar. */
 		if (st_ops_returns_ptr(env->prog) &&
-		    (env->cur_state->curframe || !returns_to_kernel(env->cur_state))) {
+		    (env->cur_state->curframe || !returns_to_kernel(env))) {
 			verbose(env, "tail_call in a subprog would lead to reference leak\n");
 			return -EINVAL;
 		}
@@ -16200,6 +16211,8 @@ static void prepare_subprog_args(struct bpf_verifier_env *env)
 
 	for (i = 1; i < env->subprog_cnt; i++) {
 		sub = &env->subprog_info[i];
+		if (sub->main)
+			continue;
 		if (!try_btf_prepare_func_args(env, i) && bpf_subprog_is_global(env, i))
 			/* Keep all argument registers live if the prototype is unavailable. */
 			sub->arg_slot_cnt = MAX_BPF_FUNC_REG_ARGS;
@@ -20327,7 +20340,7 @@ static int check_ld_imm(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		 * to hold a real function address. Assume that no usable program
 		 * combines e.g. main and timer callback and just reject here.
 		 */
-		if (subprogno == 0) {
+		if (bpf_subprog_is_main(env, subprogno)) {
 			verbose(env, "callback function cannot be the main program\n");
 			return -EINVAL;
 		}
@@ -21289,7 +21302,7 @@ static int process_bpf_exit_full(struct bpf_verifier_env *env, bool *do_print_st
 	 * Exit from async callback implies return code restrictions
 	 * that depend on async scheduling mechanism.
 	 */
-	if (cur_frame->subprogno &&
+	if (!bpf_subprog_is_main(env, cur_frame->subprogno) &&
 	    !cur_frame->in_async_callback_fn &&
 	    !cur_frame->in_exception_callback_fn)
 		err = check_global_subprog_return_code(env);
@@ -22195,13 +22208,13 @@ int bpf_cancelled_retval(struct bpf_verifier_env *env)
  * The kernel called the current frame of @st, or it is the main program of an extension or the
  * exception callback. The program ends when this frame leaves.
  */
-static bool frame_is_top(const struct bpf_verifier_state *st)
+static bool frame_is_top(const struct bpf_verifier_env *env, const struct bpf_verifier_state *st)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 
 	if (st->curframe)
 		return false;
-	return !frame->subprogno || frame->in_async_callback_fn ||
+	return bpf_subprog_is_main(env, frame->subprogno) || frame->in_async_callback_fn ||
 	       frame->in_exception_callback_fn;
 }
 
@@ -22236,7 +22249,7 @@ static enum bpf_pad_conflict frame_cannot_unwind(struct bpf_verifier_env *env,
 	/* A landing pad has no nospec barrier, so only a loader with CAP_PERFMON gets one. */
 	if (!bpf_may_unwind(env))
 		return BPF_CONFLICT_NO_PERFMON;
-	if (!frame_is_top(st) && !sub->bail_unwinds)
+	if (!frame_is_top(env, st) && !sub->bail_unwinds)
 		return BPF_CONFLICT_CANNOT_UNWIND;
 	return BPF_NO_CONFLICT;
 }
@@ -22256,7 +22269,7 @@ static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)
 
 	if (sub->stuck)
 		return;
-	if (!frame_cannot_unwind(env, st) && (!caller->stuck || frame_is_top(st))) {
+	if (!frame_cannot_unwind(env, st) && (!caller->stuck || frame_is_top(env, st))) {
 		caller->made_calls = true;
 		return;
 	}
@@ -22289,8 +22302,8 @@ static int guess_loop_guard(struct bpf_verifier_env *env, struct bpf_loop *loop)
 {
 	const struct bpf_verifier_state *st = env->cur_state;
 
-	if (env->path_sensitive || bpf_prog_is_offloaded(env->prog->aux) || !frame_is_top(st) ||
-	    frame_holds_resources(st) || frame_cannot_unwind(env, st)) {
+	if (env->path_sensitive || bpf_prog_is_offloaded(env->prog->aux) ||
+	    !frame_is_top(env, st) || frame_holds_resources(st) || frame_cannot_unwind(env, st)) {
 		loop->this_pass.no_guard_edges = true;
 		return 0;
 	}
@@ -22338,7 +22351,7 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	 * The state on that edge leaves the function and never gets to the code after the loop.
 	 * So the state that stays carries the loop as a suspect for errors in that code.
 	 */
-	if (!err && env->head && !frame_is_top(env->cur_state))
+	if (!err && env->head && !frame_is_top(env, env->cur_state))
 		env->cur_state->suspect_loops |= loop->suspect_bit;
 	return err;
 }
@@ -22636,7 +22649,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	}
 
 	st->unwound = 0;
-	if (sub->bail_unwinds && !frame_is_top(st))
+	if (sub->bail_unwinds && !frame_is_top(env, st))
 		st->unwound = bpf_unwound_mark(kernel, false);
 	/*
 	 * The callers of a global subprog were verified before it. Mark them, and start the pass
@@ -22668,7 +22681,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			!st->unwound ? "exit" : kernel ? "cancel_exit" : "unwind_exit",
 			frame->subprogno);
-	if (frame_is_top(st)) {
+	if (frame_is_top(env, st)) {
 		err = PROCESS_BPF_EXIT;
 	} else if (!st->curframe && st->instance_id) {
 		/*
@@ -24439,7 +24452,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	state->last_insn_idx = -1;
 
 	regs = state->frame[state->curframe]->regs;
-	if (subprog || env->prog->type == BPF_PROG_TYPE_EXT) {
+	if (!sub->main || env->prog->type == BPF_PROG_TYPE_EXT) {
 		const char *sub_name = bpf_subprog_name(env, subprog);
 		struct bpf_subprog_arg_info *arg;
 		struct bpf_reg_state *reg;
@@ -24531,11 +24544,11 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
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
@@ -24546,7 +24559,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	}
 
 	/* Acquire references for struct_ops program arguments tagged with "__ref" */
-	if (!subprog && env->prog->type == BPF_PROG_TYPE_STRUCT_OPS) {
+	if (sub->main && env->prog->type == BPF_PROG_TYPE_STRUCT_OPS) {
 		for (i = 0; i < aux->ctx_arg_info_size; i++) {
 			ret = aux->ctx_arg_info[i].refcounted ? acquire_reference(env, 0, 0) : 0;
 			if (ret < 0)
@@ -24799,7 +24812,7 @@ static int check_after_pass(struct bpf_verifier_env *env)
 		return err;
 	for (i = 0; i < env->subprog_cnt; i++, sub++) {
 		/* the caller would get r12 of the callee back */
-		if (env->uses_arena_sp && (!i || sub->arena_stack_entry) && sub->is_called) {
+		if (env->uses_arena_sp && (sub->main || sub->arena_stack_entry) && sub->is_called) {
 			verbose(env, "%s() uses R%d and is both called and a callback\n",
 				bpf_subprog_name(env, i), BPF_REG_ARENA_SP);
 			return -EINVAL;
@@ -25339,7 +25352,7 @@ static void add_insns_of_callees(struct bpf_verifier_env *env)
 	/* callees first */
 	for (i = 0; i < env->subprog_cnt; i++) {
 		s = env->subprog_topo_order[i];
-		if (!s || bpf_subprog_is_global(env, s))
+		if (si[s].main || bpf_subprog_is_global(env, s))
 			continue;
 		for (j = si[s].start; j < si[s + 1].start; j++) {
 			if (!bpf_pseudo_call(&insn[j]))
@@ -25368,7 +25381,7 @@ static void print_verification_stats(struct bpf_verifier_env *env)
 
 			if (!name || !name[0])
 				name = "<unknown>";
-			kind = i == 0 ? "main" :
+			kind = bpf_subprog_is_main(env, i) ? "main" :
 			       bpf_subprog_is_global(env, i) ? "global" : "static";
 			verbose(env, "subprog %d (%s) %s insns_self %d insns_total %d stack %d\n",
 				i, name, kind, env->subprog_info[i].insns_self,
@@ -27568,6 +27581,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	kvfree(env->idoms);
 	kvfree(env->subprog_info);
 	kvfree(env->subprog_topo_order);
+	kvfree(env->mains);
 	kvfree(env);
 	return ret;
 }
-- 
2.55.0

