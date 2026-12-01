Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100075;
	b=H7CbDQYaTA2h6AO3YxvkySt+0hwMNy71z9Ktjh1o730/FkqnJz3cLnRMvH7VMX6ZvM4z
	 l47DTwDeLvft3+3fqtHGecn2/oXVl8Ee1JjQHoFIAPQbKhrPqq/A9TfRzXpPjHEuHX3d5
	 MexX71/wjXaPNn2hDJQGN5w3Qxiqrq11xLw3Fk4dK6V/eBCPqIO59zX+x5CYACYSRhkRa
	 9ss58rB99Ru9txCnqvf5fiEVd1x6n9QJE553pcLgHCmnfm6br31xZCzR0iE8YzrSFlKq6
	 /JHiEHU52IXfFukTE8kV3rQ2KxmY1Tb9R3I3rj8XRsZg8UgYMM/oWnDLsCtwa22QIKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=HaPBC/ko0gqOSIDaglSJ+I8T3fIoIU8TGOkJLTh7xPU=;
	b=iFbDA6IcuHCwJCu1/B15hj7TinKH6BsKI9QOrGWt/jEsQMeJLimIzRa4tifX6dl4nfWm
	 QUxewu9l0Tn8dOeA2lGuVtKimExgttbPpWPcePznifz8eNEOgDpjRBP1JneGBW3hM+DFL
	 Ik3xS8yWQQG4D779xPYCXyn1e6tj/iogqeGB4z68PO34uvVGcvVotd01ryjBhr8IjXRme
	 WPdIYM2Ls4A3bqkyHN+LiM3sqamJTxcJpA7ibtKDbz8X+bM90uJlTiynUibxk6zBp8nUo
	 I0oyNcNwR6/Dj7jMArkpY/Y+O62HigFDbJQUoy8TEAHuPwJIMq1EHvUOQNr6qoMgMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aduAJbmn;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F69606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aduAJbmn
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so138827eaf.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100074; x=1796704874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaPBC/ko0gqOSIDaglSJ+I8T3fIoIU8TGOkJLTh7xPU=;
        b=aduAJbmn7C3bQ/QLntDSavz3o8d1zznikqkw5+ED9kh2CvOEUMxVkkXx7lWo85oqm6
         uDol7qFQnAwuUf7lMisjyD/S7kM7xQacENbS+LGdvEeICePT5FUTbvcjUAWdAeyq+GML
         Au0BbDDEoxts+ZzTd0XMbeStPT/XE8taU0jPY6BWPCp/ifqYFXtQgct8SwrOZPFmGPmj
         WZU2n63Mp7GYbF7fxzWUDhMB8o12CeivMrgJMwZjCZcErMU1gAXbUtqddQrUX0VaY7Sf
         VAMPL2cDh0SH2/SFk6t80RiKN0kka/HbfIlQfrBcKposQZGjt2v2mryB9I9m5n8TR9bg
         2SbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100074; x=1796704874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaPBC/ko0gqOSIDaglSJ+I8T3fIoIU8TGOkJLTh7xPU=;
        b=QVXuI+dGEfAme3IIi90Ilk4gtR0f2sPK7spjIiIG13RMJzNEY1N24WZQyXoAlYXiUI
         EpoKJeCVq22oTp2SlYEQ9AcXwE6/XZmcD0mRlKWR46/S9s/pTLizA2oPQB5eRezGHX5x
         97D5W6PdvfmHmPhOKhnvvvRI4d2sC2//CgS0L1y7MtE1UgFvxH5exayHh2e4WVouf5af
         0QYKhqDnMuaNLPC/aj1Rc4gxKruBXyNkkB1xkS6gs3nfRJ0VyUV+yIdx7CJLj/rB3GpV
         dX0plsfvG6/HnhotsxobpU4eVXCVoCkfmugTlL9wARfa8FeqBwU2Up8yTi3ZB9rfCIHR
         jRoQ==
X-Gm-Message-State: APuU4Z94uETJweIvtIUSdLLRG5NSvcU3RI8g4js0U+LsWwKqpJlJu8IM
	W6re9Y3MFgCfDJiWHwD6twoC7hYkkb/rPFh5R8vdbgRs4vqiw310NcrB+3hy6Seb5sE=
X-Gm-Gg: AZFdTZczNATu91AvoDlpNWt2rBKcu/mV4JPlaAD0C4woroY00yLKSEc8xkCvyc5gmKc
	ipi5khYWhuOcN6o4ll6K1ncoaZT59SCLndxmZ20ckNBwY8EhSS75qa3LP03D40cDCdurQUYj7wr
	N27kMn23RFQkcAC792nVGyUSZkCCcxvTy6DUuB5KWpzxySsLcEZB6Zs4RtEuw4sRois7HOvSu6Z
	BqXS2ULK0/vFWgU0TH5jQHMidHcENBPweMEB403XCG9T0bbxX051fUgVva7z5Rax1Mh36B7KYmO
	6jsWzkqSmk5X7HqyQhuevk7gODpN6wVnN36vckyX+Xp/MWB18kt4ctOf1eP6vXHynYQZJeRTAZV
	4xdy4uFFlX5VACQzNwQlKMpw+wSLsXoLAMoN872BzrU2zSeuvCKuMhjKAqGganUOUS33o7TMEuE
	mUPE0ZDBg8fBu4bYavhEaFvBYBtJ+zd4VGRpFGL47CuaEXbwDI29QPSfRjalkJmOtQvjHil77zn
	aYqj3ZcnLyolVonpx5k+4K+utzcJerCInH51q09jcgFSY68cPItyiMgCi2g7YCBtdasZEyy3QHI
	RbUNhXjGgqOhoSQr77IGMI2iWFMD0BpMkslr89XKQAnagCztN6513Sr7XvVOtC0Sin7KpgCtwlx
	k4Uzk9L7DV9v/JB0I4Y4wCIMXcoj73+V0zoc=
