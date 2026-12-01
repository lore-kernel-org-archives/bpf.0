Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100212;
	b=oDizKZEJoEXGmkE5ufUpDF2asULHvuj5WfQVScJ6fxEmtazTWX/CGhx0gTh+Ocydt/FW
	 auq0WTzK4ba1ODb4dG4hNsQk0QK04zkQcZCldPq0ZQDWCK3L+xtn6G7OktQ8Ty3J+vq5i
	 qxxCJPQSxeezsJFpBLEXjeB4S618KMnQB0IrNGmJPVtAJNEYMWVWm+UxK0/+CWIYYdp9W
	 nr/DGOm8zFn8lEu/865ZNxG/lh1g6bisSdgKdFGztTP6pyBtDUDeMf+HCnn5GszSWr7VH
	 lqLvxnt389LGsfC8RCs9WyMJ3GatWAmKtRsLbwnBTqFqMl3Vy6v4LdwDUTuQfDUO8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=PJEH1Jo/yCgfuyAstTSDSVXhBH+GJ9IXZermIqsSVRs=;
	b=D4sPHj51Pe3hbdjZJm0WWY/2v3HdC0IBxBRfjs0bUK4hmbnvuB4eE6qnlf06opR8SQtq
	 xlvwsuud0RWnA3UwwTNbkMn/IVUzd/WVUkNLvGjmF+aAZj28O2KF1jBIXLPJU0hmPOc5f
	 xNDNg9B9NeVE0/yOdS6TI7BwNTbDS93tBA4EbURaWwFz9GaflsgAX4yxkJ4xCNKBRUKPS
	 PXDRBrEQ1eODoLK3ahZi0RQz9S16TeuW6C+otYnIEyluji7YIkVaW5QoruYDSpLOkN7IS
	 EucDOqqXTrO2Ev/hxxInXarYTWlhUMCKOnd4eW2tG1zSA/k0B4IiMhzbwZ171poEmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0e26z+OI;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9901606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9901606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0e26z+OI
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8539866fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100210; x=1796705010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJEH1Jo/yCgfuyAstTSDSVXhBH+GJ9IXZermIqsSVRs=;
        b=0e26z+OIET40X6Mqt4OlraOiyazT+dMtk8CyTY0xxFboNivlWzYxCV8VX6RRP9oBNx
         ifHUx+mp7yXNsng7bzer/XgY5EultskeY046G/wWIid42kKD0BKfVt64uXkgp7/t7NRS
         9qnPicsvhfvzIgpLOh8MpFJb6ogiomE2jdFW+N9aRT5akfnk/Q8/rptmVXkOD0pxW1B4
         XiVou1PubP4NcfsAaJ865jbKsWsVgI+xdhf/MiOLuMctP45QHWVTm6M6zSuRs5QKdXN5
         PXtZhvUy+kZCNML7TiDy4utFR8hlqF8bpk4HAMCBCs0Z142XLn58jHz+CkGUdpzw4ALI
         VLpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100210; x=1796705010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PJEH1Jo/yCgfuyAstTSDSVXhBH+GJ9IXZermIqsSVRs=;
        b=ahEj3mCDf6+e0I+MIZoTEw2Cu/qOFbFegqJGetneVQ0ufAUeZtua5NMGO7jvsd2zlk
         pHvRZ0BRY43hokOpeFMCDfpApcEIIu8/Hr7fANA9l4Jy5AlGh1MxoeVUOU+jg1C8llt6
         GAfri8s/mB7yTDuynaHtrG8W8bVofF6DaF7o+zGV6uR6vgjz0CzQuQ+xE4U9DGQMKed1
         7/YNPq8of+CrCrOKE2RiLxxrj5dyDTgYczuuUu9oOyrgQzTGwhq5YkHb4HMILnJZTgOA
         5wsyjgQGGRL6WV+CXzxFE4e8LByIpYCqmX76nRbqm9RI6VLchiWsle6OKKhmKHxWDEgL
         sH+A==
X-Gm-Message-State: APuU4Z9QSFJ8IO+gi5J+FFeM/iC3Zp3LkQd9yOTowaNSEtzVhQ0TZdmJ
	pgW8UJgyRYDcP9oXTKqx1EFBGPIrRPGYU5k3ftuPCxXRXVcbI5F1+G01fbS5cKE9cwM=
X-Gm-Gg: AZFdTZcxQpBj5Tq9d3NTH09/ZMse9YW3thpokIka7DnCGjzBsN6/517Ie+zU/Dbft43
	kb+bs5GV+akMyy8ub88y/l4q/gQMpmOvmOJrHLV1vtAjr1uEa0wxYcAqlMUtVaTt3hZW6c0EaJg
	Q+ce3OFa3nZdXVFaxfHFDM0Yu6yE7eS+EnzRY/Qo1QaJeyssFPGm/7MRURo4M9ZUCRC6Zor/zmK
	FCQ6e6JmZ0MhfI/hDnhQ1jolBXoOKsTpBaLhPnsJ3YjU7/pRzi/6C7QKTjfJnH6FJj+Folf9zRi
	rSt9k+cppRkfj/QV8mLjdGZQHLBY6RzU+o3m7x9y893TbFS52NuyZqrZQ7XlpxG9YcMiVzqIOdd
	NTdND4npplCB/nZR3viQbewKxFgnG4wHwR7PikZz8QVSKyeU+xjVq8zi9dgkoEoRTXKqfdFy0uu
	ns69hE4yCVTtUX8ybkEPEs8JssQAtAG2E/Khmp4jdJk+IriO7svXm6N7KgqaENmLz5h9dh5UgYi
	6CizM8tEIu3k3kWNyk9lsuSNkktqKKpKtGDlccRnaYcYja8j/qIWj7BmpMOFDHoK5ZNrLTrGsUz
	IiUSlztUNM9lE4rzhG3/RaxfYm2jvoMBMialOCRf04Z2YMcgkir7YsX5KKB8wD5yp1kdQRkxqU1
	2JN8LyWBpNiPKREgxRr54bj3tQhXsnqlnyy11
X-Received: by 2002:a05:6808:14c7:b0:4f7:8bdd:b74 with SMTP id 5614622812f47-57a0c4c11d2mr36850720b6e.51.1796100209146;
        Mon, 30 Nov 2026 20:43:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57edd22ba0esm947030b6e.3.2026.11.30.20.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:28 -0800 (PST)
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
Subject: [PATCH bpf-next v1 66/73] bpf: Let the entry of a cleanup pad save the pointers of the frame
Date: Tue,  1 Dec 2026 05:39:33 +0100
Message-ID: <89473c9bc0bb2af9568d1a2bc5a5d964c1a80d7d.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=51837; h=from:subject:message-id; bh=K7XstwZj2/lq/2v5cGLqR9MbustnNmWTEycq7C/NCUk=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb3GzQ/Od2NS7H6LLtX4VnnLcuuqT+UtnvUtcdwNuzGsp WCvXUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgImETWNkuDejqCP6ukL35qNXZtt8YZ 9u5pqiErHESe8Fa1QL0zsDXUaGY9o+60XSVQ2Ej/6OnRHZEbciV8pRzXTi5xWhf5e9U53NAQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the remainder of a cleanup pad can release little. A release
needs the pointer in a register or stack slot that is live, and at the
unwind_exit of the pad only R0 is. So a task in R6 that the cleanup pad
does not release rejects the program.

