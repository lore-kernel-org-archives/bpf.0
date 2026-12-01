Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100160;
	b=XLjMEtvN7lJGJRrBdkZNI/fZZHAQ69X0JOjrcbOfwgOShvODfoao3qrZEoC8KOq8T9BF
	 V5ftXrshqeNzY/FQEDhMNrkA2PZz2LFNJgoDArF4gNIHlNHaC4eVt5TgMe/6cUl32S1pC
	 8Xzisu5FCS4alOKPI7rbLJFnsLQKD5TlMZ/+iFsy9pAO70PZYn/pzydtjOX7bZ0ivNFKb
	 ierEyz87hZdSg8++zAf0LHmZfd3aqNxMCqWPiN30KJFprIYKBAPTGS3T3M+fAU0cOR8Yd
	 uJ1YnPTSk+1GJ9AzPYb1G4wJnWKkSS1owL8PvSulE7Im9G97pT7KYlJ2Zms+OU8Fk1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=37756589qrSSCwugrshAxrMtudbN11YSjbIgZ7oRiZg=;
	b=VLvJASwLLwGPPptGABpfqm+SBjw9QefyOMsfgxCpP8M3Tiolx5iJ4i8iL4a5ElIUNJQm
	 xPOEHrcqINV0qYyWCfKkIHjMhjQiBmzOA8GjQkVsiGsOe+ybrvuZ9drob4aEWn2uA/z6e
	 cc/XWFHn75N7hJMGqK0a2awdGmwjGwbwjzRAr0Wx3aHd4vxUOFi9hMyF7tSSMD9Z9pn78
	 QFAb2vosrnkMI9dgWgSznSUlzUvSsNBo349KooQBZ/calmMkJdKIXOxJLM3ycT5uh/wsi
	 sb2rm8bj0kvgJ5d+HdhWUI/zQJorF+HXWKOMlZcEsAOIBCwKLdp+uY3IQSN9wjoOeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPdMS4vE;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76AC606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPdMS4vE
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8629eb92bebso3903867a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100158; x=1796704958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37756589qrSSCwugrshAxrMtudbN11YSjbIgZ7oRiZg=;
        b=UPdMS4vEARSj5F5+JXK/2aJRTwmM+4KKWQCSAd8cTa6AoqFUlggeXA+IIt8Y7JgbnK
         hAAzhi9oUbHo2xqjysOwZC/hu7u5N0CpG1bg/A+mHbVo4g4AOeChcuAJ3HGWOQCLBMGB
         kCA56SFMbR/3csDf1UoVL/nBEbEDwm6qOcu3VuPoZtdzK9UNzSfkyG1GIkaWD23scB2d
         yMne+zXiF8xXk2R06cIaJ/h+nmYT5/KP5lMtVxJlZe5QW5DpMUSK7YoUrHSE/Scdtauz
         awXzKz4Py51xnEW3pPNdFS0prBJnQvzaS1kIek8qoSkHz32Z+b1Ciuoa6BtkvmPW7Sbu
         0VVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100158; x=1796704958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37756589qrSSCwugrshAxrMtudbN11YSjbIgZ7oRiZg=;
        b=ISZs5XHYgqq8dNLsAWbADyoDVkVgYD9oxtVDyuIsmcNTlcLNGT3r6DIa+qv5vULnJq
         sm4Emv9Atn28RoACQ/vQ3sPpWuRBhZd7sSLnuwTxfjAODI5wwxkhdM2jw4/8CVa8INnU
         Zya9RhK3RxZMAKL2NCjTRM5LGXz2ZdiDzNcsdKtpPN4UPBqW44UNsmg0PqgMKhTlEE85
         Mke5xzq5oM/5U8aHS/E2ykggS44fb3Qn0SweT+Wdnt7UYf/i0a67v5vgr24o2iif2CBe
         /wldWzd11d5YHPqX9XvihKctx8xyGbOPZZeflcFm61xRCS3mGtrC+kcpLBSB1hbA7OQH
         bIRQ==
X-Gm-Message-State: APuU4Z9zTwhvzrFF9GXvbB/+IWp8HFBLJHJu18wDEB06zknwDy8a2NGF
	EWtfke0xzknA/Jo68fddCrlTvWUNcPQI2K0r3SUOiI2eCf/MyNgvQszsl5fvUOfiFU8=
X-Gm-Gg: AZFdTZc44qq1O+kAjtwHi/GSMmeFcAd/hJUrkCEuFEY97wRZw60umn/SxwjJ47C0DWP
	fVDfl4f77kYiERuz2lkC7Ybfc2ST2d6zXel5DzxNmvGT1/JnL3wy7iaGVXlJk01vVLEnrX7+Gfj
	kzZQrsgBOTN9mrqkxUzJlESAD6EiDsJygFXTTh4Ks9dcwOyPddbACWhHpTQsVoy2MOYbWPskdKH
	NS96bAgF5Ft3ofr/i3rq4qewsYz15rEzC6OyY3bH+9Ef5lV/JnnDrPAYW52SvaF3xENl/06wWcp
	ZSRSiCgi4Mp4u8oawU/UIzbH7TDp3O+sD/yjoukjgtLTIY6lS1nugvvBZAUcf+rHInOwP02y3go
	qbXheRPqqzQVti+317xy0f3IM0nCkiwSASeIEJ8z/09H0zFhNimeThbm9XyaiQiwvhJmV/H3f/8
	YcCMrBNfUVd6XoewZefk4rlyfrLWyRCxhHomHb/1N9B0MTvCUYzBjz2jmRijAS289SW14cmfKgg
	QZRp+pl5Q98rhcD1MxZ66itIALioed1R1swjfvLKeOdfMplWxs+Ggy+KkRUrfkO5X7qmtWLLABb
	bVFT8ezJ7xMZlw0/vU9mkfpzl5rUdixeZrIdMl7jlHTUPc8FJFl11WsvrK81kGEZqLMmoaplXc1
	Ce1alS3L36HW+0UlB138fjAOlisLVpWRJNFo=
X-Received: by 2002:a05:6808:2f08:b0:567:cd59:7dd5 with SMTP id 5614622812f47-57a0cdde4famr37918511b6e.68.1796100157369;
        Mon, 30 Nov 2026 20:42:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:7::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3575f5bfsm26893531b6e.14.2026.11.30.20.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:35 -0800 (PST)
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
Subject: [PATCH bpf-next v1 50/73] bpf: Reject a program that has no landing pad for a fault in arena
Date: Tue,  1 Dec 2026 05:39:17 +0100
Message-ID: <1c939772ffa4ca6566a0ae0956b0750751b436e8.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=46953; h=from:subject:message-id; bh=oBhuhSn6i+BaAflllQpILUQN0PAD6d9fs6KrBm37iuc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPbyFjxxW1r+piL3a1rc36v/zn+4zv8oqvbN0iDi5lOpsT sORsRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACaS/Yfhn+W7KXkM5ZcOdR6ds1PgIp 9A0uRJOU4aQbVfzm094jG1fy/DP3XxuRXxV561atVtyyk7/a1r9rJqKy/jL9FrHfRC2FwCmQE=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a fault in arena cancels the program only where the verifier has
a landing pad for the access. Where it has none, the access is skipped and
the program continues. Here the states at the load are in different
numbers of sections, so a fault in the load is skipped:

    bpf_rcu_read_lock();
    if (x)
            bpf_preempt_disable();
    v = node->val;                  /* no page at node */

