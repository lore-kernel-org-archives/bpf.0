Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100085;
	b=sad3YdISs1kRhdDXAkggjr+DGZj2KwD22JlGX4SOoNvbIUrw6DsLhmI8afmakcbDMykn
	 sGMNSHTP9txNK0wWrgz4pB6c8pHvjxPgQ7NOBvVU2Zfb5i1sonZpzj6XYSkGYA7HZtNvb
	 MMZZBi1Nvd7/R3ELtQpsSWyxGvkrRnnhal2qNpXj+Ruv76tUzngX3nBASxKy5xGyMBXku
	 m58JRjyBJzs73y6HVpW5jq9ghZqe1nGQk/aJ0uGYwh3w/EJOVG5E/KRkDoqMb5KWg0f26
	 pE6SvbL64PeCXi/ihA+TbJL/+oW/jEidWI5Ju537JuDXt/3n4fGT93FxkrFoFWn08dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=+XRrbt4bS59sgbXbooAOK4JyI/Sy2gZkBs1zBKi3bBY=;
	b=zqfdNp7tKS/ZAW7BR0I++wyLpNBfVah5inelIyff9gy741iyvRBx9CJoZ5bVMwy8/Af6
	 sc4rpRjzRrahi+u0EEp7xGGjvdoJvpgcSXvF7AocHWADDCOn4clZMzBC69BLulxZQXmf7
	 rpFsn740NJWJUikAbmd+f2S75ZrI7VB7j3aTJPTVO2+TkF7CPA1c5egCP/qEFhzv+754h
	 9OvoIL+qwDuranl5AlrVllDwTqQ1V52BgJ86WRjylHjYZvqu2xv2GwCmNkJ8Id3RApFcr
	 Fn2TBESkg5sTE7jR7hrAVR7L5x3tMvc3SFZ1OzgGGELN5SXIyMvUkyX7jpBk0ZOFrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6x+Z1wR;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F116B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F116B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6x+Z1wR
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso4485346b6e.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100084; x=1796704884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XRrbt4bS59sgbXbooAOK4JyI/Sy2gZkBs1zBKi3bBY=;
        b=v6x+Z1wRt9GRvjrswtSgQCudigPJsi4S358t++HPy5x1PwQhP0MUF7+PIMSGv/z767
         lGHP9RphVCVskz4/ESD5bQKOnkxTViBOnAjssEGR+u87YMkHvq31ZSjG7a0/Y5EOjCOb
         LnI9Xg7Eb54clOwU4m4SWa9hiWHR/0bYRia1zq+n3KBxzE4xALFk2+jZd3oqFBCFTpEO
         JupykcjA97v8rU5RFWU8siWVQ//xtQEBs/xipOhaLuRuid2Nq1RTUirre7q1lR2OEqfF
         B6e+rIkxL7l/c2dwSQ+llm4lZWJGn2xuX2M18r34hb1wBEoZk8cPtgzpu7u4q4kqjvcg
         D4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100084; x=1796704884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XRrbt4bS59sgbXbooAOK4JyI/Sy2gZkBs1zBKi3bBY=;
        b=BUaE2zXkcS/oa9gL1qNIMDIpHGw2EDWDARwc39BkY2cF5ko8TQh93MJMF1pGkSSKx9
         s+FUFm50DqS5sWQpeoO/j/ip89juuF7yqo3fUUIXOvjHBuoVCRcXhSeOMUyLg36fYUzV
         Sq3vd5jLO6LsTMwvTsayxbc3Q8iJcvV/pSKvb8VjapQT0ckWkP7H4V7ncRubCKfED4xS
         nM+dNVRpXnDkPKHgF071ieiOYPN02UZoyZnQZXwuHqqhHn09cvuQBcuLgcXj+CmHQDJX
         4aQAclbM8bA8VukxbjV/VA4PHSWBnfB5eyrCMTWvyOMrZaGxtratNWcmh+Q2dLASvmzJ
         nftA==
X-Gm-Message-State: APuU4Z+9FKYRx5d0ScZVsDTb0xeR6Vo7t8O8nz9hjNfvm2/+TtLeLi0X
	jqJL6Z1Q9/CO+6J45F+Fda7hTpzcfNcjEf7zDd1z7aFxU8E2HpE2Bp+qJaRa6k7Z8KE=