Add save words: hidden words of the frame in which the entry keeps the
pointers that the frame holds in R6-R9 or in a stack slot. With a task
in R6 and one save word:

  entry: cancelled = 1                rest: ax = cancelled
         r0 = r6                            if ax == 0 goto +6
         *(u64 *)(r10 - 16) = r0            r1 = *(u64 *)(r10 - 16)
         r0 = 0                             if r1 == 0 goto +1
         gotol pad                          call bpf_task_release
                                            r0 = V
                                            r2 = 0
                                            cancel_exit
                                            unwind_exit

Where the frame leaves, the state says what it still holds, and the save
word is one more location of the pointer. The rules, see visit_saves():

 - Only a pointer is saved. The address of irq flags, an iterator or a
   dynptr in the stack of a caller is not, because the pad can write to
   those slots. Nor is the address of a lock that only a register has.
   The cleanup pad has to release these itself, unless they have a
   location where the frame leaves.
 - Word j is for the j-th reference that the frame holds at the call. A
   word without a pointer is cleared, so calls at which the frame holds
   one object and two can share a remainder.
 - A word keeps its pointer when the cleanup pad releases the object. A
   pad that releases on one of two paths only is rejected, as before.
 - A word holds one kind of object in all frames of a function. The type
   of the pointer says what releases it, and no register may have the
   pointer any more where the frame leaves.
 - If the states at a call do not agree on what the frame holds, or a
   word would get a second kind of object, the entry of that call saves
   nothing and the pass is repeated. Each pass asks again, because the
   answer depends on what the pass keeps apart.
 - An entry that tests the "cancelled" word saves only if the word is 0,
   and a call hands over no reference that has a save word.

On the normal path a function pays in stack only: 8 bytes per save word,
8 words at most. bpf_hidden_slots_settle() now asks once for all
subprogs whether the hidden words fit, and per subprog only if not.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  51 +++-
 kernel/bpf/fixups.c          |  10 +-
 kernel/bpf/pads.c            | 553 ++++++++++++++++++++++++++++++-----
 kernel/bpf/states.c          |   1 +
 kernel/bpf/verifier.c        |  52 +++-
 5 files changed, 581 insertions(+), 86 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 93147a22c81e..46d186628e2a 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -385,6 +385,8 @@ struct bpf_reference_state {
 	u32 diag_id;	/* finds the acquire in the report of a leak, it is not renumbered */
 	/* the insn that brought it into its frame: insn_idx, or a call that returned with it */
 	int origin;
+	/* 1 + the save word of the frame that has the pointer, 0 if none, see bpf_pad_enter() */
+	u8 saved;
 	union {
 		/* For REF_TYPE_PTR. Compared and hashed as 8 bytes, see same_refs(): no holes. */
 		struct {
@@ -544,6 +546,7 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_CALLER_SAVED,
 	BPF_CONFLICT_NO_VALUE,
 	BPF_CONFLICT_NO_ROOM,
+	BPF_CONFLICT_SAVES_DIFFER,
 };
 
 /* How a subprog was found to be one that cannot be cancelled, see 'stuck' of bpf_subprog_info */
@@ -567,6 +570,8 @@ enum bpf_stuck_by {
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
 				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 5)
 #define BPF_PAD_MAX_CANDS	6
+/* The most save words of a function, see 'save_off' of struct bpf_subprog_info */
+#define BPF_PAD_MAX_SAVES	BPF_PAD_MAX_ENTS
 /*
  * The most insns that keep hidden slots up to date at one call: nine for each of at most
  * BPF_PAD_MAX_ENTS slots, five that compare and clear it and four that find a free one. Three per
@@ -580,6 +585,8 @@ enum bpf_place_loc {
 	BPF_PLACE_SPILL,	/* 8 bytes of the stack of the frame */
 	BPF_PLACE_MAP_VALUE,	/* the address of the only value of a map */
 	BPF_PLACE_IMM,		/* not a pointer: the constant 'delta', the flags of a release */
+	/* save word 'at' of a cancelled frame, a BPF_PLACE_SPILL after take_cancelled_words() */
+	BPF_PLACE_SAVED,
 };
 
 /* A location: where a landing pad finds the pointer that a release takes */
@@ -594,9 +601,17 @@ struct bpf_pad_place {
 /* The registers and the stack slots of a frame that are 0 */
 struct bpf_pad_nulls {
 	u16 regs;
+	u16 unsaved;		/* the save words in which the entry stored no pointer */
 	DECLARE_BITMAP(slots, MAX_BPF_STACK_SLOTS);
 };
 
+/* The kind of pointer that a save word holds in all frames of a function: what releases it */
+struct bpf_pad_save {
+	struct bpf_insn release;
+	u32 obj_type;
+	bool set;
+};
+
 /* One release of a landing pad: a resource of the frame, the call and where its arguments are */
 struct bpf_pad_ent {
 	u32 origin;		/* the lowest 'origin' of the references that it stands for */
@@ -606,6 +621,8 @@ struct bpf_pad_ent {
 	u8 class;		/* enum bpf_pad_class */
 	bool rcu;		/* an iterator that RCU protects: it is destroyed first */
 	bool always;		/* all states hold it */
+	/* BPF_SITE_CANCEL_ENTRY: 1 + the save word where the entry keeps the pointer, 0 if none */
+	u8 word;
 	/* per argument of the call: the locations that all states share. The pad uses the first. */
 	u8 nr_cands[BPF_PAD_MAX_ARGS];
 	struct bpf_pad_place cand[BPF_PAD_MAX_ARGS][BPF_PAD_MAX_CANDS];
@@ -647,8 +664,12 @@ struct bpf_pad_plan {
 	u8 no_irq_place;		/* the same for irq flags in the stack of a caller */
 	/* the groups that it asked hidden slots for, bits by enum bpf_pad_group: settle_slots() */
 	u8 asked_slots;
+	/* BPF_SITE_CANCEL_ENTRY: why the entry cannot save pointers, an enum bpf_pad_conflict */
+	u8 no_saves;
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
+	/* BPF_SITE_CANCEL_ENTRY: 'ents' are what the frame holds at the call, see visit_saves() */
+	bool saves;
 	/* BPF_SITE_CANCEL_ENTRY: its entry need not test the "cancelled" word: collect_pads() */
 	bool untested;
 	/*
@@ -831,7 +852,12 @@ struct bpf_func_state {
 	bool in_rcu_callback_fn;
 	/* parent_id of the args that are gone when this frame returns */
 	u32 frame_id;
-	u32 cancelled;	/* the marks BPF_FRAME_CANCELLED and BPF_FRAME_BELOW */
+	u16 cancelled;	/* the marks BPF_FRAME_CANCELLED and BPF_FRAME_BELOW */
+	/*
+	 * Bit per save word: the entry stored a pointer there when the frame was cancelled. The
+	 * other words are 0. A word keeps its pointer when the cleanup pad releases the object.
+	 */
+	u16 saved_mask;
 	/*
 	 * Bit f: the frame, or a subprog that returned to it, released a lock or irq flags of
 	 * frame f. If the frame returns, a store after its call clears the hidden slot. If not,
@@ -1425,6 +1451,11 @@ struct bpf_insn_aux_data {
 	u32 acquires:1; /* a reference or a lock */
 	u32 releases:1;
 	u32 fault_full:1; /* an access to arena: its plan records every state */
+	/*
+	 * An unwind_goto of the program: the entry of its cleanup pad saves no pointers, because
+	 * the states at the call did not agree in an earlier pass, see settle_entries()
+	 */
+	u32 entry_saves_nothing:1;
 
 	/* below flags are initialized once */
 	u32 bb_end:1; /* last instruction of a basic block */
@@ -1615,6 +1646,11 @@ struct bpf_subprog_info {
 	 * flags that the subprog saves or a pointer that it releases, see bpf_pad_note_return()
 	 */
 	s16 pend_off;
+	/* the first save word, the others are above it, see bpf_pad_enter() */
+	s16 save_off;
+	u8 save_words;
+	/* what each save word holds in a cancelled frame, in this pass */
+	struct bpf_pad_save saves[BPF_PAD_MAX_SAVES];
 	u32 insns_total;
 	u32 insns_self;
 	/* offsets in range [stack_depth .. fastcall_stack_off)
@@ -2013,6 +2049,8 @@ struct bpf_verifier_env {
 	bool ref_conflict;
 	bool handed_back;		/* what was handed over was taken back, see try_more() */
 	bool pass_again;		/* the pass is repeated, see pass_needs_restart() */
+	bool saves_again;		/* because what an entry saves changed: settle_entries() */
+	bool ask_hidden_slots;		/* per subprog from now on, see bpf_hidden_slots_fit() */
 	bool fallthrough_first;		/* see find_failing_path() */
 	bool run_has_guess;		/* see run_path_sensitive() */
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
@@ -2042,7 +2080,10 @@ struct bpf_verifier_env {
 	unsigned long cb_pads[8];
 	u8 cb_pad_cnt;
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
+	bool saves_late;		/* what an entry saves changed, see settle_entries() */
 	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
+	bool hidden_slots_unasked;	/* see bpf_hidden_slots_fit() */
+	bool slots_late;		/* no room for hidden words: bpf_hidden_slots_settle() */
 	bool pad_releases;		/* see release_frame_resources() */
 	bool calls_joined;		/* see flow_may_add_instance() */
 	bool extra_values;		/* a state can have constants that no run has */
@@ -2611,8 +2652,8 @@ size_t bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
 void bpf_pads_new_round(struct bpf_verifier_env *env);
 void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, bool save);
 size_t bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt);
-struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env,
-				   const struct bpf_verifier_state *st, int call_idx);
+struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
+				   int call_idx);
 struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, int insn_idx,
 				   enum bpf_site_kind kind);
@@ -2632,11 +2673,13 @@ bool bpf_pads_conflict(struct bpf_verifier_env *env, const struct bpf_insn_aux_d
 void bpf_pads_note_causes(struct bpf_verifier_env *env);
 bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
 int bpf_hidden_slots_fit(struct bpf_verifier_env *env);
+int bpf_hidden_slots_settle(struct bpf_verifier_env *env);
 int bpf_pad_slot_notes(struct bpf_verifier_env *env, int s, const struct bpf_pad_note **notes);
 int bpf_pad_entry_insns(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
 			int nr, struct bpf_insn *buf);
 int bpf_pad_cancel_entry_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
-			       int subprog, struct bpf_insn *buf);
+			       int subprog, struct bpf_insn *buf, struct bpf_insn_aux_data *aux);
+int bpf_pad_check_saves(struct bpf_verifier_env *env, int s);
 int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
 			 int nr, const struct bpf_pad_note *note, struct bpf_insn *buf);
 int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 75d3349624d1..9aa61815e201 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -875,8 +875,8 @@ struct pad_unit {
 	struct bpf_pad_plan *cancelled;
 };
 
