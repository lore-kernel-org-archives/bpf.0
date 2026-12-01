Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100079;
	b=Za277dGcftbwARLQbJQG2SVSQOLlTCCIJF5GmFjfCbl5pgKs4aGZ2lz9W/FRqJjaa9p1
	 gh22XTV3SuCyHgfFcHeidYwIfHqHQlLc/OE3K6rzPQqalVT8oKznmZtqmHlxInA1Kwmvj
	 E59pvt49yYFALEDd/1NmQ9+nbG9lKyT3ngAGx0Ph/YiWhtb4OqS10haIHMq+pX66CtPct
	 VPjG2pZF/jGeyAodeMrktAh/4J0CCKWyjy0THcep/qZYF0Ry2ERyqOsrvyI+4DwuentIw
	 HmD7wbK37LPG1jXYP3JUEKcvrjS2kea5cLY1NMo7OW3EllBkwfRSAIShckha5wftqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jY83hnpmGTckVXpNK5fiX4Sfye+qP8hutolZNf0OazE=;
	b=JUN2zJfKQFcujf65t/mp+gab/6ePAxjPEG/Hf18wbncOyU+0tCtleydH1tihwy7Oe7Qh
	 5lFagr2tQv4eGO44TV5VTGO/6aXFfGxXQUKgLy4obytBMdg2y7bQMyGsdDf0+7Mn21nYY
	 VHto6yYjiWsS/F1s5qadjYoD+XMramwtumPegkvHYKI5K+R0gqLpCDWUWgrN52gCvUwL9
	 +k735JaeHhuR7HOxM1atDWJeTLRxGavHs01VGWxXSk1tGe7c2BWVov2qpQZ40WlHa/gH+
	 eT8r03eKUxoUVHtbKmF9LmbbIA7fNFUMKsDaIhiLuqH9PcEOjMVCyNUCshGyGLlLSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adU4MLYg;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A9E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adU4MLYg
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-568042aaf90so1519756b6e.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100077; x=1796704877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jY83hnpmGTckVXpNK5fiX4Sfye+qP8hutolZNf0OazE=;
        b=adU4MLYgdW73U5Cq3T0HHuvNTxW1I+g2/53aFz/97EZPNvyPAnapf910JZreiza5EF
         7RnwGHF3Gf1rerd6jSBmH+NYMSEgCHYuFcWBj+SkQjK15ST3Bv1aWrspVRUG81sco33v
         +mnNNSq76Ycu/qKFSSL1VEDO5qczZHAiJRp07/8v7bXJ6bgpa1XpRzQU+NxoVuFcr7PZ
         s+icgUp6ZPCZDgy12Jf0cTTueGW2OyQSpw0GR6XFO+/USDjMlwYtpFN5O3K72uchea3D
         sNkCEkhQpxmwF0w/l/SbvDTbKzax2Vl+35jokdtFHuUeHVgjbRKvRvkjJshOsDvPHrF6
         Daxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100077; x=1796704877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jY83hnpmGTckVXpNK5fiX4Sfye+qP8hutolZNf0OazE=;
        b=HCtviZ7E2VlffYQcKLML/QOwcXYzmBdQLw+YXyUvRit5UDbZ5gyyU/a+i+WoNBX4LB
         rpWz6WoC3aPGptsY7wUiJKNgBI2DaKiAzbFYoIm8VKyN3ufUv/K6jlink2sET4NFtbzo
         eyqumvcZoa3ZTSSLjOoVTx+RJYgaRVcQrdE7aVUdLC4Nxr8AonKBGlhWXzSKqhsTWZh/
         WSYCBp1mOAwycFywd+9Q7JjV/pJGYveymAGE0JTQhdbklDRbCDCvaVu3oKI0CZ83NxIH
         y3YlE43RDU7A8AR+X4oCpC/xLfkpI7FPrdYPx0bBKYDGr7iUGPNQO7uZMMZjnEHB3nyJ
         WM3Q==
X-Gm-Message-State: APuU4Z9hgEwSO40JaVdj8kobRgPmhbd3H6qo5V0tCSZPFXLwYHeqSAwj
	KtMveQdCHRkHdakcXdhkRWmGa/h2Y7KnJ6nnqSFEzyukmnK4uNI+N4IPySbPMVsu0uU=
X-Gm-Gg: AZFdTZcXpTbpsfboqbT5X3q1RS9BbQOJ7itOvo7QXzu/NXeQUeuqDDd+aeXErbgxJeJ
	4/iDnGxeYohq3b/Kng5oOQlu0zB/aS1Y1qqcxdDAPKNzLyejbURYJIqqGqbvcY6cdB6mN7vcBwz
	p5+QR92zye8Fy99czdX+paRtZ6qoVt1bIree1cd84OM6/WwrCI6x1FzdoBuuKW1UEFs+RDDgk1H
	h40zdNIvvJSfsiZ4/zRcIsHCoYWO0ilVjfZTjOfy0q5HmM7sihR9dbrjZ0nknX5XPtMR1DYAIG4
	FJMM8dvA35IV59fOGjfnm0nmkFUO1OuvjJ/0t38i23Ax/0nY/aDxQh8jD0JJk9eLtLOBE8cNvp7
	wspenx7WKkr2IrqxugE85lZBqdPmW8aDeTK/ql4FeVgk5KQ1T3xPZd08pUKXpzm6mIvivDyVsBj
	OzJAX/eLGceHS1pUmMEU4CSVlO3OSnALLvIZvpa/BHDLUGeOLp6uh8c/Tdeu+NzMFST6ildTYHn
	bgfy2lLGVqjCqOOwJS7NNjblYZA9VOEaIXzLuOqsb1OM+XaR5ZZOK713bMu3xNAv4vqHMn+X5DG
	FmZCqJrjS72KtHwc5BxNvNtfyadDwNMVGHGGtTxZ5vHUwlRMCMXDrrVxpg/rIic5FH64V3DVxfq
	huUUiXTrCcAjkGzts2gMVjUyrHI+boLbV7zg=