So a program that loads does not tell which of its faults end it.

Remove this fallback. An access to arena becomes a site like any other,
and hidden slots serve it. In the example the function gets a hidden slot
for the section that only some paths enter, and the fault cancels the
program. check_arena_site() marks a site without a landing pad as failed,
as unwind_frame() does. So the verifier also lets calls clear hidden slots
and takes a hand-over back before it rejects for an access to arena.

What changes for programs that load today:

 - Every fault in arena in a function that can be cancelled ends the
   program.
 - A program is rejected if the verifier cannot generate a landing pad,
   even with hidden slots, for an access to arena in such a function or
   for a call above the access. Until now it loaded and the access was
   skipped. An access in nine RCU sections is an example, because a
   landing pad leaves at most eight.

An access that faults is still skipped where the JIT has no unwind_exit,
which is every JIT but those of x86-64 and arm64, and in a function that
cannot be cancelled. That is the 'stuck' mark that makes a may_goto of the
program a plain jump. It holds for all frames of a function, so an async
callback that is marked skips the access also when the kernel calls it.

One case remains in which a call gets no landing pad and the program
loads. A cancelled state comes back to a call whose frame cannot be
cancelled, and the functions below the call were cancelled only at
accesses to arena and at their own may_goto. bpf_pad_skip_faults(), which
was skip_faults(), marks those functions and has the pass repeated.