-/* The most insns that a unit has */
-#define PAD_UNIT_MAX_INSNS	(2 * (BPF_PAD_MAX_INSNS + 4) + 3)
+/* The most insns of a unit. An entry has up to four per save word. */
+#define PAD_UNIT_MAX_INSNS	(2 * (BPF_PAD_MAX_INSNS + 4) + 3 + 4 * BPF_PAD_MAX_SAVES)
 
 /*
  * Do the two records of @unit give the same landing pad? Both pads are emitted into @buf to
@@ -940,7 +940,7 @@ static int emit_unit(struct bpf_verifier_env *env, int s, enum bpf_site_kind bas
 	int n = 0, len;
 
 	if (base == BPF_SITE_CANCEL_ENTRY) {
-		n += bpf_pad_cancel_entry_insns(env, unit->plan, s, buf + n);
+		n += bpf_pad_cancel_entry_insns(env, unit->plan, s, buf + n, aux + n);
 		buf[n++] = BPF_JMP32_A(0);
 		return n;
 	}
@@ -1092,6 +1092,10 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	bool unwinds, cancelled;
 
 	pads->nr = pads->cnt = pads->stubs = 0;
+	/* the entries and the remainders have to agree on the save words */
+	n = sub->save_words ? bpf_pad_check_saves(env, s) : 0;
+	if (n)
+		return n;
 	n = collect_stubs(env, s, pads);
 	if (n < 0)
 		return n;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index e888589d4cc5..d016bfdc53cb 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -136,8 +136,9 @@
  * cleanup pad a second time for it, with 0 in R0. A cancelled frame never returns to its caller. It
  * leaves at the unwind_exit of the pad, through the remainder at 'rest' (BPF_SITE_REMAINDER), or at
  * a site inside the pad, where its states have a record and a pad of their own
- * (BPF_SITE_CANCELLED). A cleanup pad that a cancellation can reach is entered, or the program is
- * rejected.
+ * (BPF_SITE_CANCELLED). Only R0 is live at the unwind_exit, so the entry (BPF_SITE_CANCEL_ENTRY)
+ * copies the pointers that the frame holds into hidden words, the save words, see visit_saves(). A
+ * cleanup pad that a cancellation can reach is entered, or the program is rejected.
  *
  * Only the stub and the entry write the "cancelled" word, and only pad code reads it, see
  * find_pad_code(). A call in pad code can be made by a frame that is cancelled already, so its
@@ -469,6 +470,7 @@ struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx
 		return NULL;
 	plan->kind = kind;
 	plan->nulls.regs = U16_MAX;
+	plan->nulls.unsaved = U16_MAX;
 	bitmap_fill(plan->nulls.slots, MAX_BPF_STACK_SLOTS);
 	plan->next = aux->pad_plans;
 	aux->pad_plans = plan;
@@ -901,6 +903,7 @@ static void find_nulls(const struct bpf_func_state *frame, struct bpf_pad_nulls
 	int i, j;
 
 	memset(nulls, 0, sizeof(*nulls));
+	nulls->unsaved = ~frame->saved_mask;
 	for (i = BPF_REG_0; i < BPF_REG_FP; i++)
 		if (reg_is_null(&frame->regs[i]))
 			nulls->regs |= BIT(i);
@@ -914,9 +917,15 @@ static void find_nulls(const struct bpf_func_state *frame, struct bpf_pad_nulls
 	}
 }
 
-/* An address in the stack and the address of a map value are never 0 */
+/*
+ * Is @place 0 in the frame that @nulls describes? An address in the stack or of a map value never
+ * is. A save word is 0 only if the entry stored nothing there: the word keeps its pointer when the
+ * cleanup pad releases the object.
+ */
 static bool place_is_null(const struct bpf_pad_nulls *nulls, const struct bpf_pad_place *place)
 {
+	if (place->loc == BPF_PLACE_SAVED)
+		return nulls->unsaved & BIT(place->at);
 	if (place->loc == BPF_PLACE_REG)
 		return nulls->regs & BIT(place->at);
 	return place->loc == BPF_PLACE_SPILL &&
@@ -1028,6 +1037,67 @@ static int ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 	return ent_imm(env, ent, reg);
 }
 
