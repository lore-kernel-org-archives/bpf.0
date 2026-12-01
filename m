Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100199;
	b=BVTxktKeRyNN8mpebgYq+sNBU2SjyRazF+smcxQH+7G80ciWKF0t7ol6vjEE6ah0IlIa
	 wg9igZB2MUdLEoR2k9zhRIRXQ2vlkQQleBC8E/qdPvPp94OrtxNoVLIEhye+B0y/iaKvJ
	 J0rFaVFl7yjnhOMEir+lys6HT/MXhAkZ4mA/bGqF2sEaE22fYVXp9axmmlRiA8EQv6kMo
	 EpGMmj29S3Xi0pWqgrzsv7dau+2gj8/nNe5LnzNa5d27xXWUiGA4oO0daRqbhCudrUbN9
	 HslKR1/gBu168HMduqDAdCq7w4AOLd+poXe/dHmdBInb1MhzDN9ZTlJyNpxZAj8p/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=rTejoFp8PPV09hAOBBkSSliPMWhpfQwzaZxza9jt8yo=;
	b=sRl/HMyZdb65t7k9zGL0hvahJg3uU/sKgOJHWF37RhSpx8OKgPGrloncNc9f5eJj6l8y
	 pFMg5zAKj/gJIOgoozWlJGamEJmjYxi61LHypf41/k3LRju7vJy+GGzzJhW2QF4vDbYYl
	 kmrhmel03qPpRQ/mKnR7EpLZZkL/Nn1IkDaJPK8SukvuOa+bIiRSDqmShdbqVFIG9VNX5
	 cmsbyRCVKUIysgv93WVnWUYcQQOL8CVdPQIHQgAjbDyfC+rWtNYAIsQRBB0xlBUuKFzSW
	 UhSiLd00pfSI97d88XjghoeBpj0d/YS2u6riLmO+i7bRS97yS+f01RfemQuoD32le5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRj4VonZ;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DFD606A32C
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DFD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRj4VonZ
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so2092135a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100197; x=1796704997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTejoFp8PPV09hAOBBkSSliPMWhpfQwzaZxza9jt8yo=;
        b=kRj4VonZ5V/AlTWJE6NoQgcVJg7y+9KiJloZ8VaSWqQa1Y+duVWMrgNgZkOEJTJioE
         fazBFGE2pZDTUghHJJaEIYUsDwKROV0hgPMlp9o5cL8VomolTA6YiNSClEjGmwTNmPSF
         Gb3hRUrEfdswNdcSOka+BzpOIiC083wRyJb2Djn5cnBUQGA7BZBuhkFmJfuXr1B7awDP
         7UZiBFQYYBZA1j99YYXb9PIZNllDPGnsdK5X1E2sYRv3KfBxSHUo9scJi8lRzfWPD0uM
         lnLZup/LSu3iCkpFksHNTsykVVwnlItCicvYm0kHDpvGAB/Av0bdgbBAVHhBgpTt6ygm
         4djw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100197; x=1796704997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTejoFp8PPV09hAOBBkSSliPMWhpfQwzaZxza9jt8yo=;
        b=ge9dLPep/kMWXdcm3WYxW6i12U1vM+cbBIPU3QxXruILEgAltfusCR6xc8tZrNb6OH
         VMNrvGStPNih8AsdCtOdJ+2X7tpMxU3DI/xQwF0tPcnm9ipnwVrP8aM/1jyi7O5QGQkC
         1A3k3LIMJcNUG0Qvnu4kJvj8C9U7By7Uw3HNyxC3cPBOs4EiiEk64Tv75NRYw4zP9AD0
         1zRc0k++ix+cZdae8jnR+p/8dzKLG5Cn4VPTrAnXQTFYs0tGY39rjodyf9QZLLCiyjm4
         R4MqCznr+zKi34ZGa3ucIb/fjNZTjapqcyF6Nh2x3SJ5y88/g5DJIRLzrEIdFIEvC6HH
         JZhw==
X-Gm-Message-State: APuU4Z/36P0Ilg47d4fYr1RL6bQcjTKDGnbcBjmgoKRoEtLios6UrRmQ
	A8S2Y9ejv/ayD8ZXouS+b+QoMTuASphUGynUVXy/fuKZFJKHEgKitHAL6IZytGNCXro=
X-Gm-Gg: AZFdTZfa940tlguWaU9vluCVWibOlyeu5rrzE7i6IuvgmWqrAmW962dxFZE7pUX7v08
	n6VfWpz0U/3w1TbpWWf7EjAnxjmhfPkP2cH0w+KJ2LoDrn0stQdwxjLm/pCzKWoBytHWM6EgbB8
	S0mLV4uMPVme2qJ5MmTK2cjNPL8EX50G+Kg+GvsO9H4MoAbpoRregkIW6YtUxbE9OMeafWWxYXg
	xzUI93J0ibQS0k1PYE1S4i/yZBcmA5j7Bys2G/y5N9DIl0sUW4kFCC5mtZE1guYuaWMSnkTzYIa
	izoKPM+11oLOUFn/eeoZZjgYdikgNbgS+TnrUAous+mvla5ts/E5HwFf1i1GDtkgMYx0zcu2lgB
	pG4FsyaQrEC9fLA87QjFMCU3NxzIAtlLVQ8LgS6C2BqialrU2GlhhQcAiC6mfsApEZVHtrng4Th
	vICqi1vBE+kzt3fR0aIStMy8uQIgjpozQ4LI8r45sHPxWOng8lheO7ktRMJ2PY9txa3reuFRxDh
	+n2cBRcRpNeu+BBkzqEhp49twpIHQFJYBios3JO1y4mr72k+SuG+lddoiWt1OrCVxSzZ11Z/GuF
	xqAHoK30Khzs88bqm6M9tgI2MZ3frsWthrg0GOwi15Ov+wACXMxrDAfvUS2BggUclJt8ACxDj4e
	x47a2yKt7wm6fJyaoVJPXLuclw0FerUn5heLC
X-Received: by 2002:a05:6808:4fcf:b0:567:cac4:f1c3 with SMTP id 5614622812f47-57a0a10963emr36298341b6e.23.1796100195851;
        Mon, 30 Nov 2026 20:43:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35055486sm25398568b6e.12.2026.11.30.20.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:14 -0800 (PST)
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
Subject: [PATCH bpf-next v1 62/73] bpf: Verify a cleanup pad for a frame that is cancelled
Date: Tue,  1 Dec 2026 05:39:29 +0100
Message-ID: <d30b79d55c51927d30291f56c53736277aa5a017.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=60298; h=from:subject:message-id; bh=sywHuERfjdWZmh/ujROqxWrR6olBor23oLvo4rUgf04=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPbzGDm3nnhq6NTE84rvB/SNJ58vxN2i2pU+cF376L/Jhk +Lqxo5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhvCxSkAE5HRY/ifZH40PyBXbcIZGcdI2UKnbq 0t1Y/nXI6rCPE/L3s425CV4ReTWhT7psxum8glqwpvLeBJPs405+qppRl/JfeJOi/mu8ACAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a state that returns from a call cancelled is cancelled in
turn at that call, through the generated pad, whatever landing pad the
program has there. Before a cancellation can run a cleanup pad, the
verifier has to check the pad for the cancelled frame: with 0 in R0, and
with what the frame holds when its callee is cancelled.

Add that to the main pass. Nothing calls bpf_find_cleanup_pads() yet, so
no program is verified differently.

When a cancelled state returns to a call whose unwind_goto leads to a
cleanup pad, in a function that can be cancelled, enter_cleanup_pad()
marks the frame as cancelled (BPF_FRAME_CANCELLED), puts 0 into R0 and
takes the jump of the unwind_goto. The mark is never cleared, and the
verifier does not merge two states that differ in it. So the cleanup pad
is verified a second time, and an error on that path rejects the program
like any other. The log names the path:

  from 16 to the landing pad at 20 of func#1: the kernel unwinds

A cancelled frame never returns to its caller. It has two ways out. Both
leave with cancel_exit, or with exit in a function that only the kernel
calls, and with the value of the cancellation:

 - It reaches the unwind_exit of the pad. The program has released what
   it wanted to, and the remainder releases what the frame still holds.
   For that the unwind_exit is a site of the new kind
   BPF_SITE_REMAINDER.
 - It reaches a site inside the pad: a destructor loops until its time
   is up, faults in arena, calls bpf_throw() or calls a function that is
   cancelled in turn. The frame leaves through the landing pad that the
   site has for frames that are cancelled already, and the rest of the
   cleanup does not run.