As today, a fault does not cancel the caller across three boundaries: an
extension ends at its own exit, the callee of a tail call that a subprog
makes returns into that subprog, and what a kfunc or a helper touches in
arena is not an access of the program.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  25 +--
 kernel/bpf/pads.c                             | 161 +++++++++++-------
 kernel/bpf/verifier.c                         | 161 +++++++-----------
 .../selftests/bpf/progs/arena_atomics.c       |  99 +++++++++--
 .../selftests/bpf/progs/arena_skipped.h       |  11 --
 .../selftests/bpf/progs/verifier_arena.c      |  43 +----
 .../bpf/progs/verifier_arena_large.c          |  54 +-----
 7 files changed, 272 insertions(+), 282 deletions(-)
 delete mode 100644 tools/testing/selftests/bpf/progs/arena_skipped.h

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index e20df219d332..12b93e15f7a4 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1296,7 +1296,7 @@ struct bpf_insn_aux_data {
 	/* a subprog returned here without a pointer to release, and its R0 may not be 0 */
 	u64 call_brings_nothing:1;
 	/* An access to arena, see check_arena_site() */
-	u64 fault_skips:1; /* a fault is skipped: no pad, or the frame cannot be cancelled */
+	u64 fault_skips:1; /* a fault is skipped: its subprog cannot be cancelled */
 	u64 fault_empty:1; /* in this pass a state that holds nothing passed without a record */
 	u64 fault_unwinds:1; /* in the final program a fault goes to 'fault_pad' of the subprog */
 	u64 unwind_goto_follows:1; /* the verifier added an unwind_goto after the insn */
@@ -1551,22 +1551,25 @@ struct bpf_subprog_info {
 	bool did_unwind: 1;
 	/*
 	 * It did so at a site with no other way out, see bpf_pads_must_unwind(). A fault in arena
-	 * has one: the access is skipped. So has a may_goto of the program: in a stuck subprog it
-	 * jumps.
+	 * and a may_goto of the program have one: in a stuck subprog the fault is skipped and the
+	 * may_goto jumps.
 	 */
 	bool must_unwind: 1;
-	/*
-	 * It did so at a site that the program keeps for sure, see site_is_certain(), and that is
-	 * no access to arena.
-	 */
+	/* it did so at a site that the program keeps for sure, see site_is_certain() */
 	bool unwinds_for_sure: 1;
 	/*
-	 * may_goto_unwinds: in this pass a frame of it was cancelled at a may_goto of the program.
+	 * soft_unwinds: in this pass a frame of it was cancelled at a may_goto of the program or at
+	 * an access to arena.
 	 * stuck: it cannot be cancelled. In all its frames, in this pass and in every later one, a
-	 * may_goto of the program jumps, see stuck_frame_calls().
+	 * may_goto of the program jumps and a fault in arena is skipped, see stuck_frame_calls().
 	 */
-	bool may_goto_unwinds: 1;
+	bool soft_unwinds: 1;
 	bool stuck: 1;
+	/*
+	 * 'pad_skip_gen' of the env when bpf_pad_skip_faults() walked the subprog and the subprogs
+	 * that were cancelled below it. While the two are equal, all of them are marked stuck.
+	 */
+	u32 skip_gen;
 	/*
 	 * In this pass a frame of it made a call that did not mark the callee stuck. If the subprog
 	 * is marked stuck later, the pass is repeated, see stuck_frame_calls().
@@ -1802,6 +1805,7 @@ struct bpf_verifier_env {
 	u64 pass_max_cost;		/* see bpf_undo_precision() */
 	bool aborted;			/* a thaw does not take it back */
 	bool no_mem;			/* a table cannot grow, see bpf_check_limits() */
+	u32 pad_skip_gen;		/* see 'skip_gen' of struct bpf_subprog_info */
 	/* What a pass writes. Each pass starts from the snapshot. */
 	struct_group_tagged(bpf_env_per_pass, per_pass,
 	int err;			/* the first error */
@@ -2353,6 +2357,7 @@ void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *su
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
 void bpf_pads_must_unwind(struct bpf_verifier_env *env);
 void bpf_pads_mark_used(struct bpf_verifier_env *env);
+int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
 int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(struct bpf_verifier_env *env, const struct bpf_insn_aux_data *aux);
 void bpf_pads_note_causes(struct bpf_verifier_env *env);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 36086dc5ee98..a6a328d8548a 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -381,8 +381,9 @@ static void charge_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	plan->bytes = bytes;
 }
 
-/* @callee came back to the call of @plan: it takes its place in the list */
-static int plan_add_callee(struct bpf_verifier_env *env, struct bpf_pad_plan *plan, u32 callee)
+/* Add @callee, which came back to the call at @call_idx, to the sorted list of @plan */
+static int plan_add_callee(struct bpf_verifier_env *env, struct bpf_pad_plan *plan, int call_idx,
+			   u32 callee)
 {
 	u32 n = plan->nr_callees, mid, lo = 0, hi = n, *list;
 
@@ -407,6 +408,9 @@ static int plan_add_callee(struct bpf_verifier_env *env, struct bpf_pad_plan *pl
 	memmove(&plan->callee[lo + 1], &plan->callee[lo], (n - lo) * sizeof(*list));
 	plan->callee[lo] = callee;
 	plan->nr_callees++;
+	/* what bpf_pad_skip_faults() found below the function of the call is no longer all */
+	if (bpf_find_containing_subprog(env, call_idx)->skip_gen)
+		env->pad_skip_gen++;
 	charge_plan(env, plan);
 	return 0;
 }
@@ -439,7 +443,7 @@ int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee)
 
 	if (!plan)
 		return -ENOMEM;
-	return plan_add_callee(env, plan, callee);
+	return plan_add_callee(env, plan, call_idx, callee);
 }
 
 /* Free a list of records. Returns the bytes that they had charged to env->mem. */
@@ -488,6 +492,7 @@ void bpf_pads_new_round(struct bpf_verifier_env *env)
 	int i;
 
 	env->pads_late = false;
+	env->pad_skip_gen++;
 	for (i = 0; i < env->prog->len; i++, aux++) {
 		env->mem -= bpf_pad_plans_free(aux);
 		env->mem -= bpf_pad_note_free(aux->pad_note);
@@ -505,6 +510,7 @@ void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, b
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	int i;
 
+	env->pad_skip_gen++;
 	for (i = 0; i < env->prog->len; i++, aux++, moved++) {
 		if (save) {
 			env->mem -= free_plans(moved->plans);
@@ -2398,10 +2404,11 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 }
 
 /*
- * Is the pad the only way out of the site of @plan, whatever the subprog turns out to be? An access
- * to arena that faults can be skipped. may_goto of the program can jump where the program says, as
- * it does in a subprog that cannot unwind. So can all of them below a call, unless a subprog comes
- * back to the call that is left elsewhere.
+ * Is the pad the only way to continue at the site of @plan? It is not at an access to arena, which
+ * can be skipped when it faults, nor at a may_goto of the program, which can jump where the program
+ * says. That is what they do in a function whose frames cannot be cancelled, which is marked
+ * 'stuck': for example the callback of a helper that has no unwind label. A call has another way
+ * too if its callees were cancelled at such insns only.
  */
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
@@ -2500,34 +2507,14 @@ static bool plan_is_stuck(const struct bpf_pad_plan *plan)
 }
 
 /*
- * Does the site of @plan need a pad wherever its frame can unwind? If so a conflict there is an
- * error, and hidden slots are worth their stores. All sites do, but for:
- *   - an access to arena, and a call that has nothing but such accesses below it: they are
- *     skipped, see skip_faults().
- * may_goto of the program needs one, and so does a call above it: the jump that the program
- * has there was not verified.
- */
-static bool site_needs_pad(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
-{
-	if (bpf_pad_must_unwind(env, plan))
-		return true;
-	if (plan->kind == BPF_SITE_FAULT)
-		return false;
-	return plan->kind != BPF_SITE_CALL || (sites_below(env, plan) & BIT(BPF_SITE_MAY_GOTO));
-}
-
-/*
- * Is the conflict of @plan an error? Not where the frame cannot unwind and the site has another way
- * out, see bpf_pad_must_unwind(): what comes back to a call there is made unable to unwind, see
- * skip_faults().
+ * Is the conflict of @plan an error? It is one at every site: a prog that goes on from a loop that
+ * was out of time, or from an access that faulted, was not verified. But not where the frame cannot
+ * unwind and the site has another way out, see bpf_pad_must_unwind(): what comes back to a call
+ * there is stuck, see bpf_pad_skip_faults().
  */
 static bool plan_rejects(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
-	if (!plan->conflict)
-		return false;
-	if (bpf_pad_must_unwind(env, plan))
-		return true;
-	return !plan_is_stuck(plan) && site_needs_pad(env, plan);
+	return plan->conflict && (bpf_pad_must_unwind(env, plan) || !plan_is_stuck(plan));
 }
 
 /*
@@ -2548,10 +2535,9 @@ static bool acquires_stack_obj(struct bpf_verifier_env *env, const struct bpf_su
 }
 
 /*
- * The groups of which @plan has something that its pad cannot tell whether it is held, or where.
- * Slots are stores on the normal path: none where there is another way out, and none for a site
- * that the program does not have.
- * @all_ptrs: no insn of the function acquires an iterator or a dynptr.
+ * Returns the groups for which the pad of @plan needs hidden slots: it cannot tell whether a
+ * resource is held, or it has no location for it. Slots are stores on the normal path, so a site
+ * that the program does not keep asks for none. @all_ptrs: see acquires_stack_obj().
  */
 static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 			   bool all_ptrs)
@@ -2559,7 +2545,7 @@ static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_pl
 	u8 groups = plan->sections_differ;
 	int i, err;
 
-	if (!plan->used || plan->conflict || !site_needs_pad(env, plan))
+	if (!plan->used || plan->conflict)
 		return 0;
 	if (plan->no_place && all_ptrs)
 		groups |= BIT(BPF_PAD_GROUP_REFS);
@@ -2767,7 +2753,7 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 	for (i = sub->start; i < sub[1].start; i++)
 		for (plan = aux[i].pad_plans; plan; plan = plan->next)
 			if (plan->used && plan_has_slots(plan) &&
-			    !plan_has_room(plan, group, slots) && site_needs_pad(env, plan))
+			    !plan_has_room(plan, group, slots))
 				return 0;
 	sub->hidden_words += words;
 	err = bpf_hidden_slots_fit(env);
@@ -2779,7 +2765,7 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 		sub->pend_off = pend_off;
 	for (i = sub->start; i < sub[1].start; i++) {
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
-			/* it has another way out */
+			/* the program does not have its site */
 			if (plan_has_slots(plan) && !plan_has_room(plan, group, slots))
 				plan->conflict = BPF_CONFLICT_SLOTS_FULL;
 			err = plan_has_slots(plan) ?
@@ -3203,37 +3189,59 @@ void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *su
 	sub->left_at |= kind == BPF_SITE_CALL ? sites_below(env, plan) : BIT(kind);
 }
 
+/* Did bpf_pad_skip_faults() walk @sub, and has no call in or below it got a new callee since? */
+static bool skip_walked(const struct bpf_verifier_env *env, const struct bpf_subprog_info *sub)
+{
+	return sub->skip_gen && sub->skip_gen == env->pad_skip_gen;
+}
+
 /*
- * The site of @plan, at insn @i, has no pad. An access to arena: it is skipped when it faults.
- * What follows the access was verified, and less unwinds than the main pass looked at.
- * Or it is a call, and below it only accesses to arena and may_goto of the program unwind. The
- * accesses are skipped and may_goto jumps where the program says: what came back to the call cannot
- * unwind, nor can what came back to the calls in there. The pass is done again, and they cannot
- * from its start, see check_funcs().
+ * The frame of the call of @plan, at @insn_idx, cannot be cancelled, and the callees that came back
+ * to the call were cancelled only at accesses to arena and at may_gotos of the program. Mark those
+ * callees as stuck, see bpf_pad_must_unwind(), and the callees of their calls in turn. The main
+ * pass does most of this where a call is made, see stuck_frame_calls() in verifier.c. This is for a
+ * state that left its function before that. If a subprog is marked here for the first time, the
+ * pass is repeated, see check_funcs().
  */
-static int skip_faults(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	int s, c, cnt = env->subprog_cnt;
+	int i, s, c, err = 0, cnt = env->subprog_cnt;
 	struct bpf_subprog_info *sub;
-	unsigned long *todo;
+	unsigned long *todo, *done;
+	bool walked = true;
 
-	if (plan->kind == BPF_SITE_FAULT) {
-		aux[i].fault_skips = true;
+	if (verifier_bug_if(plan->kind != BPF_SITE_CALL, env,
+			    "a site that is no call has a frame that cannot unwind"))
+		return -EFAULT;
+	/*
+	 * Many states can come back to calls of the same subprogs. What was walked is not walked
+	 * again while no call in it got a new callee, see plan_add_callee().
+	 */
+	bpf_pad_for_each_callee(plan, c)
+		walked &= skip_walked(env, &env->subprog_info[c]);
+	if (walked)
 		return 0;
-	}
 	todo = bitmap_zalloc(cnt, BPF_VERIFIER_GFP);
-	if (!todo)
+	done = bitmap_zalloc(cnt, BPF_VERIFIER_GFP);
+	if (!todo || !done) {
+		bitmap_free(todo);
+		bitmap_free(done);
 		return -ENOMEM;
-	env->faults_late = true;
+	}
 	bpf_pad_for_each_callee(plan, c)
 		__set_bit(c, todo);
 	while ((s = find_first_bit(todo, cnt)) < cnt) {
 		__clear_bit(s, todo);
 		sub = &env->subprog_info[s];
-		if (!sub->bail_unwinds)
+		if (skip_walked(env, sub) || __test_and_set_bit(s, done))
 			continue;
-		sub->bail_unwinds = false;
+		/* the search in the bitmap, and each insn of the subprog */
+		err = bpf_add_cost_and_check(env, cnt / BITS_PER_LONG + sub[1].start - sub->start,
+					     BPF_COST_SCAN);
+		if (err)
+			break;
+		env->faults_late |= !sub->stuck;
 		sub->stuck = true;
 		for (i = sub->start; i < sub[1].start; i++) {
 			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
@@ -3242,8 +3250,13 @@ static int skip_faults(struct bpf_verifier_env *env, int i, const struct bpf_pad
 					__set_bit(c, todo);
 		}
 	}
+	/* a walk that got to its end has all that is below what it walked */
+	if (!err)
+		for_each_set_bit(s, done, cnt)
+			env->subprog_info[s].skip_gen = env->pad_skip_gen;
 	bitmap_free(todo);
-	return 0;
+	bitmap_free(done);
+	return err;
 }
 
 /*
@@ -3325,9 +3338,20 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 				print_plan(env, i, plan);
 				return -EINVAL;
 			}
-			err = plan->conflict ? skip_faults(env, i, plan) : 0;
+			if (!plan->conflict)
+				continue;
+			/*
+			 * The frame cannot unwind and the site has another way out. The main pass
+			 * made what came back stuck, and no run that finds a subprog stuck late
+			 * gets here. So the program still has the site, and no pad.
+			 */
+			err = bpf_pad_skip_faults(env, plan);
 			if (err)
 				return err;
+			if (!env->faults_late) {
+				bpf_pad_log(env, i, plan);
+				return -EINVAL;
+			}
 		}
 	}
 	/* all accesses of the program to its stack are known: the hidden words go below them */