+/* Does @ent release the kind of object that save word @word of @sub is for? See visit_saves(). */
+static bool ent_is_saved_kind(const struct bpf_subprog_info *sub, int word,
+			      const struct bpf_pad_ent *ent)
+{
+	const struct bpf_pad_save *save = &sub->saves[word];
+
+	return save->set && ent->class == BPF_PAD_REF && !ent->rcu &&
+	       ent->obj_type == save->obj_type &&
+	       !memcmp(&ent->release, &save->release, sizeof(ent->release));
+}
+
+/*
+ * The part of ref_ent() for a pointer @ref that the entry of the cleanup pad stored in a save word.
+ * The word is one more location, which is good wherever the frame leaves. @err is what ptr_ent()
+ * made of the registers. If no register but R0-R5 holds the pointer any more, the word is the only
+ * location, and the kind of object that the function keeps in the word says what releases it, see
+ * visit_saves(). A register that holds the pointer has to agree with that kind.
+ */
+static int saved_ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
+			 const struct bpf_verifier_state *st, const struct bpf_reference_state *ref,
+			 int err)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	const struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
+	const struct bpf_pad_save *save = &sub->saves[ref->saved - 1];
+	struct bpf_pad_place *cand = ent->cand[0];
+	int i, n = ent->nr_cands[0];
+
+	if (verifier_bug_if(!save->set, env, "save word %d of func#%d has no pointer",
+			    ref->saved - 1, frame->subprogno))
+		return -EFAULT;
+	if (err == BPF_CONFLICT_NO_PLACE || err == BPF_CONFLICT_CALLER_SAVED) {
+		ent->release = save->release;
+		if (is_obj_drop(&ent->release)) {
+			if (!can_free_obj(env, &ent->release, save->obj_type))
+				return BPF_CONFLICT_NO_RELEASE;
+			ent->obj_type = save->obj_type;
+		}
+		if (takes_flags(&ent->release))
+			ent->cand[1][ent->nr_cands[1]++] =
+				(struct bpf_pad_place){ .loc = BPF_PLACE_IMM };
+	} else if (err) {
+		return err;
+	} else if (!ent_is_saved_kind(sub, ref->saved - 1, ent)) {
+		return BPF_CONFLICT_SAVES_DIFFER;
+	}
+	if (n == BPF_PAD_MAX_CANDS)
+		return 0;
+	/*
+	 * The word goes before R0-R5, which serve the first call of a pad only: settle_ent() takes
+	 * the first candidate that will do.
+	 */
+	for (i = 0; i < n && !(cand[i].loc == BPF_PLACE_REG && cand[i].at < BPF_REG_6); i++)
+		;
+	memmove(&cand[i + 1], &cand[i], (n - i) * sizeof(*cand));
+	cand[i] = (struct bpf_pad_place){ .loc = BPF_PLACE_SAVED, .at = ref->saved - 1,
+					  .maybe_null = true };
+	ent->nr_cands[0]++;
+	return 0;
+}
+
 /* The part of ref_ent() for @ref that is an iterator or a dynptr. @slot is its first slot. */
 static int obj_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		   const struct bpf_reference_state *ref, const struct bpf_stack_state *slot)
@@ -1070,6 +1140,9 @@ static int ref_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		err = obj_ent(env, ent, ref, obj);
 	else if (class == BPF_PAD_REF)
 		err = ptr_ent(env, ent, st, insn_idx, ref);