X-Received: by 2002:a05:6820:f015:b0:71a:df0d:ea24 with SMTP id 006d021491bc7-71b394f3a89mr30527263eaf.51.1796100073738;
        Mon, 30 Nov 2026 20:41:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:8::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380c6815sm24203716eaf.12.2026.11.30.20.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:12 -0800 (PST)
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
Subject: [PATCH bpf-next v1 24/73] bpf: Record what each call acquires and releases
Date: Tue,  1 Dec 2026 05:38:51 +0100
Message-ID: <e20a17a5d172179e6c13276b6fe9747e213a078a.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=33281; h=from:subject:message-id; bh=XMS+eqR3DNbh+LTBmmKN66dwzYLr2VwSI6zgN8GSCpA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb55R+s+2lpuCyxKteS5POJS+4Zj8o8/xqo9PKq136F6w faptRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACbCU8XIcHgHd6/RsyX8Fx2fa36edm TeHdM8V585MyQOn7NZypIksYKR4ZJs/LV98Z/6Lk4Ieybhv27fUuvbAXqLZzrNSN15xVGvhg8A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a landing pad releases what the states at its site say that the
frame holds. Where only some of them hold a reference and no NULL test
tells them apart, the program is rejected.

For those cases a function is going to get hidden slots: stack slots that
the verifier adds to the frame. A store at each call that acquires fills a
slot, a store at each call that releases clears it, and the landing pad
releases what the slots hold. The verifier emits the stores after the main
pass and trusts them, so they have to be right for every execution. The
states at a site cannot say where the stores belong: the insn that
acquired a reference is not compared when states are joined or pruned, so
a state knows only one of the calls that could have acquired it.

Every execution that reaches an insn is covered by a state that the main
pass processes at that insn. So record there, at each call, what the call
acquires or releases and which register has the pointer (struct
bpf_pad_note). Slots go by group: RCU sections, preempt sections, locks
and irq flags, and references (pointers, iterators and dynptrs). Where
the states at a call disagree, or no store could follow, the function
cannot have slots for the group. Nothing reads the records yet.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  51 +++++-
 kernel/bpf/fixups.c          |   2 +
 kernel/bpf/pads.c            | 315 +++++++++++++++++++++++++++++++++--
 kernel/bpf/verifier.c        |  73 ++++++--
 4 files changed, 406 insertions(+), 35 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 76e5a2db3f06..cbfaba7e7628 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -566,6 +566,39 @@ struct bpf_pad_plan {
 	u32 pad;
 };
 
+/* The groups of classes. A function has hidden slots for all of a group or for none of it. */
+enum bpf_pad_group {
+	BPF_PAD_GROUP_RCU,	/* BPF_PAD_RCU */
+	BPF_PAD_GROUP_PREEMPT,	/* BPF_PAD_PREEMPT */
+	BPF_PAD_GROUP_LOCKS,	/* locks and irq flags, which are released in order */
+	BPF_PAD_GROUP_REFS,	/* REF_TYPE_PTR: pointers, iterators, dynptrs */
+	BPF_PAD_NR_GROUPS,
+};
+
+/*
+ * What the main pass records at an insn for the hidden slots of its function: what the insn
+ * acquires or releases, and which register has the pointer. It has to hold for all states that
+ * reach the insn, or the function gets no slots for the group.
+ */
+struct bpf_pad_note {
+	/* The insn acquires a resource, or it calls a subprog that returns with one */
+	bool acquires;
+	u8 src;			/* the register that is stored in the slot */
+	u8 held;		/* the most that a frame holds of the group at the insn */
+	struct bpf_pad_ent ent;	/* how a pad releases a slot of the insn, without the offset */
+	/* The insn releases a resource that the frame acquired */
+	bool releases;
+	u8 group;		/* enum bpf_pad_group */
+	u8 reg;			/* the register that has the pointer plus 'delta' */
+	s16 delta;
+};
+
+/* The plans and the notes of an insn in the snapshot of a pass, see bpf_pads_move() */
+struct bpf_pads_moved {
+	struct bpf_pad_plan *plans;
+	struct bpf_pad_note *note;
+};
+
 struct loop_stack_entry {
 	struct bpf_loop *loop;
 	struct bpf_header_state *header_state;	/* see failing_path_trip() */
@@ -1137,6 +1170,8 @@ struct bpf_insn_aux_data {
 	u64 non_arena_load:1;
 	u64 indirect_target:1; /* if it is an indirect jump target */
 	u64 non_stack_access:1; /* instruction can access non-stack memory */
+	/* a subprog returned here without a pointer to release, and its R0 may not be 0 */
+	u64 call_brings_nothing:1;
 	);
 
 	/* what one pass gives to the next pass, see bpf_flow_new_pass() */
@@ -1204,8 +1239,9 @@ struct bpf_insn_aux_data {
 	struct bpf_loop *loop;
 	/* the call of a callback, or the first insn of a recursive function */
 	struct bpf_loop *callback_loop, *recursion_loop;
-	/* the plans of the sites at this insn that the pass has reached */
+	/* the plans of the sites at this insn that the pass has reached, and its notes */
 	struct bpf_pad_plan *pad_plans;
+	struct bpf_pad_note *pad_note;
 };
 
 /*
@@ -1370,6 +1406,8 @@ struct bpf_subprog_info {
 	bool unwinds_for_sure: 1;
 	/* scratch of bpf_pads_note_causes(): its insns are searched for causes of the error */
 	bool below_conflict: 1;
+	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
+	u8 no_slots: 4;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
@@ -1563,6 +1601,7 @@ struct bpf_verifier_env {
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
+	bool pad_releases;		/* see release_frame_resources() */
 	bool calls_joined;		/* see flow_may_add_instance() */
 	bool extra_values;		/* a state can have constants that no run has */
 	bool new_linear_xreg;		/* see bpf_same_insns_unproven() */
@@ -2052,10 +2091,16 @@ struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_
 struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
 				      enum bpf_site_kind kind);
 int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee);
