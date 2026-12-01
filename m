Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100072;
	b=cKSuG3ljrEYycnXQ75GePY495NX+lrDEKNl9WNaY7egisn1u8Z4fKQkhkk3vqCg07d0m
	 GHtXFxQfPdrAn+UYBD8y4xinAv0sutaG4lVJ+jnLsTyYYnzvCZQfvWCO7u90D3ZYTTkxn
	 x3KJ44GAmOuZVfD9awm0yhQvaDR34oVOoaqRBt/DnLWLIc+EwYFZEKqVFxsAIj9aX0jpn
	 /W///kHGdVNbUn6z7ZrlV7DrVEkgQ64Vck5dClUYQjjCKvTqeFVg1TwBKiDe3seoMslSp
	 9fL/LfwTcAi43bIUHscBpVN09amLUHsYa/7lcBsjVsiZUpTMHIIPI/P6A1Fs1FVJUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=4xeSGuohuWwCN9PR6JUh+rwkYlcF8Q0U1jkiSVj66R0=;
	b=FxrAK9pLdnCVn+Mxm2gQ7h+aXBcJKaE+I1HAZU+2AiJDGw5pD5YDA3CAP8gXE/Nn/7Lb
	 +MhJaiWmVNhU1aWHgmjH1pXOexX6Z69HZojT0ilD8O1Hzg7Ph2aGXSDUGMIFy5Rr275fc
	 TXOkBUb6S5z9rGZyEP0N7PGaF+TUSZfrTH18wi0xlzg9jqwqq083y8tu0h5TU9Y+yG5IS
	 I5km8RJKsZm3RLbezf9m/8OF9Kf/gTr6qV71UXttm2woVAWZp0lircHkTgctHLMcMbIzR
	 b9JRqUC+E8AZOQM8ycIXFkCNW9sSJxqU61wAHAiRnBssf/a2EHIrS4tu7/sG0C5cBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjSwMAHF;
	arc=none smtp.remote-ip=209.85.210.66
