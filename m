Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100029;
	b=THegO8mberbvgMGxJMJ1sXlDvS0dYp+sv7ipWzWyvwwv9lu9umq0E7qhRIrrBofQdzXC
	 o4cRYmMSLfOd0TvZQV71/7kSIbUZRX6fxYkckjht0v2R+sVUnaSfSBMJczjp6qJ4Utta3
	 r1elFhJgFeglHFBE4XucmRVRtUmgcCnyrhTYi0LJhOZBq78jnuiM2FGfrJDeoYXLnJPJn
	 ivVQy10Bt/vSbp1Yl8UY7zf8RHa27/8AS4AImxvh0Satm2GavZdbdma9xI3KJZm3YGl+C
	 Qh1/AyRb1cHkoUa6E6pgMYxM07Ap8U2LS3JQv4JbeOumNlNIyZP2f8GPShdGSv2zIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=OgcbLenOci0x1Hg20HbKs1BxPuyCc0qfAsjMwSqX+gs=;
	b=XZ5JaXnHt1iRws8rcSvvbnVOvRQ+H3VnO+OIxZEUGY3YVRJ08dAqsBJ4UhxNMcHEIBTi
	 n0IfjCkhRNacWKWOv58/pY+X6BaSiUkoQ21anD5s2GrtbanOOsHpofCR9xq5psxJHyXbx
	 NT4N2sPTQACVUnTU0i8WJviLOyNz2zgd1h774lDVaMRnsQYfEQIHdGRXZD7M5CRExz5Il
	 hOEqq8nBFNJSesRPz73GTnerDvvrYkO+xm1dj70RCI8/YvSHEq4tF+rT68Cx3O7IWcVRR
	 V7BmOu4VKB5dYxQfL9R8sfVMZCYTwVdfynf5DUDYflDuPxXyIyJ1rY+sedphOb/UMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH+i4b1S;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF6B606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF6B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH+i4b1S
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5716f65170dso2339223b6e.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100028; x=1796704828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgcbLenOci0x1Hg20HbKs1BxPuyCc0qfAsjMwSqX+gs=;
        b=EH+i4b1SRBh6kOVylUlprv2Iy2J9kglO6eSQ3/pEcvz4qEGFLDJczPBJ+Za0MhKkUR
         CIvurcAOeATdDYkGwtgLyZV8bEQUhR69/lJXpSfNLtXRY9lEnxCAnLo2vLd/eZb/L1c7
         TmuVVWJmpaiFvoEZfl/vMiBSH4rV6jxmE08nuUdfvFoN2fM2yrKO9EEHzRZPDGxq6Dnd
         22y+LR+kHLMWcIynzKOqsm1TsleFh6driGgRF5hOKf5K/WJ//ubZVoXT1fpKhLp1e5TE
         CYdJ1FKFYZGFmX/envNNbMFugi4UOFkEIgMgA0oURr4GD+E2kUPZWTvwJYCB9C8vGOuo
         c0rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100028; x=1796704828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgcbLenOci0x1Hg20HbKs1BxPuyCc0qfAsjMwSqX+gs=;
        b=N0wyyNI3us9jOb1BCRSmY/WYdXaBrR/L7Lj0aEplLLXbmj7KoxOsd4kwXzJWb7x9GU
         cgqYXpO6s06Pdk34AP4EG63c+EiGt0KpE/UdVquuvq7OYzhg4nr+ck9iz9IJlMw+Xddt
         JLmjNfk4BhnXIx/gNlRRVRV1tw6hr+QgGMYgiFaUvgXcAbZxB93A+JyaMDSbyBdYe5gZ
         FrOvLzHq1n3X4FxWzCjoY0LB9QdOAihiTMVk08bsoAAVoNnKtSHjpEfVndyMua51peHY
         YWDb+wmVJbsPB45f716thjy1AU2cf+vSkBGW+tF9sSzBBJP51JKJYfpd7GSnAE+YYwVj
         UHyw==
X-Gm-Message-State: APuU4Z/fuB/gtLza2rgtiHZe5OkZp/OqmmGsV+FbNVPw6fzAjiHl0hQc
	y5TZR0VX7fIKvpWYGrmYr/MzwrUy0gJWh1w6/uPcKwLla1s/VhDdofqGpC5XzY0ZHck=