@@ -3373,13 +3397,21 @@ static bool jump_leaves_loop(struct bpf_verifier_env *env, int h, int n)
 	       !loop_is_in(env, bpf_loop_at_index(env, n + 1), h);
 }
 
-/* The pass left a frame at the insn of @aux, may_goto of the program */
+/*
+ * Did the pass cancel a frame at the insn of @aux, an access to arena or a may_goto of the program?
+ * An access at which no frame holds anything has no record, see check_arena_site().
+ */
 static bool left_at_insn(const struct bpf_insn_aux_data *aux)
 {
 	const struct bpf_pad_plan *plan;
 
+	if (aux->fault_skips)
+		return false;
+	if (aux->fault_empty)
+		return true;
 	for (plan = aux->pad_plans; plan; plan = plan->next)
-		if (plan->visited && plan->kind == BPF_SITE_MAY_GOTO)
+		if (plan->visited &&
+		    (plan->kind == BPF_SITE_FAULT || plan->kind == BPF_SITE_MAY_GOTO))
 			return true;
 	return false;
 }
@@ -3401,10 +3433,10 @@ static bool left_at_insn(const struct bpf_insn_aux_data *aux)
  * Kept apart, neither call is cancelled. The calls do not say what to keep apart, because their
  * arguments are constants, so the causes are recorded in the callee.
  *
- * may_goto of the program leaves a function as well. The dependencies of the next pass know exit,
- * unwind_exit and bpf_throw() as the ways out of a function, and none of these stands for such an
- * insn. Where only the calls together get to it, the jumps that can skip it are the cause: the insn
- * is noted, and they are what controls it.
+ * An access to arena that faults leaves a function as well, and so does may_goto of the program.
+ * The dependencies of the next pass know exit, unwind_exit and bpf_throw() as the ways out of a
+ * function, and none of these stands for such an insn. Where only the calls together get to it,
+ * the jumps that can skip it are the cause: the insn is noted, and they are what controls it.
  *
  * No pass that keeps more apart gives the frame of the call a place for a pointer that it passed
  * on and kept no copy of, or a way to tell whether the callee has released it. Where that is the
@@ -3518,7 +3550,8 @@ static void note_causes_below(struct bpf_verifier_env *env)
 
 /*
  * The pass is over and has an error. Note the causes of the conflicts that are one: those that a
- * state made an error where it visited, see unwind_frame(), and those that bpf_pads_settle() found.
+ * state made an error where it visited, see unwind_frame() and check_arena_site(), and those that
+ * bpf_pads_settle() found.
  */
 void bpf_pads_note_causes(struct bpf_verifier_env *env)
 {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 2141cef41a88..22da9e990f5f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3423,12 +3423,8 @@ static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 			env->insn_idx, bpf_subprog_name(env, subprog));
 		return -EINVAL;
 	}
