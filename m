Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246880;
	b=aiQ7Sjh+BlZgKEB+1Ot6cBYxAm3oZu8HrORd3d7TM3JnON4TZHQZDZubP2vkCjcx5OLE
	 R93+0y4tjotnr6xwu/kOTGnhpjcWgtcooc9gbf8qm9yE10J4RJhBXIaoz7GPt549C4qLZ
	 C+Xeud+2XcR5l2PF5+lC6wPlMBe48dScoqUKqXNHbPxIXN6YCYyr0mXT2O3oyD6QWcrmG
	 xQJm7O63foW8HBw7/N4ddGaotvALam323q7S629vtNee5YNztd2Rou9CI8HndaK7NYVqJ
	 Vp4LlmQU4VIFRtduEjLRVWQ9cnLrVtx6EnzvjSZBnE37C6hlzfxwhsksAzse3t1IBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lo+E6r/S88Abrq7oU/9mB+WwgDxN/J+rkdZrkWq/jSo=;
	b=AV9pjZXdinWX4NkFuF+MfKZLCilgnzNmqTKRZuX0HINLlfOKJ3B6NtTD8WFOUrS90zlZ
	 zcYqHp/d8GD2XZSx4KKRRd6RqYDTTP5mYUxc8nOa3xwraNhUiIsCGGHgV5O2YS+s0UxI9
	 HgsAFvD2M4Ih0J8HUz2vk+gHy+nn18D16yHvIt2d+hQJ6y1iru7WxknVaO0rJdPUR4cKi
	 4fOSgID5EhhJB59OlnX5EvKysQz1ncNiXRJ4hiV7MU+H6kQ8axMypL1D2yBHRMcOkINzJ
	 FQb5oymyoGuU3m+jnwLaldAmYWWQjpfxVVQiuge14D4aSHTMZBf4o2BNrxHZJTCx8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euTvaXZh;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE60606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euTvaXZh
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so10778359b3a.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246878; x=1796851678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lo+E6r/S88Abrq7oU/9mB+WwgDxN/J+rkdZrkWq/jSo=;
        b=euTvaXZhZWMP10AoVjAgf0y2nB1IKyBu/y0CW4WoT7rlZnWONoRI5fCOK+Mqv11eHo
         URmceVJRSTDCA+r+3nE3sSG9CVAf1YVKTLkqU5adluA2h+NY8sVPXzbPgnvAfOboBobO
         Usz8LJu5AGSNLcVPuxvtOATzTW0r3LD2Aszo5hTqlK8mDD7VoJ9V+M1fzkCdRhVrb62w
         H9MND+NgMpnGA9tWN3N8IvGK+fuaCkhv9DqxqyAyXQDJab1LgGZaMDD/pCw3IUI6jkBT
         /eJw8vSDXbzm7IPex8l818+GAOCwIgXnKxkoajTOUwitx/wQJVEAQzdJUaWGReAz1cmE
         56pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246878; x=1796851678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lo+E6r/S88Abrq7oU/9mB+WwgDxN/J+rkdZrkWq/jSo=;
        b=e/ENsmnilDoP2TGjToevWNLPnb3qIH7LLUB9RhY11TNju7OJqaFad2eZVetu5xzMss
         7j4xFwoVFJ1KMVA/sPUSZa7d8Lt8TO7tC3FZ2978efVIAtUDEnECzU15Xi4DJFjenB7I
         Ehwyp4+3upvbAg2HFfF6AnhsSlNzDIyCcWjSxyw+pla741B26hbL74CIqPyVH9CsbAZd
         Nfw03FdFXAkwIorjeX5Dhm2NAolFX3dYX68loeM9mp2Ky2xL0cJ8cZ5ADouCCpNqhoTV
         rT02IJmrMyxYTFYHDFxZ5/UZqN+2m4dkeskMyQ1tnztoUNyHz+3f8bX+zV2SlI/ldf+2
         E7tw==
X-Gm-Message-State: APuU4Z+IrmfIqyZTELXvVzBNqDkhY165Y3KYy5bZFpBU7D8mGGAlZXEq
	rGsHVdWIGq2zyNUwaZQqAS84s8/xSmcapGgMD5BLqaA3bakriyxJ2v+tClOsow==
X-Gm-Gg: AZFdTZfJPtPeQByn48wjfDG09KITlLda1kuEilm/N/DIQw465xE06ofvyhB5F4D2XrZ
	aGZ1CipZqQ3X5sdG4uyi+oxGFD9T054ESjc5mjKH2nx4wJFUiQMszu4yz0TyHcxg3zGkRjNNB21
	z04C4GyPqVlcvI/T7I5oOe/s7Du8+YLLYpbjPLFDZliJANvcs9cKZjGB3jWomxm7BUuCqGJkWfN
	jm//jeMOzbyYSXJNFm2zpiyK7JCXXzF4R1ryO4rPi+0hrv0spuehfNcCYNAMqMcuZ+PA3Nrnz4E
	KMF7qk6jfLGewX8ZUTkJnJWJK99plCOvhmJ18xeETIRZoOtqDIlsNlr2wY3krjkvA0mBRl07dSu
	DckCr0Y6gvcZCWL6+beOT5FuxH+05G+emaPB4Vy5KHWwWMrwyrjcTilRwS64Uq18EQvbDjsSuX4
	8YUbsJw84J+7siTMNXGmt3HN9MPCAagSQB8fxOlEMaNiE7rD7smhw60sDYkoK3eMyAVElPajCTF
	gUHZv4q4oq0akEK04VagnYXXYyWLK+lbKIhh0WPUMGNq1GVK7WaSzPU70E1Rbfgc6zirKyr6iIj
	/B4MB5eWJcPX2ADwrzJKBiliy6sl/2umc6YtNY7F5EN3JvQj0n/rq7D9Gl/Mb5/Vj7EJ3j+f7kD
	PCdStSKgYQ1ErMWrLT+JfzvqOn3UjXUDU5kCI+cBWWTF2QhVteKafFK1oDHS1sVLFuaQzLjAoeA
	==
X-Received: by 2002:a05:6a20:2591:b0:40d:5157:feeb with SMTP id adf61e73a8af0-40d515808d5mr16937380637.10.1796246877405;
        Wed, 02 Dec 2026 13:27:57 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm13991962a12.20.2026.12.02.13.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:27:57 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 2/7] bpf: Check many main programs in one set of insns
Date: Wed,  2 Dec 2026 21:27:38 +0000
Message-ID: <20261202212743.647706-3-alexei.starovoitov@gmail.com>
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

A scheduler or a datapath is many programs that call the same functions.
Each program gets a copy of them, so they are verified and JITed N times.
32 tc programs that call the same 65 global functions:

                insns   verified   x86-64 code     load
  copies      1056831     991295   4547452 bytes   1.60 s
  one copy      33118      31070    143034 bytes   0.12 s