X-Received: by 2002:a05:6808:301e:b0:4ec:d580:2440 with SMTP id 5614622812f47-57a0bb73636mr34480294b6e.54.1796100077090;
        Mon, 30 Nov 2026 20:41:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3575f5bfsm26891093b6e.14.2026.11.30.20.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:15 -0800 (PST)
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
Subject: [PATCH bpf-next v1 25/73] bpf: Add hidden stack slots for landing pads
Date: Tue,  1 Dec 2026 05:38:52 +0100
Message-ID: <d900a27eff4df580fd1b0853ae793975435194c6.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=35927; h=from:subject:message-id; bh=fYvGzVHqUtAGgfKWLE/ANhZBrq55XPQf5BDA6zSepMU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb57tJ2c9CeeNpm7C6nLrnjiJ7UlaeFjn0rnZl3vsLefV /FTtKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwER2CzL89//iGCvsNu/JSX9O/frtGS zbevhf3zt3Otw76mdpeFLfMUaGlXcW7lrCnf/mc7zW5T2/ZhzheO46eTHjksSCo6nTlsQ94AcA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a program is rejected when neither the program counter nor a
NULL test tells a landing pad whether its frame holds a resource:

  t = bpf_task_from_pid(pid);
  own = !!t;
  if (!t)
          t = bpf_get_current_task_btf();
  v = wait(t);                    /* can be cancelled */
  if (own)
          bpf_task_release(t);

At the call of wait(), t points to a task on both paths, and only the
program knows what 'own' means. (With clang this shape takes asm.)

Add hidden slots. A hidden slot is a stack slot that the verifier adds
below the stack of a function, where no access of the program gets. Stores
that the verifier emits on the normal path record in the slot what the
frame holds, and the landing pad releases what it finds there. '+' marks
what the verifier adds, and ax is BPF_REG_AX:

      + *(u64 *)(r10 - 8) = 0                         entry
        call bpf_task_from_pid
      + *(u64 *)(r10 - 8) = r0                        acquire
        ...
        call wait
      + unwind_goto pad
        ...
        r1 = r6
      + ax = *(u64 *)(r10 - 8); if ax != r1 goto +1   release
      + *(u64 *)(r10 - 8) = 0
        call bpf_task_release
        ...
 + pad: r1 = *(u64 *)(r10 - 8); if r1 == 0 goto +1
      + call bpf_task_release
      + r0 = 0; exit

Each call that acquires has a slot of its own. The slot takes the pointer
that the release takes: R0 as it is, or the address of the lock, irq
flags, iterator or dynptr. A section has no pointer, and its slot takes 1.
A release finds its slot by comparing at run time, because nothing says at
load time which call acquired the pointer. The stores follow from what the
main pass recorded at each call, never from the states at a site, so joins
and pruning stay as they are.

Hidden slots are the fallback. A function gets them for a group of
resources only if one of its sites cannot do without them: a resource is
held on some paths only and no NULL test tells, a pointer is in R0-R5 only
and an earlier call of the pad clobbers it, or the number of sections
differs between paths. All pads of the function then release that group
through the slots alone. A program that needs no slot gets no store and no
byte of stack, so nothing changes for programs that load today.

For each group that has slots, a function pays at run time one store per
8 bytes of slots at its entry, one to four insns at a call that acquires,
and four or five insns per slot of the group at a release. On the stack it
pays 8 bytes per slot, 16 for bpf_res_spin_lock_irqsave(), and the spills
of bpf_fastcall stay in the frame.

Three cases need care:

- A call in a loop can run again while the frame holds what it acquired
  before. It has one slot more than the frame holds of the group when it
  gets there, and takes 4k - 1 insns to fill the first free one of k.
- A store after a call follows the unwind_goto, so a frame that is
  cancelled in the call does not run it.
- Where a release takes the pointer plus an offset, the search for the
  slot adds the offset in R0, which the call clobbers anyway. The offset
  is a constant of the program, and a JIT that blinds constants does so
  for an insn on R0 but not for one on AX.

A site that needs slots still rejects the program when the stack has no
room for them, or when the function cannot have slots for the group:

- A callee releases what the frame holds, leaves a section of it, or
  returns with something to release that is not one pointer in R0.
- The frame holds two locks or sets of irq flags at once. Slots do not
  record the order of release.
- The reference is a __ref argument of struct_ops, a socket from
  bpf_map_lookup_elem(), a dynptr that is cloned, or was made from another
  reference.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  30 +-
 kernel/bpf/fixups.c                           |  70 +++-
 kernel/bpf/pads.c                             | 370 +++++++++++++++++-
 kernel/bpf/verifier.c                         |  60 ++-
 .../selftests/bpf/progs/verifier_budget.c     |   2 +-
 .../selftests/bpf/progs/verifier_passes.c     |  13 +-
 6 files changed, 525 insertions(+), 20 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index cbfaba7e7628..7027734c315e 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -499,6 +499,12 @@ enum bpf_pad_conflict {
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
 				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 3)
 #define BPF_PAD_MAX_CANDS	6
