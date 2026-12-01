Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100162;
	b=UrkBnLsaYjOKAKh0mueNWcQ9aUJ/l8G0ZZ/Q+aJ3fgd7fvv0YInOCsUmWEfVMf+9LWqR
	 43Sh6u4G9yfC60d0IIP1YAthdZE5uqOKPJyiFnpbd+RG4rirBB+0xOhjLnaxdNeP6eZrH
	 og8IU8Vlwkc72WAV07Qyzxpdi6YQIcoNEZ0u36vBMsN7CFXq2WqxnFINVH77Yv2Uhzi24
	 H51g3YDiJJY+OIHLaycLVEeoB2GKiPj/spa1KCx0hYqvTg9HtadKAIZDcdnRYzOKB0MJP
	 V6es+vmtb3XY2Qn0KaHcX4koyHFAOHrhUtHg+Qa2lmyyTvoRuboI42Y3QGo+IT8ycYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=HLNhsyV41YBNfN/JR3grRlkLznmkmsckeVzMfIVpJeg=;
	b=WLLJfrCyeZaMMRhFDBuikzVsnNIxIcgh7XL1uNgmlT3FDcNBVEvsn6pqoWvOeKM6x6vb
	 PBMh74DYNEOLsdyETYFZLNDu13F8/RjLW3gLejBsdZEqIszsJIbnH5ORMYGbQQeoftc34
	 mYbZg+vHJWZGbEPi3phACEy7QL6EzbB2bDrKx2SZODZnGsdMeQGh089XyDJfVAUIv7L9Q
	 kVliCh+Y04rtcJVWgHYPt1h1V3ZyFZ7HTLzU50FsKVFb40/73FqpA7iwuzkyJoAQNwvnT
	 en9LRmsYdMdzagb0HTa/UBRjUzlggrYOhlwVlzFLTInN2mWMjtWaPk58ixu7depaeKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moRukmL6;
	arc=none smtp.remote-ip=209.85.167.196
