Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246884;
	b=BtkUpy2keNOm+/WTUqbYjWmH05tqvtaRtEmtGB3uGl5nIE2x8px6fHzP8GDvwinEHfdw
	 ZOkr3Swqa1jk90saXwZkILLAmnSa1dTYeZebYRA+3gzki78fQ+sCK3U06heWX2a3DBHLz
	 oNsOvAeodCRlGOjklvsDZsAMekQtI4q+y6mjCTIY3m51NzXcYZnRDfRiLQrkbes2l2jGw
	 B4nKKGMujPYuv8L6eKbAH+Os5mM662UKHV6WzwQKgZnQn0jD/Q4O2gHJOq8tOFdyVZO3H
	 Oruuy6VSeSY+xigVTM3+5z0h9gxuDXbEv4eLmCODOgHSMrbCHTcEHlnsPvlv2CFg67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PyuW+jMPfjIuZLynLTs1zduiDAnwnI/Xh4Qr7JJu/o4=;
	b=H/cB69jrC/GLlNgSOY2PVUeSewfG1MDTFq4odDjVfRzNMTO6U5XNd78dfajJ2wRjj3l7
	 2QDiqQ3B4TMBDLzHo3wt5k9BxgopbYjVWR36bm8Uj518icP6zcobXytEugYDMsmpqRRNc
	 qgPv/iC72BUf07kAyxP+on9k0QtY+Be1Hi/CAumR2hAyELsiiC1P0T+Q1mCqNklXA4CxL
	 sO6M2Cbl1JW/91xIHNmNBbNWLwzFDqfKg+jhcSPSuAhdHbF4CCrmY+3BI58mIY64t8m+N
	 ysMkpNyZ/twwxr4yDxQoUPqyEl5HFgKYdYxKEDGNDaepWfTSSJ7h786yzGNFZgYBGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XB3y/+Vc";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5618A606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5618A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XB3y/+Vc
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04fab527eso101965035ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246883; x=1796851683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyuW+jMPfjIuZLynLTs1zduiDAnwnI/Xh4Qr7JJu/o4=;
        b=XB3y/+VcICUqKPuphab1+NLhaGd+stQLaNYScQB8WLkBuLQYb94Cwis14WpEWl3K39
         ViZ9N+WuAn0pG1t0SLnaPX47lIMelpgisjsD+WdKAWNUkN5R9NH93gs6P4z1Ovi20cJi
         uC0xXzMBg2NaEu/9WUlwNC5WCESPHERLtG7U+sQ4m3axwrUj8M1d7Ug4khMF1b3q1hKu
         krBZsx1b3SBPV9Q+4mk5j8STC2ApD76/6kqz5GZkiQI70HCXrhZnXkzNTWk2UNApfzXO
         q6cKwONEcYlyRXKcy/dG12fScLC75V7LYNQs4HCerVYgv3m/cJqu2jIAJrLOE+9jZj5Y
         aEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246883; x=1796851683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyuW+jMPfjIuZLynLTs1zduiDAnwnI/Xh4Qr7JJu/o4=;
        b=AQsttcOP3Q5MrRdk1mQIKHV8Jz1tA6KH0ZYhtNdbkPTYaT8cZ/ibyz7iGldy9t+mZe
         tNbq/EYRp6vL2AaYbuwWguorw9EBYXmKNjLMABnFpKsXMCw73extb7FGQLQYl3lz86Ni
         2n+eBa1R37iD74OAsvtCjOWjykWGktqIpTn4KC5ns2BDsCxXEIifsz6BABql7+De4xZS
         1MkCD9PNiE0bJ95p+gsnOcuzgupZ6bbYq9xuWGfMI2YZ6isBtbsvPTAhWVvSj1MMpQX2
         gJ5SL17/ErU8+yfDp3gnnzw8ORo8bgbZkqS0g/xobYSWgpFxuifNI6NEaqWJ2yJ2g7tm
         Lo0Q==
X-Gm-Message-State: APuU4Z+vPdGls3XwGgjzTC7a4eD0Q+hsufFqCXs2xLz14Q8toW9w66nD
	YW/S8zCuSuRBSip8wEqEXCLj8ePK2eAUlAgQP+CsxINAuvZKc4Ce1Srszt/35g==