-	/*
-	 * It did at accesses to arena, which are skipped, and at may_goto of the program, which
-	 * jumps where the program says, see check_may_goto_site(). The pass is done again.
-	 */
-	env->faults_late |= did_unwind ||
-			    ((sub->may_goto_unwinds || sub->made_calls) && !sub->stuck);
+	/* If a state left @subprog or a frame of it made a call before, the pass is repeated. */
+	env->faults_late |= did_unwind || ((sub->soft_unwinds || sub->made_calls) && !sub->stuck);
 	sub->bail_unwinds = false;
 	sub->stuck = true;
 	return 0;
@@ -22028,20 +22024,11 @@ static enum bpf_pad_conflict frame_cannot_unwind(struct bpf_verifier_env *env,
 }
 
 /*
- * An insn of the program enters @subprog from the current frame: a call, callx, a helper or a
- * kfunc that has a landing pad for its callback. If the frame cannot unwind, or is a frame of a
- * subprog whose may_goto stays and that has a caller in the program, then what comes back
- * unwound to the call may have nowhere to go. So may_goto of @subprog stays too, see
- * check_may_goto_site(): from this call on, before a state gets to its may_goto and makes a
- * conflict there, or at another call of @subprog, that is none. That closes the answer over what
- * a subprog that cannot unwind calls, call by call as the pass gets to them. If a state has left
- * @subprog before, the pass is done again. The same if a frame of @subprog has made a call before:
- * what it called was not told, and the function may not be walked again, since the call of a
- * function on its own that an instance subsumes waits for the exits of that instance. A state that
- * came back unwound from there can have ended in a conflict at the call, which leaves no other
- * trace in @subprog.
- * @subprog still unwinds where there is no other way out. A state that does so on the way from
- * this call is an error at the call, see unwind_frame().
+ * The current frame calls @subprog, with a call, callx or a helper that has an unwind label. If the
+ * frame cannot be cancelled, or its function is 'stuck' and has a caller in the program, a
+ * cancellation of @subprog would have nowhere to go. So mark @subprog 'stuck' too, see
+ * check_may_goto_site(). If a state has left @subprog before, or a frame of @subprog has made a
+ * call before, the pass is repeated with the mark set from its start.
  */
 static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)
 {
@@ -22055,7 +22042,7 @@ static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)
 		caller->made_calls = true;
 		return;
 	}
-	env->faults_late |= sub->may_goto_unwinds || sub->made_calls ||
+	env->faults_late |= sub->soft_unwinds || sub->made_calls ||
 			    (sub->did_unwind && sub->bail_unwinds);
 	sub->stuck = true;
 }
@@ -22142,83 +22129,67 @@ static int check_may_goto_site(struct bpf_verifier_env *env)
 	    !bpf_jit_supports_timed_may_goto() || bpf_prog_is_offloaded(env->prog->aux))
 		return 0;
 	if (sub->stuck || frame_cannot_unwind(env, env->cur_state)) {
-		env->faults_late |= (sub->may_goto_unwinds || sub->made_calls) &&
-				    !sub->stuck;
+		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
 		sub->stuck = true;
 		return 0;
 	}
-	sub->may_goto_unwinds = true;
+	sub->soft_unwinds = true;
 	err = push_unwind_edge(env, BPF_SITE_MAY_GOTO);
 	return err ?: 1;
 }
 
-/* Is all that the current frame of @st holds a pointer, which is NULL where nothing is held? */
-static bool frame_holds_pointers_only(const struct bpf_verifier_state *st)
-{
-	const struct bpf_func_state *frame = st->frame[st->curframe];
-	int i;
-
-	for (i = frame->entry_refs; i < st->acquired_refs; i++)
-		if (st->refs[i].type != REF_TYPE_PTR)
-			return false;
-	return st->active_rcu_locks == frame->entry_rcu_locks &&
-	       st->active_preempt_locks == frame->entry_preempt_locks;
-}
-
 /*
- * An access through an arena pointer, @reg, faults when the page is not mapped. Then the program
- * is unwound. The site is the access itself, with the state before it takes effect, since the
- * fault precedes any write of its result.
- *
- * This site has another way out, which costs nothing: the access is skipped, a load reads 0. It
- * is taken where the frame cannot unwind and where no pad serves all states: a conflict here does
- * not reject the program. There are many of them. The normal path pays nothing, the main pass little:
- *
- *   The frame holds nothing, in all states that get here: there is no plan and no visit.
- *
- *   It holds something: each state visits the plan, as it is. If states went by without a visit
- *   the plan does not know what is NULL where nothing is held, see visit_refs(). All is done again,
- *   and then all states visit. Unless what is held is no pointer: no test tells.
+ * An access through @reg faults when @reg points to arena and the page is not mapped, and the
+ * kernel cancels the program there. The site is the access itself, with the state before the insn:
+ * the fault comes before the insn writes anything. The fault is skipped, and a load reads 0, where
+ * the JIT has no unwind_exit and in a function that is 'stuck', as for check_may_goto_site().
  *
- *   A copy of the state leaves the frame, see unwind_frame(), once per stretch of insns
- *   without a call and without a store to the stack of a caller. They alone change what gets to the
- *   caller: what the frame holds is dropped, R0 is set. See 'fault_edge', and bpf_states_join().
+ * A program can have thousands of such accesses. So nothing is recorded where no state holds
+ * anything: the landing pad releases nothing. If a state that holds something comes after states
+ * that passed without a record, the pass is repeated and all states record, see bpf_pad_visit().
+ * And one cancelled copy of the state serves a stretch of insns without a call or a store to the
+ * stack of a caller ('fault_edge'), because only those change what the caller gets.
  */
 static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg)
 {
 	struct bpf_insn_aux_data *aux = cur_aux(env);
 	struct bpf_verifier_state *st = env->cur_state;
 	struct bpf_func_state *frame = cur_func(env);
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	struct bpf_pad_plan *plan;
 	bool visits;
 
 	/* frame_cannot_unwind() does not ask the JIT about a frame that the kernel called. */
-	if (reg->type != PTR_TO_ARENA || aux->fault_skips ||
-	    !bpf_jit_supports_unwind())
+	if (reg->type != PTR_TO_ARENA || !bpf_jit_supports_unwind())
+		return 0;
+	if (sub->stuck || frame_cannot_unwind(env, st)) {
+		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
+		sub->stuck = true;
+		aux->fault_skips = true;
 		return 0;
+	}
+	sub->soft_unwinds = true;
 	visits = frame_holds_resources(st) || aux->fault_full || bpf_pad_plan(aux, BPF_SITE_FAULT);
 	if (!visits) {
 		aux->fault_empty = true;
 		if (frame->fault_edge)
 			return 0;
-	}
-	if (frame_cannot_unwind(env, st)) {
-		aux->fault_skips = true;
-		return 0;
-	}
-	if (visits) {
+	} else {
 		if (aux->fault_empty && !aux->fault_full) {
-			if (!frame_holds_pointers_only(st)) {
-				aux->fault_skips = true;
-				return 0;
-			}
 			aux->fault_full = true;
 			env->faults_late = true;
 		}
 		plan = bpf_pad_visit(env, st, env->insn_idx, BPF_SITE_FAULT);
 		if (IS_ERR(plan))
 			return PTR_ERR(plan);
-		if (plan->conflict || frame->fault_edge)
+		/* No error if the function turns out to be 'stuck', see do_check_all(). */
+		if (plan->conflict) {
+			bpf_pad_log(env, env->insn_idx, plan);
+			/* for bpf_pads_note_causes() */
+			plan->failed = true;
+			return -EINVAL;
+		}
+		if (frame->fault_edge)
 			return 0;
 	}
 	frame->fault_edge = true;
@@ -22345,13 +22316,13 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
  * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
  * goes on, and a pass that keeps more apart may have no such state.
  * A frame that cannot unwind is a conflict. At an access to arena check_arena_site() saw to both,
- * and at may_goto of the program check_may_goto_site() saw to it: the jump is taken there.
- * At a call that has only such accesses below it a conflict is no error: @st is dropped, and
- * bpf_pads_settle() has the accesses skipped. The same at a call in a frame that cannot unwind, if
- * what comes back to it has another way out: the callees are made unable to unwind.
- * Nor is it one at a site that the program may not have in the end, see site_is_certain(): @st is
- * dropped, the plan keeps the conflict, and bpf_pads_settle() makes it an error of the pass if the
- * site is still there.
+ * and at may_goto of the program check_may_goto_site() saw to it: the access is skipped there,
+ * the jump is taken. At a call in such a frame that is no error if what comes back to the call
+ * was left at such sites only: @st is dropped, and what came back is stuck from now on, see
+ * stuck_frame_calls() and bpf_pad_skip_faults().
+ * Nor is a conflict an error at a site that the program may not have in the end, see
+ * site_is_certain(): @st is dropped, the plan keeps the conflict, and bpf_pads_settle() makes it
+ * an error of the pass if the site is still there.
  */
 static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
 			enum bpf_site_kind kind)
