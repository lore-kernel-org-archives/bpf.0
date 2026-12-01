Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100045;
	b=bz3DLHpY4edBwLko2Wkb9Wn2gcOc9PaMUmN2SpB4raF4Cy1Adv8orMpw9UtL9FZSd4PD
	 Kmjz1fsMcTQVNqDgT8bjZFR/gRkF4q0ezg+JDoHs67L9MXgrJdZI+GKpcqUrqB6xOTtp0
	 cgiq8fN2dCON6iPM7ZjiRZA3f5igfparNBwK0MWIVvC41fPMPjHLBlXF2EHCeZD8k4OEz
	 HJDwT2bRX+bjA+DsbgCNP7E6ZPc3CBBJkvDDp68ARJLx4jlRpQaq1VaaI+OJ7L0MXXX2J
	 +ux8/j6h2FoEjetD0UopXpJyebJkVyXHQSWFt8znxqM5ruq7PrDShHhP59Y9+eAh9sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=NWfIfyeTHUtoDJBXCKhMoLav/Y/oEtWFEgSVI2csyLk=;
	b=Nf4YUJ/mcthWQSIrGkcNTfq78K6l3scUQwCiW8rbYa28YHod623IJLIHnELQhF2Vq8ds
	 vZy/ZL0V4VBCnOhd3Uh9ZLQjAFAFaQMF46A07xpb3zA2iLNNqBQTHajRN8j9J48Y05rma
	 ovd2LhiyXUqTrunMj6j44TurviyUmWo2I4e/qZKop5Okdi5U+dNqkr6WgezoffB9rZekZ
	 pi3+bCFsCq49cilQMe0xOamtMwnH8NwMS0hHD/BweQEAoPK1F08cK2MIgPhgvAZU6n03T
	 Xy5DrtkXERfgtTRIAW0YX9clacJzRbAvWidAEl5zn6CryZYzCc71QskoA7Rj1wgP4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcAmCl6d;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA714606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA714606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcAmCl6d
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f8b7b943so4065008a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100043; x=1796704843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWfIfyeTHUtoDJBXCKhMoLav/Y/oEtWFEgSVI2csyLk=;
        b=JcAmCl6dWRzr0hoh3PyYGVPwxfeZAcM5PT7xCAcbiTUTFd+YeRK16JE7YUWuSuupAK
         g96E5lTqRTiNOaPWs+3CP0RuyNjLIvknBghT/W425X3+e0cZjm+QheAbkNfMDl2GNKGt
         NI++FRqnh2eaza2bUTjeEz5NnwZg8HvoBWZeg4tSjDRalNmBb71gBiaO3pMXkIS5Capq
         hm8iNMDNY2Oe5EiS4fm5IfMxqRb/Ryqbcm0OL4yTFRciLHVHbPvyINcS1P8dNJnxhIRd
         5l2wgq/Cw/QHNq8yeR3UkmsuOrjhUR8e80+w74TrAdVvw3rYkqWnWg1wiETyey4ucMQJ
         Ra3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100043; x=1796704843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NWfIfyeTHUtoDJBXCKhMoLav/Y/oEtWFEgSVI2csyLk=;
        b=esV5y53kNmyqwStHI8EkTRLipFbx7eFCn/SvIASqgHI43o1ascVuJLikmbASIqXg5+
         oGGhlZIXx02S8U0VVEmoV9iI7cSSqJjXLgE8bYzGE2xbR/CLQxW37NqaGK1c9ea+mcJH
         wFmVCeYSerNSqrqQmTnrWy7C5sTBAQrs2mTH+29B3W8vdelIkXTAoRxUZXAZWYmLxZXM
         tf4ClVdCQfkzaq1HpsjSRL84/cmda2xfETiCkgugnNQ8jlTogcig/OEBPLOEZp3By6IJ
         DELRlcEHu7zseQNOJEFlAm7HCp7VtixeAI5FTUwmxhTBlHivimIcwnfwM/HyaAUFxaor
         mEcg==
X-Gm-Message-State: APuU4Z+VOij084rFJP3h7677xgYo6K7dKu+8iW6N+4Moqf6HyQMiV8qc
	Qc/wX+LwZmCiG2DaGEbQaBIetAbOb4aBaoqVQ71IfiwCiLbrx7w9n80VxefYadmFuFk=
X-Gm-Gg: AZFdTZfWy4vN4VIW54VqiKYkNS5S6Hh1LLOXdEwxkbZoniZouDSZbJ9/B9ncwbYesBx
	rCt4gzEaYcE7PjMeCb6BmRqDoq+KMRH34YbXlsTUfxcTxKCzJqdX6ve/lIhh3I+c9BWl9luOhj8
	Fvn/NeAce7wob8Gh+iKuHNtwzEW/F/R8fsbCr7RDzNH6+qn+cwqiqGw3GLJcYQFm97K8chy12k7
	c7tlpUECEEDYrTGevR/gV+J6EntD0ZYfb5A8BUwj9Gd3+GYnXKZFbIg/O/CJGsYRKLVXeKRdgk7
	nX8iIyhuZGvmf8GfwycQTYGu1dXqfKpvQlfVLzkBaUe745JBi9c3WjqyWgM/4WvErUQsfX3LojA
	LCFRsy4jvJlCxfAuHUhzd+YxoASYfmj2uHM9EWj4hGKH3neWa0NdAvGK6ECe8G3cYH62uRIQEGq
	LvOJxOOKWiq0o/gbhpE53nY5Z96kyr3vJQoOuhj7xi+GB1YXOoizD9SJXTZWAtXr/H/efYszwin
	65LV4XRIQslJtANSjXVjLDL3NmdwipB2S9TC7ybmU7a5CwuJZ6XtnZjZxB2FzG5ijxNsuY5H7PW
	KtIHmtbJbWGg6r+yviRqFrROJC5VEucwCONDXohbiAmc1r/3jB3WeNntlLydP/qzNYWCpSfpmSI
	NsGbMDrasp6oX/T3PaRR2BMxGcUSDULzLcaHA
X-Received: by 2002:a05:6830:6ee6:b0:863:acd7:a769 with SMTP id 46e09a7af769-863acd7b03cmr8176333a34.24.1796100042303;
        Mon, 30 Nov 2026 20:40:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:43::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f784fsm25337523a34.16.2026.11.30.20.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:40 -0800 (PST)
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
Subject: [PATCH bpf-next v1 15/73] bpf: Add unwind_goto after calls of subprogs
Date: Tue,  1 Dec 2026 05:38:42 +0100
Message-ID: <41bf0d2933ec449a5c55a45416f89680de6dab1f.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=60445; i=memxor@gmail.com; h=from:subject:message-id; bh=DhkFsARn04zZBYY6pwX7dmWYWXMcnI2yQPmIdBTLmCk=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4591eTPOwp18jb+N3nPYOfUKS88U/7jxL7GEs51l09t bl3fUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlcWsTIcPgr5/efKpJ7EtMirpr+Cf 5+16X4rtDkm78mycfu4+Ypv8bI8Eu/pjpL+v7V3cZ7Xto7PHr9xciPfZVRRmBOkb6oi4AUOwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a subprog can leave with unwind_exit only if the program has an
unwind_goto after every call of it. A program in plain C has none, so the
kernel cannot cancel it inside a subprog. A may_goto that the verifier
adds to a loop of a subprog leaves the loop, and the stack check of a
recursive subprog returns 0 to a caller that continues:

  static long wait(void)
  {
          do { p = bpf_map_lookup_elem(&map, &key); } while (!p);
          return *p;      <- R0 invalid mem access 'map_value_or_null'
  }

Add the unwind_goto that is missing, and a landing pad for the caller. The
pad of the callee leaves with unwind_exit, and the unwind_goto after the
call takes the cancellation to the pad of the caller. '+' marks what the
verifier adds:

    wait:                           main:
      1: ...                             call bpf_rcu_read_lock
  +      may_goto pad ------.            call wait
         if r0 == 0 goto 1b | .-> +      unwind_goto pad -----------.
         ...                | |          ...                        |
         exit               | |          exit                       |
  + pad: r0 = 0 <-----------' |   + pad: call bpf_rcu_read_unlock <-'
  +      unwind_exit ---------'   +      r0 = 0; exit

A call is a third kind of site. In the main pass, a state that comes back
from a call or a callx with unwind_exit and finds no unwind_goto after the
call is treated like a state at a may_goto. The verifier records what the
caller holds and releases it in the state, and the state leaves the frame
of the caller in turn. The pad of a call runs after the call, so its
locations are what is live at the next insn: R6-R9 and the stack. A call
that has an unwind_goto of the program keeps it, and the state goes to the
program's landing pad.