+/*
+ * The most insns that keep hidden slots up to date at one call: nine for each of at most
+ * BPF_PAD_MAX_ENTS slots, five that compare and clear it and four that find a free one. And the
+ * call.
+ */
+#define BPF_PAD_MAX_SLOT_INSNS	(BPF_PAD_MAX_ENTS * 9 + 1)
 
 /* The kinds of location */
 enum bpf_place_loc {
@@ -553,6 +559,7 @@ struct bpf_pad_plan {
 	bool used;			/* the program keeps the site, see bpf_pads_mark_used() */
 	bool failed;			/* a state made the conflict an error of the pass */
 	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
+	u8 sections_differ;		/* bit per class: the states differ in the number */
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
@@ -577,8 +584,8 @@ enum bpf_pad_group {
 
 /*
  * What the main pass records at an insn for the hidden slots of its function: what the insn
- * acquires or releases, and which register has the pointer. It has to hold for all states that
- * reach the insn, or the function gets no slots for the group.
+ * acquires or releases, and which register has the pointer. The stores are emitted from it, so it
+ * has to hold for all states that reach the insn, or the function gets no slots for the group.
  */
 struct bpf_pad_note {
 	/* The insn acquires a resource, or it calls a subprog that returns with one */
@@ -586,6 +593,8 @@ struct bpf_pad_note {
 	u8 src;			/* the register that is stored in the slot */
 	u8 held;		/* the most that a frame holds of the group at the insn */
 	struct bpf_pad_ent ent;	/* how a pad releases a slot of the insn, without the offset */
+	u8 nr_slots;		/* see subprog_take_slots() */
+	s16 off;		/* the first one, from R10. The others are below it. */
 	/* The insn releases a resource that the frame acquired */
 	bool releases;
 	u8 group;		/* enum bpf_pad_group */
@@ -1408,6 +1417,10 @@ struct bpf_subprog_info {
 	bool below_conflict: 1;
 	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
 	u8 no_slots: 4;
+	/* the groups that it has hidden slots for. Each bpf_pads_settle() decides again. */
+	u8 slots: 4;
+	/* its hidden slots take that many words of 8 bytes below its stack */
+	u8 hidden_words;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
@@ -1423,6 +1436,12 @@ static inline bool bpf_subprog_unwinds(const struct bpf_subprog_info *sub)
 	return sub->can_unwind || (sub->recursive && sub->bail_unwinds);
 }
 
+/* The stack depth of @sub with its hidden slots */
+static inline u32 bpf_stack_depth_with_slots(const struct bpf_subprog_info *sub)
+{
+	return round_up(sub->stack_depth, BPF_REG_SIZE) + sub->hidden_words * BPF_REG_SIZE;
+}
+
 static inline u16 bpf_in_stack_arg_cnt(const struct bpf_subprog_info *sub)
 {
 	if (sub->stack_args_from_code)
@@ -2112,6 +2131,13 @@ int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
 void bpf_pads_note_causes(struct bpf_verifier_env *env);
 bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
+int bpf_hidden_slots_fit(struct bpf_verifier_env *env);
+int bpf_pad_slot_notes(struct bpf_verifier_env *env, int s, const struct bpf_pad_note **notes);
+int bpf_pad_entry_insns(const struct bpf_pad_note **notes, int nr, struct bpf_insn *buf);
+int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
+			 int nr, const struct bpf_pad_note *note, struct bpf_insn *buf);
+int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad_note *note,
+			struct bpf_insn *buf);
 void bpf_pads_log(struct bpf_verifier_env *env);
 
 int bpf_copy_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_state *dst_state,
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index ad9b63289d83..46ff571ef76e 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -767,10 +767,70 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 	return bpf_patch_list_commit(env);
 }
 
+/*
+ * Add the stores that keep the hidden slots up to date, see kernel/bpf/pads.c. @buf has room for
+ * BPF_PAD_MAX_SLOT_INSNS. @added is the number of insns that were appended to each subprog.
+ *
+ *	stores			at the entry: inserted before the first insn, so a jump back to
+ *	first insn		that insn skips them
+ *	...
+ *	stores			before a call: they replace the call together with it, so a
+ *	call foo		jump to the call runs them
+ *	unwind_goto pad		the program's, or added later
+ *	stores			after a call: appended, so a jump to the next insn skips them.
+ *				A frame that is cancelled in the call does not run them.
+ *
+ * The stores at the entry follow the insn that takes the frame in the stack in arena, which
+ * bpf_insert_recursion_checks() expects to be the first insn.
+ */
+static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf, const int *added)
+{
+	const struct bpf_pad_note *notes[BPF_PAD_MAX_ENTS];
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_subprog_info *sub;
+	const struct bpf_insn *insn, *last;
+	int i, s, n, nr, call, entry, err;
+
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		if (!sub->slots || !added[s])
+			continue;
+		nr = bpf_pad_slot_notes(env, s, notes);
+		if (nr < 0)
+			return nr;
+		entry = sub->start + is_arena_sp_adj(&env->prog->insnsi[sub->start]);
+		for (i = sub->start; i < sub[1].start; i++) {
+			insn = &env->prog->insnsi[i];
+			/* the patches are queued in the order of the insns */
+			n = 0;
+			if (i == entry && i > sub->start)
+				n = bpf_pad_entry_insns(notes, nr, buf);
+			/* the stores after a call follow the program's unwind_goto */
+			call = i - 1 - (i > sub->start && bpf_is_unwind_goto(insn - 1));
+			if (call >= (int)sub->start && !bpf_is_unwind_goto(insn))
+				n += bpf_pad_insns_after(sub, aux[call].pad_note, &buf[n]);
+			err = n ? bpf_patch_list_append(env, i - 1, buf, n) : 0;
+			if (err)
+				return err;
+			n = bpf_pad_insns_before(sub, notes, nr, aux[i].pad_note, buf);
+			buf[n] = *insn;
+			last = n ? bpf_patch_list_add(env, i, buf, n + 1) : NULL;
+			if (IS_ERR(last))
+				return PTR_ERR(last);
+			n = i == entry && i == sub->start ? bpf_pad_entry_insns(notes, nr, buf) : 0;
+			err = n ? bpf_patch_list_insert(env, i, buf, n) : 0;
+			if (err)
+				return err;
+		}
+	}
+	return bpf_patch_list_commit(env);
+}
+
 /*
  * Emit what the main pass decided about the sites: may_goto before the insns that it
- * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. What a pad does it
- * did to the states that left the frame at the site, see unwind_frame().
+ * marked, see check_loop_guard(), unwind_goto after calls, the landing pads, and the stores to the
+ * hidden slots that the pads read. What a pad does it did to the states that left the frame at the
+ * site, see unwind_frame().
  *
  *	may_goto pad		before an insn of a loop, see check_loop_guard(). A may_goto
  *	insn			of the program that is a site jumps to its pad too.
@@ -799,7 +859,8 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 
 	/* how many insns the pads after the subprog have */
 	added = kvzalloc_objs(int, env->subprog_cnt, BPF_VERIFIER_GFP);
-	new = kvzalloc_objs(*new, BPF_PAD_MAX_INSNS + 1, BPF_VERIFIER_GFP);
+	new = kvzalloc_objs(*new, max(BPF_PAD_MAX_INSNS + 1, BPF_PAD_MAX_SLOT_INSNS),
+			    BPF_VERIFIER_GFP);
 	pad_aux = kvzalloc_objs(*pad_aux, BPF_PAD_MAX_INSNS + 1, BPF_VERIFIER_GFP);
 	if (!added || !new || !pad_aux) {
 		err = -ENOMEM;
@@ -851,7 +912,8 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 					emit_pad(env, s, plan, new,
 						 &aux[sub[1].start - added[s] + plan->pad]);
 	}
-	err = insert_unwind_gotos(env, added);
+	err = insert_slot_stores(env, new, added);
+	err = err ?: insert_unwind_gotos(env, added);
 out:
 	kvfree(added);
 	kvfree(new);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 657f17f2aaab..a9a2b56364ab 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -50,7 +50,36 @@
  * All states at a site have to share a location for each release, and the pad has to know whether
  * the resource is held. If all states hold it, the pad releases it without a test. If a location is
  * 0 in all states that do not hold it, the pad tests the location first, as a program tests a
- * pointer for NULL before it releases it. Otherwise the verifier cannot generate the pad.
+ * pointer for NULL before it releases it. Otherwise the function gets hidden slots.
+ *
+ * A HIDDEN SLOT is a stack slot that the verifier adds below the stack of a function, where no
+ * access of the program reaches. Stores on the normal path record in the slot what the frame holds,
+ * and the pad releases what it finds there. Here only the program knows what 'own' means, and
+ * wait() can be cancelled:
+ *
+ *	t = bpf_task_from_pid(pid);		   +	   *(u64 *)(r10 - 8) = 0
+ *	own = !!t;					   call bpf_task_from_pid
+ *	if (!t)					   +	   *(u64 *)(r10 - 8) = r0
+ *		t = bpf_get_current_task_btf();		   ...
+ *	v = wait(t);					   call wait
+ *	if (own)				   +	   unwind_goto pad
+ *		bpf_task_release(t);			   ...
+ *						   +	   ax = *(u64 *)(r10 - 8)
+ *						   +	   if ax != r1 goto +1
+ *						   +	   *(u64 *)(r10 - 8) = 0
+ *							   call bpf_task_release
+ *						   + pad:  r1 = *(u64 *)(r10 - 8)
+ *						   +	   if r1 == 0 goto +1
+ *						   +	   call bpf_task_release
+ *						   +	   r0 = 0; exit
+ *
+ * Each call that acquires has a slot of its own, and a release finds its slot by comparing at run
+ * time. The stores follow from what the main pass records at each call (struct bpf_pad_note), see
+ * bpf_pad_note_acquire(). They never follow from the states at a site, because the verifier does
+ * not compare which insn acquired a reference when it merges two states. Slots go by group (enum
+ * bpf_pad_group): RCU sections, preempt sections, locks and irq flags, references. A function gets
+ * slots for a group only if one of its sites cannot do without them, see settle_slots(). All its
+ * pads then release that group through the slots alone.
  *
  * The frames of a program are cancelled one at a time. The pad of a function that the program calls
  * ends in unwind_exit. That returns to the unwind_goto after the call, which leads to the pad of
@@ -1122,7 +1151,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
  * says why the pad cannot be generated, or an ERR_PTR().
  *
  * Sections: the pad leaves as many as the frame has entered. That is a number of calls in the
- * code of the pad, so it has to be the same on all visits.
+ * code of the pad, so it has to be the same on all visits, or the function gets hidden slots.
  *
  * Returns the plan. It tells whether there is a conflict.
  */
@@ -1148,7 +1177,7 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 		if (nr > BPF_PAD_MAX_SECTIONS)
 			plan->conflict = BPF_CONFLICT_TOO_MUCH;
 		else if (plan->visited && plan->sections[class] != nr)
-			plan->conflict = BPF_CONFLICT_SECTIONS_DIFFER;
+			plan->sections_differ |= BIT(class);
 		plan->sections[class] = nr;
 	}
 	plan->visited = true;