X-Gm-Gg: AZFdTZc0ukstp3Sy4QOdvfxaHMCmnvgNeu3jAoaPq2Ka1/aGYjWWzISSZeXO7o9J+xq
	Zr9ENVL6IuxNk67TF8Zb8kSdPfx8O+GRcIlYZeL2YoguxIOoxq2fu4eiQEfZHv/2QtuU/fJSoLj
	SeES8YBzbqpeIN9umWoGhkl33CrRk/D/w3gsZyoCarpKp0d7S2F6Aj8uheddRAMc8DkdnRlg2ph
	7F7Qa4K1KXxjcRInCgzDhVRQ3Wc0+IoKnuqcOQ7lUI9MzEbYThH+9YbtDiRfoilYhbDBuj/oZRV
	Nb/4DfHKBFhGip17pjeOgA59ABEDbSVYmqPohokeNK4kCGeSI9fAW9lk20F/NDprpVOI+YuxSJT
	v1xYk9MogWlbEMHtlksOnFdXkxx4nl1WWZfckC687BkPph1slBtxsz0PkmBqHxug7Jkma76gBU4
	8glWw5oWqezXfgtCUjO2+li4uhsXdaJWACTmWmrrXyoWBSxvW3lSp1FMJP+wzMb1Hv0WIrJGwW8
	5SJrY3fnqyYqCarvfzRtm60G5Xrv831NrZb1Xi4lFbasibWHGg2nuh0SyT1qAxuHoSLYttzXtrl
	Fz3bYl0dwqLuVSseVwLVMeq8w889jIDe3rfk1pXoBHcDwull/9r3ituMYGrIGocD6WEZPLfXmZO
	bYHplW4IOBgxPxcuotT3pfmzNJVwCfJP3kuJRGLt3EuEY8BuGtNJUq3n6HqU2hd8zT2WQhAH5JA
	==
X-Received: by 2002:a17:902:e551:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f03f232b03mr474348425ad.41.1796246883296;
        Wed, 02 Dec 2026 13:28:03 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm179771635ad.42.2026.12.02.13.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:02 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 3/7] bpf: Generate landing pads for many main programs
Date: Wed,  2 Dec 2026 21:27:39 +0000
Message-ID: <20261202212743.647706-4-alexei.starovoitov@gmail.com>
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

A function that main programs share has one landing pad per site, and it
has to be right for all of them:

  static int f(bool lock)            prog1: f(false)
  {                                  prog2: f(true)
          if (lock)
                  bpf_rcu_read_lock();
          while (...)                <- cancelled here
                  ;
          if (lock)
                  bpf_rcu_read_unlock();
  }

Each pass starts with no records of the sites, so the pad would be for the
last main program only. Start the passes of a main program with a copy of
what the ones before it recorded. Settle the pads after each main program,
so that its passes can fix its errors, and undo that until the last one.

A main program that is proven is not checked again. Reject the load when
a later one changes a site that it went through:
- a global function can be cancelled, and its call did not expect that
- an access to arena where nothing was held needs a pad that releases
- a function cannot be cancelled any more, so its may_goto jumps
For the same reason don't change what is handed over to its functions.

The pad of a main program returns the value of its struct_ops member and
passes the entry to ->cancelled(). An async callback passes the owner.
With bpf_throw() pads pass on the value that a shared function leaves
with, so reject main programs that have different values.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf_verifier.h |  9 +++++-
 kernel/bpf/pads.c            | 59 ++++++++++++++++++++++++++-------
 kernel/bpf/verifier.c        | 63 ++++++++++++++++++++++++++++++++----
 3 files changed, 112 insertions(+), 19 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index e0eb2cce3180..619df34f0ced 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1614,6 +1614,12 @@ struct bpf_subprog_info {
 	bool bail_unwinds: 1;
 	/* bail_unwinds as it was before the first pass, see check_funcs() */
 	bool bail_unwinds_at_first: 1;
+	/* a main prog that is not checked again gets to it, see check_proven_mains() */
+	bool proven: 1;
+	/* a call of the global subprog took it for one that does not unwind, or is not cancelled */
+	bool call_skips_unwind: 1;
+	bool call_skips_cancel: 1;
+	bool leaves_unexpected: 1; /* and it does */
 	/*
 	 * It has an unwind_exit, or a state left it with unwind_exit in this pass, or is expected
 	 * to, see mark_unwind_above(). For a global subprog the bit goes to the next pass.
@@ -1749,6 +1755,7 @@ static inline u32 bpf_stack_depth_of_prog(const struct bpf_subprog_info *sub)
 struct bpf_main_prog {
 	struct bpf_prog *prog;
 	u32 subprog; /* until dead code is removed */
+	int cancelled_retval;
 };
 
 static inline u16 bpf_in_stack_arg_cnt(const struct bpf_subprog_info *sub)