Every static subprog that the program calls can now leave with
unwind_exit, where the JIT supports unwinding and the program is loaded
with CAP_PERFMON. The main pass takes more edges of may_goto than the
program has in the end, because a loop that turns out to have a trip count
gets no may_goto. So bpf_insert_sites() first finds the subprogs in which
the program can still be cancelled. Only they get unwind_exit, and only
their calls get an unwind_goto and a landing pad.

A caller cannot continue after a call whose callee was cancelled. If the
kernel cannot cancel the caller at the call, the program is rejected with
"landing pad of call at 5: conflict: the frame cannot unwind". That is the
case when:

- the frame holds a reference. No landing pad releases one yet;
- the frame belongs to a callback of a helper, or to a function that such
  a callback calls and that has no unwind_exit of its own. The verifier
  adds no unwind_goto after the call of a helper yet, so there a may_goto
  still leaves the loop;
- the frame belongs to a global subprog that has no unwind_exit of its
  own. A later patch lifts this;
- the function has neither an exit insn nor a call of bpf_throw().

What changes for programs that load today:

- When a loop has run too long in a static subprog, or a recursion is too
  deep, the program ends with the value of its program type. Until now
  the subprog left its loop or returned 0, and the caller continued with
  a result that nobody computed.
- Only fentry can attach to a subprog that can unwind. That now holds for
  each subprog in which the program can be cancelled, and for its callers.
- A subprog with unwind_exit of its own that is called without
  unwind_goto was an error. Now the verifier adds the unwind_goto, and
  the unwinding goes through the pad of the caller like a cancellation.
- A recursive function that leaves a section of its caller and enters one
  of its own is rejected: the pad of the call cannot tell which section
  is held.

Cost on x86-64: unwind_exit is 17 bytes longer than exit. unwind_goto is
12 bytes of exception table and no code, or 9 bytes of code as well where
code follows the native call, as with a private stack.

One test changes in a way that the list above does not explain. recursion
of verifier_barrier.c, a recursive function that is in an RCU section on
some paths only, loaded and is now rejected with "loop at insn 12 acquires
more than it releases". A later patch removes that test.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  33 +-
 kernel/bpf/fixups.c                           | 117 +++-
 kernel/bpf/pads.c                             |  65 ++-
 kernel/bpf/verifier.c                         | 167 ++++--
 .../bpf/progs/verifier_arena_stack.c          |   4 +-
 .../selftests/bpf/progs/verifier_barrier.c    |  15 +-
 .../selftests/bpf/progs/verifier_budget.c     | 550 +-----------------
 .../selftests/bpf/progs/verifier_passes.c     |  14 +-
 .../selftests/bpf/progs/verifier_unwind.c     |  10 +-
 9 files changed, 383 insertions(+), 592 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index d40bd855c539..893125e651d8 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -452,6 +452,8 @@ static inline u64 bpf_xreg(u32 frameno, u32 xregno)
 enum bpf_site_kind {
 	BPF_SITE_GUARD,		/* a may_goto that the verifier adds before the insn */
 	BPF_SITE_RECURSION,	/* the stack check at the first insn of a recursive subprog */
+	/* a call without unwind_goto whose callee left with unwind_exit */
+	BPF_SITE_CALL,
 };
 
 /* The classes of resources that a landing pad releases */
@@ -476,6 +478,7 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_NOT_ALWAYS_HELD,
 	BPF_CONFLICT_NO_PLACE,
 	BPF_CONFLICT_ORDER_DIFFERS,
+	BPF_CONFLICT_CANNOT_UNWIND,
 };
 
 /*
@@ -514,6 +517,9 @@ struct bpf_pad_ent {
 	struct bpf_pad_place cand[BPF_PAD_MAX_ARGS][BPF_PAD_MAX_CANDS];
 };
 
+#define bpf_pad_for_each_callee(plan, s)						\
+	for (u32 __n = 0; __n < (plan)->nr_callees && ((s) = (plan)->callee[__n], true); __n++)
+
 /*
  * The plan of a site: what a frame holds when it leaves there, and so what the landing pad
  * releases. bpf_pad_visit() records each state whose frame leaves at the site. One landing pad
@@ -527,6 +533,9 @@ struct bpf_pad_plan {
 	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
 	u8 nr_ents;
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
+	/* the subprogs that came back to the call with unwind_exit, in ascending order */
+	u32 *callee;
+	u32 nr_callees;
 	/* the pad starts that many insns after the last insn of the subprog, once it is emitted */
 	u32 pad;
 };
@@ -665,6 +674,17 @@ struct bpf_equations {
 	u32 clean_sym_cnt;	/* after the last bpf_equations_clean() */
 };
 
+/* 'unwound' of struct bpf_verifier_state: how the callee left when it did not return */
+enum {
+	/*
+	 * With unwind_exit. The next insn is an unwind_goto, or the verifier adds one before it,
+	 * see check_unwound_arrival().
+	 */
+	BPF_UNWOUND = 1,
+	/* The same out of a callback. The next insn is the call of its helper once more. */
+	BPF_UNWOUND_CB,
+};
+
 struct bpf_verifier_state {
 	struct bpf_equations equations;
 	/* call stack tracking */
@@ -697,8 +717,7 @@ struct bpf_verifier_state {
 	);
 	u32 curframe;
 	bool in_sleepable;
-	/* The callee left with unwind_exit. Next insn is unwind_goto. */
-	bool unwound;
+	u8 unwound;	/* BPF_UNWOUND or BPF_UNWOUND_CB: the callee did not return */
 	/*
 	 * A function that is verified on its own changed packet data. Its callers
 	 * and their packet pointers are not in the state, see bpf_flow_return().
@@ -1312,10 +1331,13 @@ struct bpf_subprog_info {
 	bool loads_pkt_end: 1;
 	/* a call of it was verified on its own: its insns are not in insns_total of the caller */
 	bool on_its_own: 1;
-	/* it can leave with unwind_exit: it has one, or unwind_goto follows every call of it */
+	/*
+	 * It can leave with unwind_exit: the verifier adds the unwind_goto that its calls lack. Not
+	 * if a helper calls it, see subprog_cannot_unwind().
+	 */
 	bool bail_unwinds: 1;
-	/* some call of it is not followed by unwind_goto */
-	bool plain_call: 1;
+	/* it has an unwind_exit, or a state left it with unwind_exit in this pass */
+	bool did_unwind: 1;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
@@ -1991,6 +2013,7 @@ int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
 struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind);
 struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
 				      enum bpf_site_kind kind);
+int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee);
 void bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
 void bpf_pads_new_round(struct bpf_verifier_env *env);
 void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pad_plan **plans, bool save);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 154f9569b132..0614a48b90e5 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -241,7 +241,10 @@ int bpf_patch_list_insert(struct bpf_verifier_env *env, u32 off,
 	return patch_list_insert(env, off, insns, cnt, false);
 }
 
-/* Queue insns to go behind insn 'off', which does not fall through. They are not dead code. */
+/*
+ * Queue insns to go after insn 'off'. They are not dead code, whatever the next insn is: 'off'
+ * falls through or returns to them, or a jump leads to them.
+ */
 int bpf_patch_list_append(struct bpf_verifier_env *env, u32 off,
 			  const struct bpf_insn *insns, u32 cnt)
 {
@@ -600,7 +603,7 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 /*
  * The landing pad of a site in subprog @s. The only exit of a pad is its last insn. Nothing in a
  * pad is hardened against a cpu that mispredicts: only a program that is loaded with CAP_PERFMON
- * gets one, see state_can_unwind().
+ * gets one, see frame_can_unwind().
  * Returns the number of insns, BPF_PAD_MAX_INSNS + 1 at most.
  */
 static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_plan *plan,
@@ -613,11 +616,65 @@ static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_pl
 	return n;
 }
 