X-Gm-Gg: AZFdTZdQc7dwSayq9xyte9lAQFnEihPjehI6hbzj6so8rIF7SNxH8Tka8xwKzNDeG3D
	oLErRV8lO13oRCuNyKUVkUZyF4+clEoyBSU+ZhRxYQ8wqmMt/RoEAHGiTjdTWunZo/rngXouyKE
	5frxI4RkJYNSUxUKQw4RV83bL72W4uVVb7wiBYPJoh14TVxVobgz1fkJxJhCj0TYYhOPryakwkC
	jCfvNjsJBUJZZZxVmQ2HVHpT9wyX7+5bg01aCF24W0fq9akALWfmZ5cvS6Z4aIJrA/JwUZluA0o
	jf3q9tzjdW7BttdXmA6LLCFLNUH8tCOHuyqRnup7yOFLN66PafIqPx+BkdTgA0u6soqPujUPQCl
	HPVAbP8k6sTgDTP04rtIWn4FCbsN8fwZ4GXXdzP5XC4GHIrHIUJMTkvkbQxfZyTJYyPTJrFHyBV
	wPIPI+fyM2X18K54Xbp78LczU1LHig9wzHJkEgrrObim1wfITJjK1CYfctiFwa678LjaLgreSc7
	bO3lr2H1gz8uE2lMZmLJqrAP5cpDHabsxdSZoOcPqVz3gJGNsXDT7+7pUo2j1ils7ELr66Dx2xI
	5jx0HKaTa4Nzx3JnzC5Y7EbBSetyZUXwZqfg1GSsNfkx5htT3/Dhkh3t1NdIYOviXULrRBLftkY
	17HcX8Kur1QHaksRYXFLJ6orlHHtg8Hx6l09M
X-Received: by 2002:a05:6808:e8c:b0:577:2255:61b5 with SMTP id 5614622812f47-57a0b03bd9amr40707758b6e.30.1796100083724;
        Mon, 30 Nov 2026 20:41:23 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34250fa1sm24824881b6e.5.2026.11.30.20.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:22 -0800 (PST)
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
Subject: [PATCH bpf-next v1 27/73] bpf: Restore the sections of the call when a frame is cancelled
Date: Tue,  1 Dec 2026 05:38:54 +0100
Message-ID: <1a6321d2664b8e4e080eecfed9a4921f849f5463.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=23470; h=from:subject:message-id; bh=gTYgFIoYkqxV+dM5rYnmyqkcsn4L09hWR2fRImoAm44=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb15EfHzYapPd+1cbxycd6fGe8dTUYF1i3ObPFzmfzLNY p6nQUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlYLmZk+PxJv+Z6XcnPwCtRz3pDzT zS6zheJvPMvvJR6c/R92xm/xkZzgkunLryeP6s0LVz76k+kXe/Nu32keTDvy7m+8yeOlv5Fy8A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a callee that leaves a section of its caller makes the caller
hold one section less, also when the callee is cancelled right after:

  static void refill(void)        /* called with preemption disabled */
  {
          while (!idle) ;         /* loop 1 */
          bpf_preempt_enable();   /* drop the lock of the caller */
          while (!ready) ;        /* loop 2 */
          bpf_preempt_disable();  /* take it again */
  }

If the kernel cancels refill() in loop 1, the caller is still in its
section. In loop 2 it is in none. The pad of the call would have to enable
preemption in the first case only, and no hidden slot of the caller can
follow what a callee does, so the program is rejected.

Record in each frame how many RCU and preempt sections the state was in
when the frame was called, and let the landing pad bring the frame back to
that. The pad still leaves the sections that the frame entered, and now
enters again the sections of its callers that the frame left: the pad of
loop 2 calls bpf_preempt_disable(). A pad reads nothing under a section,
so only the count has to be right. The caller is then in the sections of
its call wherever the callee was cancelled. A recursive function that
leaves the section of its caller loads again as well.

Three cases need care:

- A release may sleep, so the pad enters sections after all of its
  releases. A frame can also be back in a section of its caller while it
  holds an iterator whose destructor may sleep. The pad then leaves that
  section too before the release and enters it again afterwards. Such a
  release is rejected when the pad cannot do that: the program is not
  sleepable, a caller holds a lock or irq flags, the frame has never left
  the section, or it holds the object on some paths only.