+	/* only a pointer has a save word, see visit_saves() */
+	if (class == BPF_PAD_REF && !obj && ref->saved)
+		err = saved_ptr_ent(env, ent, st, ref, err);
 	if (class == BPF_PAD_RES_LOCK_IRQ) {
 		/* the same insn saved irq flags, the next of refs[]: the second argument */
 		if (verifier_bug_if(ref + 1 == st->refs + st->acquired_refs ||
@@ -1227,7 +1300,8 @@ static int order_ents(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	int i, j, k, n = plan->nr_ents, next;
 	u8 row, bit;
 
-	if (plan->ordered)
+	/* the record of an entry of a cleanup pad releases nothing, so it has no order */
+	if (plan->ordered || plan->kind == BPF_SITE_CANCEL_ENTRY)
 		return 0;
 	plan->ordered = true;
 	for (k = 0; k < n; k++) {
@@ -1365,6 +1439,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 			ent->cand[0][j].null &= place_is_null(&nulls, &ent->cand[0][j]);
 	}
 	plan->nulls.regs &= nulls.regs;
+	plan->nulls.unsaved &= nulls.unsaved;
 	bitmap_and(plan->nulls.slots, plan->nulls.slots, nulls.slots, MAX_BPF_STACK_SLOTS);
 	return 0;
 }
@@ -1510,19 +1585,122 @@ static bool same_release(const struct bpf_pad_ent *a, const struct bpf_pad_ent *
 }
 
 /*
- * The kernel unwound what the call at @call_idx called, and the current frame of @st goes on in
- * the landing pad that the program has behind the call, see enter_cleanup_pad() in verifier.c. The
- * plan of the entry is no plan of a pad: the frame is not left, and nothing is released. It says
- * that the call has an entry, and what the entry has to find: in a program with bpf_throw() the
- * value of the kernel is in R0, a number, and goes to the hidden word of the frame.
- * With a conflict the state ends here, and bpf_pads_settle() rejects the program.
- * Returns the plan.
+ * Keep the candidates of @ent that the entry of a cleanup pad saves from: R6-R9 and stack slots.
+ * None if @err says that there is no location, or if @ent is no pointer, see visit_saves().
  */
-struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env,
-				   const struct bpf_verifier_state *st, int call_idx)
+static void save_cands(struct bpf_pad_ent *ent, int err)
+{
+	struct bpf_pad_place *cand = ent->cand[0];
+	int i, n = 0;
+
+	for (i = 0; !err && ent->class == BPF_PAD_REF && i < ent->nr_cands[0]; i++)
+		if (cand[i].loc == BPF_PLACE_SPILL ||
+		    (cand[i].loc == BPF_PLACE_REG && cand[i].at >= BPF_REG_6 &&
+		     cand[i].at < BPF_REG_FP))
+			cand[n++] = cand[i];
+	ent->nr_cands[0] = n;
+}
+
+/*
+ * Decide what the entry of the cleanup pad after the call at @call_idx saves for the current frame
+ * of @st, which the kernel starts to cancel there. A generated pad releases what the frame still
+ * holds where it leaves, but at the unwind_exit of the cleanup pad only R0 is live. So the entry
+ * copies the pointers that the frame holds in R6-R9 or in a stack slot into SAVE WORDS, hidden
+ * words of the frame. With a task in R6:
+ *
+ *	entry: cancelled = 1		    rest: ax = cancelled
+ *	       r0 = r6				  if ax == 0 goto +6
+ *	       *(u64 *)(r10 - 16) = r0		  r1 = *(u64 *)(r10 - 16)
+ *	       r0 = 0				  if r1 == 0 goto +1
+ *	       gotol pad			  call bpf_task_release
+ *						  r0 = V; r2 = 0
+ *						  cancel_exit
+ *						  unwind_exit
+ *
+ *   - Only a pointer is saved. The address of an object in the stack of a caller is not, because
+ *     the cleanup pad can write to its slots, nor the address of a lock that only a register has.
+ *     The cleanup pad has to release those itself, unless they have a location where the frame
+ *     leaves.
+ *   - Word j is for the j-th reference that the frame holds at the call ('saved' of the
+ *     reference). A word keeps its pointer when the cleanup pad releases the object: the state
+ *     says what is still held.
+ *   - A word holds one kind of object in all frames of a function: the type of a pointer says
+ *     what releases it, and no register need hold the pointer where the frame leaves.
+ *   - If the states at the call do not agree on what the frame holds, the entry saves nothing and
+ *     the pass is repeated, see settle_entries().
+ *
+ * Returns 0, the enum bpf_pad_conflict that says why the entry cannot save, or a negative errno.
+ */
+static int visit_saves(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
+		       const struct bpf_verifier_state *st, int call_idx)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
+	int i, j, n, err, nr = st->acquired_refs - frame->entry_refs;
+	struct bpf_pad_place cand[BPF_PAD_MAX_CANDS];
+	struct bpf_pad_ent new, *ent;
+	struct bpf_pad_save *save;
+
+	if (nr > BPF_PAD_MAX_SAVES)
+		return BPF_CONFLICT_TOO_MUCH;
+	if (plan->saves && plan->nr_ents != nr)
+		return BPF_CONFLICT_SAVES_DIFFER;
+	if (!plan->ents)
+		plan->ents = kzalloc_objs(*plan->ents, BPF_PAD_MAX_ENTS, BPF_VERIFIER_GFP);
+	if (!plan->ents)
+		return -ENOMEM;
+	for (j = 0; j < nr; j++) {
+		i = frame->entry_refs + j;
+		ent = &plan->ents[j];
+		memset(&new, 0, sizeof(new));
+		/* what is no pointer has no word, but it has a position */
+		if (st->refs[i].type == REF_TYPE_PTR) {
+			err = ref_ent(env, &new, st, call_idx + 1, &st->refs[i]);
+			if (err < 0)
+				return err;
+			save_cands(&new, err);
+		}
+		if (!plan->saves) {
+			*ent = new;
+			ent->always = true;
+		} else if (!ent->nr_cands[0] != !new.nr_cands[0]) {
+			return BPF_CONFLICT_SAVES_DIFFER;
+		} else if (new.nr_cands[0]) {
+			n = common_cands(ent, &new, 0, cand);
+			if (!n || !same_release(ent, &new))
+				return BPF_CONFLICT_SAVES_DIFFER;
+			memcpy(ent->cand[0], cand, n * sizeof(*cand));
+			ent->nr_cands[0] = n;
+		}
+		if (!ent->nr_cands[0])
+			continue;
+		ent->word = j + 1;
+		save = &sub->saves[j];
+		if (!save->set)
+			*save = (struct bpf_pad_save){ .release = ent->release,
+						       .obj_type = ent->obj_type, .set = true };
+		if (!ent_is_saved_kind(sub, j, ent))
+			return BPF_CONFLICT_SAVES_DIFFER;
+	}
+	plan->nr_ents = nr;
+	plan->saves = true;
+	return 0;
+}
+
+/*
+ * The callee of the call at @call_idx was cancelled, and the current frame of @st continues in the
+ * cleanup pad after the call, see enter_cleanup_pad() in verifier.c. Record at the entry
+ * (BPF_SITE_CANCEL_ENTRY) what it saves, see visit_saves(), and mark the references of @st that get
+ * a save word. A frame that is cancelled already keeps what it has: nothing is recorded for it.
+ * Returns the record or an ERR_PTR(). If 'conflict' of the record is set, the state ends here, and
+ * bpf_pads_settle() has the pass repeated with an entry that saves nothing, or rejects the program.
+ */
+struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
+				   int call_idx)
+{
+	struct bpf_func_state *frame = st->frame[st->curframe];
 	struct bpf_pad_plan *plan;
+	int j, word, err;
 
 	plan = bpf_pad_plan_get(env, call_idx, BPF_SITE_CANCEL_ENTRY);
 	if (!plan)
@@ -1530,10 +1708,30 @@ struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env,
 	plan->visited = true;
 	/* the frame is cancelled already, so the entry has to test: collect_pads() checks */
 	plan->cancelled_visit |= bpf_frame_is_cancelled(frame);
-	if (plan->conflict)
+	if (plan->conflict || bpf_frame_is_cancelled(frame))
 		return plan;
-	if (env->has_throw && frame->regs[BPF_REG_0].type != SCALAR_VALUE)
+	if (env->has_throw && frame->regs[BPF_REG_0].type != SCALAR_VALUE) {
 		plan->conflict = BPF_CONFLICT_NO_VALUE;
+		return plan;
+	}
+	if (!plan->no_saves) {
+		err = visit_saves(env, plan, st, call_idx);
+		charge_plan(env, plan);
+		if (err < 0)
+			return ERR_PTR(err);
+		plan->no_saves = err;
+	}
+	if (env->insn_aux_data[call_idx + 1].entry_saves_nothing)
+		return plan;
+	err = plan->conflict = plan->no_saves;
+	/* release j of the record is the j-th reference of the frame: nothing sorts this record */
+	for (j = 0; !err && j < plan->nr_ents; j++) {
+		word = plan->ents[j].word;
+		if (!word)
+			continue;
+		st->refs[frame->entry_refs + j].saved = word;
+		frame->saved_mask |= BIT(word - 1);
+	}
 	return plan;
 }
 
@@ -2039,15 +2237,15 @@ void bpf_pad_note_args(struct bpf_func_state *callee, const struct bpf_func_stat
 }
 
 /*
- * A call of @subprog out of @caller, a frame of @st, has a pointer in R@regno whose reference
- * @caller holds: its index in refs[], which is what the call can HAND OVER, see the comment at the
- * top. -1 if there is none, or if it is not one that changes frames without more:
- *   - A pointer that can be NULL: nothing is held where it is.
- *   - An object in the stack, a reference that was made from another one, and one that another
- *     one was made from: they are released in the order of refs[].
- *   - Any reference in a state that the kernel has brought into a landing pad of the program.
- *   - @subprog is recursive: the check at its entry takes a frame that holds something for one
- *     that got there by a jump, see check_recursion_guard() in verifier.c.
+ * A call of @subprog from @caller, a frame of @st, has a pointer in R@regno. Returns the index in
+ * refs[] of the reference that the call can hand over with it, see the comment at the top of this
+ * file, or -1. A call does not hand over:
+ *   - a pointer that the callee does not read, or that can be NULL
+ *   - an object in the stack, a reference that was made from another one, or one that another
+ *     one was made from: these are released in the order of refs[]
+ *   - a reference that has a save word, or any reference of a state that is in a cleanup pad
+ *   - anything to a recursive @subprog: check_recursion_guard() in verifier.c takes a frame that
+ *     holds something at the first insn for one that got there by a jump
  */
 int bpf_pad_handed_ref(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 		       const struct bpf_func_state *caller, int subprog, int regno)
@@ -2067,7 +2265,8 @@ int bpf_pad_handed_ref(struct bpf_verifier_env *env, const struct bpf_verifier_s
 	for (idx = caller->entry_refs; idx < end; idx++)
 		if (st->refs[idx].type == REF_TYPE_PTR && st->refs[idx].id == reg->id)
 			break;
-	if (idx >= end || st->refs[idx].parent_id || find_obj(st, &st->refs[idx], &addr))
+	if (idx >= end || st->refs[idx].parent_id || st->refs[idx].saved ||
+	    find_obj(st, &st->refs[idx], &addr))
 		return -1;
 	for (i = 0; i < st->acquired_refs; i++)
 		if (ref_is_child(st, i, idx))
@@ -3081,6 +3280,8 @@ static int settle_slots(struct bpf_verifier_env *env)
 		env->subprog_info[s].no_value_word = false;
 		env->subprog_info[s].cancelled_off = 0;
 		env->subprog_info[s].pend_off = 0;
+		env->subprog_info[s].save_off = 0;
+		env->subprog_info[s].save_words = 0;
 	}
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
@@ -3173,34 +3374,49 @@ int bpf_pad_entry_insns(const struct bpf_subprog_info *sub, const struct bpf_pad
 	return n;
 }
 