+void bpf_pad_no_slots(struct bpf_verifier_env *env, enum bpf_pad_group group);
+void bpf_pad_note_acquire(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
+void bpf_pad_note_release(struct bpf_verifier_env *env, int idx);
+void bpf_pad_note_section(struct bpf_verifier_env *env, enum bpf_pad_class class, bool enter);
+void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+			 const struct bpf_func_state *caller, int call_idx, bool plain);
 void bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
 void bpf_pads_new_round(struct bpf_verifier_env *env);
-void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pad_plan **plans, bool save);
-void bpf_pads_free_moved(struct bpf_pad_plan **plans, u32 cnt);
+void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, bool save);
+void bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt);
 struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, int insn_idx,
 				   enum bpf_site_kind kind);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 97a885c077ee..ad9b63289d83 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -1000,6 +1000,8 @@ void bpf_clear_insn_aux_data(struct bpf_verifier_env *env, int start, int len)
 		free_loop(aux_data[i].recursion_loop);
 		aux_data[i].loop = aux_data[i].callback_loop = aux_data[i].recursion_loop = NULL;
 		bpf_pad_plans_free(&aux_data[i]);
+		kfree(aux_data[i].pad_note);
+		aux_data[i].pad_note = NULL;
 	}
 }
 
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 5c0973e2e241..657f17f2aaab 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -367,44 +367,55 @@ void bpf_pad_plans_free(struct bpf_insn_aux_data *aux)
 /* A pass or a path-sensitive run begins */
 void bpf_pads_new_round(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	int i;
 
 	env->pads_late = false;
-	for (i = 0; i < env->prog->len; i++)
-		bpf_pad_plans_free(&env->insn_aux_data[i]);
+	for (i = 0; i < env->prog->len; i++, aux++) {
+		bpf_pad_plans_free(aux);
+		kfree(aux->pad_note);
+		aux->pad_note = NULL;
+	}
 }
 
 /*
- * The plans are what a pass found, like the fixups of the insns, and a pass that is kept can
- * become the result when a later one has an error. So the plans move with the snapshot of the
- * pass, see copy_snapshot(): to @plans, which has an entry per insn, if @save, else back from
- * there. What was at the destination is freed, and the source has no plans after that.
+ * The records and the notes are results of a pass, so they move with the snapshot of the pass, see
+ * copy_snapshot(): to @moved, which has an element per insn, if @save, and back otherwise. What was
+ * at the destination is freed.
  */
-void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pad_plan **plans, bool save)
+void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, bool save)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	int i;
 
-	for (i = 0; i < env->prog->len; i++, aux++) {
+	for (i = 0; i < env->prog->len; i++, aux++, moved++) {
 		if (save) {
-			free_plans(plans[i]);
-			plans[i] = aux->pad_plans;
+			free_plans(moved->plans);
+			kfree(moved->note);
+			moved->plans = aux->pad_plans;
+			moved->note = aux->pad_note;
 			aux->pad_plans = NULL;
+			aux->pad_note = NULL;
 		} else {
 			free_plans(aux->pad_plans);
-			aux->pad_plans = plans[i];
-			plans[i] = NULL;
+			kfree(aux->pad_note);
+			aux->pad_plans = moved->plans;
+			aux->pad_note = moved->note;
+			moved->plans = NULL;
+			moved->note = NULL;
 		}
 	}
 }
 
-/* The snapshot that has @plans of @cnt insns is freed */
-void bpf_pads_free_moved(struct bpf_pad_plan **plans, u32 cnt)
+/* The snapshot that has @moved of @cnt insns is freed */
+void bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt)
 {
 	u32 i;
 
-	for (i = 0; i < cnt; i++)
-		free_plans(plans[i]);
+	for (i = 0; i < cnt; i++) {
+		free_plans(moved[i].plans);
+		kfree(moved[i].note);
+	}
 }
 
 /* How many sections of @class the current frame of @st has entered and not left */
@@ -1144,6 +1155,278 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 	return plan;
 }
 