Received: from mail-oi1-f196.google.com (mail-oi1-f196.google.com [209.85.167.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59319606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moRukmL6
Received: by mail-oi1-f196.google.com with SMTP id 5614622812f47-51f2e9e6987so8282162b6e.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100161; x=1796704961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLNhsyV41YBNfN/JR3grRlkLznmkmsckeVzMfIVpJeg=;
        b=moRukmL6vlchtdMsdWau1wk8SmqqCTKrShk5hB7Baf6NffgxNhxIRxZ0chI+tCyoZi
         6nbCIsXWrmBqd0mtCvYQOG2QEr6vtrAiPkkvvGYDeRXTP4X64ujF0KXnrFOXIQX8q2Ap
         v42+Nz5V+FoDMNZvxI3j06I7192SpfIOSKVB6ObehdBkiqN+WU7kIJIi3qi/oNmATZIM
         cfwR1D7GcJpjdbD+eOou1JLfyWr/UreRX/WznJ0Px6UCa9VRnatW4oL2tJRNt5atpCHC
         qxCu85IXkcAYRsC89mCD8Bez2gH5XC+U1+sSezAagrLpN10SOzv6w7/edirlQ2ysZHiG
         NmTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100161; x=1796704961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLNhsyV41YBNfN/JR3grRlkLznmkmsckeVzMfIVpJeg=;
        b=EkMz0dRuLtCfTVYX8rxQUT3etMZfv7V7BqFEiqtP+prvJ3F16GuQitDstuz3JnrL2/
         oLK6yoZqwYVNyDoLQQojp0Yu9FWfsduLyvGdpdzAb96zqJXsO4tkCFVHscewFpqHXY2r
         KUt0C1B255YISRaH+jiJecnTsfw1Oe4T2rxcaccpzeeZlqtcz3WLCh8m3X1ZtOzQKo16
         5jQou/tG+3xdij/bsYGnpM4EHffX20xpJY9qm4t+vmNZQEIrFMYTBjVzbUm0G873Gnnz
         6HRNxeFkjwHJi6xlVYwi6z+Npqj+QrnIiPLD8wvvZ2sUBAXQnDLNJRCdSQSEDek8YU3A
         f7FQ==
X-Gm-Message-State: APuU4Z/Ix4EgGknp5RT6zfatdek+tke/LWB776nAJkxRDGMtnUKigCVw
	qrXuMcJzUJt3ctl1PCxPoj7Hz6W4H94/MLSOasrDmKpzoXZbLhcM1yuI0QM98oVKLZ4=
X-Gm-Gg: AZFdTZcc1iyFrJ14VfF2JE1hu6+fASjYBaclOUxFsOjdjdfJ8zWSd4L6WHcLWR+e49s
	5nZFAq8GciZg6q8WeDic62LTTyO2eADVvQwpE/HqeoXX06PQt7j3rbpYRI1gOv8w7Ezh3qjRZne
	6v8xLM8uEUh+De/t8SlHXhj8s/vzbZKeYDl8jme4N7YbkRqnDqWVLpzcZzHVPU0PiBwjbUzfwZE
	Q0aoxFSNuUdyJgCA8Xka9JYaFlBUFuwGvgZ9RK4YhvTbYRFBT+cCTzAgKxi+z1aEMDgIVsRWL4U
	l84RnSIu0JH99xB3BdNytlbwNZkDpTEpXqPehHOIB3hXJG24g2OOplV3ykEazH+l8yyQkCoZgDV
	+/CRuZw/Wvn0E7yLa+vBNJEc3d4sY3gRKy/hH1BWSLk9IihVYvUpO3f4iVuStkfDD1ebc7Tm60f
	vDRTyiDmoNKGf8qrrhPkQUjHgi4o8o0DDNeHR4ixkZ0jiE3c/vpYNh4iQ0jLcmuw8Gb3/XGFeax
	HlOrpVQBKnAs/l9sw88cmvWWBn34LtZZyCHZxVIymRcJsWPqRNwY644s9/kaD7Dh0FBz9NUUzu0
	mGMzjJJhBNplNiGLukmx+D3a/5KtH6PFSwFWmQ7Imk0nX1lX7NTKozt+MG2dUlTTCU4FNfOWerL
	7cB3f4amMtb7LNb5yDxOwG7Yr9DQ94LggGAI=
X-Received: by 2002:a05:6808:5396:b0:56d:3258:bafe with SMTP id 5614622812f47-579789ced2bmr24524951b6e.6.1796100161194;
        Mon, 30 Nov 2026 20:42:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm26872478b6e.13.2026.11.30.20.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:39 -0800 (PST)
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
Subject: [PATCH bpf-next v1 51/73] bpf: Log why a call is a site and which functions cannot be cancelled
Date: Tue,  1 Dec 2026 05:39:18 +0100
Message-ID: <90b48c3d28c7a042a23f4acd5f41fbecc048cf48.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16812; h=from:subject:message-id; bh=BmDNv/u9K52cxYISIy9c+f5u0LQAaQbe+zoDXN4RvgM=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb+GCsq9qB+8c1c94+ilr031r5gVsr+aazL1TL3R9+qra K3/jOkpZGMS4GGTFFFlK/u9jMj5R+TvQdhk3zBxWJpAhDFycAjCRXV4M/yMnJ4TKrRPg/dyvdXWDov zk2p0eH3/9SuKYeHPl+WvJV0QYGT4/iVpp12AX7Z/luuWmH0vMxckGCW3l/P/Di89M7+ubyQEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A call is a site when a function below it can leave with unwind_exit.
When the verifier cannot generate a landing pad for the call, the program
is rejected. Currently the log names the call, but not what makes it a
site. Print a line before the error that names the kinds of site at which
the functions below the call are cancelled or unwind:

    what the call at 12 calls is left at: may_goto of the program
    landing pad of call at 12: conflict: too much is held

The kinds are "may_goto" for one of the verifier, "recursion check",
"arena access", "bpf_throw", "may_goto of the program" and "unwind_exit",
separated by commas. They come from 'left_at' of the functions. The
program's own unwind_exit is not a site, so 'left_at' gets a bit for it.

The verifier also decides two things about a function that change what it
does at run time, and the log shows neither. A function that is marked as
one that cannot be cancelled has may_gotos that jump and accesses to arena
that are skipped. A function with hidden slots has stores and stack that
the program did not ask for. Print one line for each such function at log
level 2, after the landing pads. Each of these is one line of the log, and
"cannot unwind" stands for "cannot be cancelled":

    func#1 cannot unwind, the call at 23 has no landing pad for it: its
    may_goto jumps, its arena accesses are skipped
    func#2 cannot unwind, func#1 calls it at 106 and cannot unwind: its
    may_goto jumps, its arena accesses are skipped
    func#3 has hidden slots for: rcu refs

A line names the insn at which the function was marked, because the mark
is kept for later passes and the pass that is loaded may not reach that
insn. The insn is one of four:

 - "the call at N has no landing pad for it": the call hands the function
   to a helper that has no unwind label for it.
 - "func#M calls it at N and cannot unwind": the frame that calls cannot
   be cancelled, or its function is marked.
 - "it came back to the call at N in func#M, which cannot unwind": a
   cancelled state came back from the function to a call in a frame that
   cannot be cancelled.
 - "at N": a frame of the function that cannot be cancelled reached its
   own may_goto or access to arena.

bpf_subprog_set_stuck() now sets the mark in all places and records the
first insn that did.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  27 +++++++-
 kernel/bpf/pads.c            | 120 +++++++++++++++++++++++++++++------
 kernel/bpf/verifier.c        |  16 +++--
 3 files changed, 138 insertions(+), 25 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 12b93e15f7a4..a143c7685cc2 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -501,6 +501,16 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_NO_ROOM,
 };
 
+/* How a subprog was found to be one that cannot be cancelled, see 'stuck' of bpf_subprog_info */
+enum bpf_stuck_by {
+	BPF_STUCK_NO_PAD = 1,	/* a call passes it to a helper that has no unwind label for it */
+	BPF_STUCK_CALLED,	/* a frame that cannot be cancelled calls it */
+	/* a frame of it that cannot be cancelled reached its own may_goto or access to arena */
+	BPF_STUCK_AT_SITE,
+	/* a cancelled state came back from it to a call in a frame that cannot be cancelled */
+	BPF_STUCK_CAME_BACK,
+};
+
 /*
  * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
  * the call. The 5 are one insn that saves the value and four that leave the frame.
@@ -1565,6 +1575,9 @@ struct bpf_subprog_info {
 	 */
 	bool soft_unwinds: 1;
 	bool stuck: 1;
+	/* how it was found to be stuck, enum bpf_stuck_by, and at which insn. For the log. */
+	u8 stuck_by;
+	u32 stuck_insn;
 	/*
 	 * 'pad_skip_gen' of the env when bpf_pad_skip_faults() walked the subprog and the subprogs
 	 * that were cancelled below it. While the two are equal, all of them are marked stuck.
@@ -1617,6 +1630,17 @@ static inline bool bpf_subprog_unwinds(const struct bpf_subprog_info *sub)
 	return sub->can_unwind || (sub->recursive && sub->bail_unwinds);
 }
 
+/* Mark @sub as stuck. The log names the first insn that marked it, see bpf_pads_log(). */
+static inline void bpf_subprog_set_stuck(struct bpf_subprog_info *sub, enum bpf_stuck_by by,
+					 u32 insn_idx)
+{
+	if (sub->stuck)
+		return;
+	sub->stuck = true;
+	sub->stuck_by = by;
+	sub->stuck_insn = insn_idx;
+}
+
 /* The stack depth of @sub with its hidden slots and words */
 static inline u32 bpf_stack_depth_with_slots(const struct bpf_subprog_info *sub)
 {
@@ -2357,7 +2381,8 @@ void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *su
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
 void bpf_pads_must_unwind(struct bpf_verifier_env *env);
 void bpf_pads_mark_used(struct bpf_verifier_env *env);
-int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
+int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
+			int insn_idx);
 int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(struct bpf_verifier_env *env, const struct bpf_insn_aux_data *aux);
 void bpf_pads_note_causes(struct bpf_verifier_env *env);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index a6a328d8548a..ffdae8ba5c35 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2443,6 +2443,18 @@ void bpf_pads_must_unwind(struct bpf_verifier_env *env)
 	} while (changed);
 }
 
