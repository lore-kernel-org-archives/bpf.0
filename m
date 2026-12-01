Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100045;
	b=wh9DF1c9x9D3yw4Plc3bALWfkMbEO0Bz6qhHYineReKL2CU4ThhyzEZbBtKlf+pDrsQU
	 Wbd6x1Td4AJCBWTHVEeeC3QBxECVIZiGYxevIKnJFTWSklhd3iavioEOgK5X0m4QqI+db
	 uHPRcwhnk/iG1sT18HU9nLSU8BtYzhRzJs65jAw58su6MsX882gbT0C/wYtqrRqCNmMwY
	 XCT8Td2ma3BFe/MVGyjFiahOE8/TSufg/7D9PipHC31LFcbaUN9/lFMoHIYqR18sVGA+R
	 UNBO+IrBNOm/UjiAV+/sWmaIRgSekRZD6qv4jOkTcmKWO4ilwGjmka5D3ZIRN+H6kGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=yVsm9FHnVm9Uk2vXD5L7ilivphxx5ZLi3Um2gxKAJuU=;
	b=h3gKmlDLHTIBGkOn/KzQcbtvD5ZdqGv2t+3vHs/lSDB8WoeMvJNRKpnG5z5GTLFgUx+i
	 bIaT9XOl5qAA/HoGV6q7r76hPWVazkw807EpErxn8r1LE6pu+ZOgbvh09VAzf//hBbpp9
	 P21IdNdBgGa7YTPJKkAPs0PcEe0ai0PyipNJa+TmUK4vMekID8Rj5VqSsrfCgZAgJcogD
	 fNZDgEXq5CkXwHVRCrthVCSE1E4lqQEtkviQxKoyj5rLo7ZzphqKPQZ7p2CEMy7uJrnz7
	 /OWse0mjiQSdKuM+VKOfX0o4FKbjRX6u99H8A7matLuZGa2eOVsFy+APB7PZpNWp5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pATCbmyA;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FD5606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FD5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pATCbmyA
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso3560899a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100044; x=1796704844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVsm9FHnVm9Uk2vXD5L7ilivphxx5ZLi3Um2gxKAJuU=;
        b=pATCbmyAfNVnN8eic8GKLo9TRRSaDdZ4I+5E6wo9b6HG6Vkep6jvPpElsI7ldA96bH
         Py8iX+o2NuEdicajVp9ryt4ltWpQB96VWrDZEcxWtpgRK+Rd1ETc1mQF8dN9F3QlwuIF
         rH2br+N+CWljkQKrSMMUU/dGOwrnOlFf/CkJqvW7KuYKvIJH9kQfrK8psONiAVGrT6Os
         Fu/BCy5WVKDLSeoApmU7h3bh6nyJmSQ5qUFULkkkIvEsbz92zMwYUgN1j6d3q4QWZjxe
         Y08gkWeWO8tzCOV0tw6cR9FDOrzSbp8i3wLukIUu0hy6cEyMU3KRaVvml1gMvt1IleXk
         nUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100044; x=1796704844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVsm9FHnVm9Uk2vXD5L7ilivphxx5ZLi3Um2gxKAJuU=;
        b=wYnKeox7PoHM8EFiiNJnLX1dHcbxwNDJpHxR48kubJyPTj0JH2EOjs03RnblHPPvO8
         pDJIoQFS46dOWF64YyEnOwPsc8koCrKPyulWLFwLlrA3U4QLHfF0e1Kdm7zKO6xcQJ6g
         l3w0w7wA27OD+NRFClI/oqOZAaclI+y6495jQwRK5dVJ50XIlnwQbgNfOic1tQbrxy3O
         hrauS7y1jyyHof5qetSghE7biY0ttQD6CHQ4Rbu4upAaCUyk+rJX6bCaigRoED/hz8Uc
         jXYYouLPMf1RpFji+mlJ6av0KTN28KyR2TS9waJH9cHAZg9AJ4yLDEVSQZ6k5ewsqG9u
         5Jkw==
X-Gm-Message-State: APuU4Z/1TqMuS54uZUePF98tt8xm18Gy4EC9N0f9e2BG7XYO4bw6xXdf
	klE6U81Q0o7QEyIgFkPuVg3AduZ9Il1nyNGRoaWmZiyqfxcEdh9HAXj5HGaIqqCnBHw=