Received: from mail-ot1-f66.google.com (mail-ot1-f66.google.com [209.85.210.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809E7606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjSwMAHF
Received: by mail-ot1-f66.google.com with SMTP id 46e09a7af769-86103aaac12so6477240a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100070; x=1796704870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xeSGuohuWwCN9PR6JUh+rwkYlcF8Q0U1jkiSVj66R0=;
        b=hjSwMAHFs7Dms4iBN4ewdLQUtnCx70PpKCbevNPalXmLIBwLRQqXf1C/qeim163XyX
         AbdSsRf305kqtIHtsLPdDISKsE9kC2Xp5A2tkIzYabjVoKU9a+e5BP9XclkegbP42EZf
         LUzWIvmlTJHzwQARz2mHWm4xDK9KqT9JTAhYp4aoecdTEIQefB/6nOENtthF6Wj6RZw0
         PUGGD8JiOVKCks1sOqSU6ZWNZYy26IolT+MH5/j2yqz7JDsmfNYvmJGXIjK+6iPruYH8
         N5D7OdK+lJc4rTaDCtsr+3O/1LY65B9aqAbJ601KiCIJoiI1q2ROX7tSkHxy9CdNCMGR
         Uv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100070; x=1796704870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4xeSGuohuWwCN9PR6JUh+rwkYlcF8Q0U1jkiSVj66R0=;
        b=YlQ6y+Ac8bWTEuxwsQKQXrKhsQXWIq9xOwuaH7zU2FyZK7stlPiiB9QHebCrwqK6jE
         jJiGOj/raqvReWOw3rBRsw0EARob9pFeIH5yIOzE8fmBEmffGixn4YJ+H3/jLbAAob1N
         w8pmHSRuVGAYhDcY4/trJ53vbsege+BeaDjLGC9z8x53udh0IgWZKsGnyfyNWl4G5AWV
         sUBEhhGwi4/5MZRkIzCa1OJHLkbXnJ+9Ki4LwHuxZUBAhjKrz0KMmqeCW/02AdrxuJgB
         Io3af85X9VsvcVd/F5cCpaiats5crKhAetL75RGEWVBnp9ExBHTxg7PTLVS0SNnqSmns
         loEA==
X-Gm-Message-State: APuU4Z8FPp436R/sWxvCbQ99n8Ngn5UvXOMMxjXKYRkqo2V2Sz/sDSmf
	biZkDoogOiYYTCNgrYABH2+XV3HUdI/zcvSw7SXQFU6fGdL2JBAPbabB3r/Rr5tFlf4=
X-Gm-Gg: AZFdTZdaaRwG6Mv2360U44qL0DBUh2DpuUzpTxm53hN44AsXscr+05nhbPlVrCE2V9j
	BmCg34w43hYIAl6SPblvBD7DUtgrqqmQKpO5OYXGaEOXBvhVYaEgFHk6c3YvmscmhGzxjPRNMbS
	Byf846Djf33Rl0DUBdhmzYMOhxZ4UKjq179V+EfXx573ScY7H09XUEiSMY8hKrW4F69bx5IDJIY
	r3NranHox4qKTeUMC0USwp43VDBJtwihsWvxxmt3Zhh16nGVZdApdA46DEH1MbxW3bz5BKYbIeM
	8oTBuw7kVorFvVIuEfD7dZAd18ErftDYbKU5YNCUOwpOIDKwwuil9P4RuokoN+V12eTgM8XiXIM
	f2BVmQSZlaEwMROxe6HZUY4/8Nb4LSaS2aNFgMmiFYLlEiZZRqxF8qqS0Fnkf+AT/WHMuZIdmJM
	zVIOTuiCQUsFyMKS6WupE6J03+Y2AJ/JuOtk1yicClBfKYc89VzxZXhW/Y11p0mXPf232j3RKq/
	uGBr9WRHQeYm56neNNlvIP0CS8l4tl8aBA2hPRpXWvA4MJjld74QxgQzksLIOTk1k2fP62W47Xv
	djJKEGWp5ivuckJOxrflqeu/YVrxjX9D+saHASmjX0AUCRrkW2OoNB9SVcU4iCArxbJkGJXKqjC
	yEerF7sz7O5261c3AMBzmNr99UaU1KICxKPzc
X-Received: by 2002:a05:6830:2683:b0:862:a5be:a6a4 with SMTP id 46e09a7af769-863091a7251mr29275300a34.13.1796100070393;
        Mon, 30 Nov 2026 20:41:10 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5b::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm15226047a34.7.2026.11.30.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:08 -0800 (PST)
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
Subject: [PATCH bpf-next v1 23/73] bpf: Record why a callee is cancelled when its call gets no landing pad
Date: Tue,  1 Dec 2026 05:38:50 +0100
Message-ID: <84622434259f3f790fae380cb5c1f2f866c11cdb.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13869; h=from:subject:message-id; bh=Q8/jCtrvJewtHVNXonjyLANx3Ew0rP6mVYP/lVIo0Iw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb15TqHcnZ/g551aVk571Fq1ZL+Lfpd5J4Xx7sHOlz1nZ /LqOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATCRwCSPDoc5DO3qMlzSLL1kr+nx1gl zxrCPPz5Xf/ebVtLMiKPbsfYZ/Sqcv6An+mXDwW5l8TeTDstn+mRNvzkzq35s6I8FN+F4nJwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently, when the verifier cannot generate the landing pad of a call,
only the call becomes an unproven insn, and the next pass keeps apart what
the call reads. That does not help when the reason is in the callee. A
function is verified once for several of its calls, and two calls that
each give a loop a trip count can be joined into a state that gives it
none:

  static long count(long step, long end)
  {
          long i = 0;

          do i += step; while (i != end);
          return i;
  }

  count(1, 1000000);
  count(-1, -999993);

In the join, step is 1 or -1 and end is one of two numbers. Any pair is
possible, so the loop gets a may_goto, the calls become sites, and a
caller that holds more than a landing pad can release is rejected. Kept
apart, neither call can be cancelled. But the calls do not say what to
keep apart, because their arguments are constants, and every following
pass ends with the same error.

Add bpf_pads_note_causes(). When a pass ends with an error, it starts from
each call whose landing pad could not be generated. It walks the callees
that were cancelled at that call, and the callees below them, and records
two kinds of insns in these functions as causes of the error:

- The conditional jumps that leave a loop which has a may_goto of the
  verifier. What such a jump reads decides the trip count. The next pass
  keeps it apart, back to the arguments of the function, so each call of
  count() is verified with its own values. The jump can be in an inner
  loop, when the loop that has the may_goto has no exit of its own.
- The calls at which a callee was cancelled. Only the jumps that can skip
  such a call have a part in the error. So the next pass keeps apart what
  those jumps read, as it does for a call on the way to an unproven insn.
  This also covers a callee that fails the stack check of a recursion,
  which is not an insn that could be recorded.

All causes are recorded in one walk that visits each function once, and
the walk is charged to the cost of the load.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |   7 ++
 kernel/bpf/pads.c            | 152 +++++++++++++++++++++++++++++++++++
 kernel/bpf/precision.c       |  31 +++++++
 kernel/bpf/verifier.c        |  11 ++-
 4 files changed, 199 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f548d38d8708..76e5a2db3f06 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -551,6 +551,7 @@ struct bpf_pad_plan {
 	u8 conflict;			/* enum bpf_pad_conflict */
 	bool visited;
 	bool used;			/* the program keeps the site, see bpf_pads_mark_used() */
+	bool failed;			/* a state made the conflict an error of the pass */
 	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
@@ -1032,6 +1033,7 @@ struct bpf_loop {
 	bool partitioned;	/* the last partition was for this loop */
 	bool peeled_joined;	/* at the start of a peeled trip, against the join rule */
 	bool changed;		/* see flow_forget_loop() */
+	bool guard_is_cause;	/* scratch of bpf_pads_note_causes(): its exits are causes */
 	bool guarded;		/* states take the edges of may_goto */
 	bool was_infinite;	/* at the start of the last path-sensitive run */
 	bool infinite;		/* see failing_path_trip() */
@@ -1366,6 +1368,8 @@ struct bpf_subprog_info {
 	bool did_unwind: 1;
 	/* it did so at a site that the program keeps for sure, see site_is_certain() */
 	bool unwinds_for_sure: 1;
+	/* scratch of bpf_pads_note_causes(): its insns are searched for causes of the error */
+	bool below_conflict: 1;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
@@ -1948,6 +1952,8 @@ void bpf_note_unproven_insn(struct bpf_verifier_env *env,
 			    const struct bpf_verifier_state *st, u32 idx);
 bool bpf_insn_is_unproven(struct bpf_verifier_env *env);
 void bpf_note_fixups_differ(struct bpf_verifier_env *env);
+void bpf_note_unproven_cause(struct bpf_verifier_env *env, u32 idx);
+void bpf_note_controlled_cause(struct bpf_verifier_env *env, u32 idx);
 void bpf_find_unproven_after_pass(struct bpf_verifier_env *env);
 int bpf_partition_for_pessimized(struct bpf_verifier_env *env);
 void bpf_restore_precision(struct bpf_verifier_env *env);
@@ -2059,6 +2065,7 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 void bpf_pads_mark_used(struct bpf_verifier_env *env);
 int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
+void bpf_pads_note_causes(struct bpf_verifier_env *env);
 bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
 void bpf_pads_log(struct bpf_verifier_env *env);
 
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 464e26a67819..5c0973e2e241 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1471,6 +1471,158 @@ bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux)
 	return false;
 }
 
+static bool loop_is_in(struct bpf_verifier_env *env, int l, int h)
+{
+	return l == h || bpf_is_nested_loop(env, l, h);
+}
+
+/*
+ * Is @n a conditional jump that leaves the loop @h? Unlike bpf_insn_leaves_loop(), this counts a
+ * jump in a loop inside @h: a loop can have its only exit there.
+ */
+static bool jump_leaves_loop(struct bpf_verifier_env *env, int h, int n)
+{
+	const struct bpf_insn *insn = &env->prog->insnsi[n];
+
+	if (!bpf_insn_is_cond_jump(insn->code) || BPF_OP(insn->code) == BPF_JCOND ||
+	    !loop_is_in(env, bpf_loop_at_index(env, n), h))
+		return false;
+	return !loop_is_in(env, bpf_loop_at_index(env, n + insn->off + 1), h) ||
+	       !loop_is_in(env, bpf_loop_at_index(env, n + 1), h);
+}
+
+/*
+ * The landing pad of the call of @plan has a conflict, and that is an error: what the call calls
+ * is unwound. Where that is at may_goto that the verifier adds, it depends on the
+ * values that got to the loop: may_goto is there because a state went around without a trip
+ * count. A function is verified for its calls together, and two calls of which each has a trip
+ * count can make such a state between them:
+ *
+ *	static long count(long step, long end)		count(1, 1000000);
+ *	{						count(-1, -999993);
+ *		long i = 0;
+ *		do i += step; while (i != end);
+ *		return i;
+ *	}
+ *
+ * Kept apart, neither call is cancelled. The calls do not say what to keep apart, because their
+ * arguments are constants, so the causes are recorded in the callee.
+ */
+static void note_causes(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+{
+	struct bpf_subprog_info *sub = env->subprog_info;
+	int s;
+
+	if (plan->kind != BPF_SITE_CALL)
+		return;
+	bpf_pad_for_each_callee(plan, s)
+		sub[s].below_conflict = true;
+}
+
+/*
+ * Record the causes of the errors of the pass in the functions that note_causes() and
+ * note_entered() marked, and in the functions that were cancelled below them: the calls, accesses
+ * to arena and may_gotos of the program at which a function is cancelled, and the conditional jumps
+ * that leave a loop which has a may_goto of the verifier. One walk serves all errors.
+ */
+static void note_causes_below(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_subprog_info *sub = env->subprog_info;
+	int i, n, h, s, c, top = 0, cnt = env->subprog_cnt;
+	const struct bpf_pad_plan *below;
+	bool guards;
+	int *stack;
+
+	for (s = 0; s < cnt && !sub[s].below_conflict; s++)
+		;
+	if (s == cnt)
+		return;
+	/* a function is pushed once, when it gets its mark */
+	stack = kvmalloc_array(cnt, sizeof(*stack), BPF_VERIFIER_GFP);
+	if (!stack) {
+		env->no_mem = true;
+		return;
+	}
+	for (; s < cnt; s++)
+		if (sub[s].below_conflict)
+			stack[top++] = s;
+	while (top) {
+		s = stack[--top];
+		/*
+		 * A signal ends the walk. The budget of the pass does not: the pass that has the
+		 * error can be over it already, and the next passes need the causes all the same.
+		 */
+		bpf_add_cost(env, sub[s + 1].start - sub[s].start, BPF_COST_SCAN);
+		env->aborted |= bpf_must_abort();
+		if (env->aborted)
+			break;
+		for (i = sub[s].start; i < sub[s + 1].start; i++) {
+			for (below = aux[i].pad_plans; below; below = below->next) {
+				if (below->kind != BPF_SITE_CALL || !below->visited)
+					continue;
+				/*
+				 * The frame is left at this call, whatever what it calls
+				 * was left at: the check of a recursion is no insn to
+				 * note. The jumps that can skip the call are a cause.
+				 */
+				bpf_note_controlled_cause(env, i);
+				bpf_pad_for_each_callee(below, c) {
+					if (sub[c].below_conflict)
+						continue;
+					sub[c].below_conflict = true;
+					stack[top++] = c;
+				}
+			}
+		}
+	}
+	kvfree(stack);
+	for (s = 0; s < cnt; s++) {
+		guards = false;
+		for (i = sub[s].start; sub[s].below_conflict && i < sub[s + 1].start; i++) {
+			if (!aux[i].loop_guard || bpf_flow_guard_is_guess(env, i))
+				continue;
+			h = bpf_loop_at_index(env, i);
+			aux[h].loop->guard_is_cause = guards = true;
+		}
+		if (!guards)
+			continue;
+		/* a jump is asked about the marked loops that it is in: LOOP_STACK_SIZE at most */
+		bpf_add_cost(env, sub[s + 1].start - sub[s].start, BPF_COST_SCAN);
+		for (n = sub[s].start; n < sub[s + 1].start; n++) {
+			for (h = bpf_loop_at_index(env, n); h >= 0; h = aux[h].loop_header) {
+				if (!aux[h].loop->guard_is_cause || !jump_leaves_loop(env, h, n))
+					continue;
+				bpf_note_unproven_cause(env, n);
+				break;
+			}
+		}
+		for (n = sub[s].start; n < sub[s + 1].start; n++)
+			if (aux[n].loop)
+				aux[n].loop->guard_is_cause = false;
+	}
+}
+
+/*
+ * The pass is over and has an error. Note the causes of the conflicts that are one: those that a
+ * state made an error where it visited, see unwind_frame(), and those that bpf_pads_settle() found.
+ */
+void bpf_pads_note_causes(struct bpf_verifier_env *env)
+{
+	const struct bpf_pad_plan *plan;
+	int i, s;
+
+	for (s = 0; s < env->subprog_cnt; s++)
+		env->subprog_info[s].below_conflict = false;
+	for (i = 0; i < env->prog->len; i++)
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
+			if (plan->failed || (plan->used && plan->conflict))
+				note_causes(env, plan);
+	note_causes_below(env);
+	/* The caller checks the limits before the next pass. This is for a load that ends here. */
+	bpf_check_limits(env);
+}
+
 /* The plans of the sites that the program has */
 void bpf_pads_log(struct bpf_verifier_env *env)
 {
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index 75e4e25ec7db..2576ba62da5d 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -668,6 +668,37 @@ static void note_unproven_after_pass(struct bpf_verifier_env *env, u32 idx)
 	suspect_loops_of_insn(env, idx);
 }
 
+/*
+ * Record the insn at @idx as a cause of an error that shows at another insn, so that the next pass
+ * keeps apart what it reads. The insn keeps its own error mark only if a state failed there
+ * before. The caller makes sure that the pass is over.
+ */
+void bpf_note_unproven_cause(struct bpf_verifier_env *env, u32 idx)
+{
+	bool failed = test_bit(idx, env->precision->err_insns);
+
+	note_unproven_after_pass(env, idx);
+	if (failed)
+		__set_bit(idx, env->precision->err_insns);
+}
+
+/*
+ * Record the insn at @idx as a cause of an error that shows at another insn, where what the insn
+ * reads does not matter: a call whose callee is cancelled, an access that faults. Only the jumps
+ * that can skip the insn matter. The next pass keeps apart what they read, in the function and in
+ * its callers, as for a call on the way to an unproven insn, see find_calls_to_unproven().
+ */
+void bpf_note_controlled_cause(struct bpf_verifier_env *env, u32 idx)
+{
+	struct bpf_subprog_info *sub = bpf_find_containing_subprog(env, idx);
+
+	if (!sub)
+		return;
+	__set_bit(idx, env->precision->this_pass.call_insns);
+	__set_bit(sub - env->subprog_info, env->precision->this_pass.unproven_funcs);
+	suspect_loops_of_insn(env, idx);
+}
+
 /* check_after_pass() or bpf_pads_settle() found an error. Which insns caused it? */
 void bpf_find_unproven_after_pass(struct bpf_verifier_env *env)
 {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 074a5fa4cf13..5636d74dbe0d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -21899,6 +21899,8 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	certain = site_is_certain(env, plan, insn_idx);
 	if (plan->conflict && certain) {
 		bpf_pad_log(env, insn_idx, plan);
+		/* for bpf_pads_note_causes() */
+		plan->failed = true;
 		err = -EINVAL;
 		goto unproven;
 	}
@@ -24136,15 +24138,20 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 		verbose(env, "pass %u\n", env->pass);
 	bpf_precision_new_pass(env);
 	ret = check_funcs(env, initial);
+	/* Record why callees were cancelled, so that the next pass can keep their calls apart. */
+	if (ret && env->err)
+		bpf_pads_note_causes(env);
 	if (ret || pass_needs_restart(env))
 		return ret;
 	/* a state that never gets to a site makes no conflict there */
 	mark_used_sites(env, initial);
 	ret = check_after_pass(env) ?: bpf_pads_settle(env);
-	if (ret)
+	if (ret) {
 		bpf_find_unproven_after_pass(env);
-	else
+		bpf_pads_note_causes(env);
+	} else {
 		bpf_pads_log(env);
+	}
 	env->err = ret;
 	return ret;
 }
-- 
2.53.1-Meta