+static int class_group(int class)
+{
+	if (class < BPF_PAD_NR_SECTIONS)
+		return class;
+	return class < BPF_PAD_REF ? BPF_PAD_GROUP_LOCKS : BPF_PAD_GROUP_REFS;
+}
+
+/* Returns how many of refs[@from] to refs[@to - 1] of @st are of @group */
+static int count_refs(const struct bpf_verifier_state *st, int from, int to, int group)
+{
+	int i, n = 0;
+
+	for (i = from; i < to; i++)
+		n += class_group(ref_class(&st->refs[i])) == group;
+	return n;
+}
+
+/* Returns the note of the insn, which is allocated if there is none, or NULL */
+static struct bpf_pad_note *pad_note_get(struct bpf_verifier_env *env, int insn_idx)
+{
+	struct bpf_insn_aux_data *aux = &env->insn_aux_data[insn_idx];
+
+	if (!aux->pad_note)
+		aux->pad_note = kzalloc_obj(*aux->pad_note, BPF_VERIFIER_GFP);
+	return aux->pad_note;
+}
+
+/*
+ * The current insn changes a resource of @group that a caller of its frame holds, and no store in
+ * the caller can follow that. Another frame may hold the same object as well. So no function on the
+ * stack gets hidden slots for @group.
+ */
+void bpf_pad_no_slots(struct bpf_verifier_env *env, enum bpf_pad_group group)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	int f;
+
+	for (f = 0; f <= st->curframe; f++)
+		env->subprog_info[st->frame[f]->subprogno].no_slots |= BIT(group);
+}
+
+/*
+ * Fill @ent with the release of @ref, one of refs[] of @st, through a hidden slot. The slot gets
+ * what is in @reg: the pointer that the release takes, plus a constant. @by_type: no insn of the
+ * function acquired @ref, so its type alone says what releases it. Returns false if nothing does.
+ */
+static bool slot_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
+		     const struct bpf_verifier_state *st, const struct bpf_reference_state *ref,
+		     const struct bpf_reg_state *reg, bool by_type)
+{
+	s64 off = reg->var_off.value;
+	int err = 0;
+
+	if (!tnum_is_const(reg->var_off))
+		return false;
+	memset(ent, 0, sizeof(*ent));
+	ent->ref = -1;
+	ent->class = ref_class(ref);
+	ent->nr_cands[0] = 1;
+	ent->cand[0][0] = (struct bpf_pad_place){ .loc = BPF_PLACE_SPILL, .null = true };
+	if (ent->class == BPF_PAD_RES_LOCK_IRQ)
+		ent->cand[1][ent->nr_cands[1]++] = ent->cand[0][0];
+	if (ent->class != BPF_PAD_REF) {
+		ent->release = release_call(ent->class);
+	} else if (reg->type == PTR_TO_STACK) {
+		err = obj_ent(env, ent, ref, bpf_stack_slot(st->frame[reg->frameno],
+							    -off / BPF_REG_SIZE - 1));
+	} else {
+		ent->cand[0][0].delta = off;
+		err = by_type ? type_release(env, reg, 0, &ent->release) :
+				ref_release(env, ref, reg, false, &ent->release);
+		err = err ?: ent_imm(env, ent, reg);
+		err = err ?: off != (s16)off;
+	}
+	return !err;
+}
+
+/*
+ * Record in @note that the insn at @insn_idx, in @sub, acquires @ent while the frame holds @held of
+ * the same group, with the pointer in R@src. The stores are code, so all states at the insn have to
+ * agree on them, or @sub gets no hidden slots for the group. It gets none for locks either if a
+ * frame can hold two of them at once: slots do not record the order of release.
+ */
+static void note_acquire(struct bpf_verifier_env *env, struct bpf_subprog_info *sub, int insn_idx,
+			 const struct bpf_pad_ent *ent, int src, int held)
+{
+	struct bpf_pad_note *note = pad_note_get(env, insn_idx);
+	int group = class_group(ent->class);
+
+	if (!note) {
+		sub->no_slots |= BIT(group);
+		return;
+	}
+	if (!note->acquires) {
+		note->acquires = true;
+		note->src = src;
+		note->ent = *ent;
+		note->ent.origin = insn_idx;
+	}
+	if (note->src != src || note->ent.class != ent->class || note->ent.rcu != ent->rcu ||
+	    memcmp(&note->ent.release, &ent->release, sizeof(ent->release)) ||
+	    note->ent.obj_type != ent->obj_type ||
+	    note->ent.cand[0][0].delta != ent->cand[0][0].delta ||
+	    held >= BPF_PAD_MAX_ENTS || (held && group == BPF_PAD_GROUP_LOCKS))
+		sub->no_slots |= BIT(group) | BIT(class_group(note->ent.class));
+	else
+		note->held = max_t(int, note->held, held);
+}
+
+/*
+ * The current insn acquired the youngest of refs[]. Record it for the hidden slots. @reg holds the
+ * pointer that the release takes: R0, or the argument with the address of the lock or of the object
+ * in the stack. The function gets no slots for the group if the argument is in the stack, if the
+ * reference was made from another one, which has to be released after it, or if the insn calls
+ * bpf_map_lookup_elem(), which acquires only if the map has sockets.
+ */
+void bpf_pad_note_acquire(struct bpf_verifier_env *env, const struct bpf_reg_state *reg)
+{
+	const struct bpf_insn *insn = &env->prog->insnsi[env->insn_idx];
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	const struct bpf_reference_state *ref = &st->refs[st->acquired_refs - 1];
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
+	int group = class_group(ref_class(ref));
+	struct bpf_pad_ent ent;
+
+	if (reg < &frame->regs[BPF_REG_0] || reg > &frame->regs[BPF_REG_5] ||
+	    (ref->type == REF_TYPE_PTR && ref->parent_id) ||
+	    (bpf_helper_call(insn) && insn->imm == BPF_FUNC_map_lookup_elem) ||
+	    !slot_ent(env, &ent, st, ref, reg, false) ||
+	    !can_release_under_lock(env, st, frame, &ent))
+		sub->no_slots |= BIT(group);
+	else
+		note_acquire(env, sub, env->insn_idx, &ent, reg - frame->regs,
+			     count_refs(st, frame->entry_refs, st->acquired_refs - 1, group));
+}
+
+/* If @ref is an object in the stack: its first slot, with its address in *@addr. Else NULL. */
+static const struct bpf_stack_state *find_obj(const struct bpf_verifier_state *st,
+					      const struct bpf_reference_state *ref,
+					      struct bpf_reg_state *addr)
+{
+	int f, i;
+
+	for (f = st->curframe; f >= 0 && !(ref->type & REF_TYPE_LOCK_MASK); f--) {
+		for (i = 0; i < bpf_stack_nr_slots(st->frame[f]); i++) {
+			if (!slot_is_obj(st->frame[f], i, ref))
+				continue;
+			*addr = st->frame[f]->regs[BPF_REG_FP];
+			addr->var_off = tnum_const(-(i + 1) * BPF_REG_SIZE);
+			return bpf_stack_slot(st->frame[f], i);
+		}
+	}
+	return NULL;
+}
+
+/* Record that the current insn releases a resource of @group whose pointer is R@reg - @delta */
+static void note_release(struct bpf_verifier_env *env, struct bpf_subprog_info *sub, int group,
+			 int reg, int delta)
+{
+	struct bpf_pad_note *note = pad_note_get(env, env->insn_idx);
+
+	if (!note) {
+		sub->no_slots |= BIT(group);
+		return;
+	}
+	if (!note->releases) {
+		note->releases = true;
+		note->group = group;
+		note->reg = reg;
+		note->delta = delta;
+	}
+	if (note->group != group || note->reg != reg || note->delta != delta)
+		sub->no_slots |= BIT(group) | BIT(note->group);
+}
+
+/*
+ * The current insn releases refs[@idx] of the current state. The slot that has the handle is found
+ * at run time, by the register among R1-R5 that has it too. A register that the insn does not
+ * read may have anything in a state that was not looked at.
+ */
+void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	const struct bpf_reference_state *ref = &st->refs[idx];
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
+	int r, nr = 0, group = class_group(ref_class(ref));
+	const struct bpf_stack_state *obj;
+	struct bpf_pad_place place = {};
+	struct bpf_reg_state addr;
+
+	if (env->pad_releases)
+		return;
+	if (idx < frame->entry_refs) {
+		bpf_pad_no_slots(env, group);
+		return;
+	}
+	obj = find_obj(st, ref, &addr);
+	/* irq flags that a lock saved are the second word of its slot */
+	if (ref->type == REF_TYPE_IRQ && obj && obj->spilled_ptr.irq.kfunc_class == IRQ_LOCK_KFUNC)
+		return;
+	for (r = BPF_REG_1; r <= BPF_REG_5 && !nr; r++)
+		if (env->insn_aux_data[env->insn_idx].live_regs_before & BIT(r))
+			add_cand(&place, &nr, &frame->regs[r], ref, obj ? &addr : NULL,
+				 BPF_PLACE_REG, r);
+	if (!nr || place.delta != (s16)place.delta)
+		sub->no_slots |= BIT(group);
+	else
+		note_release(env, sub, group, place.at, place.delta);
+}
+
+/* The current insn enters a section of @class, or leaves one. It has not changed the state yet. */
+void bpf_pad_note_section(struct bpf_verifier_env *env, enum bpf_pad_class class, bool enter)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	struct bpf_subprog_info *sub = &env->subprog_info[st->frame[st->curframe]->subprogno];
+	struct bpf_pad_ent ent = {
+		.ref = -1,
+		.class = class,
+		.release = release_call(class),
+		.nr_cands[0] = 1,
+		.cand[0][0] = { .loc = BPF_PLACE_SPILL, .null = true },
+	};
+
+	if (enter)
+		note_acquire(env, sub, env->insn_idx, &ent, 0, frame_sections(st, class));
+	else if (frame_sections(st, class))
+		note_release(env, sub, class, 0, 0);
+	else
+		bpf_pad_no_slots(env, class_group(class));
+}
+
+/*
+ * The current frame of @st returns to the call at @call_idx in @caller, with what it acquired and
+ * did not release. @plain: with exit, and it is no callback.
+ * One pointer that is in R0 is what a kfunc returns: the call acquires it. What releases it follows
+ * from its type: states with the same pointer from different insns are the same to the main pass.
+ * The store after the call takes R0 as it is, so it has to be 0 when nothing comes with it.
+ * Nothing else has a store: it goes past the store if the frame unwinds.
+ */
+void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+			 const struct bpf_func_state *caller, int call_idx, bool plain)
+{
+	const struct bpf_func_state *callee = st->frame[st->curframe];
+	const struct bpf_reference_state *ref = &st->refs[callee->entry_refs];
+	struct bpf_subprog_info *sub = &env->subprog_info[caller->subprogno];
+	struct bpf_insn_aux_data *aux = &env->insn_aux_data[call_idx];
+	const struct bpf_reg_state *r0 = &callee->regs[BPF_REG_0];
+	int i, nr = st->acquired_refs - callee->entry_refs, in_r0 = 0;
+	struct bpf_pad_place place;
+	struct bpf_pad_ent ent;
+
+	for (i = 0; i < BPF_PAD_NR_SECTIONS; i++)
+		if (frame_sections(st, i))
+			sub->no_slots |= BIT(i);
+	if (plain && nr == 1 && ref->type == REF_TYPE_PTR && !ref->parent_id)
+		add_ref_cand(&place, &in_r0, r0, ref, BPF_PLACE_REG, BPF_REG_0);
+	if (in_r0 && slot_ent(env, &ent, st, ref, r0, true) &&
+	    can_release_under_lock(env, st, caller, &ent)) {
+		note_acquire(env, sub, call_idx, &ent, BPF_REG_0,
+			     count_refs(st, caller->entry_refs, callee->entry_refs,
+					BPF_PAD_GROUP_REFS));
+	} else {
+		for (i = 0; i < nr; i++)
+			sub->no_slots |= BIT(class_group(ref_class(&ref[i])));
+		aux->call_brings_nothing |= plain && !reg_is_null(r0);
+	}
+	if (aux->call_brings_nothing && aux->pad_note && aux->pad_note->acquires)
+		sub->no_slots |= BIT(BPF_PAD_GROUP_REFS);
+}
+
 /* Does the pad test the location of @ent for 0 before the release? */
 static bool ent_is_tested(const struct bpf_pad_ent *ent)
 {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 5636d74dbe0d..bca2afd20ef5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -208,7 +208,8 @@ struct bpf_verifier_stack_elem {
 #define BPF_PRIV_STACK_MIN_SIZE		64
 
 static int acquire_reference(struct bpf_verifier_env *env, int insn_idx, int parent_id);
-static int release_reference_nomark(struct bpf_verifier_state *state, int id);
+static int __release_reference_nomark(struct bpf_verifier_state *state, int id);
+static int release_reference_nomark(struct bpf_verifier_env *env, int id);
 static int release_reference(struct bpf_verifier_env *env, int id);
 static int invalidate_reference(struct bpf_verifier_env *env, int id);
 static u32 reg_lifetime_id(struct bpf_verifier_env *env,
@@ -819,6 +820,12 @@ static int mark_stack_slots_dynptr(struct bpf_verifier_env *env, struct bpf_reg_
 	mark_dynptr_stack_regs(env, &bpf_stack_slot(state, spi)->spilled_ptr,
 			       &bpf_stack_slot(state, spi - 1)->spilled_ptr, type, parent_id);
 
+	/* Either a dynptr or its clone releases their reference, so no hidden slot can track it. */
+	if (dynptr_type_referenced(type) && dynptr->type != BPF_DYNPTR_TYPE_INVALID)
+		bpf_pad_no_slots(env, BPF_PAD_GROUP_REFS);
+	else if (dynptr_type_referenced(type))
+		bpf_pad_note_acquire(env, reg);
+
 	return 0;
 }
 
@@ -1082,6 +1089,7 @@ static int mark_stack_slots_iter(struct bpf_verifier_env *env,
 
 		mark_stack_slot_scratched(env, spi - i);
 	}
+	bpf_pad_note_acquire(env, reg);
 
 	return 0;
 }
@@ -1215,6 +1223,9 @@ static int mark_stack_slot_irq_flag(struct bpf_verifier_env *env,
 		slot->slot_type[i] = STACK_IRQ_FLAG;
 
 	mark_stack_slot_scratched(env, spi);
+	/* Irq flags that bpf_res_spin_lock_irqsave() saves are recorded with the lock. */
+	if (kfunc_class == IRQ_NATIVE_KFUNC)
+		bpf_pad_note_acquire(env, reg);
 	return 0;
 }
 
@@ -1684,6 +1695,7 @@ static int release_lock_state(struct bpf_verifier_env *env, int type, int id, vo
 	for (i = 0; i < state->acquired_refs; i++) {
 		if (state->refs[i].type == type && state->refs[i].id == id &&
 		    state->refs[i].ptr == ptr) {
+			bpf_pad_note_release(env, i);
 			release_reference_state(state, i);
 			state->active_locks--;
 			/* Reassign active lock (id, ptr). */
@@ -1714,6 +1726,7 @@ static int release_irq_state(struct bpf_verifier_env *env, int id)
 		if (state->refs[i].type != REF_TYPE_IRQ)
 			continue;
 		if (state->refs[i].id == id) {
+			bpf_pad_note_release(env, i);
 			release_reference_state(state, i);
 			state->active_irq_id = prev_id;
 			bpf_diag_record_context(env, env->insn_idx, BPF_DIAG_CONTEXT_IRQ,
@@ -8505,6 +8518,7 @@ static int process_spin_lock(struct bpf_verifier_env *env, struct bpf_reg_state
 			verbose(env, "Failed to acquire lock state\n");
 			return err;
 		}
+		bpf_pad_note_acquire(env, reg);
 	} else {
 		void *ptr;
 		int type;
@@ -11123,7 +11137,7 @@ static void mark_pkt_end(struct bpf_verifier_state *vstate, int regn, bool range
 		reg->range = AT_PKT_END;
 }
 
-static int release_reference_nomark(struct bpf_verifier_state *state, int id)
+static int __release_reference_nomark(struct bpf_verifier_state *state, int id)
 {
 	int i;
 
@@ -11138,6 +11152,18 @@ static int release_reference_nomark(struct bpf_verifier_state *state, int id)
 	return -EINVAL;
 }
 
+/* The current insn releases the reference @id. Record that for the hidden slots, then drop it. */
+static int release_reference_nomark(struct bpf_verifier_env *env, int id)
+{
+	struct bpf_verifier_state *state = env->cur_state;
+	int i;
+
+	for (i = 0; i < state->acquired_refs; i++)
+		if (state->refs[i].type == REF_TYPE_PTR && state->refs[i].id == id)
+			bpf_pad_note_release(env, i);
+	return __release_reference_nomark(state, id);
+}
+
 static int idstack_push(struct bpf_idmap *idmap, u32 id)
 {
 	int i;
@@ -11234,7 +11260,7 @@ static int invalidate_reference(struct bpf_verifier_env *env, int id)
 static int release_reference(struct bpf_verifier_env *env, int id)
 {
 	if (find_reference_state(env->cur_state, id))
-		WARN_ON_ONCE(release_reference_nomark(env->cur_state, id));
+		WARN_ON_ONCE(release_reference_nomark(env, id));
 
 	return invalidate_reference(env, id);
 }
@@ -11278,7 +11304,7 @@ static int ref_convert_alloc_rcu_protected(struct bpf_verifier_env *env, u32 id)
 	struct bpf_reg_state *reg;
 	int err;
 
-	err = release_reference_nomark(env->cur_state, id);
+	err = release_reference_nomark(env, id);
 	if (err)
 		return err;
 
@@ -11944,6 +11970,7 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 		return BPF_EXIT_NEEDS_CALLER;
 	}
 
+	bpf_pad_note_return(env, exit, frame, call_idx, !exit->unwound);
 	for (i = 0; i < CALLER_SAVED_REGS; i++)
 		bpf_mark_reg_not_init(env, &frame->regs[caller_saved[i]]);
 	for (i = 0; i < frame->out_stack_arg_cnt; i++)
@@ -12659,6 +12686,8 @@ static int prepare_func_exit(struct bpf_verifier_env *env, int *insn_idx)
 			return err;
 		state->unwound = callee->in_callback_fn ? BPF_UNWOUND_CB : BPF_UNWOUND;
 	}
+	bpf_pad_note_return(env, state, caller, callee->callsite,
+			    !unwinds && !callee->in_callback_fn);
 	if (callee->in_callback_fn && !unwinds) {
 		/* the helper continues after the barrier of its call */
 		if (state->speculative)
@@ -13633,6 +13662,7 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 			return id;
 
 		regs[BPF_REG_0].id = id;
+		bpf_pad_note_acquire(env, &regs[BPF_REG_0]);
 	}
 
 	if (func_id == BPF_FUNC_dynptr_data)
@@ -15083,7 +15113,7 @@ static void ref_convert_owning_non_owning(struct bpf_verifier_env *env, u32 id)
 	struct bpf_reg_state *reg;
 	int err;
 
-	err = release_reference_nomark(env->cur_state, id);
+	err = release_reference_nomark(env, id);
 	WARN_ON_ONCE(err);
 
 	bpf_for_each_reg_in_vstate(env->cur_state, unused, reg, ({
@@ -16248,6 +16278,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	preempt_enable = is_kfunc_bpf_preempt_enable(&meta);
 
 	if (rcu_lock) {
+		bpf_pad_note_section(env, BPF_PAD_RCU, true);
 		env->cur_state->active_rcu_locks++;
 		bpf_diag_record_context(env, insn_idx, BPF_DIAG_CONTEXT_RCU, true,
 					env->cur_state->active_rcu_locks);
@@ -16259,6 +16290,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 				"Remove the extra bpf_rcu_read_unlock() call, or ensure this path first enters an RCU read lock region.");
 			return -EINVAL;
 		}
+		bpf_pad_note_section(env, BPF_PAD_RCU, false);
 		env->cur_state->active_rcu_locks--;
 		release_context_state(env->cur_state);
 		bpf_diag_record_context(env, insn_idx, BPF_DIAG_CONTEXT_RCU, false,
@@ -16266,6 +16298,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		if (!in_rcu_cs(env))
 			invalidate_rcu_protected_refs(env);
 	} else if (preempt_disable) {
+		bpf_pad_note_section(env, BPF_PAD_PREEMPT, true);
 		env->cur_state->active_preempt_locks++;
 		bpf_diag_record_context(env, insn_idx, BPF_DIAG_CONTEXT_PREEMPT, true,
 					env->cur_state->active_preempt_locks);
@@ -16277,6 +16310,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 				"Remove the extra bpf_preempt_enable() call, or ensure this path first disables preemption.");
 			return -EINVAL;
 		}
+		bpf_pad_note_section(env, BPF_PAD_PREEMPT, false);
 		env->cur_state->active_preempt_locks--;
 		release_context_state(env->cur_state);
 		bpf_diag_record_context(env, insn_idx, BPF_DIAG_CONTEXT_PREEMPT, false,
@@ -16556,6 +16590,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			if (id < 0)
 				return id;
 			regs[BPF_REG_0].id = id;
+			bpf_pad_note_acquire(env, &regs[BPF_REG_0]);
 		} else if (is_rbtree_node_type(ptr_type) || is_list_node_type(ptr_type)) {
 			ref_set_non_owning(env, &regs[BPF_REG_0]);
 		}
@@ -19319,7 +19354,7 @@ static void mark_ptr_or_null_regs(struct bpf_verifier_state *vstate, u32 regno,
 		 * No one could have freed the reference state before
 		 * doing the NULL check.
 		 */
-		WARN_ON_ONCE(release_reference_nomark(vstate, id));
+		WARN_ON_ONCE(__release_reference_nomark(vstate, id));
 
 	bpf_for_each_reg_in_vstate(vstate, state, reg, ({
 		mark_ptr_or_null_reg(state, reg, id, is_null);
@@ -21810,6 +21845,8 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 	struct bpf_reference_state *ref;
 	int id, err;
 
+	/* The landing pad releases them, not an insn: nothing is recorded for the hidden slots. */
+	env->pad_releases = true;
 	while (st->acquired_refs > frame->entry_refs) {
 		ref = &st->refs[st->acquired_refs - 1];
 		id = ref->id;
@@ -21823,6 +21860,7 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 			return -EFAULT;
 		unmark_stack_obj(env, id);
 	}
+	env->pad_releases = false;
 	/* A lock is gone, or an object was freed under the lock of a caller who may point to it. */
 	if (st->acquired_refs != refs)
 		invalidate_non_owning_refs(env);
@@ -23806,8 +23844,11 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 				goto out;
 
 			aux->ctx_arg_info[i].ref_arg = ret ? i + 1 : 0;
-			if (ret)
+			if (ret) {
 				state->refs[state->acquired_refs - 1].ctx_arg = i + 1;
+				/* No insn acquires a __ref argument: no store fills a slot. */
+				bpf_pad_no_slots(env, BPF_PAD_GROUP_REFS);
+			}
 		}
 	}
 
@@ -23927,7 +23968,7 @@ struct bpf_snapshot {
 	struct bpf_env_per_pass env;
 	struct bpf_prog_aux aux;
 	struct bpf_insn_fixups *insns;
-	struct bpf_pad_plan **plans;	/* per insn, see bpf_pads_move() */
+	struct bpf_pads_moved *pads;	/* per insn, see bpf_pads_move() */
 	struct bpf_subprog_info *subprogs;
 	struct bpf_func_info_aux *funcs;
 	struct bpf_prog prog;
@@ -23959,7 +24000,7 @@ static void copy_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *sna
 	COPY_AUX(kprobe_write_ctx);
 	for (i = 0; i < env->prog->len; i++)
 		COPY(snapshot->insns[i], env->insn_aux_data[i].fixups);
-	bpf_pads_move(env, snapshot->plans, save);
+	bpf_pads_move(env, snapshot->pads, save);
 	for (i = 0, sub = env->subprog_info; i < env->subprog_cnt; i++, sub++) {
 		/* the sum over all passes */
 		snapshot->subprogs[i].insns_total = sub->insns_total;
@@ -23977,21 +24018,21 @@ static struct bpf_snapshot *save_snapshot(struct bpf_verifier_env *env,
 					  struct bpf_snapshot *snapshot)
 {
 	size_t insns = array_size(env->prog->len, sizeof(*snapshot->insns));
-	size_t plans = array_size(env->prog->len, sizeof(*snapshot->plans));
+	size_t pads = array_size(env->prog->len, sizeof(*snapshot->pads));
 	size_t subprogs = env->subprog_cnt * sizeof(*snapshot->subprogs);
 
 	if (!snapshot) {
 		snapshot = kvmalloc(size_add(sizeof(*snapshot) + subprogs +
 					     env->prog->aux->func_info_cnt *
-					     sizeof(*snapshot->funcs), size_add(insns, plans)),
+					     sizeof(*snapshot->funcs), size_add(insns, pads)),
 				    BPF_VERIFIER_GFP);
 		if (!snapshot)
 			return NULL;
-		env->mem += insns + plans + subprogs;
+		env->mem += insns + pads + subprogs;
 		snapshot->insns = (void *)(snapshot + 1);
-		snapshot->plans = (void *)snapshot->insns + insns;
-		memset(snapshot->plans, 0, plans);
-		snapshot->subprogs = (void *)snapshot->plans + plans;
+		snapshot->pads = (void *)snapshot->insns + insns;
+		memset(snapshot->pads, 0, pads);
+		snapshot->subprogs = (void *)snapshot->pads + pads;
 		snapshot->funcs = (void *)snapshot->subprogs + subprogs;
 	}
 	copy_snapshot(env, snapshot, true);
@@ -24002,7 +24043,7 @@ static void free_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *sna
 {
 	if (!snapshot)
 		return;
-	bpf_pads_free_moved(snapshot->plans, env->prog->len);
+	bpf_pads_free_moved(snapshot->pads, env->prog->len);
 	kvfree(snapshot);
 }
 
-- 
2.53.1-Meta