+/*
+ * Returns the release of @plan, the record of the entry of a cleanup pad, whose pointer goes to
+ * save word @word of @sub, see visit_saves(). NULL if the entry stores 0 there.
+ */
+static const struct bpf_pad_ent *saved_ent(const struct bpf_subprog_info *sub,
+					   const struct bpf_pad_plan *plan, int word)
+{
+	int j;
+
+	/* the function has hidden slots for pointers: every pad releases through them */
+	if (sub->slots & BIT(BPF_PAD_GROUP_REFS))
+		return NULL;
+	for (j = 0; j < plan->nr_ents; j++)
+		if (plan->ents[j].word == word + 1)
+			return &plan->ents[j];
+	return NULL;
+}
+
 /*
  * Emit the entry of a cleanup pad, see enter_cleanup_pad() in verifier.c, except its last insn,
  * which jumps to the cleanup pad. Returns the number of insns.
  *
- *	ax = K				behind a call in pad code:
- *	if ax != 0 goto 1f		the kernel unwinds the frame already
- *	K = 1
- *	*(u64 *)(r10 - W) = r0		in a program with bpf_throw(): the value
- * 1:	r0 = 0
+ *	   ax = cancelled	      only after a call in pad code and in a mixed function:
+ *	   if ax != 0 goto 1f	      the frame may be cancelled already
+ *	   cancelled = 1
+ *	   *(u64 *)(r10 - W) = r0     in a program with bpf_throw(): the value of the cancellation
+ *	   r0 = r6		      per save word of the function: the pointer, see
+ *	   *(u64 *)(r10 - S) = r0     visit_saves(), or 0
+ *	1: r0 = 0
  *
- * The first entry of a frame decides: K stays 1 until the frame is left, and the value that the
- * program ends with is the one that the unwinding began with, whatever unwinds on the way. The
- * pad gets 0 in R0, where unwind_exit of the program leaves what the program threw: the value of
- * the kernel is none of its business, and a pad that takes R0 for an object of the program finds
- * none.
- * Only a call in pad code can be the second entry of a frame: a frame that the kernel unwinds runs
- * nothing else, see bpf_find_cleanup_pads(). So only the entry of such a call tests K. Behind any
- * other call the entry is the first one, 'untested' of its plan, and stores without the two insns
- * of the test: it must not read the word, which nothing has written on that way. In a mixed
- * function no call is known to be such a one, every entry tests, and the entry of the function
- * clears K for them.
- * Returns the number of insns.
+ * The first entry of a frame decides what the program returns. The cleanup pad gets 0 in R0, where
+ * the program's own unwinding has the object that it threw. An entry without the test ('untested'
+ * of @plan) must not read the word, which nothing has written on that path. A pointer goes to its
+ * save word through R0: the offset of its location is a constant of the program, and a JIT blinds
+ * an insn on R0 but not one on AX.
  */
 int bpf_pad_cancel_entry_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
-			       int subprog, struct bpf_insn *buf)
+			       int subprog, struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
 	const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
-	int n = 0;
+	const struct bpf_pad_place *place;
+	const struct bpf_pad_ent *ent;
+	int word, off, first, n = 0;
 
 	if (!plan->untested) {
 		buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_AX, BPF_REG_FP, sub->cancelled_off);
@@ -3209,12 +3425,92 @@ int bpf_pad_cancel_entry_insns(struct bpf_verifier_env *env, const struct bpf_pa
 	buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, sub->cancelled_off, 1);
 	if (env->has_throw)
 		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_0, sub->value_off);
+	for (word = 0; word < sub->save_words; word++) {
+		off = sub->save_off + word * BPF_REG_SIZE;
+		ent = saved_ent(sub, plan, word);
+		if (!ent) {
+			buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, off, 0);
+			continue;
+		}
+		place = &ent->cand[0][0];
+		first = n;
+		n += load_handle(env, &buf[n], &aux[n], BPF_REG_0, place, place->delta);
+		if (place->delta)
+			buf[first + 1].off = 1;
+		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_0, off);
+	}
 	if (!plan->untested)
 		buf[1].off = n - 2;
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, 0);
 	return n;
 }
 
+/*
+ * Check the save words of subprog @s before they are emitted. An entry has to store each pointer
+ * into a word that the function has, each into another word, and the pointer has to be of the kind
+ * that the word is for. A pad that reads a word has to release that kind, and an entry has to store
+ * into the word. Anything else would release what another reference left in the word.
+ */
+int bpf_pad_check_saves(struct bpf_verifier_env *env, int s)
+{
+	const struct bpf_subprog_info *sub = &env->subprog_info[s];
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_pad_place *place;
+	const struct bpf_pad_plan *plan;
+	const struct bpf_pad_ent *ent;
+	u16 stored = 0, words;
+	int i, j, word;
+
+	for (i = sub->start; i < sub[1].start; i++) {
+		plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+		words = 0;
+		for (j = 0; plan && j < plan->nr_ents; j++) {
+			ent = &plan->ents[j];
+			word = ent->word - 1;
+			if (word < 0)
+				continue;
+			stored |= BIT(word);
+			if (!plan->used || plan->conflict)
+				continue;
+			if (verifier_bug_if(word >= sub->save_words || (words & BIT(word)) ||
+					    !ent->nr_cands[0] || !ent_is_saved_kind(sub, word, ent),
+					    env, "the entry at insn %d stores into save word %d",
+					    i, word))
+				return -EFAULT;
+			words |= BIT(word);
+		}
+	}
+	for (i = sub->start; i < sub[1].start; i++) {
+		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			if (!plan->used || plan->conflict || !bpf_site_is_cancelled(plan->kind))
+				continue;
+			for (j = 0; j < plan->nr_ents; j++) {
+				ent = &plan->ents[j];
+				/* the candidate that is emitted: a word is a stack slot by now */
+				place = &ent->cand[0][0];
+				/* load_handle() has no insn for any other form of it */
+				if (verifier_bug_if(ent->nr_cands[0] &&
+						    place->loc == BPF_PLACE_SAVED, env,
+						    "a save word of the pad of insn %d is no slot",
+						    i))
+					return -EFAULT;
+				if (!ent->nr_cands[0] || place->loc != BPF_PLACE_SPILL ||
+				    place->at < sub->save_off)
+					continue;
+				word = (place->at - sub->save_off) / BPF_REG_SIZE;
+				if (word >= sub->save_words)
+					continue;
+				if (verifier_bug_if(!(stored & BIT(word)) ||
+						    !ent_is_saved_kind(sub, word, ent), env,
+						    "the landing pad of insn %d reads save word %d",
+						    i, word))
+					return -EFAULT;
+			}
+		}
+	}
+	return 0;
+}
+
 /*
  * Emit the stores that fill a hidden slot of the call of @note with R@src, the pointer that the
  * release takes. The slot of a section takes 1. The store has no condition: 0 in R0 means that
@@ -3429,6 +3725,8 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 			verbose(env, "map#%d", place->at);
 		else if (place->loc == BPF_PLACE_IMM)
 			verbose(env, "%d", place->delta);
+		else if (place->loc == BPF_PLACE_SAVED)
+			verbose(env, "saved#%d", place->at);
 		else if (place->at == BPF_REG_FP)
 			verbose(env, "fp");
 		else
@@ -3456,6 +3754,7 @@ static const char * const conflict_why[] = {
 	[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
 	[BPF_CONFLICT_NO_VALUE]		= "the value of unwind_exit is not a number",
 	[BPF_CONFLICT_NO_ROOM]		= "no room in the stack for the value",
+	[BPF_CONFLICT_SAVES_DIFFER]	= "what the frames hold at the call differs",
 };
 
 /* Print what the pad of the site at insn @i releases, or why it cannot be generated */