X-Gm-Gg: AZFdTZewteO2dfqn7NYKDaPgf7ycDgcNWfshOaeLRRKqB94Dif3png8YSmaoX38ia3O
	Y8exd3UwnBeJ+3I96Qg5PuMwyO5PNcuV6gvt4AgTA0grL3Jg5D3afDWTUYB5hGOfXNOHtyKJydC
	BZ2dnp5DAZ4jSfMklyF1FHl/7EaKDu5IHcivKu8nWBUyEKxXy6509cask0mATo9ah8QV+Kjet9V
	rwsgCkb0d9p6+ijUn8GOOC/5D7BPI3PWT5Vcy2EhYr3Dp7WGbD4Yb7+0MU6VQOgy64Bk3bVXjeC
	VwnEFWLzM+FxK7k/zfAPzNRhmD/nrkGngnaAabpmJ3o2vY5/qo2ONa7jKdtAo/wudErjlaWznaJ
	jvPVAL/ap607UZy12WxDbgUq1b1SC+8F8zorfyFnU/FJKn/DEdppbdX9/m1+PlyI5AYf6Vdny0l
	Mk0nFuvSVY3whVjwNKDnH3brM33KUge1h6LHRK3sMrHmxDO1ABt8/xYANG4Sw/KONkXn/FKm6mx
	L6weP6w76qKxbHSrdEwOQoad7+Qeg1311Imxn7bpP4PpIRFfpIRcwkUe201TIwiMik7b8wk6A0U
	tQd1wxGezm8LSyAk716ZMZV3fY7UvEYBNTI9/nKqIipvfzTezZSuZ9mPjBV7m/sTP78wHqRurHf
	FFXBjjIBml7PPEI1ppDq49TVM2ooo2YWH
X-Received: by 2002:a05:6808:6412:b0:574:17be:1add with SMTP id 5614622812f47-57a09c0fbe9mr36111184b6e.14.1796100028256;
        Mon, 30 Nov 2026 20:40:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm26703392b6e.1.2026.11.30.20.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:27 -0800 (PST)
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
Subject: [PATCH bpf-next v1 11/73] bpf: Let a state leave its frame at may_goto without an exit insn
Date: Tue,  1 Dec 2026 05:38:38 +0100
Message-ID: <06b67b943e30f8edcee49a59217a91114cd882d9.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16905; i=memxor@gmail.com; h=from:subject:message-id; bh=31a5JHen4JWtQaU3aqPihtGa1BOvyxbIuvyo32CZr9s=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb47o8mKxKybFutIMHJtu5hrfTDB4t8P16u1rs+QWhrc2 xl3pKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwERUGxj+qVS+1MrZN/uTh9L25X/Dt5 zYonPuF9v1q9/937i9jl4SJMrwz3BuRfgzUeuDlu7HA7Rvvpy/dvr7xV2votcdTHhUrhiSyAkA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

When the time of a program is up, a may_goto of the verifier ends its
function where it can, with 'r0 = 0; exit' or 'r0 = 0; unwind_exit'. The
verifier emits these insns after the main pass. Currently, in the main
pass, an exit insn that the function happens to have (bail_insn) stands
for them:

  before                          after
     may_goto --.                    may_goto --> unwind_frame()
     ...        | R0 = 0             ...
     exit     <-'                    exit

The edge on the left is not in the control flow graph, so constant folding
has a special case for it. And one exit insn cannot stand for code that
first releases what the frame holds, which later patches emit there.

Add unwind_frame(). It does to the state what an exit does, at the
may_goto, and passes on what remains as an exit does: to the caller, to
the calls that wait for a function that is verified separately, or
nowhere if the kernel called the frame. The stack check of a recursive
function exits its frame the same way.

