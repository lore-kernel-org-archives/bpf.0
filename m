Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261255;
	b=5ZK30d2936GtbC4QcctO9O0GdLMJGUGsUtF6l+4W5WFCieSPf3uBQN3RVpuJnI1aJWJm
	 xcOQ/S0RvsrENmXmbPMX8nqnYiiz1TgKOaJ50M9/Vo7E2/f/x2T5KY66ptYaPaMPjTYVx
	 7YLeB2oFXN9pPMQyuRz5aTl+FGD7xx00a0riyznQ6x5C947dyOJsYO+33gWl3bHhaKUSe
	 wkhly0P1YJCzTDEqvNOEMvqPce+sCRpbwoJoAtaZHmtPANxVHF46usC8UVNR8L/U7jFR0
	 IZZo8NI64ViBO8SHitdcdojeDc+2EKglb9swJM4yJOvPZUo/L9J0aNn9+3+qHFU2NoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y4S/zQg4SjUWbrr0K1mkuXaCJbQgUAZkqelkoNKlMsc=;
	b=tz1OvaOvfUpyCGIvwzuvywkRxFL99UXjuorz+U4lROZY7Hg6kaupmcFgX1ESilMFxih7
	 +9O83eNN6ia02b+Z9Yf9bFUwzT8pBB0VM6tio20xpg4uJ65gSUrDPT0yDU4bnHUDUC9bw
	 anBFqbaLaZkYKaXCSB/fmdMEIDTty3+nESB2l3Swq/OUppRdGCmbIIv7i5eAo1Chq9O0J
	 v+ro5Qp2sWGE8T5SKsj3iJ0aaNvbgBHj4CE+vwN6Kb+mcqdk9HZbAbd43GcqvgUEMGynP
	 kuUa5NmFDlohnnWwJG4aFMFcr1VP6g6mApw2vI/UsYNdzXsLyh7/a+sx64glWqBkspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCfUqwWF;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FDD606A330
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FDD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCfUqwWF
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb684859cbso7891390a12.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261254; x=1796866054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4S/zQg4SjUWbrr0K1mkuXaCJbQgUAZkqelkoNKlMsc=;
        b=RCfUqwWF22Zn2U8j4jDkE48gFJtFPSH6l6MuBbfp1b8XkwBe07Vn1bqx05W0nofk9t
         /AAH2+qhrQaDIOQn4LOYe509FIW+oi6n7ZIETuXACr3LLKc/6z+OxfEzGyUe9haUVRri
         qmLJTIJA0qDFjtTPUIuKrQFZrMZFpqEc2Z8YLnknXU5v8c7pBImw+gW8lH4lkDWR9Hot
         RjlyAMH3JK6IlMfOV0XApiLJ4bGg6aag1xjVLWwStirhQYar39hFoUq1MT3jVw4K7KpK
         ut/vsD7l9xU9Z2OSJs20UDO8uIxsX+xywtALO60/I/jhmsZNl4dD+HKG9U/QsN8nthAN
         i7+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261254; x=1796866054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4S/zQg4SjUWbrr0K1mkuXaCJbQgUAZkqelkoNKlMsc=;
        b=Vj7lBTF0GKpKKaQOTsx0msAUjUb8kvZT2oW4Y4ctZeBeMvdxQ1rmfYRZ1AAIdvIbG4
         sQzYUnpmhNDMDac8bNcwbleHbu3bKkVRaj0Ijpu0tcNUr8FLZYnZpEe77BDyp4j0bcYW
         SYPvbNsyqt82QpGpSQ0FrmhARsxY2Y9hj0/PblqWMnU41C7sU6QKEyLSo4+baizXdg4P
         q14HgX9gcP9IEyQgBoU3AQ9D3Gb0D94drd8yl+Wd4YJpR+NY8WpkzQ5+Z8GBBFqFPg8u
         cRmyQJ8hb4WlU+l7samErr82XDsx722s3UO0GAf0bWapoSJGgp18kPIfobPLKmZQOZg/
         DCyQ==
X-Gm-Message-State: APuU4Z+pVPqnIbWrJatZ8njclGUjZxKzf/z5R8GSNxOkd1LXBZUqkUX3
	AUBMLoYSdR6CUWWErQobwBGmOU6uw4GhpbCxjA77OjdClIgv32/i8MwvzYrOsg==