- A pointer that no location holds is released through its hidden slot,
  and the state at the site does not say what releases it. If the pad
  cannot sleep there (no_place_atomic), none of its releases may sleep.
- A section also protects the RCU pointers of the callers. While the pad
  releases the pointers, the sections that the frame left are not entered
  yet. If nothing protects RCU pointers at that point, the main pass no
  longer trusts the RCU pointers of any frame.

Two cases stay rejected. A function gets no hidden slots for its sections
once a callee has left one of them. And a callee that has left a section
of its caller on some paths to a site only gets no landing pad there.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  17 +-
 kernel/bpf/pads.c                             | 152 ++++++++++++++++--
 kernel/bpf/verifier.c                         |  36 ++++-
 .../selftests/bpf/progs/verifier_barrier.c    |  13 +-
 4 files changed, 186 insertions(+), 32 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index ae407b6a14ab..d101bda70824 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -558,8 +558,20 @@ struct bpf_pad_plan {
 	bool visited;
 	bool used;			/* the program keeps the site, see bpf_pads_mark_used() */
 	bool failed;			/* a state made the conflict an error of the pass */
-	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
+	/*
+	 * How many sections of each class the frame has entered since its call. Less than 0: it
+	 * has left that many sections of its callers, and the pad enters them again.
+	 */
+	s8 sections[BPF_PAD_NR_SECTIONS];
 	u8 sections_differ;		/* bit per class: the states differ in the number */
+	/*
+	 * A release of the pad may sleep while the frame is in that many sections of its callers.
+	 * The pad leaves them too before it releases pointers, and enters them again afterwards.
+	 */
+	u8 outside[BPF_PAD_NR_SECTIONS];
+	/* a state that set 'no_place' was where the pad cannot sleep, see pad_can_sleep() */
+	bool no_place_atomic;
+	/* enum bpf_pad_conflict: no location has a pointer. No error if a hidden slot has it. */
 	u8 no_place;
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
@@ -665,6 +677,9 @@ struct bpf_func_state {
 	u32 entry_refs;
 	u32 entry_rcu_locks;
 	u32 entry_preempt_locks;
+	/* the sections of the state when the frame was called. A landing pad restores them. */
+	u32 call_rcu_locks;
+	u32 call_preempt_locks;
 	struct bpf_retval_range callback_ret_range;
 	bool in_callback_fn;
 	bool in_async_callback_fn;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 7dbb09ce6c2b..e8632ba11e0b 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -98,6 +98,9 @@
  * cancellation on from its unwind label to the unwind_goto after its own call, see bpf_call_cb().
  * The frame that the kernel called leaves with exit, and the program returns the value of the
  * cancellation: bpf_cancelled_retval(), which goes by the program type.
+ *
+ * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
+ * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
  */
 #include <linux/bpf.h>
 #include <linux/bpf_verifier.h>
@@ -114,6 +117,11 @@ BTF_ID(func, bpf_local_irq_restore)
 BTF_ID(func, bpf_res_spin_unlock)
 BTF_ID(func, bpf_res_spin_unlock_irqrestore)
 
+/* The kfuncs that enter a section, indexed by enum bpf_pad_class */
+BTF_ID_LIST(pad_enter_kfuncs)
+BTF_ID(func, bpf_rcu_read_lock)
+BTF_ID(func, bpf_preempt_disable)
+
 BTF_ID_LIST(pad_obj_drop)
 BTF_ID(func, bpf_obj_drop)
 BTF_ID(func, bpf_percpu_obj_drop)
@@ -134,6 +142,11 @@ static struct bpf_insn release_call(enum bpf_pad_class class)
 	return BPF_CALL_KFUNC(0, pad_kfuncs[class]);
 }
 
+static struct bpf_insn enter_call(enum bpf_pad_class class)
+{
+	return BPF_CALL_KFUNC(0, pad_enter_kfuncs[class]);
+}
+
 static bool is_obj_drop(const struct bpf_insn *insn)
 {
 	return bpf_pseudo_kfunc_call(insn) && !insn->off &&
@@ -306,6 +319,17 @@ static int get_release(struct bpf_verifier_env *env, const struct bpf_insn *insn
 	return err ? BPF_CONFLICT_NO_RELEASE : 0;
 }
 
+static bool call_sleeps(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	const struct bpf_func_proto *fn;
+	struct bpf_call_arg_meta meta;
+
+	if (bpf_helper_call(insn))
+		return !bpf_get_helper_proto(env, insn->imm, &fn) && fn->might_sleep;
+	return !bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta) &&
+	       bpf_is_kfunc_sleepable(&meta);
+}
+
 struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind)
 {
 	struct bpf_pad_plan *plan;
@@ -447,14 +471,53 @@ void bpf_pads_free_moved(struct bpf_pads_moved *moved, u32 cnt)
 	}
 }
 