@@ -3465,8 +3764,15 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 
 	/* no generated pad: the entry of a cleanup pad */
 	if (plan->kind == BPF_SITE_CANCEL_ENTRY) {
-		verbose(env, "landing pad of the program behind the call at %d: the kernel enters it\n",
+		verbose(env, "landing pad of the program behind the call at %d: the kernel enters it",
 			i);
+		for (j = 0; j < plan->nr_ents; j++) {
+			if (!plan->ents[j].nr_cands[0])
+				continue;
+			verbose(env, ", saves ");
+			print_ent(env, &plan->ents[j]);
+		}
+		verbose(env, "\n");
 		return;
 	}
 	/*
@@ -3617,25 +3923,35 @@ static bool pad_can_cause(enum bpf_pad_conflict conflict)
 	}
 }
 
+/* Log the entries of @sub that save nothing, for the cleanup pads that start in @reach */
+static void print_saves_nothing(struct bpf_verifier_env *env, const struct bpf_subprog_info *sub,
+				const unsigned long *reach)
+{
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_pad_plan *plan;
+	int i;
+
+	for (i = sub->start; i < sub[1].start - 1; i++) {
+		plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+		if (plan && plan->visited && aux[i + 1].entry_saves_nothing &&
+		    test_bit(pad_of_call(env, i), reach))
+			verbose(env, "the entry of the landing pad of the call at %d saves nothing\n",
+				i);
+	}
+}
+
 /*
- * The conflict of @plan, a site at insn @i, is an error. The kernel enters a landing pad of the
- * program that only resumes or the program is rejected: where such a pad has a part in the
- * conflict the log says so, in front of the line of the conflict. It names a pad only where that
- * pad is known to have the part.
- *   - The plan is that of an entry: it has no value to keep.
- *   - The frame is one that the kernel unwinds through such a pad: it has no plan where the pad
- *     ends, or at a site in pad code. A frame does not know which entry it came through: the
- *     first pad of the function that gets to the insn on the control flow graph is named, and
- *     the others that do are counted.
- *   - States got to the site out of such a pad, in a function that the pad calls. Its frame
- *     does not know the pad. If states of the normal path got there as well, the function is
- *     "also" called from the pad: the conflict may be one without the pad.
- *   - What came back to the call of the plan left a frame below through such a pad, which may
- *     have taken from what the frame of the call holds, or written to its stack. Which pad it
- *     was is not known, and a pad on the way may have done nothing of the kind: the function
- *     that came back is named, the pad is in it or below it.
- *   - Such a pad released what a caller holds, and no function on the stack gets hidden slots
- *     for that, see released_of_caller(): the plan needed them for it.
+ * The pad of @plan, a site at insn @i, cannot be generated, and that is an error. Log what a
+ * cleanup pad has to do with it, before the line of the error:
+ *   - @plan is the record of an entry, which has no value to keep.
+ *   - The frame is cancelled and has no pad at the unwind_exit of the cleanup pad, or at a site
+ *     inside it. A frame does not know which entry it came through, so the log names the first
+ *     cleanup pad of the function that reaches the insn on the control flow graph.
+ *   - States reached the site in a function that a cleanup pad calls.
+ *   - A callee of the call left a frame below through a cleanup pad, which may have released or
+ *     overwritten what the frame of the call holds. The log names the callee and says "may".
+ *   - A cleanup pad released what a caller holds, which cost a function on the stack the hidden
+ *     slots that the pad of @plan needed, see released_of_caller().
  */
 static void print_cleanup_pad_conflict(struct bpf_verifier_env *env, int i,
 				       const struct bpf_pad_plan *plan)
@@ -3659,6 +3975,7 @@ static void print_cleanup_pad_conflict(struct bpf_verifier_env *env, int i,
 					i);
 			else
 				verbose(env, "a site in its code has no plan\n");
+			print_saves_nothing(env, sub, reach);
 		}
 		bitmap_free(reach);
 		return;
@@ -3831,19 +4148,95 @@ static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info
  */
 static int take_cancelled_words(struct bpf_verifier_env *env, struct bpf_subprog_info *sub)
 {
-	int err;
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_pad_place *place;
+	struct bpf_pad_plan *plan;
+	int i, j, k, err, words = 0;
 
-	sub->hidden_words++;
+	/*
+	 * As many save words as the entry that saves the most needs. An entry that the program does
+	 * not keep counts too: the states that came through it reached sites whose pads test its
+	 * words.
+	 */
+	for (i = sub->start; i < sub[1].start; i++) {
+		plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+		for (j = 0; plan && j < BPF_PAD_MAX_SAVES; j++)
+			if (saved_ent(sub, plan, j))
+				words = max(words, j + 1);
+	}
+	sub->hidden_words += 1 + words;
 	err = bpf_hidden_slots_fit(env);
 	if (err <= 0) {
-		sub->hidden_words--;
+		sub->hidden_words -= 1 + words;
 		return err ?: 1;
 	}
-	sub->cancelled_off = -(int)bpf_stack_depth_with_slots(sub);
-	if (!env->has_throw)
-		return 0;
-	err = take_value_word(env, sub);
-	return err < 0 ? err : !!err;
+	sub->save_words = words;
+	sub->save_off = -(int)bpf_stack_depth_with_slots(sub);
+	sub->cancelled_off = sub->save_off + words * BPF_REG_SIZE;
+	err = env->has_throw ? take_value_word(env, sub) : 0;
+	if (err)
+		return err < 0 ? err : 1;
+	/* the pads of its cancelled frames read the save words: stack slots from now on */
+	for (i = sub->start; i < sub[1].start; i++) {
+		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			if (!bpf_site_is_cancelled(plan->kind))
+				continue;
+			for (j = 0; j < plan->nr_ents; j++) {
+				for (k = 0; k < plan->ents[j].nr_cands[0]; k++) {
+					place = &plan->ents[j].cand[0][k];
+					if (place->loc != BPF_PLACE_SAVED)
+						continue;
+					place->loc = BPF_PLACE_SPILL;
+					place->at = sub->save_off + place->at * BPF_REG_SIZE;
+				}
+			}
+		}
+	}
+	return 0;
+}
+
+/*
+ * Decide what the entries of the cleanup pads save, before the other records are looked at. What
+ * the entry of a call saves is one answer for all states at the call, see visit_saves(), and a pass
+ * has the answer from its start: 'entry_saves_nothing' of the insn after the call, as the pass
+ * before left it. Where the answer changes, the pass is repeated ('saves_late'):
+ *   - The entry was to save, and the states do not agree on what the frame holds. It saves
+ *     nothing from now on, which is no error by itself.
+ *   - The entry saved nothing, and the states agree, because this pass keeps more apart. It saves
+ *     again, but not in a pass that is repeated because an answer changed ('saves_again'). So the
+ *     repeats end: each takes saving away from at least one entry and gives it back to none.
+ * The record of an entry that saves nothing is emptied, because the emission reads the record.
+ */
+static void settle_entries(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	bool level2 = env->log.level & BPF_LOG_LEVEL2;
+	struct bpf_pad_plan *plan;
+	int i;
+
+	for (i = 0; i < env->prog->len - 1; i++) {
+		plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+		if (!plan)
+			continue;
+		if (!aux[i + 1].entry_saves_nothing) {
+			if (!plan->used || !plan->no_saves)
+				continue;
+			if (level2)
+				verbose(env, "the entry of the landing pad of the call at %d saves nothing: %s\n",
+					i, conflict_why[plan->no_saves]);
+			aux[i + 1].entry_saves_nothing = true;
+			env->saves_late = true;
+		} else if (plan->used && plan->saves && !plan->no_saves && !plan->conflict &&
+			   !env->saves_again) {
+			if (level2)
+				verbose(env, "the entry of the landing pad of the call at %d saves again\n",
+					i);
+			aux[i + 1].entry_saves_nothing = false;
+			env->saves_late = true;
+		} else {
+			plan->nr_ents = 0;
+		}
+	}
 }
 
 /*
@@ -3930,6 +4323,10 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	err = settle_slots(env);
 	if (err)
 		return err;
+	/* if an answer changed, the repeated pass decides about the records */
+	settle_entries(env);
+	if (env->saves_late)
+		return 0;
 	for (i = 0; i < env->prog->len; i++) {
 		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
 			return -EINTR;
@@ -3968,12 +4365,15 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 		}
 	}
 	/*
-	 * The error is raised here, behind all plans: a pass can have several conflicts that show
-	 * only now, and each of them is one that the next pass keeps more apart for, see
-	 * bpf_find_unproven_after_pass() and bpf_pads_note_causes(). One per pass would be a pass
-	 * per conflict.
+	 * The error is raised here, after all records: a pass can have several sites whose missing
+	 * pad shows only now, and the next pass has to react to each of them, see
+	 * bpf_find_unproven_after_pass() and bpf_pads_note_causes(). It also comes after the check
+	 * that the hidden words fit.
 	 */
 	if (reject) {
+		err = bpf_hidden_slots_settle(env);
+		if (err)
+			return min(err, 0);
 		bpf_pad_log(env, at, reject);
 		return -EINVAL;
 	}