X-Gm-Gg: AZFdTZff0t/ZI4pp6PsbklgozbfgaevxFo/MQ/OYGqlgZVyKQbAA7P9HLN8kMoPWtwr
	8a6zabghufzWvP9KtEs/bT/HjW+QGvPPfJs4Y+4Nl9wKgvDw7lwIKNj5DbOyqHnEQvBU7E7kATn
	0NJma7HXHryhG0bvBj4bbju1t+aqb4++FATVWDH39z29lrzlrfttN2yaLSYbA8ypjowoY3dJZau
	0jJAZBDeZO73yiwyrcjpnnXssvxfKx4ffNZKpuvpIioj5JnXaalTaw64ZceqRA/8QeogP98m+Ch
	nmSnduc2YALDYFYpwR1gdxLBfVojW+ZTnEt5FKGCtDikwrbb1aIeUJkbSCKPmoSdpgdsNC/KBkZ
	Cl6RW5CYBBMDLLUcQisNlCR7dm9GCulCk7AhltzcI20nZyPlM5ago6zmDEkrRkGP3aX3mU1mA9z
	ZyzZoXB00R/tFPJdSnmWT2xyjiyOX0Q+I3e/eD/yvvzs7+8wCQZzbzJAZARN9r5JQ1a5euliE7r
	q2WZdNJf5/773rdiZyR1cm8acY0dYB92aY8aXfct6U21nLkjQvdljoDA/a/9RpkeYCRhyR97/BM
	61sJtFUP6Bre8abeVqofH+s3E4XNfgzadei4jY5E7k1jezWjGuRiwQSpXHVP2pkuklJCW7K3ZS5
	miaIf+9Ch78APPZwdEscIWRKH+ZdRl9O6tdgqk5t0GvnhADrvOQSACG4qmTw=
X-Received: by 2002:a05:6830:7182:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-863152c5d24mr39028425a34.4.1796100044194;
        Mon, 30 Nov 2026 20:40:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm9451339a34.24.2026.11.30.20.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:43 -0800 (PST)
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
Subject: [PATCH bpf-next v1 16/73] bpf: Let the kernel cancel a program in a global subprog
Date: Tue,  1 Dec 2026 05:38:43 +0100
Message-ID: <ffa8d6e5c92f5e940bfa79d771a9b3f860f55e06.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12343; i=memxor@gmail.com; h=from:subject:message-id; bh=KSOxczKmOFFThP6h45Fp4PKg7fPEV5+MCq1Ibdy6pog=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb850DsYZ39MTDe1MmSS5pAQ5/aXX/T98883LbLa65JyA 0yc7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJH0boZ/unGlmmvNnqZOcF12ypRnpu irpy83ftJd/P5X/WyzjNkcoQx/hX/zMj39mH1Nai/v7aAFLzTrP/D93NSVdHo963sOudzFjAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a global subprog can leave with unwind_exit only if the program
gave it one. In any other global subprog the kernel cannot cancel the
program. A may_goto that the verifier adds to one of its loops leaves the
loop, and the program is rejected when the global subprog calls a subprog
that can be cancelled. This loads as a static subprog and is rejected as a
global one:

  __weak long wait(void)
  {
          do { p = bpf_map_lookup_elem(&map, &key); } while (!p);
          return *p;
  }

The difference is the order of verification. The callers of a global
subprog are verified without it, and before it. To add an unwind_goto and
a landing pad at a call, the verifier has to know that the subprog can
leave with unwind_exit before it verifies the caller.

Let a global subprog leave with unwind_exit like a static one, and tell
its callers by starting the pass again:

  the pass        callers: wait() returns
                  wait():  cancelled at may_goto -> wait() is marked,
                           and so is each subprog that calls a marked
                           one without unwind_goto
  starts again    callers: wait() returns
                           wait() comes back with unwind_exit
                           -> unwind_goto, landing pad

The second outcome of the call is what callers have today for a global
subprog that has unwind_exit in the program.

Two points need care:

- The mark (did_unwind) goes to the next pass only if the program can
  still be cancelled in the subprog when the pass ends. The first pass
  takes the edge of may_goto in every loop without a bound, also in a
  loop that turns out to have a trip count and gets no may_goto.
- A chain of global subprogs costs one restart, not one per subprog,
  because all callers are marked at once.