-/* How many sections of @class the current frame of @st has entered and not left */
-static u32 frame_sections(const struct bpf_verifier_state *st, enum bpf_pad_class class)
+/*
+ * Returns how many sections of @class the current frame of @st is in beyond those of its call. The
+ * number is negative if the frame has left sections of its callers.
+ */
+static int frame_sections(const struct bpf_verifier_state *st, enum bpf_pad_class class)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+
+	if (class == BPF_PAD_RCU)
+		return st->active_rcu_locks - frame->call_rcu_locks;
+	return st->active_preempt_locks - frame->call_preempt_locks;
+}
+
+/*
+ * Returns how many sections of @class of its callers the current frame of @st is still in. Its pad
+ * is in that many when it releases pointers.
+ */
+static int caller_sections(const struct bpf_verifier_state *st, enum bpf_pad_class class)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 
 	if (class == BPF_PAD_RCU)
-		return st->active_rcu_locks - frame->entry_rcu_locks;
-	return st->active_preempt_locks - frame->entry_preempt_locks;
+		return min(st->active_rcu_locks, frame->call_rcu_locks);
+	return min(st->active_preempt_locks, frame->call_preempt_locks);
+}
+
+/*
+ * Can the pad of the current frame of @st call a function that may sleep, when it releases
+ * pointers? It has released the locks of the frame and left its sections by then. So the program
+ * has to be sleepable, and the callers must hold no lock or irq flags and be in no section. With
+ * @leaves the pad leaves the sections of the callers too, see bpf_pad_visit(). It may do that only
+ * if the frame has left each of them since its call: entry_rcu_locks and entry_preempt_locks are 0.
+ */
+static bool pad_can_sleep(const struct bpf_verifier_state *st, bool leaves)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	int i;
+
+	if (!st->in_sleepable || frame->entry_rcu_locks || frame->entry_preempt_locks)
+		return false;
+	for (i = 0; i <= st->curframe; i++)
+		if (st->frame[i]->in_rcu_callback_fn)
+			return false;
+	for (i = 0; i < frame->entry_refs; i++)
+		if (st->refs[i].type != REF_TYPE_PTR)
+			return false;
+	return leaves || (!caller_sections(st, BPF_PAD_RCU) && !caller_sections(st, BPF_PAD_PREEMPT));
 }
 
 static int ref_class(const struct bpf_reference_state *ref)
@@ -1102,6 +1165,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 			if (ref->type == REF_TYPE_PTR &&
 			    (err == BPF_CONFLICT_NO_PLACE || err == BPF_CONFLICT_CALLER_SAVED)) {
 				plan->no_place = err;
+				/* nothing here says what releases it: see settle_plan() */
+				plan->no_place_atomic |= !pad_can_sleep(st, false);
 				continue;
 			}
 			if (err)
@@ -1156,18 +1221,21 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
  * holds to the record of the site, also if it holds nothing. Returns the record, whose 'conflict'
  * says why the pad cannot be generated, or an ERR_PTR().
  *