One copy takes less cache. 32 pairs of tasks ping-pong over pipes on
8 cpus. To evict the scheduler from the caches each task jumps through
1 MB or 2 MB of code per message, L2 is 1 MB. For hot cache it spins as
long as 1 MB takes. run_time_ns of all struct_ops programs per round trip,
copies -> shared:

              hot cache            1 MB of code         2 MB of code
  scx_lavd    2326 -> 2332  0 %    2940 -> 2812 -4 %    10075 -> 9133 -9 %
  scx_rusty   1476 -> 1469  0 %    1741 -> 1731 -1 %     5936 -> 5530 -7 %
  scx_p2dq    2014 -> 2006  0 %    2354 -> 2308 -2 %     7054 -> 6551 -7 %

Round trips per second change from 0 % to +2.8 %, noise is 3 %.

Let a load have entries: functions that are main programs too. Each entry
is a struct bpf_prog of one function. The program that is verified is the
owner of the code:

  insns:   main | f | g | entry1 | entry2 | h
             |    ^   ^     |        |      ^
             +----+   +-----+--------+------+

All have one type, attach type and flags. For struct_ops it's one struct
and any member, sleepable or not. Each main program has passes of its own,
while env->prog answers for its attach point, see enter_main(). What it
calls is checked like this:

  static function                          for each main program
  global function of struct_ops, kprobe..  for each main program
  global function of tc, XDP..             once

Main programs of a type that converts ctx access are the same to a global
function. For other types the ctx, the kfuncs and the valid results depend
on the attach point. A helper has to have one proto for all.

The private stack has one frame of a function, and main programs can run
on top of each other, so they use the kernel stack. They have one cgroup
storage and one count of may_goto, each of them resets it at entry.
When one has percpu_state all have it.

Each main program has the full limit on cost, as its copy would have.

An insn has one rewrite, so programs that are valid on their own can be
rejected together. A main program that is proven is not checked again.
So reject the load when a loop needs may_goto for one program, and another
one did not take its edges.