+static const char * const site_kind[] = {
+	[BPF_SITE_GUARD]		= "may_goto",
+	[BPF_SITE_RECURSION]		= "recursion check",
+	[BPF_SITE_CALL]			= "call",
+	[BPF_SITE_FAULT]		= "arena access",
+	[BPF_SITE_THROW]		= "bpf_throw",
+	[BPF_SITE_MAY_GOTO]		= "may_goto of the program",
+};
+
+/* The program has unwind_exit in the subprog. No site: a bit that follows those of the kinds. */
+#define LEFT_AT_UNWIND_EXIT	BIT(BPF_SITE_MAY_GOTO + 1)
+
 /*
  * At which kinds of site does the program leave each subprog? At its own, and at those of what
  * comes back to its calls. Bits by enum bpf_site_kind in 'left_at'. The main pass notes them as
@@ -2459,7 +2471,7 @@ static void sites_of_subprogs(struct bpf_verifier_env *env)
 
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
-		sub->left_at = 0;
+		sub->left_at = sub->can_unwind && s ? LEFT_AT_UNWIND_EXIT : 0;
 	}
 	do {
 		changed = false;
@@ -2488,17 +2500,44 @@ static void sites_of_subprogs(struct bpf_verifier_env *env)
 	} while (changed);
 }
 
-/* The kinds of site that the subprogs which come back to the call of @plan are left at */
+/*
+ * Returns the kinds of site at which the callees that came back to the call of @plan leave. The
+ * main pass asks before sites_of_subprogs() has run, so the program's unwind_exit is added here.
+ */
 static u8 sites_below(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
 	u8 kinds = 0;
 	int s;
 
-	bpf_pad_for_each_callee(plan, s)
+	bpf_pad_for_each_callee(plan, s) {
 		kinds |= env->subprog_info[s].left_at;
+		if (env->subprog_info[s].can_unwind)
+			kinds |= LEFT_AT_UNWIND_EXIT;
+	}
 	return kinds;
 }
 