-/* Does the site of @plan at an insn with @aux get a landing pad after its subprog? */
-static bool plan_has_pad(const struct bpf_insn_aux_data *aux, const struct bpf_pad_plan *plan)
+static bool guard_leaves_subprog(const struct bpf_insn_aux_data *aux)
+{
+	return aux->loop_guard && aux->guard_unwinds;
+}
+
+/* Does the program leave the frame at the site of @plan, which is at insn @i? */
+static bool site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+{
+	int s;
+
+	switch (plan->kind) {
+	case BPF_SITE_GUARD:
+		return guard_leaves_subprog(&env->insn_aux_data[i]);
+	case BPF_SITE_RECURSION:
+		return bpf_find_containing_subprog(env, i)->recursive;
+	case BPF_SITE_CALL:
+		if (!plan->visited || plan->conflict)
+			return false;
+		bpf_pad_for_each_callee(plan, s)
+			if (env->subprog_info[s].can_unwind)
+				return true;
+	}
+	return false;
+}
+
+/*
+ * The main pass looked at more ways to unwind than the program has in the end: a loop that has a
+ * trip count after all has no may_goto. Find the subprogs that get unwind_exit: those that are
+ * left at a site. A call is a site if it calls one of them.
+ */
+static void mark_subprogs_that_unwind(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_pad_plan *plan;
+	struct bpf_subprog_info *sub;
+	bool changed;
+	int i, s;
+
+	do {
+		changed = false;
+		for (s = 0; s < env->subprog_cnt; s++) {
+			sub = &env->subprog_info[s];
+			if (sub->can_unwind || !sub->bail_unwinds)
+				continue;
+			for (i = sub->start; i < sub[1].start && !sub->can_unwind; i++) {
+				sub->can_unwind = guard_leaves_subprog(&aux[i]);
+				for (plan = aux[i].pad_plans; plan; plan = plan->next)
+					sub->can_unwind |= site_is_used(env, i, plan);
+			}
+			changed |= sub->can_unwind;
+		}
+	} while (changed);
+}
+
+/* Does the site of @plan at insn @i get a landing pad after its subprog? */
+static bool plan_has_pad(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
 	/* bpf_insert_recursion_checks() emits the pad of the check */
-	return plan->kind != BPF_SITE_RECURSION && aux->loop_guard && aux->guard_unwinds;
+	return plan->kind != BPF_SITE_RECURSION && site_is_used(env, i, plan);
 }
 
 /*
@@ -634,13 +691,11 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	struct bpf_pad_plan *plan;
 
 	for (i = env->subprog_info[s].start; i <= last; i++) {
-		if (!aux[i].loop_guard || !aux[i].guard_unwinds)
-			continue;
 		/* no state got there in the pass: the empty plan will do */
-		if (!bpf_pad_plan_get(env, i, BPF_SITE_GUARD))
+		if (guard_leaves_subprog(&aux[i]) && !bpf_pad_plan_get(env, i, BPF_SITE_GUARD))
 			return -ENOMEM;
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
-			if (!plan_has_pad(&aux[i], plan))
+			if (!plan_has_pad(env, i, plan))
 				continue;
 			n = emit_pad(env, s, plan, new, new_aux);
 			for (pad = 0; pad < cnt; pad += len) {
@@ -664,11 +719,45 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	return cnt;
 }
 
+/*
+ * Add unwind_goto after the calls that are sites, see check_unwound_arrival(). Nothing stands
+ * between a call and its unwind_goto, and jumps to the insn that follows the call go past it.
+ * The pads are in the program: a call that has may_goto before it would need two jumps of one
+ * patch, see bpf_patch_list_jump(). @added: how many insns the pads after each subprog have.
+ */
+static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
+{
+	struct bpf_insn unwind_goto = BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_patch_list *pl = &env->patch_list;
+	const struct bpf_subprog_info *sub;
+	const struct bpf_pad_plan *plan;
+	const struct bpf_insn_patch *p;
+	int i, s, err;
+
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++) {
+			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
+			if (!plan || !site_is_used(env, i, plan))
+				continue;
+			/* the insn that follows the call may be dead code, what is appended is not */
+			err = bpf_patch_list_append(env, i, &unwind_goto, 1);
+			if (err)
+				return err;
+			p = &pl->patches[pl->cnt - 1];
+			bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
+					    sub[1].start - added[s] + plan->pad, 0);
+		}
+	}
+	return bpf_patch_list_commit(env);
+}
+
 /*
  * Emit what the main pass decided about the sites: may_goto before the insns that it
- * marked, see check_loop_guard(), and the landing pads. It verified the edge from the insn to
- * where may_goto goes. What a pad does it did to the states that left the frame at the site, see
- * unwind_frame().
+ * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. It verified the
+ * edge from the insn to where may_goto goes. What a pad does it did to the states that left the
+ * frame at the site, see unwind_frame().
  *
  *	may_goto to		or	may_goto pad
  *	insn				insn
@@ -704,6 +793,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 		err = -ENOMEM;
 		goto out;
 	}
+	mark_subprogs_that_unwind(env);
 	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
 		cnt = collect_pads(env, s, new, pad_aux, &pads);
@@ -749,10 +839,11 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 		sub = &env->subprog_info[s];
 		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++)
 			for (plan = aux[i].pad_plans; plan; plan = plan->next)
-				if (plan_has_pad(&aux[i], plan))
+				if (plan_has_pad(env, i, plan))
 					emit_pad(env, s, plan, new,
 						 &aux[sub[1].start - added[s] + plan->pad]);
 	}
+	err = insert_unwind_gotos(env, added);
 out:
 	kvfree(added);
 	kvfree(new);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 1f6b084259fc..1e97448f989f 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -6,6 +6,7 @@
  * SITE is an insn at which that can happen:
  *   - a may_goto that the verifier adds, when the time of the program is up (BPF_SITE_GUARD)
  *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
+ *   - a call whose callee was cancelled (BPF_SITE_CALL)
  * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
  * the site and leaves the frame. Here the loop gets a may_goto, which jumps to the pad when the
  * time is up, and the program ends without reading '*p'. '+' marks what the verifier adds:
@@ -23,8 +24,8 @@
  * The verifier does not verify a landing pad, and no insn stands for it in the main pass:
  *   1. In the main pass, a state that reaches a site is cancelled there. bpf_pad_visit() adds what
  *      its frame holds to the record of the site (struct bpf_pad_plan). unwind_frame() in
- *      verifier.c does to the state what the pad will do, and the state leaves its frame as at an
- *      exit insn.
+ *      verifier.c does to the state what the pad will do, and the state continues in the caller,
+ *      whose call is a site in turn.
  *   2. When a pass ends without an error, bpf_pads_settle() decides for each site whether one
  *      landing pad serves all states that reached it. If none does, that is an error of
  *      the pass, like an insn that the pass could not prove: a later pass that keeps more states
@@ -47,6 +48,22 @@
  *
  * All states at a site have to share a location for each release, and the pad has to know whether
  * the resource is held. Only the program counter tells the pad, so all states have to hold it.
+ *
+ * The frames of a program are cancelled one at a time. The pad of a function that the program calls
+ * ends in unwind_exit. That returns to the unwind_goto after the call, which leads to the pad of
+ * the caller. The verifier adds the unwind_goto, which is an exception table entry and no code:
+ *
+ *       wait:                                   main:
+ *         1: ...                                        call bpf_rcu_read_lock
+ *    +       may_goto pad ------.                       call wait
+ *            if r0 == 0 goto 1b |          .---> +      unwind_goto pad -----------.
+ *            ...                |          |            ...                        |
+ *            exit               |          |            exit                       |
+ *    + pad:  r0 = 0 <-----------'          |     + pad: call bpf_rcu_read_unlock <-'
+ *    +       unwind_exit ------------------'     +      r0 = 0; exit
+ *
+ * The frame that the kernel called leaves with exit, and the program returns the value of the
+ * cancellation: bpf_cancelled_retval(), which goes by the program type.
  */
 #include <linux/bpf.h>
 #include <linux/bpf_verifier.h>
@@ -108,6 +125,35 @@ struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_
 	return NULL;
 }
 
+/* @callee came back to the call of @plan: it takes its place in the list */
+static int plan_add_callee(struct bpf_verifier_env *env, struct bpf_pad_plan *plan, u32 callee)
+{
+	u32 n = plan->nr_callees, mid, lo = 0, hi = n, *list;
+
+	while (lo < hi) {
+		mid = (lo + hi) / 2;
+		if (plan->callee[mid] < callee)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+	if (lo < n && plan->callee[lo] == callee)
+		return 0;
+	/* the list has room for the next power of two */
+	if (!(n & (n - 1))) {
+		list = krealloc_array(plan->callee, n ? 2 * n : 1, sizeof(*list), BPF_VERIFIER_GFP);
+		if (!list)
+			return -ENOMEM;
+		plan->callee = list;
+	}
+	/* callx can have many callees, and each new one moves those above it */
+	bpf_add_cost(env, (n - lo) * sizeof(*list) / 64, BPF_COST_SCAN);
+	memmove(&plan->callee[lo + 1], &plan->callee[lo], (n - lo) * sizeof(*list));
+	plan->callee[lo] = callee;
+	plan->nr_callees++;
+	return 0;
+}
+
 /* Returns the record of the site, which is allocated empty if there is none, or NULL */
 struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
 				      enum bpf_site_kind kind)