- * Sections: the pad leaves as many as the frame has entered. That is a number of calls in the
- * code of the pad, so it has to be the same on all visits, or the function gets hidden slots.
- *
- * Returns the plan. It tells whether there is a conflict.
+ * The pad leaves as many sections as the frame has entered and enters as many as the frame has left
+ * of its callers, see frame_sections(). These calls are code of the pad, so the number has to be
+ * the same in all states, or the function needs hidden slots. If a release may sleep while the
+ * frame is back in a section of a caller, the pad leaves the sections of the callers too before it
+ * releases pointers, and enters them again afterwards ('outside' of the record). pad_can_sleep()
+ * says whether it may.
  */
 struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, int insn_idx,
 				   enum bpf_site_kind kind)
 {
+	const struct bpf_pad_ent *ent;
 	struct bpf_pad_plan *plan;
-	u32 class, nr;
-	int err;
+	int i, class, nr, out, err;
+	bool sleeps = false;
 
 	plan = bpf_pad_plan_get(env, insn_idx, kind);
 	if (!plan)
@@ -1178,13 +1246,27 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 	if (err < 0)
 		return ERR_PTR(err);
 	plan->conflict = err;
+	for (i = 0; !err && i < plan->nr_ents; i++) {
+		ent = &plan->ents[i];
+		if (ent->ref < 0 || ent->class < BPF_PAD_REF || !call_sleeps(env, &ent->release))
+			continue;
+		sleeps = true;
+		/* an iterator that RCU protects is destroyed first, where the pad cannot sleep */
+		if (ent->rcu || !pad_can_sleep(st, true))
+			plan->conflict = BPF_CONFLICT_NO_RELEASE;
+	}
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++) {
 		nr = frame_sections(st, class);
-		if (nr > BPF_PAD_MAX_SECTIONS)
+		out = sleeps ? caller_sections(st, class) : 0;
+		if (abs(nr) + 2 * out > BPF_PAD_MAX_SECTIONS)
 			plan->conflict = BPF_CONFLICT_TOO_MUCH;
 		else if (plan->visited && plan->sections[class] != nr)
 			plan->sections_differ |= BIT(class);
+		/* no hidden slot tells how many sections of its callers a frame is in */
+		if (plan->visited && plan->outside[class] != out && !plan->conflict)
+			plan->conflict = BPF_CONFLICT_SECTIONS_DIFFER;
 		plan->sections[class] = nr;
+		plan->outside[class] = out;
 	}
 	plan->visited = true;
 	return plan;
@@ -1416,8 +1498,8 @@ void bpf_pad_note_section(struct bpf_verifier_env *env, enum bpf_pad_class class
 	};
 
 	if (enter)
-		note_acquire(env, sub, env->insn_idx, &ent, 0, frame_sections(st, class));
-	else if (frame_sections(st, class))
+		note_acquire(env, sub, env->insn_idx, &ent, 0, max(frame_sections(st, class), 0));
+	else if (frame_sections(st, class) > 0)
 		note_release(env, sub, class, 0, 0);
 	else
 		bpf_pad_no_slots(env, class_group(class));
@@ -1517,6 +1599,7 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
  * frame: a section or irq flags may be all that protects it, see in_rcu_cs().
  */
 enum pad_turn {
+	/* the sections of the callers that the frame left are entered after all three */
 	PAD_TURN_RCU_ITERS,
 	PAD_TURN_LOCKS,
 	PAD_TURN_POINTERS,
@@ -1529,6 +1612,24 @@ static enum pad_turn release_turn(const struct bpf_pad_ent *ent)
 	return ent->class < BPF_PAD_REF ? PAD_TURN_LOCKS : PAD_TURN_POINTERS;
 }
 
+/*
+ * Returns how many sections of @class the pad of @plan leaves before it releases pointers: those
+ * that the frame entered, and those of its callers if a release may sleep
+ */
+static int pad_leaves(const struct bpf_pad_plan *plan, enum bpf_pad_class class)
+{
+	return max(plan->sections[class], 0) + plan->outside[class];
+}
+
+/*
+ * Returns how many sections of @class the pad of @plan enters after the pointers: those of its
+ * callers that the frame left, and those that the pad left for a release that may sleep
+ */
+static int pad_enters(const struct bpf_pad_plan *plan, enum bpf_pad_class class)
+{
+	return max(-plan->sections[class], 0) + plan->outside[class];
+}
+
 /* Emit the releases of @plan whose turn it is, the last one first. Returns the number of insns. */
 static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 			enum pad_turn turn, struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
@@ -1567,9 +1668,13 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	n = release_ents(env, plan, PAD_TURN_RCU_ITERS, buf, aux);
 	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
-		for (i = 0; i < plan->sections[class]; i++)
+		for (i = 0; i < pad_leaves(plan, class); i++)
 			buf[n++] = release_call(class);
 	n += release_ents(env, plan, PAD_TURN_POINTERS, &buf[n], &aux[n]);