Remove bail_insn. Its other users take exit_idx, an exit insn or else a
call of bpf_throw(). A function with neither still cannot be exited this
way. If a check of the exit fails, for example the range of the return
value, the error is recorded at the may_goto. Tests that pin a state at an
exit insn, or the number of processed insns, change with that.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  7 +-
 kernel/bpf/const_fold.c                       | 11 +--
 kernel/bpf/failing_path.c                     |  5 +-
 kernel/bpf/liveness.c                         |  6 +-
 kernel/bpf/precision.c                        |  4 +-
 kernel/bpf/verifier.c                         | 82 +++++++++++++++----
 .../selftests/bpf/progs/verifier_equations.c  |  2 +-
 .../selftests/bpf/progs/verifier_stack_ptr.c  |  2 +-
 .../selftests/bpf/progs/verifier_trip_count.c | 10 +--
 9 files changed, 88 insertions(+), 41 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 3f6de7caa0ad..2d214bc24db1 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1229,7 +1229,6 @@ struct bpf_subprog_info {
 	/* some call of it is not followed by unwind_goto */
 	bool plain_call: 1;
 	u8 code_stack_args;
-	int bail_insn; /* an exit of it, for the main pass. -1 if there is none */
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
 };
@@ -2209,10 +2208,10 @@ struct bpf_iarray *bpf_insn_successors(struct bpf_verifier_env *env, u32 idx);
  * Where the program goes from may_goto and from the checks that the verifier adds:
  * - May_goto before a jump goes where the jump goes, with the registers and the stack
  *   as they are before the jump. bpf_insn_successors() has that edge.
- * - A subprog that is out of budget goes to bail_insn, an exit. No such edge.
+ * - A subprog that is out of budget is left at once, see unwind_frame(). No insn of it follows.
  * - May_goto before the header of a loop goes to where the loops around it are left: from
- *   @idx to what is returned here, -1 if there is none. No such edge either. The registers
- *   and the stack are what they are before @idx.
+ *   @idx to what is returned here, -1 if there is none. No such edge. The registers and the
+ *   stack are what they are before @idx.
  *
  * The main pass looks at the states that go there. What is computed from the graph before
  * the main pass has to take these edges into account where the main pass relies on it:
diff --git a/kernel/bpf/const_fold.c b/kernel/bpf/const_fold.c
index 1524166cf6db..1a7e521a4b92 100644
--- a/kernel/bpf/const_fold.c
+++ b/kernel/bpf/const_fold.c
@@ -267,14 +267,11 @@ int bpf_compute_const_regs(struct bpf_verifier_env *env)
 
 		for (r = 0; r < MAX_BPF_REG; r++)
 			ci_in[start][r] = unknown;
-		/*
-		 * The subprog gets there from where it is out of budget too, see
-		 * push_unwind_exit(). That is not an edge of the graph.
-		 */
-		for (r = 0; r < MAX_BPF_REG && env->subprog_info[i].bail_insn >= 0; r++)
-			ci_in[env->subprog_info[i].bail_insn][r] = unknown;
 	}
-	/* The same from the head of a loop to where the loop is left, once the loops are known. */
+	/*
+	 * The program gets from the head of a loop to where the loop is left, once the loops are
+	 * known. That is not an edge of the graph.
+	 */
 	for (i = 0; i < insn_cnt; i++) {
 		t = bpf_head_guard_target(env, i);
 		for (r = 0; r < MAX_BPF_REG && t >= 0; r++)
diff --git a/kernel/bpf/failing_path.c b/kernel/bpf/failing_path.c
index 677ec4236226..26469e41f04a 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -70,9 +70,10 @@ static int compute_hops(struct bpf_verifier_env *env)
 				/* see check_loop_guard() and check_recursion_guard() */
 				if (aux->guard_place)
 					changed |= shorter_via(prec, n, aux->guard_to);
+				/* the function is left there, see unwind_frame() */
 				if ((aux->guard_place || (sub[s].cycle && n == sub[s].start)) &&
-				    sub[s].bail_insn >= 0)
-					changed |= shorter_via(prec, n, sub[s].bail_insn);
+				    sub[s].exit_idx != U32_MAX)
+					changed |= shorter(&prec->hops_to_exit[n], 0);
 				if (!bpf_calls_function(env, n))
 					continue;
 				t = bpf_insn_callee(env, n);
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index f6456e5be5fd..4d04d17603ae 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -2991,10 +2991,10 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 		 */
 		insn_aux[i].zext_dst = def32 >= 0 && (mask_hi(out) & BIT(def32));
 	}