@@ -126,6 +172,16 @@ struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx
 	return plan;
 }
 
+/* @callee was left with unwind_exit and comes back to the call at @call_idx, which is a site */
+int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee)
+{
+	struct bpf_pad_plan *plan = bpf_pad_plan_get(env, call_idx, BPF_SITE_CALL);
+
+	if (!plan)
+		return -ENOMEM;
+	return plan_add_callee(env, plan, callee);
+}
+
 static void free_plans(struct bpf_pad_plan *plan)
 {
 	struct bpf_pad_plan *next;
@@ -133,6 +189,7 @@ static void free_plans(struct bpf_pad_plan *plan)
 	for (; plan; plan = next) {
 		next = plan->next;
 		kfree(plan->ents);
+		kfree(plan->callee);
 		kfree(plan);
 	}
 }
@@ -488,6 +545,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	struct bpf_pad_ent new, *ent;
 	int i, arg, pass, pos, err;
 
+	/* the pad of a call runs after it: its locations are what is live at the next insn */
+	insn_idx += plan->kind == BPF_SITE_CALL;
 	for (i = 0; i < plan->nr_ents; i++)
 		plan->ents[i].ref = -1;
 	for (pass = 0; pass < 2; pass++) {
@@ -691,6 +750,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	static const char * const kind[] = {
 		[BPF_SITE_GUARD]		= "may_goto",
 		[BPF_SITE_RECURSION]		= "recursion check",
+		[BPF_SITE_CALL]			= "call",
 	};
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
@@ -699,6 +759,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_CONFLICT_NOT_ALWAYS_HELD]	= "a resource is held on some paths only",
 		[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
 		[BPF_CONFLICT_ORDER_DIFFERS]	= "the order of the releases differs",
+		[BPF_CONFLICT_CANNOT_UNWIND]	= "the frame cannot unwind",
 	};
 	int j;
 
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a1c4415266ed..81086ac450ed 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3362,6 +3362,24 @@ static int record_callx_edge(struct bpf_verifier_env *env, int caller, int calle
 	return 0;
 }
 
+/*
+ * The helper or kfunc at this insn cannot pass on a callback that unwinds, so its callback @subprog
+ * must not leave with unwind_exit or cancel_exit. Mark @subprog 'stuck': its may_goto jumps and its
+ * accesses to arena are skipped. Fails if @subprog already left at a site without such a fallback.
+ */
+static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
+{
+	struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+
+	if (sub->did_unwind) {
+		verbose(env, "callback cannot unwind at insn %d: %s() does\n",
+			env->insn_idx, bpf_subprog_name(env, subprog));
+		return -EINVAL;
+	}
+	sub->bail_unwinds = false;
+	return 0;
+}
+
 /*
  * 'call foo; unwind_goto pad' goes to the pad when foo left with unwind_exit.
  * JITs don't emit a branch for it. unwind_exit finds the pad by its return
@@ -5986,17 +6004,15 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	struct bpf_insn *insn = env->prog->insnsi;
 	int cnt = env->subprog_cnt, i, j, s, err;
 	struct bpf_call_graph cg;
-	bool plain_callx = false;
+	/* the program calls the subprog, or callx may | a helper may | such a subprog gets to it */
+	enum { CALLED = 1, CB = 2, BELOW_CB = 4 };
 
 	/* callx calls node 'cnt', which calls each subprog whose address is taken */
 	err = bpf_call_graph_init(&cg, cnt + 1);
 	for (s = 0; s < cnt; s++) {
 		for (i = si[s].start; i < si[s + 1].start && !err; i++) {
-			if (bpf_is_callx(&insn[i])) {
+			if (bpf_is_callx(&insn[i]))
 				err = bpf_call_graph_add(&cg, s, cnt);
-				if (!bpf_is_unwind_goto(&insn[i + 1]))
-					plain_callx = true;
-			}
 			if (bpf_pseudo_call(&insn[i]) || bpf_pseudo_func(&insn[i])) {
 				j = bpf_find_subprog(env, i + insn[i].imm + 1);
 				if (j < 0)
@@ -6010,16 +6026,15 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 					err = -EINVAL;
 					goto out;
 				}
-				/* the helper that calls a callback doesn't expect it to unwind */
-				if (bpf_pseudo_func(&insn[i]) || !bpf_is_unwind_goto(&insn[i + 1]))
-					si[j].plain_call = true;
 				/*
 				 * The helper that takes a callback calls it, or keeps it: the
 				 * callback that arms itself again doesn't call itself.
 				 */
 				if (bpf_pseudo_call(&insn[i]) ||
-				    !func_is_kept_for_later(env, i, si[s + 1].start))
+				    !func_is_kept_for_later(env, i, si[s + 1].start)) {
 					err = bpf_call_graph_add(&cg, s, j);
+					cg.marks[j] |= bpf_pseudo_call(&insn[i]) ? CALLED : CB;
+				}
 				if (bpf_pseudo_func(&insn[i]))
 					si[j].addr_taken = true;
 			}
@@ -6029,8 +6044,10 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	}
 	for (i = 0; i < env->func_ptr_cnt; i++) {
 		j = bpf_find_subprog(env, env->func_ptrs[i].xlated_off);
-		if (j >= 0)
+		if (j >= 0) {
 			si[j].addr_taken = true;
+			cg.marks[j] |= CALLED;
+		}
 	}
 	for (s = 0; s < cnt && !err; s++)
 		if (si[s].addr_taken)
@@ -6038,21 +6055,27 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	if (err)
 		goto out;
 
+	bpf_call_graph_sort(&cg, 0);
+
+	/* A helper doesn't expect its callback to unwind, so what the callback calls cannot either */
+	for (s = 0; s < cnt; s++)
+		if (cg.marks[s] & CB)
+			cg.marks[s] |= BELOW_CB;
+	bpf_call_graph_mark_callees(&cg, BELOW_CB);
+
 	/*
+	 * What only the kernel calls returns to it: the main prog, the callback of a timer.
 	 * Callers of a global subprog look at can_unwind before the subprog is verified.
-	 * The main prog returns to the kernel.
 	 */
 	for (s = 0; s < cnt; s++) {
-		if (plain_callx && si[s].addr_taken)
-			si[s].plain_call = true;
 		si[s].bail_unwinds = si[s].can_unwind ||
-				     (s && !si[s].plain_call && !bpf_subprog_is_global(env, s) &&
-				      bpf_jit_supports_unwind() &&
-				      !bpf_prog_is_offloaded(env->prog->aux));
+				     (s && !bpf_subprog_is_global(env, s) &&
+				      env->prog->jit_requested && bpf_jit_supports_unwind() &&
+				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
+				      (cg.marks[s] & (CALLED | BELOW_CB)) == CALLED);
+		si[s].did_unwind = si[s].can_unwind;
 	}
 