+	/* the sections of the callers: last, a release of a pointer may sleep */
+	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
+		for (i = 0; i < pad_enters(plan, class); i++)
+			buf[n++] = enter_call(class);
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, subprog));
 	if (bpf_ret_reg_pair(env, subprog))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
@@ -1588,8 +1693,9 @@ static bool released_first(const struct bpf_pad_plan *plan, const struct bpf_pad
 		    (release_turn(other) == release_turn(ent) && other > ent))
 			return false;
 	}
+	/* the pad leaves sections before it releases pointers, and enters sections after them */
 	return release_turn(ent) != PAD_TURN_POINTERS ||
-	       (!plan->sections[BPF_PAD_RCU] && !plan->sections[BPF_PAD_PREEMPT]);
+	       (!pad_leaves(plan, BPF_PAD_RCU) && !pad_leaves(plan, BPF_PAD_PREEMPT));
 }
 
 /*
@@ -1626,9 +1732,19 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	err = err ?: plan->no_place;
 	for (i = 0; !err && i < plan->nr_ents; i++)
 		err = settle_ent(env, plan, &plan->ents[i]);
+	/*
+	 * A pointer that had no location is released through its hidden slot. In a state that had
+	 * such a pointer the pad could not sleep, so no release of the pad may sleep.
+	 */
+	for (i = 0; !err && plan->no_place_atomic && i < plan->nr_ents; i++)
+		if (plan->ents[i].class >= BPF_PAD_REF && call_sleeps(env, &plan->ents[i].release))
+			err = BPF_CONFLICT_NO_RELEASE;
 	for (class = 0; !err && class < BPF_PAD_NR_SECTIONS; class++) {
 		release = release_call(class);
-		if (plan->sections[class])
+		if (pad_leaves(plan, class))
+			err = get_release(env, &release);
+		release = enter_call(class);
+		if (!err && pad_enters(plan, class))
 			err = get_release(env, &release);
 	}
 	return err;
@@ -2059,6 +2175,10 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		print_ent(env, &plan->ents[j]);
 	if (plan->conflict)
 		verbose(env, "conflict: %s\n", why[plan->conflict]);
+	else if (plan->outside[BPF_PAD_RCU] || plan->outside[BPF_PAD_PREEMPT])
+		verbose(env, "rcu=%d preempt=%d sleeps outside rcu=%d preempt=%d\n",
+			plan->sections[BPF_PAD_RCU], plan->sections[BPF_PAD_PREEMPT],
+			plan->outside[BPF_PAD_RCU], plan->outside[BPF_PAD_PREEMPT]);
 	else
 		verbose(env, "rcu=%d preempt=%d\n", plan->sections[BPF_PAD_RCU],
 			plan->sections[BPF_PAD_PREEMPT]);
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d168f7b6e677..7681782ef66c 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11452,6 +11452,8 @@ static int setup_func_entry(struct bpf_verifier_env *env, int subprog, int calls
 	callee->entry_refs = state->acquired_refs;
 	callee->entry_rcu_locks = state->active_rcu_locks;
 	callee->entry_preempt_locks = state->active_preempt_locks;
+	callee->call_rcu_locks = state->active_rcu_locks;
+	callee->call_preempt_locks = state->active_preempt_locks;
 	err = set_callee_state_cb(env, caller, callee, callsite);
 	if (err)
 		goto err_out;
@@ -11897,6 +11899,8 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 	callee->entry_refs = entry.acquired_refs;
 	callee->entry_rcu_locks = entry.active_rcu_locks;
 	callee->entry_preempt_locks = entry.active_preempt_locks;
+	callee->call_rcu_locks = entry.active_rcu_locks;
+	callee->call_preempt_locks = entry.active_preempt_locks;
 
 	account_current_path(env);
 	env->subprog_info[subprog].on_its_own = true;
@@ -21762,14 +21766,17 @@ static bool frame_is_top(const struct bpf_verifier_state *st)
 	       frame->in_exception_callback_fn;
 }
 
-/* The current frame of @st holds resources that it acquired since its entry */
+/*
+ * The current frame of @st holds resources that it acquired since its entry, or it is in other
+ * sections than it was called in: more of them, or fewer, where it has left one of a caller
+ */
 static bool frame_holds_resources(const struct bpf_verifier_state *st)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 
 	return st->acquired_refs != frame->entry_refs ||