@@ -3982,6 +4382,9 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	err = take_cleanup_pad_words(env);
 	if (err)
 		return err;
+	err = bpf_hidden_slots_settle(env);
+	if (err)
+		return min(err, 0);
 	/* all accesses of the program to its stack are known: the hidden words go below them */
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 9201e3cbc448..7eb9a3609080 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -493,6 +493,7 @@ static bool same_refs(const struct bpf_verifier_state *a, const struct bpf_verif
 
 	for (i = 0; i < a->acquired_refs; i++)
 		if (a->refs[i].type != b->refs[i].type || a->refs[i].id != b->refs[i].id ||
+		    a->refs[i].saved != b->refs[i].saved ||
 		    memcmp(&a->refs[i].ptr, &b->refs[i].ptr, sizeof(u64)))
 			return false;
 	return true;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8386bc4df747..ada65af7e4a3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -1572,6 +1572,7 @@ static struct bpf_reference_state *acquire_reference_state(struct bpf_verifier_e
 		return NULL;
 	state->refs[new_ofs].insn_idx = insn_idx;
 	state->refs[new_ofs].origin = insn_idx;
+	state->refs[new_ofs].saved = 0;
 
 	return &state->refs[new_ofs];
 }
@@ -6460,10 +6461,14 @@ static int try_max_stack_depth(struct bpf_verifier_env *env, bool with_slots)
  * check_max_stack_depth() fails without the hidden words as well: that error is not about them,
  * and check_after_pass() reports it.
  */
-int bpf_hidden_slots_fit(struct bpf_verifier_env *env)
+static int hidden_slots_fit(struct bpf_verifier_env *env)
 {
-	int err = try_max_stack_depth(env, true);
+	int err;
 
+	err = bpf_add_cost_and_check(env, env->prog->len + env->subprog_cnt, BPF_COST_COPY);
+	if (err)
+		return err;
+	err = try_max_stack_depth(env, true);
 	if (!err)
 		return 1;
 	if (err != -ENOMEM)
@@ -6473,6 +6478,39 @@ int bpf_hidden_slots_fit(struct bpf_verifier_env *env)
 	return !!err;
 }
 
+/*
+ * Returns 1 if the stack has room for the hidden words that a subprog just got, 0 if not.
+ * bpf_pads_settle() asks once per subprog, and a whole check_max_stack_depth() each time costs too
+ * much. So the answer is 1 at first, and bpf_hidden_slots_settle() checks all subprogs at once.
+ * Only if that fails, the pass is repeated with a real check per subprog.
+ */
+int bpf_hidden_slots_fit(struct bpf_verifier_env *env)
+{
+	if (env->ask_hidden_slots)
+		return hidden_slots_fit(env);
+	env->hidden_slots_unasked = true;
+	return 1;
+}
+
+/*
+ * Check the hidden words that bpf_hidden_slots_fit() accepted without a check. Returns 1 if the
+ * stack has no room for them. The pass is then repeated.
+ */
+int bpf_hidden_slots_settle(struct bpf_verifier_env *env)
+{
+	int err;
+
+	if (!env->hidden_slots_unasked)
+		return 0;
+	env->hidden_slots_unasked = false;
+	err = hidden_slots_fit(env);
+	if (err)
+		return min(err, 0);
+	env->ask_hidden_slots = true;
+	env->slots_late = true;
+	return 1;
+}
+
 static int __check_buffer_access(struct bpf_verifier_env *env,
 				 const char *buf_info,
 				 const struct bpf_reg_state *reg,
@@ -12337,6 +12375,7 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 	for (i = nheld; i < exit->acquired_refs; i++) {
 		caller->refs[i] = exit->refs[i];
 		caller->refs[i].origin = call_idx;
+		caller->refs[i].saved = 0;
 	}
 	caller->held = exit->held;
 
@@ -22744,7 +22783,10 @@ static int enter_cleanup_pad(struct bpf_verifier_env *env)
 	plan = bpf_pad_enter(env, st, call_idx);
 	if (IS_ERR(plan))
 		return PTR_ERR(plan);
-	/* an error that bpf_pads_settle() raises, as for a site that is not certain */
+	/*
+	 * The state ends here. bpf_pads_settle() raises the error, or repeats the pass with an
+	 * entry that saves nothing.
+	 */
 	if (plan->conflict)
 		return PROCESS_BPF_EXIT;
 	/*
@@ -23285,7 +23327,7 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 static bool pass_needs_restart(struct bpf_verifier_env *env)
 {
 	return (env->restart && bpf_flow_loops_lost_bound(env)) || env->guards_late ||
-	       env->pads_late || env->faults_late;
+	       env->pads_late || env->saves_late || env->faults_late || env->slots_late;
 }
 
 /*
@@ -24975,6 +25017,8 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 		initial->subprogs[i].releases_args |= env->subprog_info[i].releases_args;
 		initial->subprogs[i].asks_args = env->subprog_info[i].asks_args;
 	}
+	/* The last run changed what the entry of a cleanup pad saves, see bpf_pads_settle(). */
+	env->saves_again = env->pass_again && env->saves_late;
 	env->pass_again = false;
 	restore_snapshot(env, initial);
 	kvfree(env->callx_edges);
-- 
2.53.1-Meta