@@ -2526,7 +2533,7 @@ void bpf_pad_note_section(struct bpf_verifier_env *env, enum bpf_pad_class class
 void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			 const struct bpf_func_state *caller, int call_idx, bool plain);
 size_t bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
-void bpf_pads_new_round(struct bpf_verifier_env *env);
+void bpf_pads_keep(struct bpf_verifier_env *env, struct bpf_pads_moved *kept);
 void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, bool save);
 size_t bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt);
 struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 70a972716385..befe9a729115 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -492,19 +492,52 @@ size_t bpf_pad_note_free(struct bpf_pad_note *note)
 	return bytes;
 }
 
-/* A pass or a path-sensitive run begins */
-void bpf_pads_new_round(struct bpf_verifier_env *env)
+static int copy_plans(struct bpf_verifier_env *env, struct bpf_pad_plan **to,
+		      const struct bpf_pad_plan *plan)
+{
+	for (; plan; plan = plan->next, to = &(*to)->next) {
+		*to = kmemdup(plan, sizeof(*plan), BPF_VERIFIER_GFP);
+		if (!*to)
+			return -ENOMEM;
+		env->mem += plan->bytes;
+		(*to)->next = NULL;
+		(*to)->ents = !plan->ents ? NULL :
+			kmemdup_array(plan->ents, BPF_PAD_MAX_ENTS, sizeof(*plan->ents),
+				      BPF_VERIFIER_GFP);
+		(*to)->callee = !plan->callee ? NULL :
+			kmemdup_array(plan->callee, roundup_pow_of_two(plan->nr_callees),
+				      sizeof(*plan->callee), BPF_VERIFIER_GFP);
+		if (!(*to)->ents != !plan->ents || !(*to)->callee != !plan->callee)
+			return -ENOMEM;
+	}
+	return 0;
+}
+
+static int copy_notes(struct bpf_verifier_env *env, struct bpf_pad_note **to,
+		      const struct bpf_pad_note *note)
+{
+	for (; note; note = note->next, to = &(*to)->next) {
+		*to = kmemdup(note, sizeof(*note), BPF_VERIFIER_GFP);
+		if (!*to)
+			return -ENOMEM;
+		env->mem += sizeof(*note);
+		(*to)->next = NULL;
+	}
+	return 0;
+}
+
+/*
+ * A pass adds to what the main progs before this one recorded: a pad is for the states of all of
+ * them. The records have just moved out of @kept. Put a copy back for the next pass.
+ */
+void bpf_pads_keep(struct bpf_verifier_env *env, struct bpf_pads_moved *kept)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	int i;
 
-	env->pads_late = false;
-	env->pad_skip_gen++;
-	for (i = 0; i < env->prog->len; i++, aux++) {
-		env->mem -= bpf_pad_plans_free(aux);
-		env->mem -= bpf_pad_note_free(aux->pad_note);
-		aux->pad_note = NULL;
-	}
+	for (i = 0; i < env->prog->len && !env->no_mem; i++, aux++, kept++)
+		env->no_mem = copy_plans(env, &kept->plans, aux->pad_plans) ||
+			      copy_notes(env, &kept->note, aux->pad_note);
 }
 
 /*
@@ -2346,7 +2379,9 @@ static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_
 int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
-	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)env->prog->aux) };
+	u32 main = env->subprog_info[subprog].main;
+	struct bpf_prog *prog = main ? bpf_subprog_main_prog(env, subprog) : env->prog;
+	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)prog->aux) };
 	int value_off = env->subprog_info[subprog].value_off;
 	int src = bpf_site_value_reg(plan->kind), dst = BPF_REG_0;
 	bool passes_on = bpf_pad_passes_on(env, subprog, plan->kind);
@@ -2354,7 +2389,7 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	int class, i, n = 0;
 
 	/* the main program hands the value to the exception callback */