@@ -1586,6 +1615,8 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	struct bpf_insn release;
 	int i, class, err = plan->conflict;
 
+	if (!err && plan->sections_differ)
+		err = BPF_CONFLICT_SECTIONS_DIFFER;
 	for (i = 0; !err && i < plan->nr_ents; i++)
 		err = settle_ent(env, plan, &plan->ents[i]);
 	for (class = 0; !err && class < BPF_PAD_NR_SECTIONS; class++) {
@@ -1596,6 +1627,320 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	return err;
 }
 
+/*
+ * The groups of which @plan has something that its pad cannot tell whether it is held. None for a
+ * site that the program does not have.
+ */
+static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+{
+	u8 groups = plan->sections_differ;
+	int i, err;
+
+	if (!plan->used || plan->conflict)
+		return 0;
+	for (i = 0; i < plan->nr_ents; i++) {
+		err = settle_ent(env, plan, &plan->ents[i]);
+		if (err == BPF_CONFLICT_NOT_ALWAYS_HELD || err == BPF_CONFLICT_CALLER_SAVED)
+			groups |= BIT(class_group(plan->ents[i].class));
+	}
+	return groups;
+}
+
+/* The slot of bpf_res_spin_lock_irqsave() has a second word, for the irq flags */
+static int slot_words(const struct bpf_pad_note *note)
+{
+	return note->ent.class == BPF_PAD_RES_LOCK_IRQ ? 2 : 1;
+}
+
+/* Does the pad of @plan run in a frame that has set up its hidden slots? */
+static bool plan_has_slots(const struct bpf_pad_plan *plan)
+{
+	return plan->kind != BPF_SITE_RECURSION && !plan->conflict;
+}
+
+/*
+ * The pad of @plan releases what the frame holds of @group through the hidden slots of the @nr
+ * calls @notes and in no other way. A slot is an entry that is tested. For the order of a pad, see
+ * enum pad_turn, the slots of sections go before all entries, those of references after
+ * them, those of locks and irq flags after all entries.
+ */
+static int plan_take_slots(struct bpf_pad_plan *plan, int group, struct bpf_pad_note **notes,
+			   int nr)
+{
+	struct bpf_pad_ent new, *ent;
+	int i, k, pos = 0;
+
+	for (i = 0, k = 0; i < plan->nr_ents; i++)
+		if (class_group(plan->ents[i].class) != group)
+			plan->ents[k++] = plan->ents[i];
+	plan->nr_ents = k;
+	if (group < BPF_PAD_NR_SECTIONS) {
+		plan->sections[group] = 0;
+		plan->sections_differ &= ~BIT(group);
+	}
+	if (group == BPF_PAD_GROUP_LOCKS)
+		pos = plan->nr_ents;
+	while (group == BPF_PAD_GROUP_REFS && pos < plan->nr_ents &&
+	       plan->ents[pos].class < BPF_PAD_NR_SECTIONS)
+		pos++;
+	for (i = 0; i < nr; i++) {
+		for (k = 0; k < notes[i]->nr_slots; k++) {
+			new = notes[i]->ent;
+			new.cand[0][0].at = notes[i]->off - k * BPF_REG_SIZE;
+			if (slot_words(notes[i]) == 2)
+				new.cand[1][0].at = notes[i]->off - BPF_REG_SIZE;
+			ent = add_ent(plan, &new, pos++);
+			if (!ent)
+				return -ENOMEM;
+			ent->always = false;
+			ent->cand[0][0].null = true;
+		}
+	}
+	return 0;
+}
+
+/*
+ * Give subprog @s hidden slots for all that it acquires of @group. A call outside of a loop gets
+ * one slot. A call in a loop can run again while the frame holds what it acquired before, so it
+ * gets one slot more than the frame holds of the group when it gets there. Returns 1, 0 if the
+ * subprog cannot have the slots, or a negative errno.
+ */
+static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
+{
+	struct bpf_subprog_info *sub = &env->subprog_info[s];
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_pad_note *note, *notes[BPF_PAD_MAX_ENTS];
+	int i, j, err, left, nr = 0, slots = 0, words = 0;
+	struct bpf_pad_plan *plan;
+
+	for (i = sub->start; i < sub[1].start; i++) {
+		note = aux[i].pad_note;
+		if (!note || !note->acquires || class_group(note->ent.class) != group)
+			continue;
+		err = nr < BPF_PAD_MAX_ENTS ? get_release(env, &note->ent.release) : 1;
+		if (err)
+			return min(err, 0);
+		notes[nr++] = note;
+		note->nr_slots = bpf_loop_at_index(env, i) < 0 ? 1 : 1 + note->held;
+		note->off = -(int)bpf_stack_depth_with_slots(sub) - (words + 1) * BPF_REG_SIZE;
+		slots += note->nr_slots;
+		words += note->nr_slots * slot_words(note);
+	}
+	if (!nr)
+		return 0;
+	for (i = sub->start; i < sub[1].start; i++) {
+		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			for (j = 0, left = 0; j < plan->nr_ents; j++)
+				left += class_group(plan->ents[j].class) != group;
+			if (plan->used && plan_has_slots(plan) &&
+			    left + slots > BPF_PAD_MAX_ENTS)
+				return 0;
+		}
+	}
+	sub->hidden_words += words;
+	err = bpf_hidden_slots_fit(env);
+	if (err <= 0) {
+		sub->hidden_words -= words;
+		return err;
+	}
+	for (i = sub->start; i < sub[1].start; i++) {
+		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			err = plan_has_slots(plan) ? plan_take_slots(plan, group, notes, nr) : 0;
+			if (err)
+				return err;
+		}
+	}
+	sub->slots |= BIT(group);
+	return 1;
+}
+
+/*
+ * Hidden slots are the fallback: a subprog gets them for the groups that one of its sites needs
+ * them for, see plan_needs_slots(). The release of a slot can become the first call of a pad, which
+ * is the only call that R0-R5 serve, so ask again after each group. A subprog that cannot have the
+ * slots keeps its records as they are.
+ */
+static int settle_slots(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_subprog_info *sub;
+	struct bpf_pad_plan *plan;
+	int i, s, err;
+	u8 need;
+
+	for (s = 0; s < env->subprog_cnt; s++) {
+		env->subprog_info[s].slots = 0;
+		env->subprog_info[s].hidden_words = 0;
+	}
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		do {
+			if (bpf_must_abort())
+				return -EINTR;
+			need = 0;
+			for (i = sub->start; i < sub[1].start; i++)
+				for (plan = aux[i].pad_plans; plan; plan = plan->next)
+					need |= plan_needs_slots(env, plan);
+			need &= ~sub->no_slots;
+			err = need ? subprog_take_slots(env, s, __ffs(need)) : 0;
+			if (err < 0)
+				return err;
+			if (need && !err)
+				sub->no_slots |= BIT(__ffs(need));
+		} while (need);
+	}
+	return 0;
+}
+
+static bool note_has_slots(const struct bpf_subprog_info *sub, const struct bpf_pad_note *note)
+{
+	return note && note->acquires && (sub->slots & BIT(class_group(note->ent.class)));
+}
+
+/*
+ * The calls of subprog @s that have hidden slots go to @notes, which has room for BPF_PAD_MAX_ENTS.
+ * A slot is an entry of each plan of the subprog, so all groups together have no more slots than
+ * that, see plan_has_room(), and the insns of the stores are sized for as many, see
+ * BPF_PAD_MAX_SLOT_INSNS. Nothing else keeps the calls that few: check it where they are written.
+ * Returns how many there are.
+ */
+int bpf_pad_slot_notes(struct bpf_verifier_env *env, int s, const struct bpf_pad_note **notes)
+{
+	const struct bpf_subprog_info *sub = &env->subprog_info[s];
+	const struct bpf_pad_note *note;
+	int i, nr = 0, slots = 0;
+
+	for (i = sub->start; i < sub[1].start; i++) {
+		note = env->insn_aux_data[i].pad_note;
+		if (!note_has_slots(sub, note))
+			continue;
+		slots += note->nr_slots;
+		if (verifier_bug_if(slots > BPF_PAD_MAX_ENTS, env,
+				    "func#%d has %d hidden slots, a landing pad has %d entries",
+				    s, slots, BPF_PAD_MAX_ENTS))
+			return -EFAULT;
+		notes[nr++] = note;
+	}
+	return nr;
+}
+
+/*
+ * The entry of a function: all words of its hidden slots are 0. The frame holds nothing of its own,
+ * and a pad reads all slots, also at a site that is before the calls that fill them.
+ */
+int bpf_pad_entry_insns(const struct bpf_pad_note **notes, int nr, struct bpf_insn *buf)
+{
+	int i, k, n = 0;
+
+	for (i = 0; i < nr; i++)
+		for (k = 0; k < notes[i]->nr_slots * slot_words(notes[i]); k++)
+			buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, notes[i]->off - k * BPF_REG_SIZE,
+					      0);
+	return n;
+}
+
+/*
+ * The call of @note acquires: a slot takes what the release takes, unconditionally. 0 in R0 means
+ * that nothing was acquired, and 0 in a slot means the same. A section has no handle: 1.
+ * If the call has several slots the first one that is 0 is filled. The frame holds no more than
+ * 'held' of the group, so there is one.
+ */
+static int set_insns(const struct bpf_pad_note *note, struct bpf_insn *buf)
+{
+	int k, n = 0, nr = note->nr_slots, off = note->off;
+
+	for (k = 0; k < nr; k++, off -= BPF_REG_SIZE) {
+		if (nr > 1) {
+			buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_AX, BPF_REG_FP, off);
+			buf[n++] = BPF_JMP_IMM(BPF_JNE, BPF_REG_AX, 0, k == nr - 1 ? 1 : 2);
+		}
+		if (note->ent.class < BPF_PAD_NR_SECTIONS)
+			buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, off, 1);
+		else
+			buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, note->src, off);
+		if (k < nr - 1)
+			buf[n++] = BPF_JMP_A((nr - 1 - k) * 4 - 1);
+	}
+	/* the irq flags, the next argument: the pad reads the word if the slot is not 0 */
+	if (slot_words(note) == 2)
+		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, note->src + 1, off);
+	return n;
+}
+
+/*
+ * The call of @rel releases: the slot of the group that has the handle is cleared, whichever call
+ * filled it in this run. The first match ends the search: two references to one object are the
+ * same handle in two slots, and one of them is released. No match: the call was given NULL.
+ * Sections are all alike: the first slot that is not 0.
+ */
+static int clear_insns(const struct bpf_pad_note **notes, int nr, const struct bpf_pad_note *rel,
+		       struct bpf_insn *buf)
+{
+	int i, k, n = 0, off, delta, reg;
+
+	for (i = 0; i < nr; i++) {
+		if (class_group(notes[i]->ent.class) != rel->group)
+			continue;
+		delta = rel->delta - notes[i]->ent.cand[0][0].delta;
+		/*
+		 * The delta is made of constants that the program chose, the offsets of a node in
+		 * its object. It is added in R0, which a call is about to clobber: there the JIT
+		 * blinds it like any other constant of the program. An insn on AX is not blinded.
+		 */
+		reg = delta ? BPF_REG_0 : BPF_REG_AX;
+		for (k = 0; k < notes[i]->nr_slots; k++) {
+			off = notes[i]->off - k * BPF_REG_SIZE;
+			buf[n++] = BPF_LDX_MEM(BPF_DW, reg, BPF_REG_FP, off);
+			if (delta)
+				buf[n++] = BPF_ALU64_IMM(BPF_ADD, reg, delta);
+			if (rel->group < BPF_PAD_NR_SECTIONS)
+				buf[n++] = BPF_JMP_IMM(BPF_JEQ, reg, 0, 2);
+			else
+				buf[n++] = BPF_JMP_REG(BPF_JNE, reg, rel->reg, 2);
+			buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, off, 0);
+			buf[n++] = BPF_JMP_A(0);
+		}
+	}
+	/* nothing follows the last slot */
+	buf[--n - 2].off = 1;
+	for (i = 0; i < n; i++)
+		if (buf[i].code == (BPF_JMP | BPF_JA))
+			buf[i].off = n - i - 1;
+	return n;
+}
+
+/* The insns that go before the call of @note in @sub. @notes: the @nr calls with slots. */
+int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
+			 int nr, const struct bpf_pad_note *note, struct bpf_insn *buf)
+{
+	int n = 0;
+
+	if (note && note->releases && (sub->slots & BIT(note->group)))
+		n = clear_insns(notes, nr, note, buf);
+	/* an address that the call takes. The resource is held when the call returns. */
+	if (note_has_slots(sub, note) && note->ent.class != BPF_PAD_REF)
+		n += set_insns(note, &buf[n]);
+	return n;
+}
+
+/* The insns that go after the call of @note, which is in @sub */
+int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad_note *note,
+			struct bpf_insn *buf)
+{
+	int n = 0;
+
+	if (!note_has_slots(sub, note))
+		return 0;
+	if (note->ent.class == BPF_PAD_REF)
+		return set_insns(note, buf);
+	/* the lock was not taken. The upper half of an int is not defined. */
+	if (note->ent.class == BPF_PAD_RES_LOCK || note->ent.class == BPF_PAD_RES_LOCK_IRQ) {
+		buf[n++] = BPF_JMP32_IMM(BPF_JEQ, BPF_REG_0, 0, 1);
+		buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, note->off, 0);
+	}
+	return n;
+}
+
 /*
  * Sites whose pads have the same insns share one pad. A pad that frees an object of the program is
  * not shared: the same insns free another type at another site, see ent_imm().
@@ -1617,6 +1962,8 @@ bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan)
 static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *ent)
 {
 	static const char * const class[] = {
+		[BPF_PAD_RCU]			= "rcu",
+		[BPF_PAD_PREEMPT]		= "preempt",
 		[BPF_PAD_IRQ]			= "irq",
 		[BPF_PAD_RES_LOCK]		= "res_lock",
 		[BPF_PAD_RES_LOCK_IRQ]		= "res_lock_irq",
@@ -1713,10 +2060,11 @@ void bpf_pads_mark_used(struct bpf_verifier_env *env)
  */
 int bpf_pads_settle(struct bpf_verifier_env *env)
 {
+	struct bpf_subprog_info *sub;
 	struct bpf_pad_plan *plan;
-	int i, err;
+	int i, s, err;
 
-	/* the entries take the places that suit all visits, see visit_refs() */
+	/* sort the releases first: hidden slots are inserted into that order */
 	for (i = 0; i < env->prog->len; i++) {
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
 			err = order_ents(env, plan);
@@ -1724,6 +2072,9 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 				return err;
 		}
 	}