-	bpf_call_graph_sort(&cg, 0);
-
 	for (s = 0; s < cnt; s++) {
 		if (!bpf_call_graph_recursive(&cg, s))
 			continue;
@@ -11609,6 +11632,12 @@ static int push_callback_call(struct bpf_verifier_env *env, struct bpf_insn *ins
 	err = check_cb_unwind(env, insn, insn_idx, subprog);
 	if (err)
 		return err;
+	/* the helper has no pad, or nothing takes the program from its call to a pad */
+	if (!insn_has_cb_pad(insn) || !bpf_is_unwind_goto(insn + 1)) {
+		err = subprog_cannot_unwind(env, subprog);
+		if (err)
+			return err;
+	}
 
 	/* for callback functions enqueue entry to callback and
 	 * proceed with next instruction within current frame.
@@ -11809,6 +11838,18 @@ static int exit_func_on_its_own(struct bpf_verifier_env *env, int exit_idx)
 	return err ?: PROCESS_BPF_EXIT;
 }
 
+/*
+ * @callee was left with unwind_exit and comes back to the call at @call_idx. From there the program
+ * goes to unwind_goto that follows the call. If it has none the verifier adds it, see
+ * check_unwound_arrival().
+ */
+static int check_unwound_return(struct bpf_verifier_env *env, int call_idx, int callee)
+{
+	if (bpf_is_unwind_goto(&env->prog->insnsi[call_idx + 1]))
+		return 0;
+	return bpf_pad_note_callee(env, call_idx, callee);
+}
+
 static void mark_ptr_or_null_regs(struct bpf_verifier_state *vstate, u32 regno, bool is_null);
 
 static u32 returned_id(u32 id)
@@ -11845,10 +11886,10 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 		env->subprog_info[callee->subprogno].releases_inherited = true;
 		return BPF_EXIT_NEEDS_CALLER;
 	}
-	if (exit->unwound && !bpf_is_unwind_goto(&env->prog->insnsi[call_idx + 1])) {
-		verbose(env, "unwind_exit, but no unwind_goto after the call at insn %d\n",
-			call_idx);
-		return -EINVAL;
+	if (exit->unwound) {
+		err = check_unwound_return(env, call_idx, callee->subprogno);
+		if (err)
+			return err;
 	}
 	caller->unwound = exit->unwound;
 	caller->max_held_cnt = max(caller->max_held_cnt, exit->max_held_cnt);
@@ -12060,10 +12101,9 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		if (env->subprog_info[subprog].can_unwind) {
 			struct bpf_verifier_state *branch;
 
-			if (!bpf_is_unwind_goto(insn + 1)) {
-				verbose(env, "no unwind_goto after the call of %s()\n", sub_name);
-				return -EINVAL;
-			}
+			err = check_unwound_return(env, *insn_idx, subprog);
+			if (err)
+				return err;
 			branch = push_stack(env, *insn_idx + 1, *insn_idx, false);
 			if (IS_ERR(branch))
 				return PTR_ERR(branch);
@@ -12575,12 +12615,10 @@ static int prepare_func_exit(struct bpf_verifier_env *env, int *insn_idx)
 		 * r0 of the callback as it is: the pad gets its state, as the
 		 * pad after a subprog call does.
 		 */
-		if (!bpf_is_unwind_goto(&env->prog->insnsi[callee->callsite + 1])) {
-			verbose(env, "unwind_exit, but no unwind_goto after the call at insn %d\n",
-				callee->callsite);
-			return -EINVAL;
-		}
-		state->unwound = true;
+		err = check_unwound_return(env, callee->callsite, callee->subprogno);
+		if (err)
+			return err;
+		state->unwound = callee->in_callback_fn ? BPF_UNWOUND_CB : BPF_UNWOUND;
 	}
 	if (callee->in_callback_fn && !unwinds) {
 		/* the helper continues after the barrier of its call */
@@ -21487,6 +21525,11 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 	if (infeasible_state_ends(env))
 		return 1;
 
+	/* what comes back from a call with unwind_exit goes to a landing pad, not to the insn */
+	if (env->cur_state->unwound == BPF_UNWOUND &&
+	    !bpf_is_unwind_goto(&env->prog->insnsi[env->insn_idx]))
+		return 0;
+
 	/* The callback came back to the helper that calls it, in the same trip. */
 	if (frame->callback_depth)
 		return enter_callback(env, true, backedge_loop);
@@ -21599,17 +21642,16 @@ static bool frame_holds_resources(const struct bpf_verifier_state *st)
 }
 
 /*
- * A loop or a recursion is out of budget in the current frame of @st. What the
- * program computed so far is not what it was meant to compute, so it's better
- * not to go on. The way to stop is to unwind: 'r0 = 0; unwind_exit'. The landing
- * pads of the callers are code like any other. They release what the callers
- * hold, or the program is rejected.
+ * A loop or a recursion is out of budget in the current frame of @st, or what it called came back
+ * with unwind_exit. What the program computed so far is not what it was meant to compute, so it's
+ * better not to go on. The way to stop is to unwind: 'r0 = 0; unwind_exit'. The landing
+ * pads that the callers have in the program are code like any other. They release what
+ * the callers hold, or the program is rejected. Where a caller has none the verifier emits it.
  *
  * False when it cannot:
  * - This frame acquired something itself, and there is no landing pad for that: the verifier
  *   emits none for references.
- * - There is a call of the subprog that unwind_goto doesn't follow. That is every
- *   program that is compiled without unwinding.
+ * - The subprog cannot leave with unwind_exit, see bail_unwinds.
  * - A helper that calls a callback doesn't expect it to unwind.
  * Then the program goes on along a path that it has, like after may_goto of
  * its own. It releases what it holds there.
@@ -21617,7 +21659,7 @@ static bool frame_holds_resources(const struct bpf_verifier_state *st)
  * @or_exit: there is no such path. 'r0 = 0; exit' has to do where the subprog
  * cannot unwind, and the caller goes on with 0 in place of the result.
  */
-static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+static bool frame_can_unwind(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			     bool or_exit)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
@@ -21725,13 +21767,13 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 		aux->guard_no_unwind = false;
 	}
 	if (!aux->guard_no_unwind &&
-	    !state_can_unwind(env, env->cur_state, aux->guard_unset_reg)) {
+	    !frame_can_unwind(env, env->cur_state, aux->guard_unset_reg)) {
 		env->guards_late |= aux->loop_guard;
 		aux->guard_no_unwind = true;
 	}
 	/* another state selected the target, possibly a state that only a join makes */
 	env->run_has_guess |= aux->guard_no_unwind &&
-			      state_can_unwind(env, env->cur_state, aux->guard_unset_reg);
+			      frame_can_unwind(env, env->cur_state, aux->guard_unset_reg);
 out:
 	aux->loop_guard = true;
 	aux->guard_unwinds = !aux->guard_no_unwind;
@@ -21742,6 +21784,12 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	/* more peeled trips can show that the edge is dead */
 	if (!err && env->head)
 		env->head->st.suspect_loops |= loop->suspect_bit;
+	/*
+	 * The state on that edge leaves the subprog. So far it left the loop, and the code that
+	 * follows the loop had the suspect of its errors from there.
+	 */
+	if (!err && env->head && !aux->guard_no_unwind && !frame_is_top(env->cur_state))
+		env->cur_state->suspect_loops |= loop->suspect_bit;
 	return err;
 }
 
@@ -21806,11 +21854,13 @@ static int release_frame_resources(struct bpf_verifier_env *env)
  *
  * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
  * goes on, and a pass that keeps more apart may have no such state.
+ * A frame that cannot unwind and waits in a call that comes back with unwind_exit is a conflict.
  */
 static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
 			enum bpf_site_kind kind)
 {
 	struct bpf_func_state *frame = st->frame[st->curframe];
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err;
 	struct bpf_pad_plan *plan;
@@ -21821,7 +21871,14 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	env->insn_idx = insn_idx;
 	/* its suspects are those of a conflict that only bpf_pads_settle() finds */
 	env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
-	plan = bpf_pad_visit(env, st, insn_idx, kind);
+	/* there is no other way out of a call */
+	if (kind == BPF_SITE_CALL && !frame_can_unwind(env, st, false)) {
+		plan = bpf_pad_plan_get(env, insn_idx, kind) ?: ERR_PTR(-ENOMEM);
+		if (!IS_ERR(plan))
+			plan->conflict = BPF_CONFLICT_CANNOT_UNWIND;
+	} else {
+		plan = bpf_pad_visit(env, st, insn_idx, kind);
+	}
 	err = PTR_ERR_OR_ZERO(plan);
 	if (err)
 		goto out;
@@ -21841,7 +21898,8 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
 	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
 
-	st->unwound = env->subprog_info[frame->subprogno].bail_unwinds;
+	st->unwound = sub->bail_unwinds && !frame_is_top(st);
+	sub->did_unwind |= st->unwound;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
@@ -21876,6 +21934,17 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	return err;
 }
 
+/*
+ * The call before this insn came back with unwind_exit, and the program has no unwind_goto
+ * there. The verifier adds it: the call is a site of the current frame, which is unwound in turn.
+ * The current state is taken.
+ */
+static int check_unwound_arrival(struct bpf_verifier_env *env)
+{
+	env->cur_state->unwound = false;
+	return unwind_frame(env, env->cur_state, env->insn_idx - 1, BPF_SITE_CALL);
+}
+
 /* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
 static int flow_drain(struct bpf_verifier_env *env)
 {
@@ -22176,6 +22245,16 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 		insn = &insns[env->insn_idx];
 		insn_aux = &env->insn_aux_data[env->insn_idx];
 
+		/* A callback unwound: the call of its helper is visited once more. */
+		if (state->unwound == BPF_UNWOUND_CB) {
+			state->unwound = BPF_UNWOUND;
+		} else if (state->unwound && !bpf_is_unwind_goto(insn)) {
+			err = check_unwound_arrival(env);
+			if (err)
+				return err;
+			goto process_bpf_exit;
+		}
+
 		account_processed_insn(env);
 
 		state->last_insn_idx = env->prev_insn_idx;
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
index b90127d1f36b..6d188a19206f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
@@ -230,6 +230,7 @@ __naked void recursion(void)
 	"r2 = %[first_r12] ll;"
 	"*(u64 *)(r2 + 0) = r1;"
 	"call goes_down;"