+/*
+ * Log why the call of @plan at insn @i is a site: the kinds of site at which its callees leave. The
+ * line goes before the line of the error, which ends the log.
+ */
+static void print_sites_below(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+{
+	u8 kinds;
+	int k;
+
+	if (plan->kind != BPF_SITE_CALL)
+		return;
+	kinds = sites_below(env, plan);
+	verbose(env, "what the call at %d calls is left at:", i);
+	for (k = 0; k <= BPF_SITE_MAY_GOTO; k++)
+		if (kinds & BIT(k))
+			verbose(env, " %s%s", site_kind[k], kinds >> (k + 1) ? "," : "");
+	if (kinds & LEFT_AT_UNWIND_EXIT)
+		verbose(env, " unwind_exit");
+	verbose(env, "\n");
+}
+
 /* The frame at the site of @plan cannot be cancelled, so there is no pad to generate */
 static bool plan_is_stuck(const struct bpf_pad_plan *plan)
 {
@@ -3107,14 +3146,6 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 /* Print what the pad of the site at insn @i releases, or why it cannot be generated */
 static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
-	static const char * const kind[] = {
-		[BPF_SITE_GUARD]		= "may_goto",
-		[BPF_SITE_RECURSION]		= "recursion check",
-		[BPF_SITE_CALL]			= "call",
-		[BPF_SITE_FAULT]		= "arena access",
-		[BPF_SITE_THROW]		= "bpf_throw",
-		[BPF_SITE_MAY_GOTO]		= "may_goto of the program",
-	};
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
 		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
@@ -3136,7 +3167,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	};
 	int j;
 
-	verbose(env, "landing pad of %s at %d: ", kind[plan->kind], i);
+	verbose(env, "landing pad of %s at %d: ", site_kind[plan->kind], i);
 	for (j = plan->nr_ents - 1; !plan->conflict && j >= 0; j--)
 		print_ent(env, &plan->ents[j]);
 	if (plan->conflict)
@@ -3171,6 +3202,7 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 	const struct bpf_subprog_info *sub = bpf_find_containing_subprog(env, insn_idx);
 
 	if (plan->conflict) {
+		print_sites_below(env, insn_idx, plan);
 		/* a release that the pad may not make is one of a pointer or of an object */
 		if (sub->owns_args && (plan->conflict == BPF_CONFLICT_NO_RELEASE ||
 				       conflict_of_ref(env, plan)))
@@ -3203,7 +3235,8 @@ static bool skip_walked(const struct bpf_verifier_env *env, const struct bpf_sub
  * state that left its function before that. If a subprog is marked here for the first time, the
  * pass is repeated, see check_funcs().
  */
-int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
+			int insn_idx)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	int i, s, c, err = 0, cnt = env->subprog_cnt;
@@ -3242,7 +3275,8 @@ int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan
 		if (err)
 			break;
 		env->faults_late |= !sub->stuck;
-		sub->stuck = true;
+		/* the log names the call at @insn_idx also for a subprog further down */
+		bpf_subprog_set_stuck(sub, BPF_STUCK_CAME_BACK, insn_idx);
 		for (i = sub->start; i < sub[1].start; i++) {
 			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
 			if (plan)
@@ -3335,7 +3369,7 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 				return err;
 			plan->conflict = err;
 			if (plan_rejects(env, plan)) {
-				print_plan(env, i, plan);
+				bpf_pad_log(env, i, plan);
 				return -EINVAL;
 			}
 			if (!plan->conflict)
@@ -3345,7 +3379,7 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 			 * made what came back stuck, and no run that finds a subprog stuck late
 			 * gets here. So the program still has the site, and no pad.
 			 */
-			err = bpf_pad_skip_faults(env, plan);
+			err = bpf_pad_skip_faults(env, plan, i);
 			if (err)
 				return err;
 			if (!env->faults_late) {
@@ -3572,11 +3606,49 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 	bpf_check_limits(env);
 }
 
-/* The plans of the sites that the program has */
+/*
+ * Log that subprog @s cannot be cancelled, and the insn at which it was marked. The mark is kept
+ * for later passes, see check_funcs(), and the pass that is loaded may not reach that insn.
+ */
+static void print_stuck(struct bpf_verifier_env *env, int s)
+{
+	const struct bpf_subprog_info *sub = &env->subprog_info[s];
+	int by = bpf_find_containing_subprog(env, sub->stuck_insn) - env->subprog_info;
+
+	verbose(env, "func#%d cannot unwind", s);
+	switch (sub->stuck_by) {
+	case BPF_STUCK_NO_PAD:
+		verbose(env, ", the call at %u has no landing pad for it", sub->stuck_insn);
+		break;
+	case BPF_STUCK_CALLED:
+		verbose(env, ", func#%d calls it at %u and cannot unwind", by, sub->stuck_insn);
+		break;
+	case BPF_STUCK_CAME_BACK:
+		verbose(env, ", it came back to the call at %u in func#%d, which cannot unwind",
+			sub->stuck_insn, by);
+		break;
+	default:
+		verbose(env, " at %u", sub->stuck_insn);
+		break;
+	}
+	verbose(env, ": its may_goto jumps, its arena accesses are skipped\n");
+}
+
+/*
+ * Log at level 2 the pads of the sites that the program keeps, the functions that cannot be
+ * cancelled, and the functions that have hidden slots
+ */
 void bpf_pads_log(struct bpf_verifier_env *env)
 {
+	static const char * const group[] = {
+		[BPF_PAD_GROUP_RCU]	= "rcu",
+		[BPF_PAD_GROUP_PREEMPT]	= "preempt",
+		[BPF_PAD_GROUP_LOCKS]	= "locks",
+		[BPF_PAD_GROUP_REFS]	= "refs",
+	};
+	const struct bpf_subprog_info *sub;
 	const struct bpf_pad_plan *plan;
-	int i;
+	int i, s, g;
 
 	if (!(env->log.level & BPF_LOG_LEVEL2))
 		return;
@@ -3584,4 +3656,16 @@ void bpf_pads_log(struct bpf_verifier_env *env)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
 			if (plan->used)
 				print_plan(env, i, plan);
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		if (sub->stuck)
+			print_stuck(env, s);
+		if (!sub->slots)
+			continue;
+		verbose(env, "func#%d has hidden slots for:", s);
+		for (g = 0; g < BPF_PAD_NR_GROUPS; g++)
+			if (sub->slots & BIT(g))
+				verbose(env, " %s", group[g]);
+		verbose(env, "\n");
+	}
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 22da9e990f5f..7036baf1efe7 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3426,7 +3426,7 @@ static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 	/* If a state left @subprog or a frame of it made a call before, the pass is repeated. */
 	env->faults_late |= did_unwind || ((sub->soft_unwinds || sub->made_calls) && !sub->stuck);
 	sub->bail_unwinds = false;
-	sub->stuck = true;
+	bpf_subprog_set_stuck(sub, BPF_STUCK_NO_PAD, env->insn_idx);
 	return 0;
 }
 
@@ -22044,7 +22044,7 @@ static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)
 	}
 	env->faults_late |= sub->soft_unwinds || sub->made_calls ||
 			    (sub->did_unwind && sub->bail_unwinds);