@@ -22361,7 +22332,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err = 0;
 	struct bpf_pad_plan *plan = NULL;
-	bool print_state, certain = false, stuck;
+	bool print_state, certain = true, stuck;
 	enum bpf_pad_conflict conflict;
 	u32 cnt;
 
@@ -22388,9 +22359,10 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		stuck = plan->conflict == BPF_CONFLICT_CANNOT_UNWIND ||
 			plan->conflict == BPF_CONFLICT_NO_EXIT;
 		/*
-		 * There is no other way out. Not for may_goto of the program and a call above it
-		 * either, but in a subprog that cannot unwind, and whether it is one may be found
-		 * later in the pass. Then this error was none, see do_check_all().
+		 * There is no other way out. Not for may_goto of the program, an access to arena
+		 * and a call above them either, but in a subprog that cannot unwind, and whether
+		 * it is one may be found later in the pass. Then this error was none, see
+		 * do_check_all().
 		 */
 		if (plan->conflict && certain && (bpf_pad_must_unwind(env, plan) || !stuck)) {
 			bpf_pad_log(env, insn_idx, plan);
@@ -22399,6 +22371,12 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 			err = -EINVAL;
 			goto unproven;
 		}
+		/*
+		 * The frame of the call cannot be cancelled, and its callees were cancelled only at
+		 * sites that can be skipped. Mark them 'stuck', which stuck_frame_calls() missed.
+		 */
+		if (stuck && kind == BPF_SITE_CALL && !bpf_pad_must_unwind(env, plan))
+			err = bpf_pad_skip_faults(env, plan);
 		if (plan->conflict)
 			goto out;
 	}
@@ -22432,7 +22410,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	if (st->unwound)
 		bpf_pad_note_left(env, sub, plan, kind);
 	sub->must_unwind |= st->unwound && plan && bpf_pad_must_unwind(env, plan);
-	sub->unwinds_for_sure |= st->unwound && plan && certain;
+	sub->unwinds_for_sure |= st->unwound && certain;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
@@ -24627,13 +24605,8 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 		if (bpf_subprog_is_global(env, i))
 			initial->subprogs[i].did_unwind |= env->subprog_info[i].did_unwind;
 		/*
-		 * The accesses to arena in it are skipped, and the pass is done again, see
-		 * subprog_cannot_unwind() and skip_faults(). The second run has to know from its
-		 * start that the subprog cannot unwind, or it finds out late once more.
-		 * No other run knows: like all else about a subprog that is what one pass finds. A
-		 * pass that keeps more apart, and a path-sensitive run, may not get to the call
-		 * that has no landing pad for the subprog, or may have no conflict at its
-		 * caller. Then the subprog is left where it has to unwind, and it can.
+		 * A repeated run starts with bail_unwinds as subprog_cannot_unwind() left it. Any
+		 * other run starts from the first value: it may not get to the call that clears it.
 		 */
 		if (!env->pass_again)
 			initial->subprogs[i].bail_unwinds =
@@ -24641,11 +24614,8 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 		else if (env->faults_late)
 			initial->subprogs[i].bail_unwinds &= env->subprog_info[i].bail_unwinds;
 		/*
-		 * Its may_goto jumps where the program says, see check_may_goto_site() and
-		 * stuck_frame_calls(). That is what it did before the verifier unwound programs
-		 * there, so it is safe to keep in every run that follows: a run that had to find
-		 * it again could end at an error which is none before it gets to the call that
-		 * tells.
+		 * 'stuck' is kept for every later run. A function with the mark behaves as it does
+		 * without cancellation, and a run that misses the call that sets it could fail.
 		 */
 		initial->subprogs[i].stuck |= env->subprog_info[i].stuck;
 		/* releases_args adds up. asks_args is that of the last pass with an error. */
@@ -24687,7 +24657,7 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	 */
 	mark_used_sites(env, initial);
 	ret = bpf_pads_settle(env);
-	/* accesses to arena are skipped after all, see skip_faults() */
+	/* bpf_pads_settle() found what a pass has to know from its start: repeat the pass. */
 	if (!ret && pass_needs_restart(env))
 		return 0;
 	ret = ret ?: check_after_pass(env);