-	if (bpf_subprog_is_main(env, subprog) && env->exception_callback_subprog)
+	if (main && env->exception_callback_subprog)
 		dst = BPF_REG_1;
 	if (plan_saves_value(env, plan, subprog)) {
 		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, src, value_off);
@@ -2385,7 +2420,7 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	} else if (passes_on) {
 		/* no call: R0 and R2 are what unwind_exit left */
 	} else if (!bpf_site_has_value(env, subprog, plan->kind)) {
-		buf[n++] = BPF_MOV64_IMM(dst, bpf_cancelled_retval(env));
+		buf[n++] = BPF_MOV64_IMM(dst, env->mains[main ? main - 1 : 0].cancelled_retval);
 	} else if (src != dst) {
 		buf[n++] = BPF_MOV64_REG(dst, src);
 	}
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 2c6dc44f4e74..f6fda89be3e6 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12685,10 +12685,12 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		 * known to leave without returning: with unwind_exit and with cancel_exit.
 		 */
 		for (i = 0; i < 2; i++) {
-			const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+			struct bpf_subprog_info *sub = &env->subprog_info[subprog];
 			struct bpf_verifier_state *branch;
 			bool kernel = i;
 
+			sub->call_skips_unwind |= !sub->did_unwind;
+			sub->call_skips_cancel |= !sub->did_cancel;
 			if (!(kernel ? sub->did_cancel : sub->did_unwind) || !sub->bail_unwinds)
 				continue;
 			err = check_unwound_return(env, *insn_idx, subprog, kernel);
@@ -24814,6 +24816,7 @@ static int do_check_main(struct bpf_verifier_env *env)
 	int ret;
 
 	enter_main(env, env->pass_main);
+	env->mains[env->pass_main].cancelled_retval = bpf_cancelled_retval(env);
 	env->insn_idx = sub->start;
 	ret = do_check_common(env, sub - env->subprog_info, env->prog->sleepable) ?:
 	      do_check_subprogs(env);
@@ -25016,18 +25019,39 @@ static int settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_sn
  */
 static int mark_used_sites(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
 {
+	struct bpf_subprog_info *sub = env->subprog_info;
 	int s, err;
 
 	bpf_flow_drop_guards(env);
 	err = bpf_mark_subprogs_that_unwind(env, true);
 	bpf_pads_mark_used(env);
-	for (s = 0; s < env->subprog_cnt; s++) {
-		env->subprog_info[s].can_unwind = initial->subprogs[s].can_unwind;
-		env->subprog_info[s].can_cancel = initial->subprogs[s].can_cancel;
+	for (s = 0; s < env->subprog_cnt; s++, sub++) {
+		sub->leaves_unexpected = (sub->can_unwind && sub->call_skips_unwind) ||
+					 (sub->can_cancel && sub->call_skips_cancel);
+		sub->can_unwind = initial->subprogs[s].can_unwind;
+		sub->can_cancel = initial->subprogs[s].can_cancel;
 	}
 	return err;
 }
 
+/* The next main prog adds to the records. See if they can be settled, and put them back. */
+static int try_pads_settle(struct bpf_verifier_env *env)
+{
+	struct bpf_snapshot *unsettled = save_snapshot(env, NULL);
+	int err;
+
+	env->no_mem |= !unsettled;
+	if (!unsettled)
+		return -ENOMEM;
+	restore_snapshot(env, unsettled);
+	bpf_pads_keep(env, unsettled->pads);
+	err = bpf_check_limits(env) ?: bpf_pads_settle(env);
+	if (!err && !pass_needs_restart(env))
+		restore_snapshot(env, unsettled);
+	free_snapshot(env, unsettled);
+	return err;
+}
+
 /* Returns the first error */
 static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
@@ -25067,7 +25091,7 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 	kvfree(env->callx_index.slots);
 	env->callx_index = (struct bpf_index){};
 	bpf_flow_new_pass(env);
-	bpf_pads_new_round(env);
+	bpf_pads_keep(env, initial->pads);
 	ret = do_check_main(env) ?: bpf_check_limits(env);
 	if (env->pads_late) {
 		err = settle_late_unwinds(env, initial);
@@ -25096,7 +25120,7 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	 * Only the sites that the program keeps count. Hidden slots add to the stack of a
 	 * function, so the landing pads are settled before the stack is checked.
 	 */
-	ret = mark_used_sites(env, initial) ?: bpf_pads_settle(env);
+	ret = mark_used_sites(env, initial) ?: last ? bpf_pads_settle(env) : try_pads_settle(env);
 	/* The limit on cost or a signal is no error of the program, see do_check_all(). */
 	if (ret == -EINTR || (ret && env->over_limit))
 		return ret;
@@ -25243,6 +25267,8 @@ static bool hand_over_more(struct bpf_verifier_env *env, struct bpf_snapshot *in
 	int s;
 
 	for (s = 1; s < env->subprog_cnt; s++) {
+		if (initial->subprogs[s].proven)
+			continue;
 		args = env->subprog_info[s].asks_args & ~initial->subprogs[s].owns_args;
 		initial->subprogs[s].owns_args |= args;
 		more |= args;
@@ -25286,6 +25312,8 @@ static bool try_more(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 		return false;
 	env->handed_back = true;
 	for (s = 1; s < env->subprog_cnt; s++) {
+		if (initial->subprogs[s].proven)
+			continue;
 		owned |= initial->subprogs[s].owns_args;
 		initial->subprogs[s].owns_args = 0;
 	}
@@ -25491,13 +25519,34 @@ static int do_check_all(struct bpf_verifier_env *env)
 static int check_proven_mains(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_subprog_info *sub = env->subprog_info;
 	int i;
 
+	/* the pads of the callers pass on the value that a shared function leaves with */
+	if (env->has_throw &&
+	    env->mains[env->pass_main].cancelled_retval != env->mains[0].cancelled_retval) {
+		verbose(env, "programs with bpf_throw return different values when cancelled\n");
+		return -EINVAL;
+	}
 	for (i = 0; i < env->prog->len; i++) {
 		if (aux[i].needs_guard && aux[i].no_guard_edges) {
 			verbose(env, "loop at insn %d needs may_goto for some programs only\n", i);
 			return -EINVAL;
 		}
+		if (aux[i].fault_empty && bpf_pad_plan(&aux[i], BPF_SITE_FAULT)) {
+			verbose(env, "insn %d needs a landing pad for some programs only\n", i);
+			return -EINVAL;
+		}
+	}
+	for (i = 0; i < env->subprog_cnt; i++, sub++) {
+		if (sub->leaves_unexpected || (sub->stuck && sub->soft_unwinds) ||
+		    (sub->proven && sub->bail_unwinds != sub->bail_unwinds_at_first)) {
+			verbose(env, "%s() can be cancelled for some programs only\n",
+				bpf_subprog_name(env, i));
+			return -EINVAL;
+		}
+		sub->bail_unwinds_at_first = sub->bail_unwinds;
+		sub->proven = aux[sub->start].seen;
 	}
 	return 0;
 }
@@ -25513,6 +25562,7 @@ static int do_check_mains(struct bpf_verifier_env *env)
 		env->max_cost = max_cost;
 		env->max_mem = max_mem;
 		bpf_flow_new_main(env);
+		env->handed_back = false;
 		err = do_check_all(env);
 		if (!err && env->main_cnt > 1)
 			err = check_proven_mains(env);
@@ -26762,6 +26812,7 @@ static int finish_entry(struct bpf_verifier_env *env, int s)
 	aux->max_tp_access = sub->max_tp_access;
 	aux->changes_pkt_data = sub->changes_pkt_data;
 	aux->might_sleep = sub->might_sleep;
+	aux->can_unwind = func->aux->can_unwind;
 	aux->stack_depth = sub->stack_depth;
 	aux->verified_insns = sub->insns_total;
 	aux->subprog_start = start;
-- 
2.55.0