+	err = settle_slots(env);
+	if (err)
+		return err;
 	for (i = 0; i < env->prog->len; i++) {
 		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
 			return -EINTR;
@@ -1740,6 +2091,15 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 			}
 		}
 	}
+	/* all accesses of the program to its stack are known: the hidden words go below them */
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		if (!sub->hidden_words)
+			continue;
+		sub->stack_depth = bpf_stack_depth_with_slots(sub);
+		/* check_max_stack_depth() would put the stack of the callees there */
+		sub->keep_fastcall_stack = true;
+	}
 	return 0;
 }
 
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index bca2afd20ef5..d168f7b6e677 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6253,6 +6253,59 @@ static int check_max_stack_depth(struct bpf_verifier_env *env)
 	return ret;
 }
 
+/*
+ * Run check_max_stack_depth() as a trial, with the hidden words in the frames if @with_slots.
+ * Nothing is logged, and what the check changes in the subprogs is restored.
+ */
+static int try_max_stack_depth(struct bpf_verifier_env *env, bool with_slots)
+{
+	size_t size = (env->subprog_cnt + 1) * sizeof(env->subprog_info[0]);
+	bool priv_stack = env->prog->aux->jits_use_priv_stack;
+	u32 max_depth = env->max_stack_depth, log_level = env->log.level;
+	u32 max_arena_depth = env->max_arena_stack_depth;
+	struct bpf_subprog_info *sub, *saved;
+	int s, err;
+
+	saved = kvmemdup(env->subprog_info, size, BPF_VERIFIER_GFP);
+	if (!saved)
+		return -ENOMEM;
+	for (s = 0; with_slots && s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		if (!sub->hidden_words)
+			continue;
+		sub->stack_depth = bpf_stack_depth_with_slots(sub);
+		/* or check_max_stack_depth() takes the spills of bpf_fastcall off the stack */
+		sub->keep_fastcall_stack = true;
+	}
+	env->log.level = 0;
+	err = check_max_stack_depth(env);
+	env->log.level = log_level;
+	memcpy(env->subprog_info, saved, size);
+	env->max_stack_depth = max_depth;
+	env->max_arena_stack_depth = max_arena_depth;
+	env->prog->aux->jits_use_priv_stack = priv_stack;
+	kvfree(saved);
+	return err;
+}
+
+/*
+ * Returns 1 if the stack has room for the hidden words of the subprogs, 0 if not. Also returns 1 if
+ * check_max_stack_depth() fails without the hidden words as well: that error is not about them,
+ * and check_after_pass() reports it.
+ */
+int bpf_hidden_slots_fit(struct bpf_verifier_env *env)
+{
+	int err = try_max_stack_depth(env, true);
+
+	if (!err)
+		return 1;
+	if (err != -ENOMEM)
+		err = try_max_stack_depth(env, false);
+	if (err == -ENOMEM)
+		return err;
+	return !!err;
+}
+
 static int __check_buffer_access(struct bpf_verifier_env *env,
 				 const char *buf_info,
 				 const struct bpf_reg_state *reg,
@@ -24184,9 +24237,12 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 		bpf_pads_note_causes(env);
 	if (ret || pass_needs_restart(env))
 		return ret;
-	/* a state that never gets to a site makes no conflict there */
+	/*
+	 * Only the sites that the program keeps count. Hidden slots add to the stack of a
+	 * function, so the landing pads are settled before the stack is checked.
+	 */
 	mark_used_sites(env, initial);
-	ret = check_after_pass(env) ?: bpf_pads_settle(env);
+	ret = bpf_pads_settle(env) ?: check_after_pass(env);
 	if (ret) {
 		bpf_find_unproven_after_pass(env);
 		bpf_pads_note_causes(env);
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 7f6bb13b5d16..ddf5f9168c53 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -1083,7 +1083,7 @@ SEC("socket")
 __description("budget: a subprog is in a section on some paths")
 __arch_x86_64
 __arch_arm64
-__failure __msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
+__success __retval(42)
 __naked void unwinds_then_cannot(void)
 {
 	asm volatile (
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 708e35fcceb4..8b6db6898570 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1842,10 +1842,10 @@ __naked void spilled_iv_is_no_guess(void)
 
 /*
  * With @bound 7 no execution disables preemption. The joined state does, and then the landing
- * pad of may_goto of the loop at 3 has two numbers of sections to leave: a conflict. A pass
- * that keeps r6 apart has none.
+ * pad of may_goto of the loop at 3 has two numbers of sections to leave: it takes them from
+ * hidden slots. A pass that keeps r6 apart has one number.
  * With @bound 8 an execution with r6 == 8 disables preemption, once for each trip of the loop
- * at 2, so the conflict is real.
+ * at 2, and never enables it: the error is real.
  */
 #define GUARD_OF_THE_JOIN(bound)					\
 	asm volatile (							\
@@ -1891,7 +1891,7 @@ __naked void guess_takes_target_of_join(void)
 SEC("tc")
 __description("failing_path: a real state is in a section at may_goto")
 __failure
-__msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
+__msg("BPF_EXIT instruction in main prog cannot be used inside bpf_preempt_disable-ed region")
 __not_msg("this path has a guess")
 __naked void guess_takes_real_target(void)
 {
@@ -1900,8 +1900,9 @@ __naked void guess_takes_real_target(void)
 
 SEC("tc")
 __description("failing_path: level 2 has the path-sensitive run and the next pass")
-__failure __log_level(2) __msg("path-sensitive run after pass 0") __msg("pass 1")
-__msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
+__failure __log_level(2) __msg("path-sensitive run after pass 0")
+__msg("BPF_EXIT instruction in main prog cannot be used inside bpf_preempt_disable-ed region")
+__msg("pass 1")
 __naked void guess_in_level_2(void)
 {
 	GUARD_OF_THE_JOIN(8);
-- 
2.53.1-Meta