+	".8byte %[unwind_goto];"
 	"r1 = %[last_r12] ll;"
 	"r1 = *(u64 *)(r1 + 0);"
 	"r2 = %[first_r12] ll;"
@@ -244,7 +245,8 @@ __naked void recursion(void)
 	: __imm_addr(first_r12),
 	  __imm_addr(last_r12),
 	  __imm_insn(adj, ADJ(32)),
-	  __imm_insn(mov, MOV(BPF_REG_1))
+	  __imm_insn(mov, MOV(BPF_REG_1)),
+	  __imm_insn(unwind_goto, BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0))
 	: __clobber_all);
 }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index aaef593976ec..b012235a76a4 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -181,7 +181,8 @@ static __naked __noinline __used int recurse(void)
 
 SEC("tc")
 __description("barrier: a speculative state holds more in a recursion")
-__success SPECULATES
+__failure __msg("loop at insn 12 acquires more than it releases")
+SPECULATES
 __failure_unpriv __msg_unpriv("recursive recurse() is allowed only to CAP_PERFMON")
 __naked void recursion(void)
 {
@@ -210,9 +211,19 @@ static __naked __noinline __used int recurse_in_frames(void)
 	"exit;" ::: __clobber_all);
 }
 
+/*
+ * This prog loads on a kernel where the check of a recursion returns 0 to the caller, which goes on
+ * and leaves the section. Here the check unwinds, and no landing pad serves the call in the prog.
+ * The function leaves the section of its caller and enters one of its own. When its first check
+ * fails the prog is in the section that it entered. When a deeper one does the pad of the function
+ * has left the only section there is. A pad is a fixed number of calls, and no store of the prog
+ * can count what its callee leaves: a hidden slot follows the insns of its own frame.
+ * Without CAP_PERFMON a recursion is refused.
+ */
 SEC("tc")
 __description("barrier: at the call of a recursion in the frames of the callers")