-	       st->active_rcu_locks != frame->entry_rcu_locks ||
-	       st->active_preempt_locks != frame->entry_preempt_locks;
+	       st->active_rcu_locks != frame->call_rcu_locks ||
+	       st->active_preempt_locks != frame->call_preempt_locks;
 }
 
 /*
@@ -21889,12 +21896,13 @@ static void unmark_stack_obj(struct bpf_verifier_env *env, int id)
  * its entry. Do to the current state what the calls of the pad do to it, with the functions that
  * such a call of the program ends up in, and unmark_stack_obj(). The callers may have pointers that
  * are good as long as a lock or a section is held.
+ * @plan: the plan of the site that the state has visited.
  */
-static int release_frame_resources(struct bpf_verifier_env *env)
+static int release_frame_resources(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
 	struct bpf_verifier_state *st = env->cur_state;
 	struct bpf_func_state *frame = cur_func(env);
-	u32 refs = st->acquired_refs;
+	u32 rcu, preempt, refs = st->acquired_refs;
 	struct bpf_reference_state *ref;
 	int id, err;
 
@@ -21917,10 +21925,22 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 	/* A lock is gone, or an object was freed under the lock of a caller who may point to it. */
 	if (st->acquired_refs != refs)
 		invalidate_non_owning_refs(env);
-	st->active_rcu_locks = frame->entry_rcu_locks;
-	st->active_preempt_locks = frame->entry_preempt_locks;
+	/*
+	 * When the pad releases the pointers, it has left the sections of the frame, and those of
+	 * the callers too if a release may sleep ('outside'). It enters the sections of the call
+	 * again only afterwards. If nothing protects RCU pointers in between, they are invalidated.
+	 */
+	rcu = min(st->active_rcu_locks, frame->call_rcu_locks);
+	preempt = min(st->active_preempt_locks, frame->call_preempt_locks);
+	rcu -= min(rcu, plan->outside[BPF_PAD_RCU]);
+	preempt -= min(preempt, plan->outside[BPF_PAD_PREEMPT]);
+	st->active_rcu_locks = rcu;
+	st->active_preempt_locks = preempt;
 	if (!in_rcu_cs(env))
 		invalidate_rcu_protected_refs(env);
+	/* After the pad the caller is in the sections of its call, wherever the callee left. */
+	st->active_rcu_locks = frame->call_rcu_locks;
+	st->active_preempt_locks = frame->call_preempt_locks;
 	return 0;
 }
 
@@ -21998,7 +22018,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	if (plan->conflict)
 		goto out;
 
-	err = release_frame_resources(env);
+	err = release_frame_resources(env, plan);
 	if (err)
 		goto out;
 	bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0],
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 302dccd68de9..cb6ae13141ae 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -162,17 +162,16 @@ static __naked __noinline __used int recurse_in_frames(void)
 }
 
 /*
- * This prog loads on a kernel where the check of a recursion returns 0 to the caller, which goes on
- * and leaves the section. Here the check unwinds, and no landing pad serves the call in the prog.
- * The function leaves the section of its caller and enters one of its own. When its first check
- * fails the prog is in the section that it entered. When a deeper one does the pad of the function
- * has left the only section there is. A pad is a fixed number of calls, and no store of the prog
- * can count what its callee leaves: a hidden slot follows the insns of its own frame.
+ * The function leaves the section of its caller and enters one of its own. Here the check of the
+ * recursion unwinds. A frame is unwound with the sections of its call, so the prog is in one
+ * section at its call whichever check fails: the first one, when nothing has left the section, or
+ * a deeper one, when the frame in between is in as many sections as it was called in and its pad
+ * has no call. The pad of the prog leaves that one section.
  * Without CAP_PERFMON there is no pad, and no way out of a recursion that is too deep.
  */
 SEC("tc")
 __description("a recursion needs CAP_PERFMON")
-__failure __msg("landing pad of call at 2: conflict: the number of sections differs")
+__success
 SPECULATES
 __failure_unpriv
 __msg_unpriv("landing pad of recursion check at 6: conflict: the program is loaded without CAP_PERFMON")
-- 
2.53.1-Meta