What changes for programs that load today: when a loop has run too long in
a global subprog that the program calls, the program ends, as it does in a
static subprog. Until now the subprog left its loop.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  7 ++-
 kernel/bpf/fixups.c          |  7 +--
 kernel/bpf/pads.c            |  1 +
 kernel/bpf/verifier.c        | 84 ++++++++++++++++++++++++++++++++----
 4 files changed, 87 insertions(+), 12 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 893125e651d8..b2cd2f42b951 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1336,7 +1336,10 @@ struct bpf_subprog_info {
 	 * if a helper calls it, see subprog_cannot_unwind().
 	 */
 	bool bail_unwinds: 1;
-	/* it has an unwind_exit, or a state left it with unwind_exit in this pass */
+	/*
+	 * It has an unwind_exit, or a state left it with unwind_exit in this pass, or is expected
+	 * to, see mark_unwind_above(). For a global subprog the bit goes to the next pass.
+	 */
 	bool did_unwind: 1;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
@@ -1530,6 +1533,7 @@ struct bpf_verifier_env {
 	bool run_over_budget;		/* in one of its functions, see find_failing_path() */
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
+	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
 	bool calls_joined;		/* see flow_may_add_instance() */
 	bool extra_values;		/* a state can have constants that no run has */
 	bool new_linear_xreg;		/* see bpf_same_insns_unproven() */
@@ -2005,6 +2009,7 @@ int bpf_flow_edge_unproven(struct bpf_verifier_env *env, struct bpf_verifier_sta
 int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *caller,
 		    const struct bpf_verifier_state *exit, int call_idx);
 int bpf_insert_sites(struct bpf_verifier_env *env);
+void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env);
 bool bpf_insn_is_iter_next(struct bpf_verifier_env *env, struct bpf_insn *insn);
 bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 0614a48b90e5..9e4e4a239ed9 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -644,9 +644,10 @@ static bool site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_p
 /*
  * The main pass looked at more ways to unwind than the program has in the end: a loop that has a
  * trip count after all has no may_goto. Find the subprogs that get unwind_exit: those that are
- * left at a site. A call is a site if it calls one of them.
+ * left at a site. A call is a site if it calls one of them. The main pass asks the same when a
+ * global subprog unwinds, see settle_late_unwinds().
  */
-static void mark_subprogs_that_unwind(struct bpf_verifier_env *env)
+void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
 {
 	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	const struct bpf_pad_plan *plan;
@@ -793,7 +794,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 		err = -ENOMEM;
 		goto out;
 	}
-	mark_subprogs_that_unwind(env);
+	bpf_mark_subprogs_that_unwind(env);
 	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
 		cnt = collect_pads(env, s, new, pad_aux, &pads);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 1e97448f989f..bd6d1b2cd642 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -205,6 +205,7 @@ void bpf_pads_new_round(struct bpf_verifier_env *env)
 {
 	int i;
 
+	env->pads_late = false;
 	for (i = 0; i < env->prog->len; i++)
 		bpf_pad_plans_free(&env->insn_aux_data[i]);
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 81086ac450ed..6a3c539ebead 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3380,6 +3380,30 @@ static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 	return 0;
 }
 
+/*
+ * A subprog unwinds. What calls it without unwind_goto is unwound in turn, and so on. The callers
+ * of a global subprog among them have to know, see unwind_frame(): one more round will do for all.
+ */
+static void mark_unwind_above(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *si = env->subprog_info, *caller;
+	const struct bpf_insn *insn = env->prog->insnsi;
+	bool changed;
+	int i;
+
+	do {
+		changed = false;
+		for (i = 0; i < env->prog->len; i++) {
+			if (!bpf_pseudo_call(&insn[i]) || bpf_is_unwind_goto(&insn[i + 1]) ||
+			    !si[bpf_find_subprog(env, i + insn[i].imm + 1)].did_unwind)
+				continue;
+			caller = bpf_find_containing_subprog(env, i);
+			changed |= !caller->did_unwind;
+			caller->did_unwind = true;
+		}
+	} while (changed);
+}
+
 /*
  * 'call foo; unwind_goto pad' goes to the pad when foo left with unwind_exit.
  * JITs don't emit a branch for it. unwind_exit finds the pad by its return
@@ -6064,13 +6088,13 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	bpf_call_graph_mark_callees(&cg, BELOW_CB);
 
 	/*
-	 * What only the kernel calls returns to it: the main prog, the callback of a timer.
-	 * Callers of a global subprog look at can_unwind before the subprog is verified.
+	 * A function that the program calls can leave with unwind_exit or cancel_exit, if the JIT
+	 * supports them and the loader has CAP_PERFMON. A function that only the kernel calls, like
+	 * the main program or a timer callback, returns to the kernel.
 	 */
 	for (s = 0; s < cnt; s++) {
 		si[s].bail_unwinds = si[s].can_unwind ||
-				     (s && !bpf_subprog_is_global(env, s) &&
-				      env->prog->jit_requested && bpf_jit_supports_unwind() &&
+				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
 				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
 				      (cg.marks[s] & (CALLED | BELOW_CB)) == CALLED);
 		si[s].did_unwind = si[s].can_unwind;
@@ -12098,7 +12122,9 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			}
 		}
 