Not supported: tracing, LSM, extension and device bound programs, tail
calls, exclusive maps, callx through a table in a map, tstamp_type, writes
to pt_regs, exception callbacks, bpf_tcp_ops_set_rcvlowat(), a signature
on the load itself. A signed loader can load programs with entries.
The next patches take care of landing pads and add the UAPI.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h          |  11 +-
 include/linux/bpf_verifier.h |  18 +-
 kernel/bpf/cfg.c             |   8 +-
 kernel/bpf/failing_path.c    |   4 +-
 kernel/bpf/fixups.c          |   7 +-
 kernel/bpf/flow.c            |  48 ++++-
 kernel/bpf/precision.c       |   2 +
 kernel/bpf/verifier.c        | 394 ++++++++++++++++++++++++++++++++---
 net/ipv4/bpf_tcp_ops.c       |   3 +-
 9 files changed, 452 insertions(+), 43 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9eccf86ea6e7..28280e2db1e6 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1811,8 +1811,9 @@ struct bpf_func_info_aux {
 	bool ret_reg_pair;
 	/* The code of a static function loads stack arguments */
 	bool stack_args;
-	bool called[BPF_FUNC_CTX_CNT];
-	bool verified[BPF_FUNC_CTX_CNT];
+	/* by and for which main prog, see subprog_caller() */
+	u32 called[BPF_FUNC_CTX_CNT];
+	u32 verified[BPF_FUNC_CTX_CNT];
 	bool called_with_pkt_ptrs;
 	/* what the callers of a global function are checked against */
 	struct bpf_subprog_arg_info args[MAX_BPF_FUNC_REG_ARGS];
@@ -1919,6 +1920,8 @@ struct bpf_prog_aux {
 	u32 exception_callback_subprog; /* index in func[], 0 if there is none */
 	u32 func_idx; /* 0 for non-func prog, the index in func array for func prog */
 	u32 subprog_start;
+	u32 entry_cnt; /* main progs whose code it has, see struct bpf_prog_entry */
+	struct bpf_prog **entries; /* while they are loaded */
 	/*
 	 * Up to recursion_detected: where the prog is attached, all that check_attach_btf_id()
 	 * writes for types that can have entries. Each entry has its own, see enter_main().
@@ -1982,6 +1985,8 @@ struct bpf_prog_aux {
 	bool in_recursion;
 	/* has insns that work with the arena base, see bpf_prog_has_arena_insns() */
 	bool uses_arena_insns;
+	/* one of the entries of main_prog_aux, or the func that has its code */
+	bool is_entry;
 	struct {
 		s32 keyring_serial;
 		u8 keyring_type;
@@ -4574,7 +4579,7 @@ static inline gfp_t bpf_memcg_flags(gfp_t flags)
 
 static inline bool bpf_is_subprog(const struct bpf_prog *prog)
 {
-	return prog->aux->func_idx != 0;
+	return prog->aux->func_idx != 0 && !prog->aux->is_entry;
 }
 
 const struct bpf_line_info *bpf_find_linfo(const struct bpf_prog *prog, u32 insn_off);
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f6d54ca7cfed..e0eb2cce3180 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1223,7 +1223,7 @@ struct bpf_loop {
 	/* insns in the loop, nested loops included */
 	u32 nr_insns;
 
-	/* What one pass gives to the next pass */
+	/* What one pass gives to the next pass. Up to @steps: see flow_reset_loop() */
 	struct_group_tagged(bpf_loop_precision, precision,
 	u32 peel_cnt;		/* trips before the leftover */
 	/* while bpf_loop_per_pass.cost is not above @budget: */
@@ -1324,6 +1324,8 @@ struct bpf_insn_aux_data {
 	u64 cast_arena:1; /* addr_space_cast of an address in arena */
 	u64 cast_mov:1; /* addr_space_cast of a pointer that is not in arena, it's a move */
 	u64 loop_guard:1; /* may_goto is added in front of this instruction */
+	u64 needs_guard:1; /* these two: of the loop header, see bpf_flow_note_guards() */
+	u64 no_guard_edges:1;
 	u64 speculative_first:1; /* a speculative state came to it first */
 	u64 call_recorded:1; /* see record_call_fixup() */
 	u64 pessimized:1; /* see bpf_partition_for_pessimized() */
@@ -1526,6 +1528,9 @@ struct bpf_subprog_info {
 	u32 main; /* 1 + index in env->mains, 0 if it's not a main prog */
 	u8 prologue_len;
 	bool has_epilogue: 1;
+	/* what a main prog asks of the place where it is attached */
+	u32 max_ctx_offset;
+	u32 max_tp_access;
 	u16 stack_depth; /* max. stack depth used by this function */
 	u16 stack_extra;
 	u16 arena_stack_depth; /* size of the frame in the stack in arena */
@@ -1740,6 +1745,7 @@ static inline u32 bpf_stack_depth_of_prog(const struct bpf_subprog_info *sub)
 	return sub->stack_depth - sub->hidden_words * BPF_REG_SIZE;
 }
 
+/* An entry of env->prog, which is attached like the first one, but see enter_main() */
 struct bpf_main_prog {
 	struct bpf_prog *prog;
 	u32 subprog; /* until dead code is removed */
@@ -1894,7 +1900,7 @@ struct bpf_verifier_env {
 	const struct bpf_verifier_ops *ops;
 	struct module *attach_btf_mod;	/* The owner module of prog->aux->attach_btf */
 	struct bpf_main_prog *mains;
-	u32 main_cnt;
+	u32 main_cnt, cur_main;
 	struct bpf_verifier_stack_elem *head; /* stack of verifier states to be processed */
 	bool strict_alignment;		/* perform strict pointer alignment checks */
 	bool test_reg_invariants;	/* fail verification on register invariants violations */
@@ -1923,6 +1929,7 @@ struct bpf_verifier_env {
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
 	u32 failing_path_max_trips;	/* see failing_path_trip() */
 	u32 pass;			/* number of the pass, see do_check_all() */
+	u32 pass_main;			/* the main prog that it checks */
 	struct bpf_precision *precision;
 	u64 cost, mem;			/* see bpf_check_limits() */
 	u64 max_cost, max_mem;
@@ -1952,6 +1959,7 @@ struct bpf_verifier_env {
 	bool calls_joined;		/* see flow_may_add_instance() */
 	bool extra_values;		/* a state can have constants that no run has */
 	bool new_linear_xreg;		/* see bpf_same_insns_unproven() */
+	/* from here on: of all main progs */
 	bool seen_direct_write;
 	/* a register may point to the stack and is not PTR_TO_STACK, see bpf_reg_state::buf */
 	bool seen_stack_slice;
@@ -2014,7 +2022,8 @@ struct bpf_verifier_env {
 		u32 callee;
 		u32 next;	/* 1 + the next edge of the caller, 0 if none */
 	} *callx_edges;
-	struct bpf_index callx_index;
+	u32 callx_cnt;
+	struct bpf_index callx_index;	/* of the pass */
 	struct bpf_idmap idmap_scratch;
 	struct bpf_pkt_pair *pkt_pairs;	/* of the two states that are compared or joined */
 	u32 pkt_pair_cnt, pkt_pair_cap;
@@ -2414,6 +2423,8 @@ int bpf_flow_exit(struct bpf_verifier_env *env, struct bpf_verifier_state *st, i
 void bpf_flow_next_is_no_bound(struct bpf_verifier_env *env, int insn_idx, int h);
 bool bpf_flow_loops_lost_bound(struct bpf_verifier_env *env);
 void bpf_flow_new_pass(struct bpf_verifier_env *env);
+void bpf_flow_new_main(struct bpf_verifier_env *env);
+void bpf_flow_note_guards(struct bpf_verifier_env *env);
 void bpf_flow_drop_guards(struct bpf_verifier_env *env);
 bool bpf_flow_guard_is_guess(struct bpf_verifier_env *env, int idx);
 int bpf_flow_place_guards(struct bpf_verifier_env *env);
@@ -2880,6 +2891,7 @@ static inline bool bpf_subprog_is_main(const struct bpf_verifier_env *env, int s
 	return env->subprog_info[subprog].main;
 }
 
+/* Not for the main pass, see enter_main() */
 static inline struct bpf_prog *bpf_subprog_main_prog(struct bpf_verifier_env *env, int subprog)
 {
 	return env->main_cnt > 1 ? env->mains[env->subprog_info[subprog].main - 1].prog : env->prog;
diff --git a/kernel/bpf/cfg.c b/kernel/bpf/cfg.c
index 71ec6063dce6..123afe96e329 100644
--- a/kernel/bpf/cfg.c
+++ b/kernel/bpf/cfg.c
@@ -736,7 +736,7 @@ int bpf_check_cfg(struct bpf_verifier_env *env)
 	int insn_cnt = env->prog->len;
 	int *insn_stack, *insn_state;
 	int i, root, ret = 0;
-	u32 ptr = 0;
+	u32 ptr = 0, main = 1;
 
 	insn_state = env->cfg.insn_state = kvzalloc_objs(int, insn_cnt,
 							 BPF_VERIFIER_GFP);
@@ -786,6 +786,12 @@ int bpf_check_cfg(struct bpf_verifier_env *env)
 	if (insn_state[root] != EXPLORED)
 		goto walk_cfg;
 
+	while (main < env->main_cnt) {
+		root = env->subprog_info[env->mains[main++].subprog].start;
+		if (insn_state[root] != EXPLORED)
+			goto walk_cfg;
+	}
+
 	/* callx can call what the maps point to */
 	while (ptr < env->func_ptr_cnt) {
 		root = env->func_ptrs[ptr++].xlated_off;
diff --git a/kernel/bpf/failing_path.c b/kernel/bpf/failing_path.c
index cac1ed2f8331..aaae4711d3c3 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -114,11 +114,11 @@ static u64 hash_value(const struct bpf_reg_state *reg, u64 hash)
 	return bpf_hash64(reg, offsetof(struct bpf_reg_state, grew_once), hash);
 }
 
-/* The join_key, the values of the deps, and which of them have one sym */
+/* The main prog, the join_key, the values of the deps, and which of them have one sym */
 static u64 hash_state(struct bpf_verifier_env *env, const struct bpf_verifier_state *st)
 {
 	unsigned long all[XREG_WORDS], control_deps[XREG_WORDS];
-	u64 hash = bpf_hash_join_key(env, st);
+	u64 hash = bpf_hash64(&env->cur_main, sizeof(env->cur_main), bpf_hash_join_key(env, st));
 	const struct bpf_reg_state *reg;
 	const struct bpf_func_state *f;
 	struct bpf_reg_state tmp;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index fd297b475576..247eb6372f69 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2222,6 +2222,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	struct bpf_insn *insn;
 	void *old_bpf_func;
 	int err, num_exentries;
+	bool main;
 
 	err = bpf_prog_alloc_jited_linfo(prog);
 	if (err)
@@ -2248,6 +2249,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 			goto out_free;
 		memcpy(func[i]->insnsi, &prog->insnsi[subprog_start],
 		       len * sizeof(struct bpf_insn));
+		main = env->subprog_info[i].main;
 		func[i]->type = prog->type;
 		func[i]->len = len;
 		for (j = 0, insn = func[i]->insnsi; j < len; j++, insn++) {
@@ -2276,12 +2278,15 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 				insn[1].imm = addr >> 32;
 			}
 		}
-		if (bpf_prog_calc_tag(func[i]))
+		if (i && main)
+			memcpy(func[i]->digest, prog->digest, sizeof(prog->digest));
+		else if (bpf_prog_calc_tag(func[i]))
 			goto out_free;
 		func[i]->is_func = 1;
 		func[i]->sleepable = prog->sleepable;
 		func[i]->blinded = prog->blinded;
 		func[i]->aux->func_idx = i;
+		func[i]->aux->is_entry = i && main;
 		/* Below members will be freed only at prog->aux */
 		func[i]->aux->btf = prog->aux->btf;
 		func[i]->aux->subprog_start = subprog_start;
diff --git a/kernel/bpf/flow.c b/kernel/bpf/flow.c
index d0e708a94f0a..30758913c0a0 100644
--- a/kernel/bpf/flow.c
+++ b/kernel/bpf/flow.c
@@ -412,6 +412,19 @@ void bpf_flow_new_pass(struct bpf_verifier_env *env)
 			flow_forget_loop(env, aux->loop);
 		if (aux->loop->rt_bounded)
 			aux->loop->rt_bounded = flow_loop_is_bounded(env, i);
+		aux->loop->guarded |= aux->needs_guard;
+	}
+}
+
+/* The pass has no error. Add what it found to what the main progs before this one found. */
+void bpf_flow_note_guards(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	int i;
+
+	for (i = 0; i < env->prog->len; i++, aux++) {
+		aux->needs_guard |= aux->loop && aux->loop->this_pass.needs_guard;
+		aux->no_guard_edges |= aux->loop && aux->loop->this_pass.no_guard_edges;
 	}
 }
 
@@ -424,7 +437,8 @@ void bpf_flow_drop_guards(struct bpf_verifier_env *env)
 	for (i = 0; i < env->prog->len; i++) {
 		h = bpf_loop_at_index(env, i);
 		if (h >= 0)
-			aux[i].loop_guard &= aux[h].loop->this_pass.needs_guard;
+			aux[i].loop_guard &= aux[h].needs_guard |
+					     aux[h].loop->this_pass.needs_guard;
 	}
 }
 
@@ -439,7 +453,7 @@ bool bpf_flow_guard_is_guess(struct bpf_verifier_env *env, int idx)
 {
 	int h = bpf_loop_at_index(env, idx);
 
-	return !env->path_sensitive && h >= 0 &&
+	return !env->path_sensitive && h >= 0 && !env->insn_aux_data[h].needs_guard &&
 	       !env->insn_aux_data[h].loop->this_pass.needs_guard;
 }
 
@@ -467,8 +481,6 @@ int bpf_flow_place_guards(struct bpf_verifier_env *env)
 		loop->rt_bounded = flow_loop_is_bounded(env, h);
 		/* also when it's bounded: the main pass may find that it's not */
 		flow_place_guards(env, h);
-		/* pass 0 does not know the trip count before it ends */
-		loop->guarded = !bpf_prog_is_offloaded(env->prog->aux);
 	}
 	return err;
 }
@@ -502,6 +514,34 @@ int bpf_check_limits(struct bpf_verifier_env *env)
 	return -E2BIG;
 }
 
+static void flow_reset_loop(struct bpf_verifier_env *env, struct bpf_loop *loop)
+{
+	size_t from = offsetof(struct bpf_loop, precision);
+
+	if (!loop)
+		return;
+	memset((void *)loop + from, 0, offsetof(struct bpf_loop, steps) - from);
+	loop->suspect_bit = loop->exit_trip = 0;
+	/* pass 0 does not know the trip count before it ends */
+	loop->guarded = !bpf_prog_is_offloaded(env->prog->aux);
+}
+
+/* The passes of a main prog start with no precision */
+void bpf_flow_new_main(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	int i;
+
+	env->flow->start_cnt = 0;
+	memset(&env->per_pass, 0, offsetof(struct bpf_env_per_pass, seen_direct_write));
+	for (i = 0; i < env->prog->len; i++, aux++) {
+		aux->pessimized = false;
+		flow_reset_loop(env, aux->loop);
+		flow_reset_loop(env, aux->callback_loop);
+		flow_reset_loop(env, aux->recursion_loop);
+	}
+}
+
 static struct bpf_loop *flow_new_call_loop(struct bpf_verifier_env *env, enum bpf_loop_kind kind,
 					   int header, int func)
 {
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index 0a2923505308..725de358f5ca 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -1826,6 +1826,8 @@ void bpf_precision_free(struct bpf_verifier_env *env)
 
 	if (!prec)
 		return;
+	if (prec->data_deps)
+		env->mem -= 18 * prec->words * sizeof(long) + 5 * env->prog->len * sizeof(u16);
 	kvfree(prec->func);
 	kvfree(prec->loops);
 	kvfree(prec->hops_to_err);
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index b753d6c7a00b..2c6dc44f4e74 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -408,6 +408,41 @@ bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog)
 	return aux && aux[subprog].linkage == BTF_FUNC_GLOBAL;
 }
 
+/* Not struct_group(): what a tracing prog reads from a union is not trusted */
+#define aux_fields(aux, first)	((void *)(aux) + offsetof(struct bpf_prog_aux, first))
+#define aux_fields_size(first, last) \
+	(offsetofend(struct bpf_prog_aux, last) - offsetof(struct bpf_prog_aux, first))
+
+#define attach_point(aux)	aux_fields(aux, attach_btf_id)
+#define ATTACH_POINT_SIZE	aux_fields_size(attach_btf_id, recursion_detected)
+
+static void swap_attach_point(struct bpf_verifier_env *env, struct bpf_main_prog *main)
+{
+	struct bpf_prog *a = env->prog, *b = main->prog;
+	bool sleepable = a->sleepable;
+	u8 tmp[ATTACH_POINT_SIZE];
+
+	a->sleepable = b->sleepable;
+	b->sleepable = sleepable;
+	swap(a->expected_attach_type, b->expected_attach_type);
+	memcpy(tmp, attach_point(a->aux), sizeof(tmp));
+	memcpy(attach_point(a->aux), attach_point(b->aux), sizeof(tmp));
+	memcpy(attach_point(b->aux), tmp, sizeof(tmp));
+}
+
+/*
+ * The checks of insns ask env->prog where the program is attached.
+ * Let it answer for main prog @idx. It has to be undone with @idx 0.
+ */
+static void enter_main(struct bpf_verifier_env *env, u32 idx)
+{
+	if (env->cur_main)
+		swap_attach_point(env, &env->mains[env->cur_main]);
+	env->cur_main = idx;
+	if (idx)
+		swap_attach_point(env, &env->mains[idx]);
+}
+
 static const struct btf_type *subprog_ret_type(struct bpf_verifier_env *env, int subprog)
 {
 	const struct btf_type *func, *func_proto;
@@ -3240,7 +3275,7 @@ static int add_subprogs(struct bpf_verifier_env *env)
 	 */
 	subprog[cnt].start = insn_cnt;
 
-	env->mains = kvzalloc_objs(*env->mains, 1, BPF_VERIFIER_GFP);
+	env->mains = kvzalloc_objs(*env->mains, env->prog->aux->entry_cnt ?: 1, BPF_VERIFIER_GFP);
 	if (!env->mains)
 		return -ENOMEM;
 	subprog[0].main = env->main_cnt = 1;
@@ -3257,6 +3292,65 @@ static int add_subprogs(struct bpf_verifier_env *env)
 	return 0;
 }
 
+/* func_info has been checked: it describes all subprogs */
+static int add_entries(struct bpf_verifier_env *env)
+{
+	struct bpf_prog *prog = env->prog, *entry;
+	struct bpf_prog_aux *aux = prog->aux;
+	const char *what = NULL;
+	int i, s, off;
+
+	if (!aux->entry_cnt)
+		return 0;
+	if (bpf_prog_is_dev_bound(aux))
+		what = "device bound programs";
+	else if (env->signature)
+		what = "signed programs";
+	else if (!aux->func_info)
+		what = "programs without BTF";
+	else if (!prog->jit_requested)
+		what = "programs that are not JITed";
+	else if (!bpf_jit_supports_unwind() ||
+		 (IS_ENABLED(CONFIG_X86) && !IS_ENABLED(CONFIG_UNWINDER_ORC)))
+		what = "programs for a JIT that cannot walk the stack";
+	else if (env->exception_callback_subprog)
+		what = "programs with an exception callback";
+	for (s = 0; s < env->subprog_cnt; s++)
+		if (env->subprog_info[s].has_tail_call)
+			what = "programs with tail calls";
+	for (i = 0; i < aux->entry_cnt; i++)
+		if (aux->entries[i]->type == BPF_PROG_TYPE_TRACING ||
+		    aux->entries[i]->type == BPF_PROG_TYPE_LSM ||
+		    aux->entries[i]->type == BPF_PROG_TYPE_EXT)
+			what = "tracing, LSM and extension programs";
+	if (what) {
+		verbose(env, "%s cannot have entries\n", what);
+		return -EOPNOTSUPP;
+	}
+	prog->jit_required = 1;
+
+	for (i = 0; i < aux->entry_cnt; i++) {
+		if (bpf_must_abort())
+			return -EINTR;
+		entry = aux->entries[i];
+		off = entry->aux->subprog_start;
+		s = off >= 0 && off < prog->len ? bpf_find_subprog(env, off) : -ENOENT;
+		if (s < 0 || (i && bpf_subprog_is_main(env, s))) {
+			verbose(env, "entry %s: invalid insn_off %u\n", entry->aux->name, off);
+			return -EINVAL;
+		}
+		if (entry->aux->token != aux->token) {
+			verbose(env, "entry %s: token is not that of %s\n",
+				entry->aux->name, aux->name);
+			return -EPERM;
+		}
+		env->mains[i].prog = entry;
+		env->mains[i].subprog = s;
+		env->subprog_info[s].main = env->main_cnt = i + 1;
+	}
+	return 0;
+}
+
 static int add_kfuncs(struct bpf_verifier_env *env)
 {
 	struct bpf_insn *insn = env->prog->insnsi;
@@ -3390,7 +3484,7 @@ static int check_subprogs(struct bpf_verifier_env *env)
  */
 static int record_callx_edge(struct bpf_verifier_env *env, int caller, int callee)
 {
-	u32 *first = &env->subprog_info[caller].callx_edge, cnt = env->callx_index.cnt;
+	u32 *first = &env->subprog_info[caller].callx_edge, cnt = env->callx_cnt;
 	u64 key = (u64)caller << 32 | callee;
 
 	if (bpf_index_find(&env->callx_index, key) >= 0)
@@ -3398,7 +3492,7 @@ static int record_callx_edge(struct bpf_verifier_env *env, int caller, int calle
 	if (!bpf_table_next(env->callx_edges, cnt) || bpf_index_add(&env->callx_index, key, cnt))
 		return -ENOMEM;
 	env->callx_edges[cnt] = (struct bpf_callx_edge){ callee, *first };
-	*first = cnt + 1;
+	*first = ++env->callx_cnt;
 	return 0;
 }
 
@@ -6254,7 +6348,8 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				 * an async callback is on no cycle.
 				 */
 				if (si[j].main && bpf_pseudo_call(&insn[i])) {
-					verbose(env, "recursive call of the main program\n");
+					verbose(env, "%scall of the main program\n",
+						j ? "" : "recursive ");
 					err = -EINVAL;
 					goto out;
 				}
@@ -6403,6 +6498,9 @@ static int check_max_stack_depth(struct bpf_verifier_env *env)
 	/* x86 JIT has one register for both */
 	if (env->uses_arena_sp)
 		priv_stack_mode = NO_PRIV_STACK;
+	/* it has one frame of a subprog, and main progs run on top of each other */
+	if (env->main_cnt > 1)
+		priv_stack_mode = NO_PRIV_STACK;
 
 	if (priv_stack_mode == PRIV_STACK_UNKNOWN)
 		priv_stack_mode = bpf_enable_priv_stack(env->prog);
@@ -10944,6 +11042,11 @@ static int check_map_func_compatibility(struct bpf_verifier_env *env,
 	if (!map)
 		return 0;
 
+	if (env->main_cnt > 1 && env->prog->sleepable && !map_needs_no_rcu(map)) {
+		verbose(env, "sleepable entry cannot use map '%s'\n", map->name);
+		return -EINVAL;
+	}
+
 	/*
 	 * check_map_prog_compatibility() asks the program.  That misses the
 	 * sleepable callback of another program, and an inner map.  They may
@@ -12469,6 +12572,15 @@ static int check_static_func_call(struct bpf_verifier_env *env, int subprog,
 	return 0;
 }
 
+/*
+ * Where ctx accesses are converted all main progs are the same to a global subprog.
+ * Otherwise the ctx, helpers and kfuncs depend on the attach point, so check it for each.
+ */
+static u32 subprog_caller(struct bpf_verifier_env *env)
+{
+	return 1 + (env->ops->convert_ctx_access ? 0 : env->cur_main);
+}
+
 static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			   int *insn_idx)
 {
@@ -12529,11 +12641,11 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			verbose(env, "Func#%d ('%s') is global and assumed valid.\n",
 				subprog, sub_name);
 		if (in_sleepable_context(env))
-			sub_aux->called[BPF_FUNC_CTX_SLEEPABLE] = true;
+			sub_aux->called[BPF_FUNC_CTX_SLEEPABLE] = subprog_caller(env);
 		else if (has_rcu_read_lock(env))
-			sub_aux->called[BPF_FUNC_CTX_NON_SLEEPABLE] = true;
+			sub_aux->called[BPF_FUNC_CTX_NON_SLEEPABLE] = subprog_caller(env);
 		else
-			sub_aux->called[BPF_FUNC_CTX_NO_RCU_LOCK] = true;
+			sub_aux->called[BPF_FUNC_CTX_NO_RCU_LOCK] = subprog_caller(env);
 		returns_void = subprog_returns_void(env, subprog);
 		if (env->subprog_info[subprog].changes_pkt_data)
 			clear_all_pkt_pointers(env);
@@ -13558,7 +13670,9 @@ int bpf_get_helper_proto(struct bpf_verifier_env *env, int func_id,
 	if (!env->ops->get_func_proto)
 		return -EINVAL;
 
-	*ptr = env->ops->get_func_proto(func_id, env->prog);
+	/* An insn has one proto: that of the first main prog, see enter_main() */
+	*ptr = env->ops->get_func_proto(func_id, env->cur_main ? env->mains[env->cur_main].prog :
+						 env->prog);
 	return *ptr && (*ptr)->func ? 0 : -EINVAL;
 }
 
@@ -13637,6 +13751,8 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 		return -EINVAL;
 	}
 
+	if (!err && env->cur_main && fn != env->ops->get_func_proto(func_id, env->prog))
+		err = -EINVAL;
 	if (err) {
 		verbose(env, "program of this type cannot use helper %s#%d\n",
 			func_id_name(func_id), func_id);
@@ -15954,7 +16070,9 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 	meta->func_proto = kfunc.proto;
 	meta->func_name = kfunc.name;
 
-	if (!kfunc.flags || !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog))
+	/* The analyses of the code are for all main progs. check_kfunc_call() asks for each. */
+	if (!kfunc.flags ||
+	    (env->main_cnt == 1 && !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog)))
 		return -EACCES;
 
 	meta->kfunc_flags = *kfunc.flags;
@@ -16503,6 +16621,8 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	}
 
 	err = bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta);
+	if (!err && env->main_cnt > 1 && !btf_kfunc_is_allowed(meta.btf, meta.func_id, env->prog))
+		err = -EACCES;
 	if (err == -EACCES && meta.func_name) {
 		verbose(env, "calling kernel function %s is not allowed\n", meta.func_name);
 		operation = bpf_diag_fmt(env, "kfunc %s", meta.func_name);
@@ -22327,8 +22447,10 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	if (!aux->guard_place || cur_func(env)->callback_depth)
 		return 0;
 	loop = env->insn_aux_data[bpf_loop_at_index(env, env->insn_idx)].loop;
-	if (loop->rt_bounded)
+	if (loop->rt_bounded) {
+		loop->this_pass.no_guard_edges = true;
 		return 0;
+	}
 	if (!(env->path_sensitive ? loop->infinite : loop->guarded))
 		return guess_loop_guard(env, loop);
 
@@ -23569,7 +23691,8 @@ static int check_map_prog_compatibility(struct bpf_verifier_env *env,
 		return -EINVAL;
 	}
 
-	if (prog->sleepable && !map_needs_no_rcu(map)) {
+	/* the map can be for another entry, see check_map_func_compatibility() */
+	if (prog->sleepable && !prog->aux->entry_cnt && !map_needs_no_rcu(map)) {
 		verbose(env,
 			"Sleepable programs can only use array, hash, ringbuf and local storage maps\n");
 		return -EINVAL;
@@ -23647,6 +23770,11 @@ static int check_excl_maps(struct bpf_verifier_env *env)
 	for (i = 0; i < env->used_map_cnt; i++) {
 		struct bpf_map *map = env->used_maps[i];
 
+		/* the digest doesn't say which functions are main programs */
+		if (map->excl_prog_sha && env->main_cnt > 1) {
+			verbose(env, "programs with exclusive maps cannot have entries\n");
+			return -EOPNOTSUPP;
+		}
 		if (map->excl_prog_sha &&
 		    memcmp(map->excl_prog_sha, env->prog->digest, SHA256_DIGEST_SIZE)) {
 			verbose(env, "program's hash doesn't match map's excl_prog_hash\n");
@@ -24283,6 +24411,8 @@ static int cmp_maps(const void *a, const void *b)
  *
  * The program reads the addresses of its functions from there like any other
  * data, so it has to be allowed to leak pointers.
+ *
+ * Not with entries: a number of one main program can match a function of another one.
  */
 static int resolve_func_ptrs(struct bpf_verifier_env *env)
 {
@@ -24292,7 +24422,7 @@ static int resolve_func_ptrs(struct bpf_verifier_env *env)
 	u64 addr, val;
 	u32 off;
 
-	if (!env->has_callx || !env->allow_ptr_leaks || !env->used_map_cnt)
+	if (!env->has_callx || !env->allow_ptr_leaks || !env->used_map_cnt || env->main_cnt > 1)
 		return 0;
 
 	/* with the maps in order the pointers are in order */
@@ -24544,6 +24674,8 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 		 * it's matching expected signature, and otherwise mark BTF
 		 * info for main program as unreliable
 		 */
+		if (subprog && (env->log.level & BPF_LOG_LEVEL))
+			verbose(env, "Validating entry %s() func#%d...\n", sub->name, subprog);
 		if (aux->func_info_aux && !aux->func_info_aux[subprog].unreliable) {
 			ret = btf_prepare_func_args(env, subprog);
 			if (ret || sub->arg_slot_cnt != 1 ||
@@ -24647,7 +24779,7 @@ static int do_check_subprogs(struct bpf_verifier_env *env)
 
 		sub_aux = subprog_aux(env, i);
 		for (context = 0; context < ARRAY_SIZE(sub_aux->called); context++) {
-			if (!sub_aux->called[context] || sub_aux->verified[context])
+			if (sub_aux->called[context] == sub_aux->verified[context])
 				continue;
 
 			env->insn_idx = env->subprog_info[i].start;
@@ -24660,7 +24792,7 @@ static int do_check_subprogs(struct bpf_verifier_env *env)
 					"that match its prototype\n",
 					i, bpf_subprog_name(env, i));
 
-			sub_aux->verified[context] = true;
+			sub_aux->verified[context] = sub_aux->called[context];
 			new_cnt++;
 		}
 	}
@@ -24677,12 +24809,22 @@ static int do_check_subprogs(struct bpf_verifier_env *env)
 
 static int do_check_main(struct bpf_verifier_env *env)
 {
+	struct bpf_subprog_info *sub = &env->subprog_info[env->mains[env->pass_main].subprog];
+	struct bpf_prog_aux *aux = env->prog->aux;
 	int ret;
 
-	env->insn_idx = 0;
-	ret = do_check_common(env, 0, env->prog->sleepable);
+	enter_main(env, env->pass_main);
+	env->insn_idx = sub->start;
+	ret = do_check_common(env, sub - env->subprog_info, env->prog->sleepable) ?:
+	      do_check_subprogs(env);
+	enter_main(env, 0);
+	if (env->main_cnt > 1) {
+		/* these come from insns that have the ctx */
+		swap(sub->max_ctx_offset, aux->max_ctx_offset);
+		swap(sub->max_tp_access, aux->max_tp_access);
+	}
 	if (!ret)
-		env->prog->aux->stack_depth = env->subprog_info[0].stack_depth;
+		aux->stack_depth = env->subprog_info[0].stack_depth;
 	return ret;
 }
 
@@ -24694,6 +24836,7 @@ struct bpf_snapshot {
 	struct bpf_pads_moved *pads;	/* per insn, see bpf_pads_move() */
 	struct bpf_subprog_info *subprogs;
 	struct bpf_func_info_aux *funcs;
+	size_t bytes;
 	struct bpf_prog prog;
 };
 
@@ -24751,7 +24894,7 @@ static struct bpf_snapshot *save_snapshot(struct bpf_verifier_env *env,
 				    BPF_VERIFIER_GFP);
 		if (!snapshot)
 			return NULL;
-		env->mem += insns + pads + subprogs;
+		env->mem += snapshot->bytes = insns + pads + subprogs;
 		snapshot->insns = (void *)(snapshot + 1);
 		snapshot->pads = (void *)snapshot->insns + insns;
 		memset(snapshot->pads, 0, pads);
@@ -24766,7 +24909,7 @@ static void free_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *sna
 {
 	if (!snapshot)
 		return;
-	env->mem -= bpf_pads_free_moved(snapshot->pads, env->prog->len);
+	env->mem -= snapshot->bytes + bpf_pads_free_moved(snapshot->pads, env->prog->len);
 	kvfree(snapshot);
 }
 
@@ -24807,6 +24950,11 @@ static int check_after_pass(struct bpf_verifier_env *env)
 	u16 outgoing;
 	int i, err;
 
+	if (env->main_cnt > 1 && (env->prog->tstamp_type_access || env->prog->kprobe_override ||
+				  env->prog->aux->kprobe_write_ctx)) {
+		verbose(env, "programs that read tstamp_type or change pt_regs cannot have entries\n");
+		return -EOPNOTSUPP;
+	}
 	err = check_max_stack_depth(env) ?: check_ext_takes_prologue(env);
 	if (err)
 		return err;
@@ -24916,13 +25064,11 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 	}
 	env->pass_again = false;
 	restore_snapshot(env, initial);
-	kvfree(env->callx_edges);
 	kvfree(env->callx_index.slots);
-	env->callx_edges = NULL;
 	env->callx_index = (struct bpf_index){};
 	bpf_flow_new_pass(env);
 	bpf_pads_new_round(env);
-	ret = do_check_main(env) ?: do_check_subprogs(env) ?: bpf_check_limits(env);
+	ret = do_check_main(env) ?: bpf_check_limits(env);
 	if (env->pads_late) {
 		err = settle_late_unwinds(env, initial);
 		ret = ret ?: err;
@@ -24934,6 +25080,7 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 
 static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
+	bool last = env->pass_main + 1 == env->main_cnt;
 	int ret;
 
 	if (env->pass && (env->log.level & BPF_LOG_LEVEL2))
@@ -24956,6 +25103,9 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	/* bpf_pads_settle() found what a pass has to know from its start: repeat the pass. */
 	if (!ret && pass_needs_restart(env))
 		return 0;
+	/* the call graph is checked once */
+	if (!ret && !last)
+		return 0;
 	ret = ret ?: check_after_pass(env);
 	if (ret) {
 		bpf_find_unproven_after_pass(env);
@@ -25199,7 +25349,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	}
 	env->max_mem = min(env->max_mem, env->mem + BPF_PASS_MEM_BASE +
 			   (u64)BPF_PASS_MEM_PER_INSN * env->prog->len);
-	for (;; env->pass += !env->for_log) {
+	for (env->pass = 0;; env->pass += !env->for_log) {
 		if (!env->pass || !quiet)
 			restart_log(env, &log);
 		ret = check_pass(env, initial);
@@ -25236,7 +25386,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 				break;
 			bpf_restore_precision(env);
 		} else if (!ret) {
-			bpf_flow_drop_guards(env);
+			bpf_flow_note_guards(env);
 			if (pass_needs_restart(env)) {
 				env->pass_again = true;
 				continue;
@@ -25328,14 +25478,50 @@ static int do_check_all(struct bpf_verifier_env *env)
 		restart_log(env, &log);
 	if (err && (!path_err || guess) && (limit || (env->for_log && !env->err)))
 		verbose(env, "the limit on cost or memory ended pass %u\n", env->pass);
-	if (!err && env->sleepable_async_cb)
-		mark_sleepable_async_cb(env);
 	bpf_precision_free(env);
 	free_snapshot(env, initial);
 	free_snapshot(env, good_pass);
 	return err;
 }
 
+/*
+ * A main prog that is proven is not checked again. The ones after it must not add a site that its
+ * states went past, or take away a site at which they were cancelled.
+ */
+static int check_proven_mains(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	int i;
+
+	for (i = 0; i < env->prog->len; i++) {
+		if (aux[i].needs_guard && aux[i].no_guard_edges) {
+			verbose(env, "loop at insn %d needs may_goto for some programs only\n", i);
+			return -EINVAL;
+		}
+	}
+	return 0;
+}
+
+/* Each main prog has passes of its own. They start from what the progs before it wrote. */
+static int do_check_mains(struct bpf_verifier_env *env)
+{
+	u64 cost = env->cost, max_cost = env->max_cost, max_mem = env->max_mem;
+	int err = 0;
+
+	for (; env->pass_main < env->main_cnt && !err; env->pass_main++) {
+		env->cost = cost;
+		env->max_cost = max_cost;
+		env->max_mem = max_mem;
+		bpf_flow_new_main(env);
+		err = do_check_all(env);
+		if (!err && env->main_cnt > 1)
+			err = check_proven_mains(env);
+	}
+	if (!err && env->sleepable_async_cb)
+		mark_sleepable_async_cb(env);
+	return err;
+}
+
 /*
  * What it took to verify a static subprog on its own is not in insns_total of its callers.
  * Add it, once per caller. The main prog and global subprogs have all of it already.
@@ -25936,6 +26122,15 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 				BPF_REG_ARENA_SP);
 			return -EOPNOTSUPP;
 		}
+		if (aux->entry_cnt && (!subprog || aux->func[subprog]->aux->is_entry)) {
+			bpf_log(log, "%s is a program of its own\n", tname);
+			return -EINVAL;
+		}
+		/* The extension is checked for one main prog */
+		if (aux->entry_cnt && prog_extension) {
+			bpf_log(log, "Cannot replace a function of a program with entries\n");
+			return -EOPNOTSUPP;
+		}
 		if (subprog && subprog == aux->exception_callback_subprog) {
 			bpf_log(log,
 				"%s programs cannot attach to exception callback\n",
@@ -26479,6 +26674,138 @@ static int check_attach_btf_id(struct bpf_verifier_env *env)
 	return 0;
 }
 
+static bool can_share_subprogs(struct bpf_verifier_env *env, const struct bpf_main_prog *main)
+{
+	const struct bpf_prog *prog = env->prog, *entry = main->prog;
+
+	if (entry->type != prog->type)
+		return false;
+	if (entry->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return entry->aux->st_ops == prog->aux->st_ops;
+	return entry->expected_attach_type == prog->expected_attach_type &&
+	       entry->sleepable == prog->sleepable;
+}
+
+static int check_attach_entry(struct bpf_verifier_env *env, struct bpf_main_prog *main)
+{
+	struct bpf_prog_aux *aux = main->prog->aux;
+	const struct bpf_verifier_ops *ops = env->ops;
+	struct module *mod = env->attach_btf_mod;
+	struct bpf_prog *prog = env->prog;
+	int err;
+
+	aux->arena = prog->aux->arena;
+
+	env->attach_btf_mod = NULL;
+	env->prog = main->prog;
+	err = check_attach_btf_id(env);
+	env->prog = prog;
+	env->ops = ops;
+	if (!err && !can_share_subprogs(env, main)) {
+		verbose(env, "entry %s: type, attach type or flags are not those of %s\n",
+			aux->name, prog->aux->name);
+		err = -EINVAL;
+	}
+	/* it's one struct for all */
+	swap(env->attach_btf_mod, mod);
+	module_put(mod);
+	return err;
+}
+
+static int check_attach_entries(struct bpf_verifier_env *env)
+{
+	int m, err = 0;
+
+	for (m = 0; m < env->prog->aux->entry_cnt && !err; m++) {
+		/* it gets a copy, see finish_entry() */
+		env->mem += env->used_map_cnt * sizeof(*env->used_maps);
+		err = bpf_check_limits(env) ?: check_attach_entry(env, &env->mains[m]);
+	}
+	return err;
+}
+
+/* An entry is a prog of one function. The code belongs to @prog. */
+static int finish_entry(struct bpf_verifier_env *env, int s)
+{
+	struct bpf_subprog_info *sub = &env->subprog_info[s];
+	struct bpf_prog *prog = env->prog, *entry, *func = prog->aux->func[s];
+	struct bpf_prog_aux *aux, *from = prog->aux;
+	u32 i, start = func->aux->subprog_start;
+
+	if (bpf_must_abort())
+		return -EINTR;
+	entry = bpf_prog_realloc(from->entries[sub->main - 1], bpf_prog_size(func->len),
+				 GFP_USER | BPF_GFP_MAYFAIL);
+	if (!entry)
+		return -ENOMEM;
+	from->entries[sub->main - 1] = entry;
+	aux = entry->aux;
+
+	entry->len = func->len;
+	memcpy(entry->insnsi, prog->insnsi + start, bpf_prog_insn_size(entry));
+	entry->jited = entry->jit_requested = entry->jit_required = 1;
+	entry->blinded = prog->blinded;
+	entry->bpf_func = func->bpf_func;
+	entry->jited_len = func->jited_len;
+	memcpy(entry->digest, prog->digest, sizeof(prog->digest));
+	/* of all main progs, but for what is known of each one */
+	entry->cb_access = prog->cb_access;
+	entry->dst_needed = prog->dst_needed;
+	entry->call_get_func_ip = prog->call_get_func_ip;
+	entry->call_session_cookie = prog->call_session_cookie;
+	entry->call_get_stack = prog->call_get_stack;
+	entry->percpu_state = prog->percpu_state;
+	entry->enforce_expected_attach_type = prog->enforce_expected_attach_type;
+	memcpy(aux_fields(aux, max_ctx_offset), aux_fields(from, max_ctx_offset),
+	       aux_fields_size(max_ctx_offset, cgroup_storage));
+	aux->max_ctx_offset = sub->max_ctx_offset;
+	aux->max_tp_access = sub->max_tp_access;
+	aux->changes_pkt_data = sub->changes_pkt_data;
+	aux->might_sleep = sub->might_sleep;
+	aux->stack_depth = sub->stack_depth;
+	aux->verified_insns = sub->insns_total;
+	aux->subprog_start = start;
+
+	btf_get(from->btf);
+	aux->btf = from->btf;
+	aux->func_info = kmemdup(&from->func_info[s], sizeof(*aux->func_info), BPF_VERIFIER_GFP);
+	aux->func_info_aux = kmemdup(&from->func_info_aux[s], sizeof(*aux->func_info_aux),
+				     BPF_VERIFIER_GFP);
+	if (!aux->func_info || !aux->func_info_aux)
+		return -ENOMEM;
+	aux->func_info->insn_off = 0;
+	aux->func_info_cnt = 1;
+
+	for (i = sub->linfo_idx; i < from->nr_linfo; i++, aux->nr_linfo++)
+		if (from->linfo[i].insn_off >= start + func->len)
+			break;
+	if (aux->nr_linfo) {
+		aux->linfo = kvmemdup(&from->linfo[sub->linfo_idx],
+				      aux->nr_linfo * sizeof(*aux->linfo), BPF_VERIFIER_GFP);
+		aux->jited_linfo = kvmemdup(&from->jited_linfo[sub->linfo_idx],
+					    aux->nr_linfo * sizeof(void *), BPF_VERIFIER_GFP);
+		if (!aux->linfo || !aux->jited_linfo)
+			return -ENOMEM;
+		for (i = 0; i < aux->nr_linfo; i++)
+			aux->linfo[i].insn_off -= start;
+	}
+
+	if (from->used_map_cnt) {
+		aux->used_maps = kvmemdup(from->used_maps, from->used_map_cnt * sizeof(void *),
+					  BPF_VERIFIER_GFP);
+		if (!aux->used_maps)
+			return -ENOMEM;
+	}
+	for (; aux->used_map_cnt < from->used_map_cnt; aux->used_map_cnt++) {
+		if (bpf_prog_runs_sleepable(entry))
+			atomic64_inc(&aux->used_maps[aux->used_map_cnt]->sleepable_refcnt);
+		bpf_map_inc(aux->used_maps[aux->used_map_cnt]);
+	}
+
+	/* Maps of progs were compared with the owner. Nothing here does tail calls. */
+	return bpf_prog_lock_ro(entry);
+}
+
 int bpf_check_attach_btf_id_multi(struct bpf_verifier_log *log, struct btf *btf,
 				  struct bpf_prog *prog, u32 btf_id,
 				  struct bpf_attach_target_info *tgt_info)
@@ -27327,6 +27654,10 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret < 0)
 		goto skip_full_check;
 
+	ret = add_entries(env);
+	if (ret < 0)
+		goto skip_full_check;
+
 	/* Validate instructions and resolve the program's referenced resources. */
 	ret = check_and_resolve_insns(env);
 	if (ret < 0)
@@ -27362,7 +27693,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret)
 		goto skip_full_check;
 
-	ret = check_attach_btf_id(env);
+	ret = check_attach_btf_id(env) ?: check_attach_entries(env);
 	if (ret)
 		goto skip_full_check;
 
@@ -27427,7 +27758,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret < 0)
 		goto skip_full_check;
 
-	ret = do_check_all(env);
+	ret = do_check_mains(env);
 	bpf_free_subprog_jts(env);
 	/* while the calls are what they are in the program */
 	if (env->log.level & BPF_LOG_STATS)
@@ -27438,6 +27769,9 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 		ret = bpf_prog_offload_finalize(env);
 
 skip_full_check:
+	if (ret && env->has_callx && env->main_cnt > 1)
+		verbose(env, "programs with entries have no tables of functions\n");
+
 	/* instruction rewrites happen after this point */
 	if (ret == 0)
 		ret = bpf_remove_fastcall_spills_fills(env);
@@ -27520,6 +27854,10 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 
 	env->prog = __bpf_prog_select_runtime(env, env->prog, &ret);
 
+	for (i = 0; i < env->subprog_cnt && env->main_cnt > 1 && !ret; i++)
+		if (bpf_subprog_is_main(env, i))
+			ret = finish_entry(env, i);
+
 err_release_maps:
 	/*
 	 * Finalize the log after the runtime is selected, which blinds the
diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
index 6b8ad08fa54d..97a5c24d9a89 100644
--- a/net/ipv4/bpf_tcp_ops.c
+++ b/net/ipv4/bpf_tcp_ops.c
@@ -406,7 +406,8 @@ static int bpf_tcp_ops_set_rcvlowat_kfunc_filter(const struct bpf_prog *prog,
 	if (!btf_id_set8_contains(&bpf_tcp_ops_set_rcvlowat_kfunc_set, kfunc_id))
 		return 0;
 
-	if (prog->aux->st_ops != &bpf_tcp_ops)
+	/* it would get aux of the owner, with the member of the first entry */
+	if (prog->aux->st_ops != &bpf_tcp_ops || prog->aux->entry_cnt)
 		return -EACCES;
 
 	moff = prog->aux->attach_st_ops_member_off;
-- 
2.55.0