-__success SPECULATES
+__failure __msg("landing pad of call at 2: conflict: the number of sections differs")
+SPECULATES
 __failure_unpriv __msg_unpriv("recursive recurse_in_frames() is allowed only to CAP_PERFMON")
 __naked void recursion_in_frames(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 3b75af1d1fbd..d741cf8dbffa 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -7,11 +7,10 @@
 /*
  * The verifier adds may_goto to a loop that it cannot count and a check of
  * the stack to a recursive subprog. What the program does when it is out of budget:
- * - it unwinds, when unwind_goto follows every call of the subprog. The pads of the callers are
- *   verified.
- * - the main prog and an async callback end
- * - what the frame holds takes a landing pad, which the verifier emits
- * - otherwise it leaves the loop, or returns 0 from the subprog
+ * - it unwinds, frame by frame, up to the main prog or an async callback, which end. The landing
+ *   pads that the callers have in the program are verified. Where a caller has none the verifier
+ *   adds unwind_goto after the call. What a frame holds takes a landing pad, which it emits.
+ * - a frame for which there is no landing pad yet leaves the loop
  *
  * It takes unwinding, per-cpu insns and timed may_goto in JIT. Some of the progs never end
  * on their own.
@@ -44,13 +43,6 @@ struct {
 	__type(value, long);
 } empty SEC(".maps");
 
-struct {
-	__uint(type, BPF_MAP_TYPE_ARRAY);
-	__uint(max_entries, 2);
-	__type(key, int);
-	__type(value, long[2]);
-} pairs SEC(".maps");
-
 SEC("socket")
 __description("budget: a loop in the main prog ends it")
 __arch_x86_64
@@ -195,10 +187,21 @@ static unsigned long spins_caught(void)
 }
 
 SEC("socket")
-__description("budget: a loop in a subprog is left when there is no unwind_goto")
+__description("budget: a loop in a subprog unwinds, the verifier adds unwind_goto")
 __arch_x86_64
 __arch_arm64
-__success __retval(7)
+__success __retval(0)
+__xlated("...")
+__xlated("call pc+4")
+__xlated("unwind_goto pc+1")
+__xlated("exit")
+__xlated("r0 = 0")
+__xlated("exit")
+__xlated("...")
+__xlated("r0 = 7")
+__xlated("exit")
+__xlated("r0 = 0")
+__xlated("unwind_exit")
 __naked void loop_in_subprog(void)
 {
 	asm volatile (
@@ -340,24 +343,17 @@ __naked void recursion(void)
 	);
 }
 
-/*
- * The one that is called too deep returns 0: 1000 + 999 + ... down to where it was: more than
- * 1000, less than 500500
- */
+/* The one that is called too deep unwinds them all */
 SEC("socket")
-__description("budget: recursion that is too deep returns 0 when there is no unwind_goto")
+__description("budget: recursion that is too deep unwinds, the verifier adds unwind_goto")
 __arch_x86_64
 __arch_arm64
-__success __retval(1)
+__success __retval(0)
 __naked void recursion_too_deep(void)
 {
 	asm volatile (
 		"r1 = 1000;"
 		"call sum_to;"
-		"r1 = r0;"
-		"r0 = 0;"
-		"if r1 <= 1000 goto +2;"
-		"if r1 >= 500500 goto +1;"
 		"r0 = 1;"
 		"exit;"
 		::: __clobber_all
@@ -393,6 +389,7 @@ __naked void recursion_ends_in_the_middle(void)
 {
 	asm volatile (
 		"call goes_down;"
+		unwind_goto(0)
 		"r1 = %[lowest_r10] ll;"
 		"r1 = *(u64 *)(r1 + 0);"
 		"r1 += 64;"
@@ -402,7 +399,8 @@ __naked void recursion_ends_in_the_middle(void)
 		"r0 = 0;"
 		"exit;"
 		:
-		: __imm_addr(lowest_r10)
+		: __imm_addr(lowest_r10),
+		  __imm_unwind_goto(0)
 		: __clobber_all
 	);
 }
@@ -576,8 +574,7 @@ __naked void loop_calls_recursion_tree(void)
 
 /*
  * Every frame loops forever and calls itself in every trip. The call that finds no room in the
- * stack returns at once. When the time slice is over every frame that is on the stack leaves
- * its loop.
+ * stack unwinds them all.
  */
 __naked __noinline __used
 static unsigned long calls_itself_in_a_loop(void)
@@ -599,7 +596,7 @@ SEC("socket")
 __description("budget: a subprog that calls itself in a loop that never ends")
 __arch_x86_64
 __arch_arm64
-__success __retval(1)
+__success __retval(0)
 __naked void recursion_in_a_loop(void)
 {
 	asm volatile (
@@ -1013,47 +1010,10 @@ __naked void nest_of_17_loops(void)
 }
 
 /*
- * The loops below spin and have no jump that every trip goes through, so may_goto is at the head.
- * It goes to the code behind the loop, past what the loop makes for that code, with the registers
- * and the stack as they are at the head.
- *
- * r6 is 5 on every edge of the program that gets behind the loop. At the head it's 7.
+ * The loop has no jump that every trip goes through, so may_goto is at its head. Only the loop sets
+ * r6.
  */
 __naked __noinline __used
-static unsigned long spins_and_makes(void)
-{
-	asm volatile (
-		"r8 = %[one] ll;"
-		"r6 = 7;"
-	"1:"
-		"r1 = *(u64 *)(r8 + 0);"
-		"if r1 == 1 goto 1b;"
-		"r6 = 5;"
-		"if r1 != 2 goto 1b;"
-		"r0 = r6;"
-		"exit;"
-		:
-		: __imm_addr(one)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto at the head of a loop keeps a register that the loop sets")
-__arch_x86_64
-__arch_arm64
-__success __retval(7)
-__naked void guard_at_head_keeps_reg(void)
-{
-	asm volatile (
-		"call spins_and_makes;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/* Only the loop sets r6: there is no way from the head to the code behind the loop */
-__naked __noinline __used
 static unsigned long spins_and_makes_unset(void)
 {
 	asm volatile (
@@ -1085,454 +1045,6 @@ __naked void guard_at_head_unset_reg(void)
 	);
 }
 
-SEC("socket")
-__description("budget: may_goto at the head of a loop, the caller counts on what the loop sets")
-__failure __msg("R9 !read_ok")
-__naked void guard_at_head_unset_reg_caller(void)
-{
-	asm volatile (
-		"call spins_and_makes_unset;"
-		"if r0 == 5 goto 1f;"
-		"r0 = r9;"
-	"1:"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/* fp-8 is 0 on every edge of the program that leaves the loop. It's 1 at the header. */
-__naked __noinline __used
-static unsigned long spins_and_makes_slot(void)
-{
-	asm volatile (
-		"r8 = %[zero] ll;"
-		"r7 = 1;"
-		"*(u64 *)(r10 - 8) = r7;"
-		"r7 = 0;"
-	"1:"
-		"r1 = *(u64 *)(r8 + 0);"
-		"if r1 == 1 goto 1b;"
-		"*(u64 *)(r10 - 8) = r7;"
-		"if r1 != 2 goto 1b;"
-		"r0 = *(u64 *)(r10 - 8);"
-		"r0 <<= 12;"
-		"r8 += r0;"
-		"r0 = *(u64 *)(r8 + 0);"
-		"exit;"
-		:
-		: __imm_addr(zero)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto at the header of a loop, a stack slot that the body writes")
-__failure __msg("invalid access to map value")
-__naked void guard_at_head_dead_slot(void)
-{
-	asm volatile (
-		"call spins_and_makes_slot;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/*
- * The low half of r7 is live at the head of the loop, all of it where may_goto goes. On the edges
- * of the program that get there it's 3. 'w7 &= 7' has to clear the upper half.
- */
-__naked __noinline __used
-static unsigned long spins_with_half_of_reg(void)
-{
-	asm volatile (
-		"r8 = %[zero] ll;"
-		"r7 = *(u64 *)(r8 + 0);"
-		"w7 &= 7;"
-	"1:"
-		"r1 = *(u64 *)(r8 + 0);"
-		"if w1 == w7 goto 1b;"
-		"r7 = 3;"
-		"if r1 == 2 goto 2f;"
-		"w7 = 5;"
-		"goto 1b;"
-	"2:"
-		"r0 = r7;"
-		"r0 >>= 32;"
-		"exit;"
-		:
-		: __imm_addr(zero)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto at the head of a loop, one half of a register is live there")
-__arch_x86_64
-__arch_arm64
-__flag(BPF_F_TEST_RND_HI32)
-__success __retval(0)
-__naked void guard_at_head_half_of_reg(void)
-{
-	asm volatile (
-		"call spins_with_half_of_reg;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/*
- * From the head of a loop to the code behind it is not an edge of the program. What holds on
- * every edge of the program that gets there doesn't hold when may_goto does.
- */
-const volatile unsigned long four = 4;
-char five_bytes[5] SEC(".data.five_bytes");
-
-/*
- * r7 points to 'four' on every edge. At the head of the first loop it points to @at_head.
- * The second loop goes on while r6 is less than what r7 points to.
- */
-#define SPINS_THEN_COUNTS(at_head)			\
-		"r8 = %[zero] ll;"			\
-		"r7 = %[" #at_head "] ll;"		\
-	"1:"						\
-		"r2 = *(u64 *)(r7 + 0);"		\
-		"r1 = *(u64 *)(r8 + 0);"		\
-		"if r1 == 1 goto 1b;"			\
-		"r7 = %[four] ll;"			\
-		"if r1 == 2 goto 2f;"			\
-		"r7 = %[" #at_head "] ll;"		\
-		"goto 1b;"				\
-	"2:"						\
-		"r6 = 0;"				\
-	"3:"						\
-		"r2 = *(u64 *)(r7 + 0);"		\
-		"if r6 >= r2 goto 4f;"			\
-		"r1 = %[five_bytes] ll;"		\
-		"r1 += r6;"				\
-		"r3 = 1;"				\
-		"*(u8 *)(r1 + 0) = r3;"			\
-		"r6 += 1;"				\
-		"goto 3b;"				\
-	"4:"						\
-		"r0 = r6;"				\
-		"exit;"					\
-		:					\
-		: __imm_addr(zero),			\
-		  __imm_addr(one),			\
-		  __imm_addr(four),			\
-		  __imm_addr(five_bytes)		\
-		: __clobber_all
-
-__naked __noinline __used
-static unsigned long spins_then_counts_to_anything(void)
-{
-	asm volatile (SPINS_THEN_COUNTS(one));
-}
-
-SEC("socket")
-__description("budget: may_goto at the head of a loop, another bound for the next loop")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=5")
-__naked void guard_at_head_bound_of_next_loop(void)
-{
-	asm volatile (
-		"call spins_then_counts_to_anything;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/*
- * r7 is fp-8 on every edge and fp-16 at the head of the first loop. The second loop
- * counts in fp-16 and stores a number that nobody knows through r7.
- */
-__naked __noinline __used
-static unsigned long spins_then_counts_on_stack(void)
-{
-	asm volatile (
-		"r8 = %[zero] ll;"
-		"r3 = 0;"
-		"*(u64 *)(r10 - 8) = r3;"
-		"*(u64 *)(r10 - 16) = r3;"
-		"r7 = r10;"
-		"r7 += -16;"
-	"1:"
-		"r2 = *(u64 *)(r7 + 0);"
-		"r1 = *(u64 *)(r8 + 0);"
-		"if r1 == 1 goto 1b;"
-		"r7 = r10;"
-		"r7 += -8;"
-		"if r1 == 2 goto 2f;"
-		"r7 = r10;"
-		"r7 += -16;"
-		"goto 1b;"
-	"2:"
-		"r3 = 0;"
-		"*(u64 *)(r10 - 16) = r3;"
-	"3:"
-		"r6 = *(u64 *)(r10 - 16);"
-		"if r6 == 4 goto 4f;"
-		"r1 = %[five_bytes] ll;"
-		"r1 += r6;"
-		"r3 = 1;"
-		"*(u8 *)(r1 + 0) = r3;"
-		"r6 += 1;"
-		"*(u64 *)(r10 - 16) = r6;"
-		"r3 = *(u64 *)(r8 + 0);"
-		"*(u64 *)(r7 + 0) = r3;"
-		"goto 3b;"
-	"4:"
-		"r0 = r6;"
-		"exit;"
-		:
-		: __imm_addr(zero),
-		  __imm_addr(five_bytes)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto at the head of a loop, another pointer to the stack")
-__arch_x86_64
-__arch_arm64
-__failure __msg("math between map_value pointer and register with unbounded min value")
-__naked void guard_at_head_stack_pointer(void)
-{
-	asm volatile (
-		"call spins_then_counts_on_stack;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/*
- * Two states that have no join enter a loop. One has no count, so the loop gets may_goto.
- * The other one has a count. may_goto is there when it runs too, and a loop in front
- * may have used up the time slice. Then it leaves the loop in the first trip.
- *
- * r7 = the value, 16 bytes, and r8 = count, or r7 = 0 and r8 = anything
- */
-#define VALUE_AND_COUNT_OR_NEITHER(count)		\
-		"r1 = 0;"				\
-		"*(u32 *)(r10 - 4) = r1;"		\
-		"r2 = r10;"				\
-		"r2 += -4;"				\
-		"r1 = %[pairs] ll;"			\
-		"call %[bpf_map_lookup_elem];"		\
-		"if r0 == 0 goto 9f;"			\
-		"r9 = %[zero] ll;"			\
-		"r2 = *(u64 *)(r9 + 0);"		\
-		"if r2 == 0 goto 3f;"			\
-		"r7 = r0;"				\
-		"r8 = " #count ";"			\
-		"goto 4f;"				\
-	"3:"						\
-		"r7 = 0;"				\
-		"r8 = *(u64 *)(r9 + 0);"		\
-	"4:"
-
-/* It's in the value when r6 is what it is at the end of the loop that was counted: last */
-#define LOAD_IF_VALUE(last)				\
-		"if r7 == 0 goto 9f;"			\
-		"r2 = " #last ";"			\
-		"r2 -= r6;"				\
-		"r2 &= 1;"				\
-		"r2 <<= 4;"				\
-		"r7 += r2;"				\
-		"r0 = *(u64 *)(r7 + 0);"		\
-		"exit;"					\
-	"9:"						\
-		"r0 = 0;"				\
-		"exit;"					\
-		:					\
-		: __imm_addr(pairs),			\
-		  __imm_addr(zero),			\
-		  __imm(bpf_map_lookup_elem)		\
-		: __clobber_all
-
-__naked __noinline __used
-static unsigned long counted_or_not(void)
-{
-	asm volatile (
-		VALUE_AND_COUNT_OR_NEITHER(10)
-		"r6 = 0;"
-	"1:"
-		"r6 += 1;"
-		"if r6 < r8 goto 1b;"
-		LOAD_IF_VALUE(10)
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto that another state needs, the loop is counted")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=16 off=16 size=8")
-__naked void guard_in_counted_loop(void)
-{
-	asm volatile (
-		"call counted_or_not;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/* 2 4 8 16 is not counted. Constants decide the jump. */
-__naked __noinline __used
-static unsigned long walked_or_not(void)
-{
-	asm volatile (
-		VALUE_AND_COUNT_OR_NEITHER(16)
-		"r6 = 1;"
-	"1:"
-		"r6 <<= 1;"
-		"if r6 < r8 goto 1b;"
-		"r6 >>= 1;"
-		LOAD_IF_VALUE(8)
-	);
-}
-
-SEC("socket")
-__description("budget: may_goto that another state needs, constants decide the exit of the loop")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=16 off=16 size=8")
-__naked void guard_in_walked_loop(void)
-{
-	asm volatile (
-		"call walked_or_not;"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-/* i = 0; do { i++; } while (i < n); return v ? v[((10 - i) & 1) * 2] : 0; */
-__naked __noinline __used
-static unsigned long counts(unsigned long n, long *v)
-{
-	asm volatile (
-		"r0 = 0;"
-	"1:"
-		"r0 += 1;"
-		"if r0 < r1 goto 1b;"
-		"if r2 == 0 goto 2f;"
-		"r3 = 10;"
-		"r3 -= r0;"
-		"r3 &= 1;"
-		"r3 <<= 4;"
-		"r2 += r3;"
-		"r0 = *(u64 *)(r2 + 0);"
-	"2:"
-		"exit;"
-		::: __clobber_all
-	);
-}
-
-#define LOOKUP_PAIR					\
-		"r1 = 0;"				\
-		"*(u32 *)(r10 - 4) = r1;"		\
-		"r2 = r10;"				\
-		"r2 += -4;"				\
-		"r1 = %[pairs] ll;"			\
-		"call %[bpf_map_lookup_elem];"		\
-		"if r0 == 0 goto 9f;"			\
-		"r6 = r0;"
-
-SEC("socket")
-__description("budget: a subprog is called without a count, then with a count")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=16 off=16 size=8")
-__naked void two_callers(void)
-{
-	asm volatile (
-		LOOKUP_PAIR
-		"r1 = %[zero] ll;"
-		"r1 = *(u64 *)(r1 + 0);"
-		"r2 = 0;"
-		"call counts;"
-		"r1 = 10;"
-		"r2 = r6;"
-		"call counts;"
-	"9:"
-		"r0 = 0;"
-		"exit;"
-		:
-		: __imm_addr(pairs),
-		  __imm_addr(zero),
-		  __imm(bpf_map_lookup_elem)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: a subprog is called with a count, then without a count")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=16 off=16 size=8")
-__naked void two_callers_counted_first(void)
-{
-	asm volatile (
-		LOOKUP_PAIR
-		"r1 = 10;"
-		"r2 = r6;"
-		"call counts;"
-		"r1 = %[zero] ll;"
-		"r1 = *(u64 *)(r1 + 0);"
-		"r2 = 0;"
-		"call counts;"
-	"9:"
-		"r0 = 0;"
-		"exit;"
-		:
-		: __imm_addr(pairs),
-		  __imm_addr(zero),
-		  __imm(bpf_map_lookup_elem)
-		: __clobber_all
-	);
-}
-
-/* A global subprog is verified after the main prog */
-__naked __noinline __used
-int counts_anything(void)
-{
-	asm volatile (
-		"r1 = %[zero] ll;"
-		"r1 = *(u64 *)(r1 + 0);"
-		"r2 = 0;"
-		"call counts;"
-		"r0 = 0;"
-		"exit;"
-		:
-		: __imm_addr(zero)
-		: __clobber_all
-	);
-}
-
-SEC("socket")
-__description("budget: a subprog is called with a count, then without a count by a global subprog")
-__arch_x86_64
-__arch_arm64
-__failure __msg("invalid access to map value, value_size=16 off=16 size=8")
-__naked void two_callers_two_passes(void)
-{
-	asm volatile (
-		LOOKUP_PAIR
-		"r1 = 10;"
-		"r2 = r6;"
-		"call counts;"
-		"call counts_anything;"
-	"9:"
-		"r0 = 0;"
-		"exit;"
-		:
-		: __imm_addr(pairs),
-		  __imm(bpf_map_lookup_elem)
-		: __clobber_all
-	);
-}
-
 /*
  * if (x) lock(); do { p = lookup(); } while (!p); if (x) { unlock(); return 0; } return *p;
  * looks(0) holds nothing at may_goto, looks(1) is in a section: the program counter does not tell
@@ -1692,12 +1204,12 @@ static unsigned long spins_all_regs_live(void)
 	);
 }
 
-/* The time is up: the loop is left with r1 = 1 and all the other registers as they are */
+/* The time is up */
 SEC("socket")
 __description("budget: may_goto where all registers are live, out of budget")
 __arch_x86_64
 __arch_arm64
-__success __retval(38)
+__success __retval(0)
 __naked void guard_all_regs_live_spins(void)
 {
 	asm volatile (
@@ -1791,8 +1303,8 @@ static unsigned long zero_at_the_bottom(unsigned long n)
 
 /*
  * The call of a recursive subprog waits for what comes out of it. The call of the second trip is
- * within the one that waits. A recursive subprog that has no time or no stack left returns 0 at
- * once, so that doesn't stop the loop.
+ * within the one that waits. The check at the entry of the recursive subprog doesn't stop the
+ * loop: the recursion is not deep.
  */
 SEC("socket")
 __description("budget: a trip is dropped at a call that waits")
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 8938135698b4..cc95688120e5 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1097,7 +1097,7 @@ static __noinline struct pair *throw_if_null(struct pair *p, long depth)
 SEC("tc")
 __description("calls: the function tests a reference of the caller for NULL")
 __arch_x86_64
-__failure __msg("invalid mem access 'scalar'") __not_msg("verifier bug")
+__failure __msg("conflict: the frame cannot unwind") __not_msg("verifier bug")
 int callee_tests_null(struct __sk_buff *skb)
 {
 	struct pair *n = bpf_obj_new(typeof(*n)), *copy;
@@ -1536,10 +1536,16 @@ __naked void ctx_moves(void)
 	EXIT_AT_9);
 }
 
-/* The verifier can't tell that the loop ends. It adds may_goto, which leaves with r7 = 0. */
+/*
+ * The verifier can't tell that the loop ends. It adds may_goto, which unwinds the function: no
+ * path continues with r7 = 0. Where a subprog cannot unwind may_goto leaves the loop.
+ */
 SEC("tc")
-__description("failing_path: the path continues where may_goto leaves an infinite loop")
-__failure __msg("R7 invalid mem access 'scalar'")
+__description("failing_path: no path continues where may_goto ends an infinite loop")
+__arch_x86_64
+__arch_arm64
+__load_if_JITed()
+__success
 __naked void exit_of_infinite_loop(void)
 {
 	ASM(VALUE_IN_R9
diff --git a/tools/testing/selftests/bpf/progs/verifier_unwind.c b/tools/testing/selftests/bpf/progs/verifier_unwind.c
index 668e1d1b94b4..6be56387a825 100644
--- a/tools/testing/selftests/bpf/progs/verifier_unwind.c
+++ b/tools/testing/selftests/bpf/progs/verifier_unwind.c
@@ -668,12 +668,18 @@ __naked int shared_pad(void)
 	);
 }
 
+/* The verifier adds it, and a landing pad that ends the prog with TC_ACT_SHOT */
 SEC("tc")
 __description("unwind: no unwind_goto after a call of a global subprog")
 __arch_x86_64
 __arch_arm64
 __load_if_JITed()
-__failure __msg("no unwind_goto after the call of global_returns()")
+__success __retval(7)
+__xlated("0: call pc+4")
+__xlated("1: unwind_goto pc+1")
+__xlated("2: exit")
+__xlated("3: r0 = 2")
+__xlated("4: exit")
 __naked int global_no_unwind_goto(void)
 {
 	asm volatile (
@@ -688,7 +694,7 @@ __description("unwind: no unwind_goto after a call of a static subprog")
 __arch_x86_64
 __arch_arm64
 __load_if_JITed()
-__failure __msg("unwind_exit, but no unwind_goto after the call at insn 1")
+__success __retval(2)
 __naked int static_no_unwind_goto(void)
 {
 	asm volatile (
-- 
2.53.1-Meta