@@ -24943,12 +24913,9 @@ static int do_check_all(struct bpf_verifier_env *env)
 			break;
 		}
 		/*
-		 * The run has an error, and it found late what a run has to know from its start,
-		 * see check_arena_site(). Mostly that a subprog cannot unwind: its may_goto jumps
-		 * where the program says, and the states that left it there went where no run of
-		 * the program goes. A conflict at such a site or at a call above it was none, and
-		 * neither was what such a state ran into on its way. The run that follows knows
-		 * from its start.
+		 * The pass has an error, and it found late what a pass has to know from its start,
+		 * mostly that a function cannot be cancelled, see check_arena_site(). The error can
+		 * be false, so repeat the pass.
 		 */
 		if (ret && env->faults_late && !env->over_limit) {
 			/* Drop the log of that error. */
diff --git a/tools/testing/selftests/bpf/progs/arena_atomics.c b/tools/testing/selftests/bpf/progs/arena_atomics.c
index c12f7e6894e9..869742da1524 100644
--- a/tools/testing/selftests/bpf/progs/arena_atomics.c
+++ b/tools/testing/selftests/bpf/progs/arena_atomics.c
@@ -3,12 +3,12 @@
 #include <linux/bpf.h>
 #include <bpf/bpf_helpers.h>
 #include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
 #include <stdbool.h>
 #include <stdatomic.h>
 #include <bpf_arena_common.h>
 #include "../../../include/linux/filter.h"
 #include "bpf_misc.h"
-#include "arena_skipped.h"
 
 struct {
 	__uint(type, BPF_MAP_TYPE_ARENA);
@@ -276,30 +276,53 @@ __u64 __arena_global uaf_r0_after_src_r0;
 /* What reading the faulted address again gives, see the end of uaf() */
 __u64 __arena_global uaf_reread;
 
-SEC("syscall")
-int uaf(const void *ctx)
-{
-	if (pid != (bpf_get_current_pid_tgid() >> 32))
-		return 0;
 /*
  * __BPF_FEATURE_ADDR_SPACE_CAST is required by the asm below, which spells
  * addr_space_cast textually. That and the mnemonic both arrived in LLVM 19.
  */
 #if defined(ENABLE_ATOMICS_TESTS) && !defined(__TARGET_ARCH_arm64) && \
 	defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+/*
+ * An access to the arena that faults ends the prog where its subprog can unwind. Where it cannot
+ * the access is skipped, and the registers of an atomic insn are what they have to be: that is what
+ * this test looks at. A subprog that cannot unwind is the comparator of bpf_rbtree_add() for a node
+ * that takes a lock when it is freed. No helper may be called there.
+ */
+#define __contains(name, node) __attribute__((btf_decl_tag("contains:" #name ":" #node)))
+#define private(name) SEC(".data." #name) __hidden __attribute__((aligned(8)))
+
+extern void *bpf_obj_new(__u64 local_type_id__k) __ksym;
+extern void bpf_obj_drop(void *p__alloc) __ksym;
+extern long bpf_rbtree_add(struct bpf_rb_root *root, struct bpf_rb_node *node,
+			   bool (*less)(struct bpf_rb_node *, const struct bpf_rb_node *)) __ksym;
+extern struct bpf_rb_node *bpf_rbtree_first(struct bpf_rb_root *root) __ksym;
+extern struct bpf_rb_node *bpf_rbtree_remove(struct bpf_rb_root *root,
+					      struct bpf_rb_node *node) __ksym;
+
+struct uaf_leaf {
+	struct bpf_rb_node node;
+};
+
+struct uaf_node {
+	struct bpf_rb_node node;
+	struct bpf_spin_lock lock;
+	struct bpf_rb_root root __contains(uaf_leaf, node);
+};
+
+private(U) struct bpf_spin_lock uaf_lock;
+private(U) struct bpf_rb_root uaf_root __contains(uaf_node, node);
+
+/* No code has a leaf: this puts it in BTF, for __contains() above */
+struct uaf_leaf *__uaf_leaf_btf_root SEC(".data.uaf_leaf");
+
+void __arena *uaf_page;
+
+static bool uaf_less(struct bpf_rb_node *a, const struct bpf_rb_node *b)
+{
+	void __arena *page = uaf_page;
 	__u32 __arena *page32;
 	__u64 __arena *page64;
-	void __arena *page;
 
-	page = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
-	bpf_arena_free_pages(&arena, page, 1);
-	uaf_recovery_fails = 26;
-	uaf_r1_after_dst_r0 = 1;
-	uaf_r0_after_dst_r0 = 1;
-	uaf_r0_after_src_r0 = 1;
-	uaf_reread = 1;
-
-	skip_faults();
 	page32 = (__u32 __arena *)page;
 	uaf_sink += __sync_fetch_and_add(page32, 1);
 	uaf_recovery_fails -= 1;
@@ -419,7 +442,49 @@ int uaf(const void *ctx)
 	: : [page]"r"(page64),
 	    __imm_addr(uaf_reread)
 	: "r1", "r2", "r3", "memory");
-	unwind_faults();
+	return false;
+}
+#endif
+
+SEC("syscall")
+int uaf(const void *ctx)
+{
+	if (pid != (bpf_get_current_pid_tgid() >> 32))
+		return 0;
+#if defined(ENABLE_ATOMICS_TESTS) && !defined(__TARGET_ARCH_arm64) && \
+	defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+	struct bpf_rb_node *node;
+	struct uaf_node *n;
+	void __arena *page;
+	int i;
+
+	page = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
+	bpf_arena_free_pages(&arena, page, 1);
+	uaf_recovery_fails = 26;
+	uaf_r1_after_dst_r0 = 1;
+	uaf_r0_after_dst_r0 = 1;
+	uaf_r0_after_src_r0 = 1;
+	uaf_reread = 1;
+	uaf_page = page;
+
+	/* two nodes, so that the comparator runs, one time */
+	for (i = 0; i < 2; i++) {
+		n = bpf_obj_new(bpf_core_type_id_local(struct uaf_node));
+		if (!n)
+			return 1;
+		bpf_spin_lock(&uaf_lock);
+		bpf_rbtree_add(&uaf_root, &n->node, uaf_less);
+		bpf_spin_unlock(&uaf_lock);
+	}
+	for (i = 0; i < 2; i++) {
+		bpf_spin_lock(&uaf_lock);
+		node = bpf_rbtree_first(&uaf_root);
+		node = node ? bpf_rbtree_remove(&uaf_root, node) : NULL;
+		bpf_spin_unlock(&uaf_lock);
+		if (!node)
+			return 2;
+		bpf_obj_drop(container_of(node, struct uaf_node, node));
+	}
 #endif
 
 	return 0;
diff --git a/tools/testing/selftests/bpf/progs/arena_skipped.h b/tools/testing/selftests/bpf/progs/arena_skipped.h
deleted file mode 100644
index 8b0a265ec6aa..000000000000
--- a/tools/testing/selftests/bpf/progs/arena_skipped.h
+++ /dev/null
@@ -1,11 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#pragma once
-
-extern void bpf_rcu_read_lock(void) __ksym;
-extern void bpf_rcu_read_unlock(void) __ksym;
-
-/* A fault in the arena ends the prog. In nine RCU sections it is skipped: a pad leaves eight. */
-#define __nine(x) ({ x; x; x; x; x; x; x; x; x; })
-#define skip_faults()	__nine(bpf_rcu_read_lock())
-#define unwind_faults()	__nine(bpf_rcu_read_unlock())
-#define skipped(expr)	({ long __v; skip_faults(); __v = (expr); unwind_faults(); __v; })
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena.c b/tools/testing/selftests/bpf/progs/verifier_arena.c
index e46ce213c34d..b9b34c526671 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena.c
@@ -9,7 +9,6 @@
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
 #include <bpf_arena_common.h>
-#include "arena_skipped.h"
 
 #define private(name) SEC(".bss." #name) __hidden __attribute__((aligned(8)))
 
@@ -81,8 +80,6 @@ int basic_alloc1(void *ctx)
 	bpf_arena_free_pages(&arena, (void __arena *)page2, 1);
 	if (*page1 != 1)
 		return 6;
-	if (skipped(*page2) != 0) /* use-after-free should return 0 */
-		return 7;
 	page3 = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
 	if (!page3)
 		return 8;
@@ -127,35 +124,27 @@ __success __retval(0)
 __skip_without_arena
 int basic_alloc2_nosleep(void *ctx)
 {
-	volatile char __arena *page1, *page2, *page3, *page4;
+	volatile char __arena *page1, *page2;
 
 	page1 = bpf_arena_alloc_pages(&arena, NULL, 2, NUMA_NO_NODE, 0);
 	if (!page1)
 		return 1;
 	page2 = page1 + __PAGE_SIZE;
-	page3 = page1 + __PAGE_SIZE * 2;
-	page4 = page1 - __PAGE_SIZE;
 	*page1 = 1;
 	*page2 = 2;
-	skipped(*page3 = 3);
-	skipped(*page4 = 4);
 	if (*page1 != 1)
 		return 1;
 	if (*page2 != 2)
 		return 2;
-	if (skipped(*page3) != 0)
-		return 3;
-	if (skipped(*page4) != 0)
-		return 4;
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 2);
-	if (skipped(*page1) != 0 && skipped(*page1) != 1)
+	/*
+	 * The pages may be there still: 1 and 2. If not, the prog ends here, with 0, or the
+	 * load is skipped and reads 0 where the JIT cannot unwind.
+	 */
+	if (*page1 != 0 && *page1 != 1)
 		return 5;
-	if (skipped(*page2) != 0 && skipped(*page2) != 2)
+	if (*page2 != 0 && *page2 != 2)
 		return 6;
-	if (skipped(*page3) != 0)
-		return 7;
-	if (skipped(*page4) != 0)
-		return 8;
 	return 0;
 }
 
@@ -164,35 +153,19 @@ __success __retval(0)
 __skip_without_arena
 int basic_alloc2(void *ctx)
 {
-	volatile char __arena *page1, *page2, *page3, *page4;
+	volatile char __arena *page1, *page2;
 
 	page1 = bpf_arena_alloc_pages(&arena, NULL, 2, NUMA_NO_NODE, 0);
 	if (!page1)
 		return 1;
 	page2 = page1 + __PAGE_SIZE;
-	page3 = page1 + __PAGE_SIZE * 2;
-	page4 = page1 - __PAGE_SIZE;
 	*page1 = 1;
 	*page2 = 2;
-	skipped(*page3 = 3);
-	skipped(*page4 = 4);
 	if (*page1 != 1)
 		return 1;
 	if (*page2 != 2)
 		return 2;
-	if (skipped(*page3) != 0)
-		return 3;
-	if (skipped(*page4) != 0)
-		return 4;
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 2);
-	if (skipped(*page1) != 0)
-		return 5;
-	if (skipped(*page2) != 0)
-		return 6;
-	if (skipped(*page3) != 0)
-		return 7;
-	if (skipped(*page4) != 0)
-		return 8;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_large.c b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
index 73dc5ac69a82..30b730929e62 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_large.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
@@ -8,7 +8,6 @@
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
 #include <bpf_arena_common.h>
-#include "arena_skipped.h"
 
 #define ARENA_SIZE (1ull << 32)
 #define LARGE_PAGE_CNT 1025
@@ -62,8 +61,6 @@ int big_alloc1(void *ctx)
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 1);
 	if (*page2 != 2)
 		return 6;
-	if (skipped(*page1) != 0) /* use-after-free should return 0 */
-		return 7;
 	page3 = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
 	if (!page3)
 		return 8;
@@ -72,52 +69,13 @@ int big_alloc1(void *ctx)
 		return 9;
 	if (*page2 != 2)
 		return 10;
-	if (skipped(*(page1 + PAGE_SIZE)) != 0)
-		return 11;
-	if (skipped(*(page1 - PAGE_SIZE)) != 0)
-		return 12;
-	if (skipped(*(page2 + PAGE_SIZE)) != 0)
+	/*
+	 * The page behind page2 is the last one of the arena. It is no page that is missing:
+	 * libbpf puts the globals that the object has in the arena at its end, page[] below.
+	 * So bpf_arena_alloc_pages() refuses it above, and the load reads 0 that is there.
+	 */
+	if (*(page2 + PAGE_SIZE) != 0)
 		return 13;
-	if (skipped(*(page2 - PAGE_SIZE)) != 0)
-		return 14;
-	return 0;
-}
-
-/* Try to access a reserved page. Behavior should be identical with accessing unallocated pages. */
-SEC("syscall")
-__success __retval(0)
-__skip_without_arena
-int access_reserved(void *ctx)
-{
-	volatile char __arena *page;
-	char __arena *base;
-	const size_t len = 4;
-	int ret, i;
-
-	/* Get a separate region of the arena. */
-	page = base = arena_base(&arena) + 16384 * PAGE_SIZE;
-
-	ret = bpf_arena_reserve_pages(&arena, base, len);
-	if (ret)
-		return 1;
-
-	/* Try to dirty reserved memory. */
-	for (i = 0; i < len && can_loop; i++)
-		skipped(*page = 0x5a);
-
-	for (i = 0; i < len && can_loop; i++) {
-		page = (volatile char __arena *)(base + i * PAGE_SIZE);
-
-		/*
-		 * Error out in case either the write went through,
-		 * or the address has random garbage.
-		 */
-		if (skipped(*page) == 0x5a)
-			return 2 + 2 * i;
-
-		if (skipped(*page))
-			return 2 + 2 * i + 1;
-	}
 	return 0;
 }
 
-- 
2.53.1-Meta