X-Gm-Gg: AZFdTZe/e5XqVbkWEMN3/UI9MlJuf8M3eKzJDxL3s5BgFgNCZdK+c2ay6Naje5agZtj
	aX4RpVnoliOldJRcK41yIR+tY0+TfVoXBOv5wv6bQ3QMgc0um5zclSrW6U9bQ36Cx8Um0rVoMTf
	W37lV07TuJgef0Neld1UacV7R0Vhs0V2VXdf+/T68uouD32Hj5PBvV5EoChbcEpetTUZqaXrMMH
	4j+SqDP4PeJr1LgS5NLAjtYM9GRWkRminaugphqSNIbwBLsGV49OZbJ+MdrfSVZJtGoaOYV6qZX
	cITZ45J6VKmuddKxGuhVeYHEFMaqRUq66FTCjo6raIGKAc3BSvB0XxmJHq9yz71Z132oX4dPtLC
	VMEyhJp4hYExM5NvlK8f+5WhOaIQ7Gofy4ANCemGmIYnd0PMALEeQRF5poxhpx7zBsQE28XLjip
	irHsIf0eHyyMAPR3gkXoBhcYpJY7Qp6KD2HMp43FeSrtzDfWpxNwzmD+xCD6rJV3I6TY4kMSvem
	tDc30G5OdxJqxIc/mqeKrkojorhEgJKL7qNfEJn6FIlXXswjC4mfAjy6Lx4T52ATDcDgHj6qVZk
	Jkb98/qLYAbm7x6VMMkJgQ90xqiLxdY4W9CacJIihdsG7XUyBHLJL4myn2lOZ6LWJ6ZVpH1cQ+/
	4bPeV1vS7LbxNkpgJyFvpTOZrqOxtijZJNcjnIzHOXFKo7DN9gi7PkDu3SDSS7qhT8o3mPnNhTg
	==
X-Received: by 2002:a17:90b:3f10:b0:3b4:1982:45b4 with SMTP id 98e67ed59e1d1-3b41cb212d5mr40888221a91.57.1796261254174;
        Wed, 02 Dec 2026 17:27:34 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm1573003a91.9.2026.12.02.17.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:27:33 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/3] bpf: Check a global function once for all entries
Date: Thu,  3 Dec 2026 01:27:19 +0000
Message-ID: <20261203012720.2449662-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
References: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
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

A global function is checked again for each main program that calls it,
unless the type converts ctx access. So struct_ops, kprobe and tracepoint
programs share the code, but not the time to verify it.

32 kprobe programs that call the same 65 global functions:

  copies 1.12 s, shared 0.71 s -> 0.10 s, verified insns 922751 -> 28990

Verified insns of scx_lavd 54574 -> 46541, scx_rusty 12697 -> 8703.

Check it once. What depends on the attach point in a function without ctx
is which helpers, kfuncs and maps it may use, and the value of bpf_throw().
So before the passes of a main program ask for each such insn that was
seen in the functions that it gets to. When the answer is no, check the
function and its callers again, as before. The same for a function with
ctx.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/bpf/verifier.rst | 20 +++------
 kernel/bpf/verifier.c          | 78 ++++++++++++++++++++++++++++------
 2 files changed, 72 insertions(+), 26 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index aba25fefb4f5..4351fe4b7010 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -1153,19 +1153,13 @@ any member, sleepable or not.
 Each main program has passes of its own and the full limit on cost, see
 ``do_check_mains()``. The passes start with no precision, and with the fixups of
 the programs before it. ``enter_main()`` makes ``env->prog`` answer for the
-attach point of the main program. What it calls is checked like this:
-
-=============================================  ===================================
-function                                       checked
-=============================================  ===================================
-static                                         for each main program that calls it
-global, the type does not convert ctx access   the same
-global, the type converts ctx access           once
-=============================================  ===================================
-
-Main programs of a type that converts ctx access, like tc and XDP, are the same
-to a function. For other types, like struct_ops and tracepoints, the ctx, the
-kfuncs and the valid results depend on the attach point.
+attach point of the main program.
+
+A static function is checked for each main program that calls it. A global
+function is checked once. It is checked again for a main program when it gets
+the ctx, or when it gets to an insn that depends on the attach point, like the
+call of a kfunc, see ``mark_check_again()``. Main programs of a type that
+converts ctx access, like tc and XDP, are the same to a function.
 
 An insn has one fixup, a loop has one ``may_goto`` and a site has one landing
 pad for the states of all main programs. A main program that is proven is not
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 461a0db06b87..d4598b6cd440 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12572,13 +12572,16 @@ static int check_static_func_call(struct bpf_verifier_env *env, int subprog,
 	return 0;
 }
 
-/*
- * Where ctx accesses are converted all main progs are the same to a global subprog.
- * Otherwise the ctx, helpers and kfuncs depend on the attach point, so check it for each.
- */
-static u32 subprog_caller(struct bpf_verifier_env *env)
+enum { SUBPROG_IN_PASS = BIT(0), SUBPROG_CHECK_AGAIN = BIT(1) };
+
+/* A global subprog is checked when this is not the main prog that it's verified for */
+static u32 subprog_caller(struct bpf_verifier_env *env, int subprog, int context)
 {
-	return 1 + (env->ops->convert_ctx_access ? 0 : env->cur_main);
+	u32 verified = subprog_aux(env, subprog)->verified[context];
+
+	if (verified && !(env->calls.marks[subprog] & SUBPROG_CHECK_AGAIN))
+		return verified;
+	return 1 + env->cur_main;
 }
 
 static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