-	sub->stuck = true;
+	bpf_subprog_set_stuck(sub, BPF_STUCK_CALLED, env->insn_idx);
 }
 
 /* This insn is a site of @kind. Push a copy of the current state that leaves its frame here. */
@@ -22130,7 +22130,7 @@ static int check_may_goto_site(struct bpf_verifier_env *env)
 		return 0;
 	if (sub->stuck || frame_cannot_unwind(env, env->cur_state)) {
 		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
-		sub->stuck = true;
+		bpf_subprog_set_stuck(sub, BPF_STUCK_AT_SITE, env->insn_idx);
 		return 0;
 	}
 	sub->soft_unwinds = true;
@@ -22164,7 +22164,7 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
 		return 0;
 	if (sub->stuck || frame_cannot_unwind(env, st)) {
 		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
-		sub->stuck = true;
+		bpf_subprog_set_stuck(sub, BPF_STUCK_AT_SITE, env->insn_idx);
 		aux->fault_skips = true;
 		return 0;
 	}
@@ -22376,7 +22376,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		 * sites that can be skipped. Mark them 'stuck', which stuck_frame_calls() missed.
 		 */
 		if (stuck && kind == BPF_SITE_CALL && !bpf_pad_must_unwind(env, plan))
-			err = bpf_pad_skip_faults(env, plan);
+			err = bpf_pad_skip_faults(env, plan, insn_idx);
 		if (plan->conflict)
 			goto out;
 	}
@@ -24617,7 +24617,11 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 		 * 'stuck' is kept for every later run. A function with the mark behaves as it does
 		 * without cancellation, and a run that misses the call that sets it could fail.
 		 */
-		initial->subprogs[i].stuck |= env->subprog_info[i].stuck;
+		if (env->subprog_info[i].stuck && !initial->subprogs[i].stuck) {
+			initial->subprogs[i].stuck = true;
+			initial->subprogs[i].stuck_by = env->subprog_info[i].stuck_by;
+			initial->subprogs[i].stuck_insn = env->subprog_info[i].stuck_insn;
+		}
 		/* releases_args adds up. asks_args is that of the last pass with an error. */
 		initial->subprogs[i].releases_args |= env->subprog_info[i].releases_args;
 		initial->subprogs[i].asks_args = env->subprog_info[i].asks_args;
-- 
2.53.1-Meta