-	/* the exit that stands for 'r0 = 0; exit' may be dead code, see push_unwind_exit() */
+	/* unwind_frame() compares states at this exit of the subprog, which may be dead code */
 	for (i = 0; i < env->subprog_cnt; i++)
-		if (env->subprog_info[i].bail_insn >= 0)
-			insn_aux[env->subprog_info[i].bail_insn].live_regs_before |=
+		if (env->subprog_info[i].exit_idx != U32_MAX)
+			insn_aux[env->subprog_info[i].exit_idx].live_regs_before |=
 				BIT(BPF_REG_0) | (bpf_ret_reg_pair(env, i) ? BIT(BPF_REG_2) : 0);
 
 	/*
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index f2ef763684f4..225dabbd4e70 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -920,9 +920,9 @@ int bpf_compute_deps(struct bpf_verifier_env *env, unsigned long *masks,
 			s = env->subprog_topo_order[k];
 			bits = prec->func[s].words * BITS_PER_LONG;
 			for (i = sub[s].postorder_start; i <= sub[s + 1].postorder_start; i++) {
-				/* it can be dead code, see push_unwind_exit() */
+				/* it can be dead code, see unwind_frame() */
 				idx = i < sub[s + 1].postorder_start ? env->cfg.insn_postorder[i] :