The call itself gets a record of the new kind BPF_SITE_CANCEL_ENTRY, which
says that its cancel_goto leads to the entry of the cleanup pad.

Some cases need care:

 - exit, a tail call and LD_ABS cannot be reached from a cleanup pad, so
   a cancelled frame at one of them is a verifier bug.
 - A cleanup pad can jump back before its call, so a cancelled frame
   need not run cleanup code only. The verifier relies on one thing: no
   insn that the frame can reach returns to the caller.
 - If a callee of the pad leaves with unwind_exit, the unwind_goto that
   the pad has for it is taken and the frame stays cancelled. If the
   callee is cancelled and its call has a cleanup pad of its own, the
   frame continues in that pad.
 - In a program with bpf_throw() the entry has to keep the value that
   cancel_exit left in R0, so R0 must be a number at the call.
   bpf_throw() in a cancelled frame drops its cookie, because the frame
   has its value already.
 - A function that is verified separately for a call out of a cancelled
   frame is kept apart from its other calls (BPF_FRAME_BELOW). The pad
   passes other arguments than the rest of the program does.
 - A function can turn out to be one that cannot be cancelled after a
   state entered a cleanup pad in it. The pass is then repeated and
   enters no cleanup pad in that function.

A cleanup pad that a cancellation can reach is entered, or the program
is rejected. So a cancelled frame that has no landing pad, at a site
inside the cleanup pad or at its unwind_exit, is an error of the pass as
at any site. bpf_pads_settle() raises it when the pass is over, because
only then is it known whether the program has the entry that the frame
came through. It now looks at all sites before it raises the first
error, so that the next pass can react to every one. If a cancelled
frame has no landing pad because of a reference, the callees of the
calls of its function that lead to a cleanup pad ask for a hand-over,
see ask_below_cleanup_pads().

A cancellation can also reach a cleanup pad only because two calls are
verified together: a callee whose loop has a trip count for each call
and none for both is cancelled when its time is up. An error that
follows can be anywhere, and the pass that keeps the two calls apart has
none. So after a pass with any error, note_entered() marks every
function in which a state entered a cleanup pad, and the next pass keeps
apart the calls after which a state did. No verdict rests on the marks.
Only a load that is rejected pays for them, in load time up to the limit
on the cost of a rejected load.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  43 ++++-
 kernel/bpf/fixups.c          |  36 +++-
 kernel/bpf/pads.c            | 321 +++++++++++++++++++++++++++--------
 kernel/bpf/verifier.c        | 229 ++++++++++++++++++++++---
 4 files changed, 521 insertions(+), 108 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 9dd68c7a29fd..1e87200119bc 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -469,6 +469,13 @@ enum bpf_site_kind {
 	BPF_SITE_MAY_GOTO,	/* a may_goto of the program, see check_may_goto_site() */
 	/* a call whose callee was cancelled, with or without an unwind_goto of the program */
 	BPF_SITE_CANCEL_CALL,
+	/*
+	 * Such a call whose unwind_goto leads to a cleanup pad. The frame does not leave: its
+	 * cancel_goto leads to the entry of the cleanup pad, see enter_cleanup_pad().
+	 */
+	BPF_SITE_CANCEL_ENTRY,
+	/* an unwind_exit of the program in a cancelled frame: the remainder replaces it */
+	BPF_SITE_REMAINDER,
 	/*
 	 * A flag on top of a kind: the frame that reaches the site is cancelled already. Such
 	 * frames have a plan and a landing pad of their own at the site.
@@ -481,15 +488,17 @@ static inline enum bpf_site_kind bpf_site_base(enum bpf_site_kind kind)
 	return kind & ~BPF_SITE_CANCELLED;
 }
 
+/* The frame that reaches the site is cancelled already */
 static inline bool bpf_site_is_cancelled(enum bpf_site_kind kind)
 {
-	return kind & BPF_SITE_CANCELLED;
+	return (kind & BPF_SITE_CANCELLED) || kind == BPF_SITE_REMAINDER;
 }
 
 /* The site is a call whose callee did not return: it left with unwind_exit or was cancelled */
 static inline bool bpf_site_is_call(enum bpf_site_kind kind)
 {
-	return bpf_site_base(kind) == BPF_SITE_CALL || bpf_site_base(kind) == BPF_SITE_CANCEL_CALL;
+	return bpf_site_base(kind) == BPF_SITE_CALL || bpf_site_base(kind) == BPF_SITE_CANCEL_CALL ||
+	       kind == BPF_SITE_CANCEL_ENTRY;
 }
 
 /*
@@ -807,6 +816,7 @@ struct bpf_func_state {
 	bool in_rcu_callback_fn;
 	/* parent_id of the args that are gone when this frame returns */
 	u32 frame_id;
+	u32 cancelled;	/* the marks BPF_FRAME_CANCELLED and BPF_FRAME_BELOW */
 	/*
 	 * Bit f: the frame, or a subprog that returned to it, released a lock or irq flags of
 	 * frame f. If the frame returns, a store after its call clears the hidden slot. If not,
@@ -903,6 +913,22 @@ struct bpf_equations {
 	u32 clean_sym_cnt;	/* after the last bpf_equations_clean() */
 };
 
+/* The marks in 'cancelled' of struct bpf_func_state */
+enum {
+	/* The frame is cancelled and runs a cleanup pad, see enter_cleanup_pad(). Never cleared. */
+	BPF_FRAME_CANCELLED = 1,
+	/*
+	 * The first frame of a function that is verified separately, for a call out of a frame
+	 * that has a mark. It only keeps the function apart from its other calls.
+	 */
+	BPF_FRAME_BELOW = 2,
+};
+
+static inline bool bpf_frame_is_cancelled(const struct bpf_func_state *frame)
+{
+	return frame->cancelled & BPF_FRAME_CANCELLED;
+}
+
 /* 'unwound' of struct bpf_verifier_state: how the callee left when it did not return */
 enum {
 	/*
@@ -1665,11 +1691,20 @@ struct bpf_subprog_info {
 	bool made_calls: 1;
 	/* scratch of bpf_pads_note_causes(): its insns are searched for causes of the error */
 	bool below_conflict: 1;
+	/*
+	 * scratch of bpf_pads_note_causes(): a cancelled frame of it got no landing pad because
+	 * of a reference, see ask_below_cleanup_pads()
+	 */
+	bool cleanup_pad_ref_conflict: 1;
 	/*
 	 * In this pass the verifier merged states in a callee of it that differ in which
 	 * references the arguments of the call had, see bpf_pad_states_meet()
 	 */
 	bool arg_refs_differ: 1;
+	/* it has an unwind_goto that leads to a cleanup pad, see bpf_find_cleanup_pads() */
+	bool has_cleanup_pads: 1;
+	/* a cancellation enters one of its cleanup pads, see bpf_mark_subprogs_that_unwind() */
+	bool enters_cleanup_pads: 1;
 	/* where it is cancelled or unwinds, callees included: bits by enum bpf_site_kind */
 	u16 left_at;
 	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
@@ -1688,6 +1723,8 @@ struct bpf_subprog_info {
 	u8 owns_args;
 	/* its hidden slots and words take that many words of 8 bytes below its stack */
 	u8 hidden_words;
+	/* take_value_word() found no room for the value word, in this bpf_pads_settle() */
+	bool no_value_word: 1;
 	/* stack_depth includes the hidden words, see bpf_stack_take_hidden_words() */
 	bool hidden_in_depth: 1;
 	u8 code_stack_args;
@@ -2525,6 +2562,8 @@ size_t bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
 void bpf_pads_new_round(struct bpf_verifier_env *env);
 void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pads_moved *moved, bool save);
 size_t bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt);
+struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env,
+				   const struct bpf_verifier_state *st, int call_idx);
 struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, int insn_idx,
 				   enum bpf_site_kind kind);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index e3f7e5b37bc5..b00a011fa66c 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -659,6 +659,10 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 {
 	int s;
 
+	/* without 'enters_cleanup_pads' no frame of the function is cancelled already */
+	if (bpf_site_is_cancelled(plan->kind) &&
+	    !bpf_find_containing_subprog(env, i)->enters_cleanup_pads)
+		return false;
 	switch (bpf_site_base(plan->kind)) {
 	case BPF_SITE_GUARD:
 		return env->insn_aux_data[i].loop_guard;
@@ -674,12 +678,15 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 				return true;
 		return false;
 	case BPF_SITE_CANCEL_CALL:
+	case BPF_SITE_CANCEL_ENTRY:
 		if (!plan->visited)
 			return false;
 		bpf_pad_for_each_callee(plan, s)
 			if (env->subprog_info[s].can_cancel)
 				return true;
 		return false;
+	case BPF_SITE_REMAINDER:
+		return plan->visited;
 	case BPF_SITE_FAULT:
 		return !env->insn_aux_data[i].fault_skips;
 	case BPF_SITE_MAY_GOTO:
@@ -690,13 +697,16 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 }
 
 /*
- * The main pass looked at more ways to unwind than the program has in the end: a loop that has a
- * trip count after all has no may_goto. Find the subprogs that get cancel_exit: those that are left
- * at a site where the kernel unwinds. And those that get unwind_exit: they have a call with no
- * unwind_goto, to which unwind_exit of the program comes back. A call is a site if it calls one of
- * them: of one kind, of the other, or of both. The main pass asks the same when a global subprog
- * unwinds, see settle_late_unwinds(). The main program leaves with exit: it is marked for
- * bpf_check_attach_target(), see bpf_insert_sites().
+ * Decide how each subprog can be left, from the sites that the program keeps:
+ *
+ *   can_cancel           the kernel can cancel it at a site: it gets cancel_exit
+ *   can_unwind           unwind_exit of a callee comes back to a call of it that has no
+ *                        unwind_goto: it gets unwind_exit
+ *   enters_cleanup_pads  a cancellation enters one of its cleanup pads
+ *
+ * A call is a site only if a callee has the matching bit, so the walk repeats until nothing
+ * changes. The main program leaves with exit but is marked too, for bpf_check_attach_target().
+ * With @in_pass the main pass asks the same question and is charged for the walk.
  */
 int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 {
@@ -706,6 +716,8 @@ int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 	bool changed, unwinds, cancels;
 	int i, k, s, err;
 
+	for (s = 0; s < env->subprog_cnt; s++)
+		env->subprog_info[s].enters_cleanup_pads = false;
 	do {
 		changed = false;
 		/* callees come first: only callx and a cycle of calls take more than one round */
@@ -716,6 +728,12 @@ int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 		for (k = 0; k < env->subprog_cnt; k++) {
 			s = env->subprog_topo_order[k];
 			sub = &env->subprog_info[s];
+			for (i = sub->start; sub->has_cleanup_pads && !sub->enters_cleanup_pads &&
+			     i < sub[1].start; i++) {
+				plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+				if (plan && bpf_site_is_used(env, i, plan))
+					sub->enters_cleanup_pads = changed = true;
+			}
 			if ((sub->can_unwind && sub->can_cancel) || (s && !sub->bail_unwinds))
 				continue;
 			unwinds = sub->can_unwind;
@@ -724,7 +742,9 @@ int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 				cancels |= aux[i].loop_guard ||
 					   (aux[i].fault_empty && !aux[i].fault_skips);
 				for (plan = aux[i].pad_plans; plan; plan = plan->next) {
-					if (!bpf_site_is_used(env, i, plan))
+					/* at an entry the frame continues in its cleanup pad */
+					if (plan->kind == BPF_SITE_CANCEL_ENTRY ||
+					    !bpf_site_is_used(env, i, plan))
 						continue;
 					if (bpf_site_is_cancel(plan->kind))
 						cancels = true;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 6969abb66250..8bcde2582519 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -111,7 +111,15 @@
  * verifier adds one, with a pad that leaves with unwind_exit in turn.
  *
  * A landing pad of the program is a CLEANUP PAD if it can only clean up and continue unwinding,
- * like a C++ destructor or Rust drop glue, see bpf_find_cleanup_pads().
+ * like a C++ destructor or Rust drop glue, see bpf_find_cleanup_pads(). A cancellation runs the
+ * cleanup pads of the frames that it leaves.
+ *
+ * In the main pass, enter_cleanup_pad() in verifier.c marks the frame as cancelled and verifies the
+ * cleanup pad a second time for it, with 0 in R0. A cancelled frame never returns to its caller. It
+ * leaves at the unwind_exit of the pad, which is a site for it (BPF_SITE_REMAINDER), or at
+ * a site inside the pad, where its states have a record and a pad of their own
+ * (BPF_SITE_CANCELLED). A cleanup pad that a cancellation can reach is entered, or the program is
+ * rejected.
  *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
  * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
@@ -1454,6 +1462,32 @@ static bool same_release(const struct bpf_pad_ent *a, const struct bpf_pad_ent *
 	       !memcmp(&a->release, &b->release, sizeof(a->release));
 }
 
+/*
+ * The kernel unwound what the call at @call_idx called, and the current frame of @st goes on in
+ * the landing pad that the program has behind the call, see enter_cleanup_pad() in verifier.c. The
+ * plan of the entry is no plan of a pad: the frame is not left, and nothing is released. It says
+ * that the call has an entry, and what the entry has to find: in a program with bpf_throw() the
+ * value of the kernel is in R0, a number, and goes to the hidden word of the frame.
+ * With a conflict the state ends here, and bpf_pads_settle() rejects the program.
+ * Returns the plan.
+ */
+struct bpf_pad_plan *bpf_pad_enter(struct bpf_verifier_env *env,
+				   const struct bpf_verifier_state *st, int call_idx)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	struct bpf_pad_plan *plan;
+
+	plan = bpf_pad_plan_get(env, call_idx, BPF_SITE_CANCEL_ENTRY);
+	if (!plan)
+		return ERR_PTR(-ENOMEM);
+	plan->visited = true;
+	if (plan->conflict)
+		return plan;
+	if (env->has_throw && frame->regs[BPF_REG_0].type != SCALAR_VALUE)
+		plan->conflict = BPF_CONFLICT_NO_VALUE;
+	return plan;
+}
+
 static int class_group(int class)
 {
 	if (class < BPF_PAD_NR_SECTIONS)
@@ -2458,7 +2492,10 @@ bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	const struct bpf_subprog_info *sub;
 	int s;
 
-	/* the frame was being unwound when it got to the site: what began that is asked */
+	/*
+	 * The frame was cancelled already when it got to the site. The answer is that of the call
+	 * at which the cancellation entered the cleanup pad, BPF_SITE_CANCEL_ENTRY.
+	 */
 	if (bpf_site_is_cancelled(plan->kind))
 		return false;
 	if (!bpf_site_is_call(plan->kind))
@@ -2520,6 +2557,8 @@ static const char * const site_kind[] = {
 	[BPF_SITE_THROW]		= "bpf_throw",
 	[BPF_SITE_MAY_GOTO]		= "may_goto of the program",
 	[BPF_SITE_CANCEL_CALL]		= "call",
+	[BPF_SITE_CANCEL_ENTRY]		= "call",
+	[BPF_SITE_REMAINDER]		= "unwind_exit",
 };
 
 /* A bit of 'left_at' that is no kind of site: the subprog has an unwind_exit of the program */
@@ -2531,8 +2570,8 @@ static const char * const site_kind[] = {
  */
 static u16 kinds_of_plan(const struct bpf_pad_plan *plan, u16 kinds)
 {
-	return bpf_site_base(plan->kind) == BPF_SITE_CANCEL_CALL ? kinds & ~LEFT_AT_UNWIND_EXIT
-								 : kinds & LEFT_AT_UNWIND_EXIT;
+	return bpf_site_is_cancel(bpf_site_base(plan->kind)) ? kinds & ~LEFT_AT_UNWIND_EXIT
+							     : kinds & LEFT_AT_UNWIND_EXIT;
 }
 
 /*
@@ -2568,10 +2607,16 @@ static int sites_of_subprogs(struct bpf_verifier_env *env)
 				if (aux[i].fault_empty && !aux[i].fault_skips)
 					kinds |= BIT(BPF_SITE_FAULT);
 				for (plan = aux[i].pad_plans; plan; plan = plan->next) {
-					if (!plan->used)
+					/* the frame does not leave at the entry of a cleanup pad */
+					if (!plan->used || plan->kind == BPF_SITE_CANCEL_ENTRY)
 						continue;
+					/* a cancelled frame, wherever it leaves */
+					if (bpf_site_is_cancelled(plan->kind)) {
+						kinds |= BIT(BPF_SITE_REMAINDER);
+						continue;
+					}
 					if (!bpf_site_is_call(plan->kind)) {
-						kinds |= BIT(bpf_site_base(plan->kind));
+						kinds |= BIT(plan->kind);
 						continue;
 					}
 					bpf_pad_for_each_callee(plan, c)
@@ -2619,6 +2664,8 @@ static void print_sites_below(struct bpf_verifier_env *env, int i, const struct
 	for (k = 0; k <= BPF_SITE_MAY_GOTO; k++)
 		if (kinds & BIT(k))
 			verbose(env, " %s%s", site_kind[k], kinds >> (k + 1) ? "," : "");
+	if (kinds & BIT(BPF_SITE_REMAINDER))
+		verbose(env, " a landing pad of the program");
 	if (kinds & LEFT_AT_UNWIND_EXIT)
 		verbose(env, " unwind_exit");
 	verbose(env, "\n");
@@ -2632,13 +2679,16 @@ static bool plan_is_stuck(const struct bpf_pad_plan *plan)
 }
 
 /*
- * Is the conflict of @plan an error? It is one at every site: a prog that goes on from a loop that
- * was out of time, or from an access that faulted, was not verified. But not where the frame cannot
- * unwind and the site has another way out, see bpf_pad_must_unwind(): what comes back to a call
- * there is stuck, see bpf_pad_skip_faults().
+ * Does @plan reject the program? A site without a pad is an error: a program that continues after a
+ * loop that ran out of time, or after an access that faulted, was not verified. The exception is a
+ * frame that cannot be cancelled, at a site that has another way to continue, see
+ * bpf_pad_must_unwind(). A cancelled frame and the entry of a cleanup pad have no other way: the
+ * cleanup pad is entered, or the program is rejected.
  */
 static bool plan_rejects(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
+	if (plan->kind == BPF_SITE_CANCEL_ENTRY || bpf_site_is_cancelled(plan->kind))
+		return plan->conflict;
 	return plan->conflict && (bpf_pad_must_unwind(env, plan) || !plan_is_stuck(plan));
 }
 
@@ -2923,6 +2973,7 @@ static int settle_slots(struct bpf_verifier_env *env)
 		env->subprog_info[s].slots = 0;
 		env->subprog_info[s].hidden_words = 0;
 		env->subprog_info[s].value_off = 0;
+		env->subprog_info[s].no_value_word = false;
 		env->subprog_info[s].pend_off = 0;
 	}
 	for (s = 0; s < env->subprog_cnt; s++) {
@@ -3229,30 +3280,36 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 	verbose(env, ")%s ", ent_is_tested(ent) ? " if not 0" : "");
 }
 
+static const char * const conflict_why[] = {
+	[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
+	[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+	[BPF_CONFLICT_PLAN_FULL]	=
+		"the paths to the site hold more different things than a pad releases",
+	[BPF_CONFLICT_SLOTS_FULL]	= "the function has more hidden slots than a pad has entries",
+	[BPF_CONFLICT_NO_RELEASE]	= "the program can call nothing that releases a resource",
+	[BPF_CONFLICT_NOT_ALWAYS_HELD]	= "a resource is held on some paths only",
+	[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
+	[BPF_CONFLICT_ORDER_DIFFERS]	= "the order of the releases differs",
+	[BPF_CONFLICT_CANNOT_UNWIND]	=
+		"the JIT or the helper that calls the function cannot unwind it",
+	[BPF_CONFLICT_NO_EXIT]		= "the function has no exit",
+	[BPF_CONFLICT_NO_PERFMON]	= "the program is loaded without CAP_PERFMON",
+	[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
+	[BPF_CONFLICT_NO_VALUE]		= "the value of unwind_exit is not a number",
+	[BPF_CONFLICT_NO_ROOM]		= "no room in the stack for the value",
+};
+
 /* Print what the pad of the site at insn @i releases, or why it cannot be generated */
 static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
-	static const char * const why[] = {
-		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
-		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
-		[BPF_CONFLICT_PLAN_FULL]	=
-			"the paths to the site hold more different things than a pad releases",
-		[BPF_CONFLICT_SLOTS_FULL]	=
-			"the function has more hidden slots than a pad has entries",
-		[BPF_CONFLICT_NO_RELEASE]	= "the program can call nothing that releases a resource",
-		[BPF_CONFLICT_NOT_ALWAYS_HELD]	= "a resource is held on some paths only",
-		[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
-		[BPF_CONFLICT_ORDER_DIFFERS]	= "the order of the releases differs",
-		[BPF_CONFLICT_CANNOT_UNWIND]	=
-			"the JIT or the helper that calls the function cannot unwind it",
-		[BPF_CONFLICT_NO_EXIT]		= "the function has no exit",
-		[BPF_CONFLICT_NO_PERFMON]	= "the program is loaded without CAP_PERFMON",
-		[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
-		[BPF_CONFLICT_NO_VALUE]		= "the value of unwind_exit is not a number",
-		[BPF_CONFLICT_NO_ROOM]		= "no room in the stack for the value",
-	};
 	int j;
 
+	/* no generated pad: the entry of a cleanup pad */
+	if (plan->kind == BPF_SITE_CANCEL_ENTRY) {
+		verbose(env, "landing pad of the program behind the call at %d: the kernel enters it\n",
+			i);
+		return;
+	}
 	/*
 	 * A call can have a pad for a cancellation and one for the program's unwind_exit. Every
 	 * site can have one more for the frames that are cancelled already.
@@ -3263,7 +3320,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	for (j = plan->nr_ents - 1; !plan->conflict && j >= 0; j--)
 		print_ent(env, &plan->ents[j]);
 	if (plan->conflict)
-		verbose(env, "conflict: %s\n", why[plan->conflict]);
+		verbose(env, "conflict: %s\n", conflict_why[plan->conflict]);
 	else if (plan->outside[BPF_PAD_RCU] || plan->outside[BPF_PAD_PREEMPT])
 		verbose(env, "rcu=%d preempt=%d sleeps outside rcu=%d preempt=%d\n",
 			plan->sections[BPF_PAD_RCU], plan->sections[BPF_PAD_PREEMPT],
@@ -3310,7 +3367,10 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *sub,
 		       const struct bpf_pad_plan *plan, enum bpf_site_kind kind)
 {
-	sub->left_at |= bpf_site_is_call(kind) ? sites_below(env, plan) : BIT(bpf_site_base(kind));
+	if (bpf_site_is_cancelled(kind))
+		sub->left_at |= BIT(BPF_SITE_REMAINDER);
+	else
+		sub->left_at |= bpf_site_is_call(kind) ? sites_below(env, plan) : BIT(kind);
 }
 
 /* Did bpf_pad_skip_faults() walk @sub, and has no call in or below it got a new callee since? */
@@ -3385,9 +3445,11 @@ int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan
 }
 
 /*
- * The pads of @sub keep the value over their calls in a hidden word of the frame, below the
- * hidden slots. Nothing else writes it. A subprog whose pads pass on R2 has a second word above
- * it, see bpf_pad_passes_r2(). Returns the reason of a conflict.
+ * Give @sub its value word: a hidden word of the frame, below the hidden slots, in which its pads
+ * keep the value over their calls. A subprog whose pads pass R2 on gets a second word above it, see
+ * bpf_pad_passes_r2(). Every pad that keeps the value asks, so the answer is remembered until the
+ * next bpf_pads_settle(), also a 'no' ('no_value_word'). Returns 0, BPF_CONFLICT_NO_ROOM or a
+ * negative errno.
  */
 static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info *sub)
 {
@@ -3396,10 +3458,13 @@ static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info
 
 	if (sub->value_off)
 		return 0;
+	if (sub->no_value_word)
+		return BPF_CONFLICT_NO_ROOM;
 	sub->hidden_words += words;
 	err = bpf_hidden_slots_fit(env);
 	if (err <= 0) {
 		sub->hidden_words -= words;
+		sub->no_value_word = !err;
 		return err ?: BPF_CONFLICT_NO_ROOM;
 	}
 	sub->value_off = -(int)bpf_stack_depth_with_slots(sub);
@@ -3429,24 +3494,36 @@ void bpf_pads_mark_used(struct bpf_verifier_env *env)
  * for sure. A conflict that shows only now, at a site that the program has, is an error of the
  * pass as well, and its site is an unproven insn for the next one, see
  * bpf_find_unproven_after_pass().
+ * That holds for every plan, also for those that are there because the kernel enters landing pads
+ * of the program: the entry of such a pad, a site that a frame gets to while the kernel unwinds it
+ * through the pad, unwind_exit where the pad ends, and a pad of the verifier in a caller that gets
+ * what such a frame left. What the program does in its pad is its own business. What the verifier
+ * adds around it has to be right, or the program does not load: no landing pad is passed by
+ * because the verifier has no plan.
  */
 int bpf_pads_settle(struct bpf_verifier_env *env)
 {
+	const struct bpf_pad_plan *reject = NULL;
 	struct bpf_subprog_info *sub;
 	struct bpf_pad_plan *plan;
-	int i, s, err;
+	int i, s, err, at = 0;
+	u64 plans = 0;
 
 	err = bpf_pads_must_unwind(env) ?: sites_of_subprogs(env);
 	if (err)
 		return err;
 	/* sort the releases first: hidden slots are inserted into that order */
 	for (i = 0; i < env->prog->len; i++) {
-		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next, plans++) {
 			err = order_ents(env, plan);
 			if (err)
 				return err;
 		}
 	}
+	/* what follows looks at each insn and at the releases of each record a few times */
+	err = bpf_add_cost_and_check(env, env->prog->len + BPF_PAD_MAX_ENTS * plans, BPF_COST_XREG);
+	if (err)
+		return err;
 	err = settle_slots(env);
 	if (err)
 		return err;
@@ -3456,34 +3533,49 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
 			if (!plan->used)
 				continue;
-			err = settle_plan(env, plan);
 			sub = bpf_find_containing_subprog(env, i);
-			if (!err && (plan_saves_value(env, plan, sub - env->subprog_info) ||
+			/* the record of an entry is no record of a pad: nothing to settle */
+			if (plan->kind != BPF_SITE_CANCEL_ENTRY) {
+				err = settle_plan(env, plan);
+				if (!err &&
+				    (plan_saves_value(env, plan, sub - env->subprog_info) ||
 				     (bpf_site_is_cancelled(plan->kind) && env->has_throw)))
-				err = take_value_word(env, sub);
-			if (err < 0)
-				return err;
-			plan->conflict = err;
-			if (plan_rejects(env, plan)) {
-				bpf_pad_log(env, i, plan);
-				return -EINVAL;
+					err = take_value_word(env, sub);
+				if (err < 0)
+					return err;
+				plan->conflict = err;
 			}
 			if (!plan->conflict)
 				continue;
-			/*
-			 * The frame cannot unwind and the site has another way out. The main pass
-			 * made what came back stuck, and no run that finds a subprog stuck late
-			 * gets here. So the program still has the site, and no pad.
-			 */
-			err = bpf_pad_skip_faults(env, plan, i);
-			if (err)
-				return err;
-			if (!env->faults_late) {
-				bpf_pad_log(env, i, plan);
-				return -EINVAL;
+			if (!plan_rejects(env, plan)) {
+				/*
+				 * The frame cannot be cancelled, and the site has another way to
+				 * continue: mark the callees as stuck. If that marked a new one,
+				 * the pass is repeated. If not, the program still has the site and
+				 * no pad, which is an error.
+				 */
+				err = bpf_pad_skip_faults(env, plan, i);
+				if (err)
+					return err;
+				if (env->faults_late)
+					continue;
 			}
+			/* the first one is the one that the log names */
+			if (!reject)
+				at = i;
+			reject = reject ?: plan;
 		}
 	}
+	/*
+	 * The error is raised here, behind all plans: a pass can have several conflicts that show
+	 * only now, and each of them is one that the next pass keeps more apart for, see
+	 * bpf_find_unproven_after_pass() and bpf_pads_note_causes(). One per pass would be a pass
+	 * per conflict.
+	 */
+	if (reject) {
+		bpf_pad_log(env, at, reject);
+		return -EINVAL;
+	}
 	/* all accesses of the program to its stack are known: the hidden words go below them */
 	for (s = 0; !env->faults_late && s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
@@ -3562,16 +3654,10 @@ static bool left_at_insn(const struct bpf_insn_aux_data *aux)
  * Kept apart, neither call is cancelled. The calls do not say what to keep apart, because their
  * arguments are constants, so the causes are recorded in the callee.
  *
- * An access to arena that faults leaves a function as well, and so does may_goto of the program.
- * The dependencies of the next pass know exit, unwind_exit and bpf_throw() as the ways out of a
- * function, and none of these stands for such an insn. Where only the calls together get to it,
- * the jumps that can skip it are the cause: the insn is noted, and they are what controls it.
- *
- * No pass that keeps more apart gives the frame of the call a place for a pointer that it passed
- * on and kept no copy of, or a way to tell whether the callee has released it. Where that is the
- * conflict, see conflict_of_ref(), and the callee is one that releases what the call could hand
- * over, the callee asks for it, see hand_over_more() in verifier.c.
- * @insn_idx: the site of @plan.
+ * If a reference has no location, or nothing tells whether it is held, no pass that keeps more
+ * apart helps. The callees that release an argument which the call could hand over ask for it
+ * ('asks_args'), see hand_over_more() in verifier.c. A cancelled frame did not leave at its call,
+ * so its function is marked for ask_below_cleanup_pads().
  */
 static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan)
 {
@@ -3585,6 +3671,8 @@ static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct
 	    conflict_of_ref(env, plan)) {
 		bpf_pad_for_each_callee(plan, s)
 			sub[s].asks_args |= sub[s].releases_args;
+	} else if (bpf_site_is_cancelled(plan->kind) && conflict_of_ref(env, plan)) {
+		bpf_find_containing_subprog(env, insn_idx)->cleanup_pad_ref_conflict = true;
 	}
 	if (bpf_site_base(plan->kind) != BPF_SITE_CANCEL_CALL)
 		return;
@@ -3592,6 +3680,77 @@ static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct
 		sub[s].below_conflict = true;
 }
 
+/*
+ * For each function with 'cleanup_pad_ref_conflict', see note_causes(), the callees of its calls
+ * that lead to a cleanup pad ask for a hand-over. A cancelled frame does not know which entry it
+ * came through, so the callees of all such calls ask.
+ */
+static void ask_below_cleanup_pads(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *sub = env->subprog_info;
+	const struct bpf_pad_plan *entry;
+	int f, i, s;
+
+	for (f = 0; f < env->subprog_cnt; f++) {
+		if (!sub[f].cleanup_pad_ref_conflict)
+			continue;
+		for (i = sub[f].start; i < sub[f + 1].start; i++) {
+			entry = bpf_pad_plan(&env->insn_aux_data[i], BPF_SITE_CANCEL_ENTRY);
+			if (!entry || !entry->visited)
+				continue;
+			bpf_pad_for_each_callee(entry, s)
+				sub[s].asks_args |= sub[s].releases_args;
+		}
+	}
+}
+
+/*
+ * The pass has an error, and the kernel entered landing pads of the program in it: a state went
+ * through the entry of a call, 'visited' of its plan, see bpf_pad_enter(). The kernel may have got
+ * into such a pad only because calls were verified together: the function of count() above with a
+ * landing pad behind its call. Kept apart nothing comes back unwound to that call, no state gets
+ * into the pad, and what such a state had a part in is gone. That can be any error, and neither
+ * the state nor the plan that has it needs to know of the pad:
+ *   - a conflict where the pad ends, at a site in its code, or in a caller that gets what the
+ *     pad left;
+ *   - an error or a conflict in what its code calls, also in a callback that it only arms;
+ *   - a conflict at a call of the normal path, in a function that the code of the pad calls as
+ *     well: the numbers that the pad passes take the trip count from its loop, and may_goto is in
+ *     the code for every call of the function;
+ *   - hidden slots that a function does not get because of what the code of the pad releases.
+ * So there is one rule: whatever the error is, every function in which the kernel entered a pad
+ * is marked. The calls behind which it did are causes, and so is what makes their callees unwind,
+ * see note_causes_below(). The marks say what the next pass keeps apart and nothing else: no
+ * verdict rests on them.
+ * They are those of this pass, and every pass that has an error makes them again while the
+ * kernel still gets into a pad: the causes have to be there for each step of
+ * bpf_partition_more() in turn, until the calls are apart. They are no step of their own. A pass
+ * after which nothing more is kept apart is the last one with them as without them, and the
+ * limit on the cost of a load that is rejected is the same, see do_check_all().
+ * A program that is rejected for another reason pays for them: for the dependencies of the calls
+ * of the marked functions, in every pass, and where only calls that are verified together get
+ * into the pad, for keeping those apart. An error behind such calls depends on the loop of their
+ * callee from then on, and costs what an error that reads the result of that loop costs.
+ */
+static void note_entered(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	const struct bpf_pad_plan *plan;
+	struct bpf_subprog_info *sub;
+	int i, s;
+
+	for (s = 0; s < env->subprog_cnt; s++) {
+		sub = &env->subprog_info[s];
+		if (!sub->has_cleanup_pads || sub->below_conflict)
+			continue;
+		bpf_add_cost(env, sub[1].start - sub->start, BPF_COST_SCAN);
+		for (i = sub->start; !sub->below_conflict && i < sub[1].start; i++) {
+			plan = bpf_pad_plan(&aux[i], BPF_SITE_CANCEL_ENTRY);
+			sub->below_conflict = plan && plan->visited;
+		}
+	}
+}
+
 /*
  * Record the causes of the errors of the pass in the functions that note_causes() and
  * note_entered() marked, and in the functions that were cancelled below them: the calls, accesses
@@ -3632,13 +3791,14 @@ static void note_causes_below(struct bpf_verifier_env *env)
 			break;
 		for (i = sub[s].start; i < sub[s + 1].start; i++) {
 			for (below = aux[i].pad_plans; below; below = below->next) {
-				if (bpf_site_base(below->kind) != BPF_SITE_CANCEL_CALL ||
-				    !below->visited)
+				if ((bpf_site_base(below->kind) != BPF_SITE_CANCEL_CALL &&
+				     below->kind != BPF_SITE_CANCEL_ENTRY) || !below->visited)
 					continue;
 				/*
-				 * The frame is left at this call, whatever what it calls
-				 * was left at: the check of a recursion is no insn to
-				 * note. The jumps that can skip the call are a cause.
+				 * The frame is cancelled at this call, or continues in the cleanup
+				 * pad after it. The jumps that can skip the call are a cause,
+				 * whatever cancelled the callee: the stack check of a recursion is
+				 * no insn that could be recorded.
 				 */
 				bpf_note_controlled_cause(env, i);
 				bpf_pad_for_each_callee(below, c) {
@@ -3680,9 +3840,10 @@ static void note_causes_below(struct bpf_verifier_env *env)
 }
 
 /*
- * The pass is over and has an error. Note the causes of the conflicts that are one: those that a
- * state made an error where it visited, see unwind_frame() and check_arena_site(), and those that
- * bpf_pads_settle() found.
+ * The pass ended with an error. Record its causes for the next pass: for each site whose missing
+ * pad is an error, whether a state found it in the pass, see unwind_frame() and check_arena_site(),
+ * or bpf_pads_settle() did, and for any error if a cancellation entered a cleanup pad, see
+ * note_entered().
  */
 void bpf_pads_note_causes(struct bpf_verifier_env *env)
 {
@@ -3691,6 +3852,7 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 
 	for (s = 0; s < env->subprog_cnt; s++) {
 		env->subprog_info[s].below_conflict = false;
+		env->subprog_info[s].cleanup_pad_ref_conflict = false;
 		env->subprog_info[s].asks_args = 0;
 	}
 	env->ref_conflict = false;
@@ -3698,6 +3860,8 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
 			if (plan->failed || (plan->used && plan_rejects(env, plan)))
 				note_causes(env, i, plan);
+	ask_below_cleanup_pads(env);
+	note_entered(env);
 	note_causes_below(env);
 	/* The caller checks the limits before the next pass. This is for a load that ends here. */
 	bpf_check_limits(env);
@@ -3805,6 +3969,13 @@ static bool insn_returns(const struct bpf_insn *insn)
  * says, which is a value like any other: the pad returns. Pads that share their last insns, as the
  * pads of one function of C++ do, are judged one by one, each from its first insn.
  *
+ * What a frame that the kernel unwinds runs from there on is what the pad gets to, and that need
+ * not be code of a pad: a pad can jump back in front of its call, or to the first insn of its
+ * function, and in a function that has no exit every pad only resumes. Such a frame runs the
+ * normal path of the function once more. What holds for it is not that it runs cleanup code only,
+ * it is that no insn which it can get to returns to its caller: it is left at unwind_exit or at a
+ * site, with cancel_exit, and nowhere else. See enter_cleanup_pad() in verifier.c.
+ *
  * The answer is a property of the insns, the same in every pass: 'cleanup_pad' of unwind_goto.
  * Dead branches are gone from the graph, see bpf_prune_dead_branches().
  */
@@ -3867,6 +4038,8 @@ int bpf_find_cleanup_pads(struct bpf_verifier_env *env)
 		ret = test_bit(pad, returns);
 		res = test_bit(pad, resumes);
 		env->insn_aux_data[i].cleanup_pad = !ret && res;
+		if (!ret && res)
+			bpf_find_containing_subprog(env, i)->has_cleanup_pads = true;
 		if (!(env->log.level & BPF_LOG_LEVEL2))
 			continue;
 		verbose(env, "landing pad at %d of the call at %d %s\n", pad, i - 1,
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 5b0700660bcf..834d0b0a9ea9 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -225,6 +225,7 @@ static inline bool in_sleepable_context(struct bpf_verifier_env *env);
 static bool in_rcu_callback(struct bpf_verifier_env *env);
 static const char *non_sleepable_context_description(struct bpf_verifier_env *env);
 static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
+static int enter_cleanup_pad(struct bpf_verifier_env *env);
 static int check_may_goto_site(struct bpf_verifier_env *env);
 static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog);
 
@@ -12129,6 +12130,13 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 	init_func_state(env, callee, BPF_MAIN_FUNC, 0, subprog);
 	/* the frame that says so is not there when the function is verified */
 	callee->in_rcu_callback_fn = in_rcu_callback(env);
+	/*
+	 * Keep a call out of a cancelled frame apart from the other calls of the function: a
+	 * cleanup pad passes other arguments, such as 0 in R0 where the program threw an object.
+	 */
+	for (i = 0; i <= state->curframe; i++)
+		if (state->frame[i]->cancelled)
+			callee->cancelled = BPF_FRAME_BELOW;
 	for (i = BPF_REG_1; i <= BPF_REG_5; i++)
 		if (live & BIT(i))
 			callee->regs[i] = caller->regs[i];
@@ -12217,14 +12225,22 @@ static int exit_func_on_its_own(struct bpf_verifier_env *env, int exit_idx)
  * @kernel. Record @callee at the site that the call becomes, see check_unwound_arrival(). There is
  * no site if @callee left with unwind_exit and the program has an unwind_goto after the call.
  */
-static int check_unwound_return(struct bpf_verifier_env *env, int call_idx, int callee,
-				bool kernel)
+static int check_unwound_return(struct bpf_verifier_env *env, const struct bpf_func_state *caller,
+				int call_idx, int callee, bool kernel)
 {
-	if (kernel)
-		return bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CANCEL_CALL);
+	enum bpf_site_kind cancelled = bpf_frame_is_cancelled(caller) ? BPF_SITE_CANCELLED : 0;
+	int err = 0;
+
+	if (kernel) {
+		/* The cancellation can enter the cleanup pad of the call. */
+		if (env->insn_aux_data[call_idx + 1].cleanup_pad)
+			err = bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CANCEL_ENTRY);
+		return err ?: bpf_pad_note_callee(env, call_idx, callee,
+						  BPF_SITE_CANCEL_CALL | cancelled);
+	}
 	if (bpf_is_unwind_goto(&env->prog->insnsi[call_idx + 1]))
 		return 0;
-	return bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CALL);
+	return bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CALL | cancelled);
 }
 
 static void mark_ptr_or_null_regs(struct bpf_verifier_state *vstate, u32 regno, bool is_null);
@@ -12287,7 +12303,7 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 		return BPF_EXIT_NEEDS_CALLER;
 	}
 	if (exit->unwound) {
-		err = check_unwound_return(env, call_idx, callee->subprogno,
+		err = check_unwound_return(env, frame, call_idx, callee->subprogno,
 					   bpf_unwound_cancelled(exit->unwound));
 		if (err)
 			return err;
@@ -12553,7 +12569,7 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 
 			if (!(kernel ? sub->did_cancel : sub->did_unwind) || !sub->bail_unwinds)
 				continue;
-			err = check_unwound_return(env, *insn_idx, subprog, kernel);
+			err = check_unwound_return(env, caller, *insn_idx, subprog, kernel);
 			if (err)
 				return err;
 			branch = push_stack(env, *insn_idx + 1, *insn_idx, false);
@@ -13056,7 +13072,8 @@ static int prepare_func_exit(struct bpf_verifier_env *env, int *insn_idx)
 		/* unwind_frame() has already marked a state that it brings here. */
 		bool kernel = bpf_unwound_cancelled(state->unwound);
 
-		err = check_unwound_return(env, callee->callsite, callee->subprogno, kernel);
+		err = check_unwound_return(env, caller, callee->callsite, callee->subprogno,
+					   kernel);
 		if (err)
 			return err;
 		state->unwound = bpf_unwound_mark(kernel, callee->in_callback_fn);
@@ -14119,6 +14136,11 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 			verbose(env, "tail_call in a subprog would lead to reference leak\n");
 			return -EINVAL;
 		}
+		/* No cleanup pad reaches a tail call, see bpf_find_cleanup_pads(). */
+		if (verifier_bug_if(bpf_frame_is_cancelled(cur_func(env)), env,
+				    "a frame that the kernel unwinds makes a tail call at insn %d",
+				    env->insn_idx))
+			return -EFAULT;
 		if (env->cur_state->curframe) {
 			struct bpf_verifier_state *branch;
 
@@ -16766,7 +16788,9 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 
 	/* bpf_throw() is never called. The frame is cancelled here, see unwind_frame(). */
 	if (meta.func_id == special_kfunc_list[KF_bpf_throw]) {
-		err = check_unwound_value(env, BPF_REG_1, "R1");
+		/* A frame that is cancelled already has its value, so the cookie is dropped. */
+		err = bpf_frame_is_cancelled(cur_func(env)) ? 0 :
+		      check_unwound_value(env, BPF_REG_1, "R1");
 		err = err ?: push_unwind_edge(env, BPF_SITE_THROW);
 		return err ?: PROCESS_BPF_EXIT;
 	}
@@ -20031,13 +20055,21 @@ static int check_cond_jmp_op(struct bpf_verifier_env *env,
 	}
 
 	if (bpf_is_unwind_goto(insn)) {
+		bool kernel = env->cur_state->unwound == BPF_CANCELLED;
+
 		if (!env->cur_state->unwound)
 			return 0;
-		/* what the kernel unwinds does not get here, see check_unwound_arrival() */
-		if (verifier_bug_if(env->cur_state->unwound != BPF_UNWOUND, env,
+		/* After a cancelled callee a state takes unwind_goto only into a cleanup pad. */
+		if (verifier_bug_if(env->cur_state->unwound != BPF_UNWOUND &&
+				    !(kernel && cur_aux(env)->cleanup_pad), env,
 				    "unwind_goto at insn %d is taken for cancel_exit", *insn_idx))
 			return -EFAULT;
 		env->cur_state->unwound = false;
+		if (kernel) {
+			err = enter_cleanup_pad(env);
+			if (err)
+				return err;
+		}
 		*insn_idx += insn->off;
 		return 0;
 	}
@@ -20390,6 +20422,10 @@ static int check_ld_abs(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		verifier_bug(env, "gen_ld_abs is null");
 		return -EFAULT;
 	}
+	/* LD_ABS returns when it fails, so no cleanup pad reaches it: bpf_find_cleanup_pads(). */
+	if (verifier_bug_if(bpf_frame_is_cancelled(cur_func(env)), env,
+			    "a frame that the kernel unwinds has LD_ABS at insn %d", env->insn_idx))
+		return -EFAULT;
 
 	/* check whether implicit source operand (register R6) is readable */
 	err = check_reg_arg(env, ctx_reg, SRC_OP);
@@ -21447,6 +21483,8 @@ static int check_arena_sp_insn(struct bpf_verifier_env *env, struct bpf_insn *in
 	return err ?: save_aux_ptr_type(env, PTR_TO_ARENA, false);
 }
 
+static int leave_cancelled_frame(struct bpf_verifier_env *env, const struct bpf_insn *insn);
+
 static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 {
 	int err, i;
@@ -21552,6 +21590,8 @@ static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 				env->insn_idx += insn->imm + 1;
 			return INSN_IDX_UPDATED;
 		} else if (opcode == BPF_EXIT) {
+			if (bpf_frame_is_cancelled(cur_func(env)))
+				return leave_cancelled_frame(env, insn);
 			if (bpf_is_unwind_exit(insn) && env->has_throw) {
 				err = check_unwound_value(env, BPF_REG_0, "R0");
 				if (err)
@@ -22010,16 +22050,19 @@ int bpf_flow_start_leftover(struct bpf_verifier_env *env)
 	return enter_callback(env, false, NULL);
 }
 
+static enum bpf_pad_conflict frame_cannot_unwind(struct bpf_verifier_env *env,
+						 const struct bpf_verifier_state *st);
+
 /*
- * @st came back from a call unwound and is at the insn behind the call. It does not go on there:
- * the frame is unwound in turn, at the call, see check_unwound_arrival(). What the kernel unwound
- * always, whatever the insn is. What left with unwind_exit of the program unless the program has
- * unwind_goto there, which is a jump for it.
+ * @st is at the insn after a call whose callee did not return. Does its frame leave in turn, at
+ * the call, see check_unwound_arrival()? If the callee left with unwind_exit, the state takes the
+ * program's unwind_goto when there is one. If the callee was cancelled, the state takes an
+ * unwind_goto only into a cleanup pad, in a frame that can be cancelled, see enter_cleanup_pad().
  */
-static bool unwound_in_turn(const struct bpf_verifier_env *env, const struct bpf_verifier_state *st)
+static bool unwound_in_turn(struct bpf_verifier_env *env, const struct bpf_verifier_state *st)
 {
 	if (st->unwound == BPF_CANCELLED)
-		return true;
+		return !env->insn_aux_data[env->insn_idx].cleanup_pad || frame_cannot_unwind(env, st);
 	return st->unwound == BPF_UNWOUND && !bpf_is_unwind_goto(&env->prog->insnsi[env->insn_idx]);
 }
 
@@ -22325,6 +22368,20 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
 		return 0;
 	}
 	sub->soft_unwinds = true;
+	/*
+	 * The states of a frame that is cancelled already have a record and a landing pad of their
+	 * own here, and each of them records. A missing landing pad is an error only if the program
+	 * keeps the entry that the frame came through, which bpf_pads_settle() knows.
+	 */
+	if (bpf_frame_is_cancelled(frame)) {
+		plan = bpf_pad_visit(env, st, env->insn_idx, BPF_SITE_FAULT | BPF_SITE_CANCELLED);
+		if (IS_ERR(plan))
+			return PTR_ERR(plan);
+		if (plan->conflict || frame->fault_edge)
+			return 0;
+		frame->fault_edge = true;
+		return push_unwind_edge(env, BPF_SITE_FAULT);
+	}
 	visits = frame_holds_resources(st) || aux->fault_full || bpf_pad_plan(aux, BPF_SITE_FAULT);
 	if (!visits) {
 		aux->fault_empty = true;
@@ -22456,6 +22513,7 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
 				return true;
 		return false;
 	case BPF_SITE_CANCEL_CALL:
+	case BPF_SITE_CANCEL_ENTRY:
 		bpf_pad_for_each_callee(plan, s)
 			if (env->subprog_info[s].cancels_for_sure)
 				return true;
@@ -22485,16 +22543,22 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err = 0;
-	bool kernel = bpf_site_is_cancel(kind), passes_on, late;
 	struct bpf_pad_plan *plan = NULL;
-	bool print_state, certain = true, stuck;
+	bool kernel, cancelled, passes_on, late;
+	bool print_state, certain, stuck;
 	enum bpf_pad_conflict conflict;
 	u32 cnt;
 
 	env->cur_state = st;
 	env->insn_idx = insn_idx;
+	/* A frame that is cancelled already has a record of its own at every kind of site. */
+	if (bpf_frame_is_cancelled(frame) && kind != BPF_SITE_REMAINDER)
+		kind |= BPF_SITE_CANCELLED;
+	cancelled = bpf_site_is_cancelled(kind);
+	kernel = bpf_site_is_cancel(kind);
+	certain = !cancelled;
 	passes_on = bpf_pad_passes_on(env, frame->subprogno, kind);
-	if (kind != BPF_SITE_FAULT) {
+	if (bpf_site_base(kind) != BPF_SITE_FAULT) {
 		/* Keep the suspects for an error that only bpf_pads_settle() raises. */
 		env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
 		plan = bpf_pad_visit(env, st, insn_idx, kind);
@@ -22502,6 +22566,11 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		if (err)
 			goto out;
 		conflict = frame_cannot_unwind(env, st);
+		/*
+		 * The frame entered a cleanup pad before its function turned out to be one that
+		 * cannot be cancelled. The pass is repeated and enters no cleanup pad in it.
+		 */
+		env->faults_late |= conflict && cancelled;
 		/*
 		 * The frame cannot be cancelled. If the site can be skipped, that replaces any
 		 * other reason: no landing pad runs in this frame, see bpf_pads_settle().
@@ -22521,6 +22590,10 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		 * and a call above them either, but in a subprog that cannot unwind, and whether
 		 * it is one may be found later in the pass. Then this error was none, see
 		 * do_check_all().
+		 * It is an error also where a landing pad of the program that the kernel entered
+		 * has a part in it: what came back to the call left a frame below through such
+		 * a pad, or the state got here out of one, in a function that the pad calls.
+		 * The kernel enters the pad or the program is rejected.
 		 */
 		if (plan->conflict && certain && (bpf_pad_must_unwind(env, plan) || !stuck)) {
 			bpf_pad_log(env, insn_idx, plan);
@@ -22533,8 +22606,9 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		 * The frame of the call cannot be cancelled, and its callees were cancelled only at
 		 * sites that can be skipped. Mark them 'stuck', which stuck_frame_calls() missed.
 		 */
-		if (stuck && bpf_site_is_call(kind) && !bpf_pad_must_unwind(env, plan))
+		if (stuck && !cancelled && bpf_site_is_call(kind) && !bpf_pad_must_unwind(env, plan))
 			err = bpf_pad_skip_faults(env, plan, insn_idx);
+		/* @st ends here. If that is an error, bpf_pads_settle() raises it. */
 		if (plan->conflict)
 			goto out;
 	}
@@ -22543,7 +22617,11 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	err = release_frame_resources(env, bpf_pad_plan(&env->insn_aux_data[insn_idx], kind));
 	if (err)
 		goto out;
-	if (passes_on) {
+	if (cancelled && env->has_throw) {
+		/* The pad loads the value that the entry stored, see bpf_pad_enter(). */
+		mark_reg_unknown(env, frame->regs, BPF_REG_0);
+		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
+	} else if (passes_on) {
 		/* R0 stays as the callee left it, unless a release invalidated it. */
 	} else if (!bpf_site_has_value(env, frame->subprogno, kind)) {
 		bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], bpf_cancelled_retval(env));
@@ -22641,6 +22719,106 @@ static int check_unwound_arrival(struct bpf_verifier_env *env)
 			    kernel ? BPF_SITE_CANCEL_CALL : BPF_SITE_CALL);
 }
 
+/*
+ * The kernel unwound what the call before this insn called, and the program has unwind_goto here
+ * whose landing pad ONLY RESUMES, see bpf_find_cleanup_pads(): it runs what the program wants done
+ * when a frame is left, a destructor of C++ or Rust, and cannot end the unwinding. So it is not
+ * passed by. cancel_goto behind the call goes to the ENTRY that the verifier emits, and from there
+ * to the pad.
+ *
+ *	call foo			call foo
+ *	unwind_goto pad			unwind_goto pad
+ *	...				cancel_goto entry
+ * pad:	r6 = r0				...
+ *	call dtor		   pad:	r6 = r0
+ *	r0 = r6				call dtor
+ *	unwind_exit			r0 = r6
+ *					gotol rest
+ *					...
+ *				 entry: ax = K
+ *					if ax != 0 goto +1
+ *					K = 1
+ *					r0 = 0
+ *					gotol pad
+ *				  rest:	ax = K
+ *					if ax == 0 goto +3
+ *					r0 = V
+ *					r2 = 0
+ *					cancel_exit
+ *					unwind_exit
+ *
+ * The current frame is FORCED from here on, and never anything else again:
+ *   - The pad is verified once more, with what the frame holds when the kernel unwinds the callee,
+ *     and with 0 in R0. An error on that way is an error of the program like any other.
+ *   - A forced state and one of the normal path are never joined: the mark is in the join key.
+ *   - No insn that returns to the caller can be reached from the pad, so the only ways out are
+ *     unwind_exit of the program and the sites of the frame, see leave_cancelled_frame() and
+ *     unwind_frame(). Both leave with cancel_exit and the value of the kernel. The program cannot
+ *     go on, and it cannot change what it ends with.
+ *   - What unwinds in the pad itself does not change that either. unwind_exit of a callee is
+ *     taken where the program has unwind_goto for it, and the kernel that unwinds a callee
+ *     enters the landing pad of that call as it did this one: K is set, and it stays set.
+ *
+ * At run time K says the same as the mark: a hidden word of the frame that is 0 from the entry of
+ * the function on and that only the entry of a pad sets, see bpf_pad_entry_insns().
+ *
+ * Returns PROCESS_BPF_EXIT if the state ends.
+ */
+static int enter_cleanup_pad(struct bpf_verifier_env *env)
+{
+	struct bpf_verifier_state *st = env->cur_state;
+	struct bpf_func_state *frame = cur_func(env);
+	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
+	int call_idx = env->insn_idx - 1;
+	struct bpf_pad_plan *plan;
+
+	plan = bpf_pad_enter(env, st, call_idx);
+	if (IS_ERR(plan))
+		return PTR_ERR(plan);
+	/* an error that bpf_pads_settle() raises, as for a site that is not certain */
+	if (plan->conflict)
+		return PROCESS_BPF_EXIT;
+	/*
+	 * The frame is going to leave with cancel_exit. Record for its callers what unwind_frame()
+	 * records, from what is known of the callee: where the frame leaves adds nothing to it.
+	 */
+	if (sub->bail_unwinds && !frame_is_top(st)) {
+		sub->must_cancel |= bpf_pad_must_unwind(env, plan);
+		sub->cancels_for_sure |= site_is_certain(env, plan, call_idx);
+	}
+	/* Logged at level 1, so that the log of an error says that this path is a cancellation. */
+	if (env->log.level & BPF_LOG_LEVEL)
+		verbose(env, "from %d to the landing pad at %d of func#%d: the kernel unwinds\n",
+			call_idx, env->insn_idx + 1 + env->prog->insnsi[env->insn_idx].off,
+			frame->subprogno);
+	frame->cancelled |= BPF_FRAME_CANCELLED;
+	/* A copy that left the frame at an access to arena before no longer stands for it. */
+	frame->fault_edge = false;
+	bpf_diag_mod_begin(env, &frame->regs[BPF_REG_0], NULL, BPF_DIAG_MOD_WRITE);
+	bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], 0);
+	bpf_diag_mod_end(env);
+	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
+	return 0;
+}
+
+/*
+ * A cancelled frame, see enter_cleanup_pad(), gets to the unwind_exit of its cleanup pad. The insn
+ * is a site, BPF_SITE_REMAINDER: a generated pad releases what the frame still holds and leaves
+ * with cancel_exit and the value of the cancellation. The insn becomes a jump to code that tests
+ * the "cancelled" word first, because a frame that the program unwinds gets to the same insn. If
+ * the verifier cannot generate the pad, the program is rejected, see bpf_pads_settle().
+ */
+static int leave_cancelled_frame(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	int err;
+
+	if (verifier_bug_if(!bpf_is_unwind_exit(insn), env,
+			    "a frame that the kernel unwinds returns at insn %d", env->insn_idx))
+		return -EFAULT;
+	err = unwind_frame(env, env->cur_state, env->insn_idx, BPF_SITE_REMAINDER);
+	return err ?: PROCESS_BPF_EXIT;
+}
+
 /* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
 static int flow_drain(struct bpf_verifier_env *env)
 {
@@ -22673,8 +22851,11 @@ static int check_recursion_guard(struct bpf_verifier_env *env)
 
 	if (!sub->recursive || env->insn_idx != sub->start)
 		return 0;
-	/* It got here by a jump, which goes past the check: at its entry a frame holds nothing. */
-	if (frame_holds_resources(env->cur_state))
+	/*
+	 * A frame that holds something or is cancelled is not at its entry. It got here by a jump
+	 * to the first insn, which does not run the check.
+	 */
+	if (frame_holds_resources(env->cur_state) || bpf_frame_is_cancelled(cur_func(env)))
 		return 0;
 	return push_unwind_edge(env, BPF_SITE_RECURSION);
 }
-- 
2.53.1-Meta