@@ -12640,12 +12643,9 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		if (env->log.level & BPF_LOG_LEVEL)
 			verbose(env, "Func#%d ('%s') is global and assumed valid.\n",
 				subprog, sub_name);
-		if (in_sleepable_context(env))
-			sub_aux->called[BPF_FUNC_CTX_SLEEPABLE] = subprog_caller(env);
-		else if (has_rcu_read_lock(env))
-			sub_aux->called[BPF_FUNC_CTX_NON_SLEEPABLE] = subprog_caller(env);
-		else
-			sub_aux->called[BPF_FUNC_CTX_NO_RCU_LOCK] = subprog_caller(env);
+		i = in_sleepable_context(env) ? BPF_FUNC_CTX_SLEEPABLE :
+		    has_rcu_read_lock(env) ? BPF_FUNC_CTX_NON_SLEEPABLE : BPF_FUNC_CTX_NO_RCU_LOCK;
+		sub_aux->called[i] = subprog_caller(env, subprog, i);
 		returns_void = subprog_returns_void(env, subprog);
 		if (env->subprog_info[subprog].changes_pkt_data)
 			clear_all_pkt_pointers(env);
@@ -25567,11 +25567,62 @@ static void mark_pass_subprogs(struct bpf_verifier_env *env)
 	for (s = 0; s < env->subprog_cnt; s++)
 		marks[s] = last || s == env->mains[env->pass_main].subprog ||
 			   sub[s].addr_taken || sub[s].recursive;
-	bpf_call_graph_mark_callees(&env->calls, BIT(0));
+	bpf_call_graph_mark_callees(&env->calls, SUBPROG_IN_PASS);
 	for (s = 0, env->pass_len = 0; s < env->subprog_cnt; s++, sub++)
 		env->pass_len += marks[s] ? sub[1].start - sub->start : 0;
 }
 
+/* Is the insn valid for this main prog, if it is valid for another one? */
+static bool valid_for_main(struct bpf_verifier_env *env, int idx)
+{
+	struct bpf_insn *insn = &env->prog->insnsi[idx];
+	const struct bpf_func_proto *fn;
+
+	/* the value is the result of the main prog */
+	if (env->has_throw && (bpf_is_throw_kfunc(insn) || bpf_is_unwind_exit(insn)))
+		return false;
+	if (bpf_pseudo_kfunc_call(insn))
+		return btf_kfunc_is_allowed(find_kfunc_desc_btf_cached(env, insn->off), insn->imm,
+					    env->prog);
+	if (bpf_helper_call(insn))
+		return !bpf_get_helper_proto(env, insn->imm, &fn) &&
+		       fn == env->ops->get_func_proto(insn->imm, env->prog) &&
+		       (!fn->allowed || fn->allowed(env->prog));
+	if (env->prog->sleepable && bpf_is_ldimm64(insn) &&
+	    (insn->src_reg == BPF_PSEUDO_MAP_FD || insn->src_reg == BPF_PSEUDO_MAP_IDX))
+		return map_needs_no_rcu(env->used_maps[env->insn_aux_data[idx].map_index]);
+	return true;
+}
+
+/*
+ * A global subprog is checked once. Check it again for this main prog when it has the ctx, or gets
+ * to an insn that depends on the attach point. Where ctx accesses are converted it's one for all.
+ */
+static void mark_check_again(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *sub = env->subprog_info;
+	u16 *marks = env->calls.marks;
+	int s, i;
+
+	if (!env->pass_main || env->ops->convert_ctx_access)
+		return;
+	bpf_add_cost(env, env->pass_len, BPF_COST_SCAN);
+	enter_main(env, env->pass_main);
+	for (s = 0; s < env->subprog_cnt; s++)
+		for (i = sub[s].start; i < sub[s + 1].start && marks[s] == SUBPROG_IN_PASS; i++)
+			if (env->insn_aux_data[i].seen && !valid_for_main(env, i))
+				marks[s] |= SUBPROG_CHECK_AGAIN;
+	enter_main(env, 0);
+	bpf_call_graph_mark_callers(&env->calls, SUBPROG_CHECK_AGAIN, 0);
+	for (s = 0; s < env->subprog_cnt; s++) {
+		for (i = 0; i < sub[s].arg_slot_cnt; i++)
+			if (sub[s].args[i].arg_type == ARG_PTR_TO_CTX)
+				marks[s] |= SUBPROG_CHECK_AGAIN;
+		if (!(marks[s] & SUBPROG_IN_PASS))
+			marks[s] = 0;
+	}
+}
+
 /* Each main prog has passes of its own. They start from what the progs before it wrote. */
 static int do_check_mains(struct bpf_verifier_env *env)
 {
@@ -25583,6 +25634,7 @@ static int do_check_mains(struct bpf_verifier_env *env)
 		env->max_cost = max_cost;
 		env->max_mem = max_mem;
 		mark_pass_subprogs(env);
+		mark_check_again(env);
 		bpf_flow_new_main(env);
 		env->handed_back = false;
 		err = do_check_all(env);
-- 
2.55.0