-				      sub[s].bail_insn;
+				      sub[s].exit_idx;
 				if (idx < 0)
 					break;
 				bitmap_zero(in, bits);
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 35126b785f1f..36024c4df4af 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -196,7 +196,7 @@ struct bpf_verifier_stack_elem {
 	 * and after processing instruction 'prev_insn_idx'
 	 */
 	struct bpf_verifier_state st;
-	int insn_idx;
+	int insn_idx; /* -1: the state leaves its frame at 'prev_insn_idx', see unwind_frame() */
 	int prev_insn_idx;
 	bool again;	/* see bpf_flow_deliver() */
 	struct bpf_verifier_stack_elem *next;
@@ -3373,17 +3373,12 @@ static int check_unwind_insns(struct bpf_verifier_env *env)
 	bool seen = false;
 	int i;
 
-	for (i = 0; i < env->subprog_cnt; i++)
-		env->subprog_info[i].bail_insn = -1;
-
 	for (i = 0; i < env->prog->len; i++, insn++) {
 		if (bpf_is_ldimm64(insn)) {
 			i++;
 			insn++;
 			continue;
 		}
-		if (insn->code == (BPF_JMP | BPF_EXIT))
-			bpf_find_containing_subprog(env, i)->bail_insn = i;
 		if (bpf_is_unwind_exit(insn)) {
 			bpf_find_containing_subprog(env, i)->can_unwind = true;
 			seen = true;
@@ -6078,7 +6073,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				si[s].has_tail_call ? "tail calls" : "LD_ABS");
 			break;
 		}
-		if (si[s].bail_insn < 0) {
+		if (si[s].exit_idx == U32_MAX) {
 			verbose(env, "recursive %s() has no exit\n", bpf_subprog_name(env, s));
 			break;
 		}
@@ -11780,8 +11775,11 @@ static void hide_returned_stack_ptrs(struct bpf_verifier_env *env, u32 nregs,
 	}
 }
 
-/* The current state is at exit of a function that is verified on its own. */
-static int exit_func_on_its_own(struct bpf_verifier_env *env)
+/*
+ * The current state leaves a function that is verified separately.
+ * @exit_idx: the exit insn that the state is at, or else any exit of the function.
+ */
+static int exit_func_on_its_own(struct bpf_verifier_env *env, int exit_idx)
 {
 	struct bpf_verifier_state *state = env->cur_state;
 	struct bpf_func_state *callee = state->frame[0];
@@ -11801,7 +11799,7 @@ static int exit_func_on_its_own(struct bpf_verifier_env *env)
 		return err;
 
 	account_current_path(env);
-	err = bpf_flow_exit(env, state, env->insn_idx);
+	err = bpf_flow_exit(env, state, exit_idx);
 	return err ?: PROCESS_BPF_EXIT;
 }
 
@@ -20669,7 +20667,7 @@ static int process_bpf_exit_full(struct bpf_verifier_env *env,
 	struct bpf_func_state *cur_frame = cur_func(env);
 
 	if (!exception_exit && !env->cur_state->curframe && env->cur_state->instance_id)
-		return exit_func_on_its_own(env);
+		return exit_func_on_its_own(env, env->insn_idx);
 
 	/* We must do check_reference_leak here before
 	 * prepare_func_exit to handle the case when
@@ -21545,7 +21543,8 @@ static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 	const struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	bool top;
 
-	if (sub->bail_insn < 0)
+	/* unwind_frame() needs an insn at which the state leaves the function. */
+	if (sub->exit_idx == U32_MAX)
 		return false;
 	if (st->acquired_refs != frame->entry_refs ||
 	    st->active_rcu_locks != frame->entry_rcu_locks ||
@@ -21576,8 +21575,7 @@ static bool guard_reads_unset_reg(struct bpf_verifier_env *env,
 
 /*
  * The current frame leaves with 0 in place of the result: with unwind_exit if the subprog
- * can do that, with exit otherwise. The insns are added when the main pass is over. Until
- * then an exit that the subprog has stands for them.
+ * can do that, with exit otherwise. The insns are added when the main pass is over.
  */
 static int push_unwind_exit(struct bpf_verifier_env *env)
 {
@@ -21587,7 +21585,7 @@ static int push_unwind_exit(struct bpf_verifier_env *env)
 
 	if (env->cur_state->speculative)
 		return 0;
-	branch = push_stack(env, sub->bail_insn, env->insn_idx, false);
+	branch = push_stack(env, -1, env->insn_idx, false);
 	if (IS_ERR(branch))
 		return PTR_ERR(branch);
 	branch->unwound = sub->bail_unwinds;
@@ -21680,6 +21678,54 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	return err;
 }
 
+/*
+ * The current frame of @st is left at @insn_idx, where the program has no exit: the verifier
+ * emits one after the main pass. @st->unwound tells which one. No insn stands for it in the
+ * main pass. What an exit does to a state is done to @st here, and what is left of @st goes
+ * where the frame returns to, through the worklist like every other state. @st is taken.
+ */
+static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx)
+{
+	struct bpf_func_state *frame = st->frame[st->curframe];
+	struct bpf_verifier_state *cur = env->cur_state;
+	int cur_idx = env->insn_idx, err;
+	bool print_state;
+	u32 cnt;
+
+	if (env->log.level & BPF_LOG_LEVEL2)
+		verbose(env, "from %d to %s of func#%d\n", insn_idx,
+			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
+	env->cur_state = st;
+	env->insn_idx = insn_idx;
+	if (!st->curframe && st->instance_id) {
+		/*
+		 * The states that leave the function are compared as if they were at one exit, so
+		 * leave the loops first. A recursion is not left, see loop_stack_pop().
+		 */
+		cnt = frame->loop_stack_cnt &&
+		      frame->loop_stack[0].loop->kind == BPF_LOOP_RECURSION;
+		if (frame->loop_stack_cnt != cnt) {
+			leave_loops(frame, cnt);
+			bpf_equations_clean(env, st);
+		}
+		err = exit_func_on_its_own(env, env->subprog_info[frame->subprogno].exit_idx);
+	} else {
+		err = process_bpf_exit_full(env, &print_state, false);
+	}
+	if (err == INSN_IDX_UPDATED)
+		err = bpf_flow_deliver(env, st, env->insn_idx, insn_idx, false);
+	else if (err == PROCESS_BPF_EXIT)
+		err = 0;
+	else if (err < 0 && st->frame[0])
+		/* the check of an exit failed for this state, see flow_apply_exit() */
+		err = min(bpf_flow_edge_unproven(env, st, insn_idx, err), 0);
+	env->cur_state = cur;
+	/* On an error env->insn_idx stays at the site, where the error is recorded. */
+	if (err >= 0)
+		env->insn_idx = cur_idx;
+	return err;
+}
+
 /* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
 static int flow_drain(struct bpf_verifier_env *env)
 {
@@ -21688,7 +21734,11 @@ static int flow_drain(struct bpf_verifier_env *env)
 
 	while ((elem = env->head)) {
 		env->head = elem->next;
-		if (!err)
+		if (err)
+			;
+		else if (elem->insn_idx < 0)
+			err = unwind_frame(env, &elem->st, elem->prev_insn_idx);
+		else
 			err = bpf_flow_deliver(env, &elem->st, elem->insn_idx,
 					       elem->prev_insn_idx, elem->again);
 		bpf_free_verifier_state(env, &elem->st, false);
diff --git a/tools/testing/selftests/bpf/progs/verifier_equations.c b/tools/testing/selftests/bpf/progs/verifier_equations.c
index e88d6ff0ca8e..66786aae3664 100644
--- a/tools/testing/selftests/bpf/progs/verifier_equations.c
+++ b/tools/testing/selftests/bpf/progs/verifier_equations.c
@@ -1433,7 +1433,7 @@ __naked void name(void)							\
 	:: __imm(bpf_get_prandom_u32) : __clobber_all);			\
 }
 
-STEPS(steps_one_walk, __success __log_level(4) __msg("processed 15 insns"), "")
+STEPS(steps_one_walk, __success __log_level(4) __msg("processed 14 insns"), "")
 /* the last write gives r6 its value again, and one path goes around that write */
 STEPS(steps_wrong_guess,
       __failure __msg("invalid write to stack"),
diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_ptr.c b/tools/testing/selftests/bpf/progs/verifier_stack_ptr.c
index d030a8c52da5..8ec967ce8258 100644
--- a/tools/testing/selftests/bpf/progs/verifier_stack_ptr.c
+++ b/tools/testing/selftests/bpf/progs/verifier_stack_ptr.c
@@ -603,7 +603,7 @@ __msg("R7=fp(smin=smin32=-64,smax=smax32=-8")
 __msg("R7=fp-16 R8=fp-16 loop_stack=5")
 /* back-edge state goes no further because {-16} is within [-72, -16]. */
 __msg("from 8 to 5: pruned")
-__msg("processed 16 insns")
+__msg("processed 15 insns")
 __naked void stack_ptr_subrange_in_loop(void)
 {
 	asm volatile ("					\
diff --git a/tools/testing/selftests/bpf/progs/verifier_trip_count.c b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
index d298db135aad..70a2a549f115 100644
--- a/tools/testing/selftests/bpf/progs/verifier_trip_count.c
+++ b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
@@ -2098,8 +2098,8 @@ __msg("1: (15) if r0 == 0x3 goto pc+2")
 __msg("1: R0=scalar(smin=smin32=0,smax=umax=smax32=umax32=2,{{.*}})")
 __msg("2: (07) r0 += 1                       ; R0=scalar(smin=umin=smin32=umin32=1,smax=umax=smax32=umax32=3,{{.*}})")
 __msg("3: (05) goto pc-3")
-/* or 0: pass 0 takes the edge of may_goto */
-__msg("from 1 to 4: R0=scalar(smin=smin32=0,smax=umax=smax32=umax32=3,{{.*}}step=0+3)")
+/* the edge of may_goto that pass 0 takes does not go through the exit */
+__msg("from 1 to 4: R0=3")
 __msg("4: (95) exit")
 __msg("processed 5 insns")
 __naked void pre_cond_je1(void)
@@ -2238,7 +2238,7 @@ __log_level(2)
 __flag(BPF_F_TEST_STATE_FREQ)
 __msg(RANGE("1", "R0", 0, 3))
 __msg("loop at 1 has trip count 4{{$}}")
-__msg("4: R0=scalar(smin=smin32=0,smax=umax=smax32=umax32=3,{{.*}}step=0+3)")
+__msg("4: R0=3")
 __naked void pre_cond_je32(void)
 {
 	asm volatile ("					\
@@ -5664,14 +5664,14 @@ __naked void threshold_after_inner_loop(void)
 	:: __imm(bpf_ktime_get_ns), __imm_addr(a1m) : __clobber_all)
 
 SEC("socket")
-__success __log_level(4) __msg("processed 12 insns")
+__success __log_level(4) __msg("processed 11 insns")
 __naked void unknown_sum_body_once(void)
 {
 	SUM_FROM("r0");
 }
 
 SEC("socket")
-__success __log_level(4) __msg("processed 24 insns")
+__success __log_level(4) __msg("processed 23 insns")
 __naked void known_sum_three_trips(void)
 {
 	SUM_FROM("0");
-- 
2.53.1-Meta