-		if (env->subprog_info[subprog].can_unwind) {
+		/* No state comes out of a global subprog, see unwind_frame() */
+		if (env->subprog_info[subprog].did_unwind &&
+		    env->subprog_info[subprog].bail_unwinds) {
 			struct bpf_verifier_state *branch;
 
 			err = check_unwound_return(env, *insn_idx, subprog);
@@ -21899,6 +21925,15 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
 
 	st->unwound = sub->bail_unwinds && !frame_is_top(st);
+	/*
+	 * The callers of a global subprog were verified before it. Mark them, and start the pass
+	 * again if the subprog still unwinds when the pass ends, see settle_late_unwinds().
+	 */
+	if (st->unwound && !sub->did_unwind && bpf_subprog_is_global(env, frame->subprogno)) {
+		sub->did_unwind = true;
+		mark_unwind_above(env);
+		env->pads_late = true;
+	}
 	sub->did_unwind |= st->unwound;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
@@ -22438,7 +22473,8 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 /* What the pass assumed about loops does not hold, see do_check_all() */
 static bool pass_needs_restart(struct bpf_verifier_env *env)
 {
-	return (env->restart && bpf_flow_loops_lost_bound(env)) || env->guards_late;
+	return (env->restart && bpf_flow_loops_lost_bound(env)) || env->guards_late ||
+	       env->pads_late;
 }
 
 /*
@@ -24024,12 +24060,41 @@ static int check_after_pass(struct bpf_verifier_env *env)
 	return 0;
 }
 
+/*
+ * A state left a global subprog with unwind_exit or cancel_exit, and the callers did not know. If
+ * the subprog still leaves that way after the pass, as bpf_insert_sites() will see it, did_unwind
+ * and did_cancel go to the next pass, in which the callers expect it.
+ */
+static void settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
+{
+	struct bpf_subprog_info *sub = env->subprog_info;
+	bool unwinds, late = false;
+	int s;
+
+	bpf_flow_drop_guards(env);
+	bpf_mark_subprogs_that_unwind(env);
+	for (s = 0; s < env->subprog_cnt; s++, sub++) {
+		unwinds = sub->can_unwind;
+		sub->can_unwind = initial->subprogs[s].can_unwind;
+		late |= unwinds && !initial->subprogs[s].did_unwind &&
+			bpf_subprog_is_global(env, s);
+		sub->did_unwind = unwinds;
+	}
+	if (late)
+		mark_unwind_above(env);
+	env->pads_late = late;
+}
+
 /* Returns the first error */
 static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
 	u32 level = env->log.level;
-	int ret;
+	int i, ret;
 
+	/* see settle_late_unwinds() */
+	for (i = 1; i < env->subprog_cnt; i++)
+		if (bpf_subprog_is_global(env, i))
+			initial->subprogs[i].did_unwind |= env->subprog_info[i].did_unwind;
 	restore_snapshot(env, initial);
 	kvfree(env->callx_edges);
 	kvfree(env->callx_index.slots);
@@ -24038,6 +24103,8 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 	bpf_flow_new_pass(env);
 	bpf_pads_new_round(env);
 	ret = do_check_main(env) ?: do_check_subprogs(env) ?: bpf_check_limits(env);
+	if (env->pads_late)
+		settle_late_unwinds(env, initial);
 	env->log.level = level;
 	env->pass_max_cost = U64_MAX;
 	return ret == -EINTR ? ret : env->err ?: ret;
@@ -24200,7 +24267,8 @@ static int log_failing_path(struct bpf_verifier_env *env, struct bpf_snapshot *i
  * There is no more precision when the budget is used up, or when no state was imprecise.
  *
  * A pass assumes what stops each loop, and checks it, see pass_needs_restart(). If the
- * assumption is wrong, the pass starts again.
+ * assumption is wrong, the pass starts again. It also starts again when a global subprog turns
+ * out to unwind and its callers did not know, see settle_late_unwinds().
  *
  * The log has the failing path. If there is none, or if it has a guess and the error of a pass
  * is real, the log has the basic block of an error. Below level 2 the later passes and the
-- 
2.53.1-Meta

