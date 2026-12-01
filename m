Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100060;
	b=i10DX14zn7gXPrY+fGvBImsqR5QkIzIbY1hceH0zNhrFYGiZR/ie3MWSxSl7x4i+eVRk
	 VUZBPtzmFx59Kn2y8jlVgB2BKtIQsDtJCIxBPxSdupWjwBfoyWeX2qmi1fKCbwjQnaMU6
	 ncn2MtCcS+eG4hih87vBPxNBAbnlY6b1M8HAtefoS1QsByR4EWR8QksIr5FZRG7fXI14U
	 7F7q7VCjk6AcXZMA3C6T9PH7jBJDM3uet/4HNHs2JJwFmtxDz5w61gyYx62VOMVlT+KNg
	 mLb+T7lJctEXUJmthBcO4/lW6BpxoYmZE/2TM1h4btpWYuNcaRq+vguMey26E6vhr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=VMRc5ayzmVXAqSklwJYxQUtTmH4EFk/XzNJVLuvzc00=;
	b=NvA5IswffZY/nd6axSLoO6HE38EpMkhZoMyXxMKXm6esVLSx01tG4OXaRuXddqoQtNCF
	 3xS6FBdXIoxkx+r5l982VvOs19C7UZjqMRChKAt5UffRnl10klxIx0ML9ZFdYK8EAAiOE
	 vCW96k5VafQEgLDNzo2lRLCDJ084hgpPZQqgMwFHWKEQ4H5Rfia60yStA5cnfC3NkVahr
	 d4hpWcjVVXVCZGmVRdGgEHsh9bFIDIBXhK/L2tw+EBieR/PpxOf2KLTwjTxTbxO8Cl1SN
	 LeRbx9iyHsxosnpfiQHG2BOjqLFUzVWYfSDYyGSP5H5cB030j39tPeUhi4um1xwcvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdZnDt+i;
	arc=none smtp.remote-ip=209.85.210.67
Received: from mail-ot1-f67.google.com (mail-ot1-f67.google.com [209.85.210.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3D0606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdZnDt+i
Received: by mail-ot1-f67.google.com with SMTP id 46e09a7af769-86288992de5so8169366a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100058; x=1796704858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMRc5ayzmVXAqSklwJYxQUtTmH4EFk/XzNJVLuvzc00=;
        b=xdZnDt+i3R4EwWGoyQxaYA3czhvftSzXgZWz8W1YmItoEyZF65b3eEyB9CUFyl5c4C
         r8XX/4Df7nfAkCFSfOz4tiIx2gVXZ7XghPDsyKrHNQXt/u/QleZc5snSdtW72IUb+Ikz
         R/3NorvzUCj+1f8vqdyFKf9qowiV158PtVt5B4Jzcbeqk7O39Ke972JoJs93FqemGEAL
         VoO85zSfTJGPHwmzT/cbcksDXRZJbcAeMBlY4Uhbo3GExd6j6XWohwL7IZcSoVF34Nle
         g+Q+3iUy22p3o1n01pn2+TeCkjIMyvWT+SPQION3GOxr536Upoww8CPec7yPuF4V6xzV
         J5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100058; x=1796704858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMRc5ayzmVXAqSklwJYxQUtTmH4EFk/XzNJVLuvzc00=;
        b=o303Qodr04uInRJHSBL3s8SOL7wgTZusAcY040SImGoB4cTg8yZYeSAvOqvqJ58dzf
         6+u7rpSH2DUSz7CanC0mVFHH8ywtj2zdViUNUak1K67hvqmin9CTTsGncqExJ+VQJfYZ
         jNdDTp0Z6cke7ZG8qk3JCi+ViLqT0jN2JGZb8mTuv2hBvxTDtRrHcgAZFWvPEicvUud8
         7rBueDlIZq7Tu09fEqaf1gJR051hOfj6I8Ax3GyuvcG+/9iinj2Mvz/hz/SyY1ieuGbx
         pgBVms1gjCAlhweJILdhzbS5mCxMcahBQe/SnbWXhIv87aRySput8sGLUIjdbKA3iott
         RxsA==
X-Gm-Message-State: APuU4Z9al3y3mxvIGtnnKkcyUu3uREtUIVLHOJGc31aHIylKYmUWRih+
	sveQ4KbTPgK02hPyJNGSl1V1B9KUEZi/iLeuNd8eYBW5omwnfzSABIOEFKlbnlJe2TM=
X-Gm-Gg: AZFdTZePTMfXvY6Xp5win2BlJMJeuujy3FIUXgAevI5MRyeFR4R4ACuUxY0NbH3cfFg
	LAAs025Rl1UrQZm+w8JOhjZYK4cMI8XPstiEKj0cc40ubVuZOf9wDgWlRd60zsoTxxklcNMPFfO
	u+9tVLzp0rNrMJBVu9oLMCGbeYIdikm0QyKWZZhQiGKIheZ4m9IqmwrWSJG+izYMqelRt17S5Kh
	YJZzDwDfx0RyG46Nt9SC8l4FhAVQsvfSL2yXaecpBkCQ10VFm5UNJOJt53ISrh2YdvbnVHccedM
	mXlqWvdaVdNWYlvPNf12dyuPdzj+d8TAUK49TROXXXWpQRUOlyw93zGF6w+Aq8mHIJiiuwNZLi/
	wFbjWGfXJ1OvfHc/DBQu6Kz/60dEv6or/mZ0aZr24rfsAS4hsCrtKsgFmRCB0IjdKcRVzvx/4KW
	QH8F1CBH5Wz8UIreNUUDJkWCbpBxhtGWeft6KrcqCB4wv4fJAjOW+456OFrxKpzvu1r/sfguhFS
	gn3lVzgV4i2P9qqENMmhnmwkYD/i5FUaNqS6FSKd+klTNwZFKD8g5A06b7qL2CLMyEabfTBMLZJ
	dbUiXfrIy9MLF9Qel2TIX3gXHsKfLe2j53yoDkNOypGBNvOunMEPkCX4VRoS6KeoLWmCWp+WUOi
	DgCRwtv0+CcS7EjBJUf7Ay8kuw1YsI8O8K/Mg
X-Received: by 2002:a05:6830:2e01:b0:862:ca3f:37f8 with SMTP id 46e09a7af769-8630927fc7emr28399433a34.26.1796100058101;
        Mon, 30 Nov 2026 20:40:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm15225648a34.7.2026.11.30.20.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:56 -0800 (PST)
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
Subject: [PATCH bpf-next v1 19/73] bpf: Check pointers for NULL in landing pads
Date: Tue,  1 Dec 2026 05:38:46 +0100
Message-ID: <bb98568a64183cb6bdc34de618e044630542cb59.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=26553; h=from:subject:message-id; bh=gNWYycMtII6BEV8tgwJROhD4i4G380WMEsoHa2CD4gs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb25w+o9jF1IYJG/5f/w0o7fI9VqcwEQj9iudrl/3+og9 XLyso5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABNxi2NkuLugpLx4H6/LOfnZM37zRK 27/kD6bfV/6RO7zH0yJfU0ixkZVu23lfDVfyh3noHvy6qTPC+26jF2GHea796WUrH80SQZFgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently all states at a site have to hold the same resources, because
only the program counter tells a landing pad what its frame holds. So the
verifier cannot generate a pad where one path holds a resource and another
does not:

  t = NULL;                                pad: r1 = r6
  if (pid)                                      if r1 == 0 goto +1
          t = bpf_task_from_pid(pid);           call bpf_task_release
  v = wait();     /* can be cancelled */        r0 = 0
  if (t)                                        exit
          bpf_task_release(t);

The program tests the pointer to tell whether it holds the reference. Let
the landing pad do the same, as on the right. The location can be a stack
slot too: rustc keeps an Option of a type with a destructor there.

A release is tested when its location is 0 in all states that do not hold
the resource. If no location is, the verifier still cannot generate the
pad ("a resource is held on some paths only"). A later patch lifts this.
The test works for a pointer and for a lock in a map value. The address of
an object in the stack tells nothing, so all states still have to hold irq
flags, an iterator or a dynptr.

Three cases need care:

- A pointer that the program has not compared with NULL yet at the site
  takes the same test.
- The pad tests before it subtracts the constant offset of the location.
- The test reads 64 bits, and after 'w6 = 0' the upper half of R6 is zero
  only if the program reads it (zext_dst). So a register is a location
  only if its upper half is live at the site (live_hi32_before).

The states at a site no longer hold the same resources, so the order of
the releases is settled when all states have been there (order_ents()). A
pad releases the iterators that RCU protects first, then locks and irq
flags in the reverse of the order in which a state took them, then the
sections, then all other objects and pointers. The verifier cannot
generate a pad only if no order suits all states, for example when two
states took two locks in two orders.

A frame that holds a reference still gets no landing pad. For locks the
test and the order apply from now on.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  21 ++-
 kernel/bpf/liveness.c        |   1 +
 kernel/bpf/pads.c            | 289 ++++++++++++++++++++++++++++-------
 3 files changed, 253 insertions(+), 58 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index dc4694dc55f9..5c34ace286df 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -488,13 +488,13 @@ enum bpf_pad_conflict {
 };
 
 /*
- * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument and the
- * call. The 3 are the insns that leave the frame.
+ * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
+ * the call. The 3 are the insns that leave the frame.
  */
 #define BPF_PAD_MAX_SECTIONS	8
 #define BPF_PAD_MAX_ENTS	8
 #define BPF_PAD_MAX_ARGS	2
-#define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 1) + \
+#define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
 				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 3)
 #define BPF_PAD_MAX_CANDS	6
 
@@ -509,10 +509,18 @@ enum bpf_place_loc {
 /* A location: where a landing pad finds the pointer that a release takes */
 struct bpf_pad_place {
 	u8 loc;			/* enum bpf_place_loc */
+	bool maybe_null:1;	/* a state that holds the resource has not tested the pointer yet */
+	bool null:1;		/* it is 0 in all states that do not hold the resource */
 	s16 at;			/* number of the register | offset from R10 | index in used_maps */
 	s32 delta;		/* the location has the pointer plus 'delta' */
 };
 
+/* The registers and the stack slots of a frame that are 0 */
+struct bpf_pad_nulls {
+	u16 regs;
+	DECLARE_BITMAP(slots, MAX_BPF_STACK_SLOTS);
+};
+
 /* One release of a landing pad: a resource of the frame, the call and where its arguments are */
 struct bpf_pad_ent {
 	u32 origin;		/* the lowest 'origin' of the references that it stands for */
@@ -521,6 +529,7 @@ struct bpf_pad_ent {
 	u32 obj_type;		/* the BTF id of the type, if it is an object of the program */
 	u8 class;		/* enum bpf_pad_class */
 	bool rcu;		/* an iterator that RCU protects: it is destroyed first */
+	bool always;		/* all states hold it */
 	/* per argument of the call: the locations that all states share. The pad uses the first. */
 	u8 nr_cands[BPF_PAD_MAX_ARGS];
 	struct bpf_pad_place cand[BPF_PAD_MAX_ARGS][BPF_PAD_MAX_CANDS];
@@ -541,7 +550,11 @@ struct bpf_pad_plan {
 	bool visited;
 	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
 	u8 nr_ents;
+	bool ordered;			/* see order_ents() */
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
+	/* before[i]: bits of the entries that entry i must stand before, see put_before() */
+	u8 before[BPF_PAD_MAX_ENTS];
+	struct bpf_pad_nulls nulls;	/* in all states so far */
 	/* the subprogs that came back to the call with unwind_exit, in ascending order */
 	u32 *callee;
 	u32 nr_callees;
@@ -1158,6 +1171,8 @@ struct bpf_insn_aux_data {
 	u8 iv_operand;		/* the operand of the jump that tests the iv, + 1 */
 	/* registers alive before this instruction. */
 	u16 live_regs_before;
+	/* those of them whose upper half is alive */
+	u16 live_hi32_before;
 	/*
 	 * Registers that it reads and writes. The arguments of a static function and of callx
 	 * are not in @use_regs. The bits above r10 are not valid.
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 4d04d17603ae..28044f12e9c7 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -2983,6 +2983,7 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 		insn_aux[i].live_regs_before = mask_lo(in) | mask_hi(in);
 		insn_aux[i].use_regs = mask_lo(state[i].use) | mask_hi(state[i].use);
 		insn_aux[i].def_regs = mask_lo(state[i].def);
+		insn_aux[i].live_hi32_before = mask_hi(in);
 		/*
 		 * On architectures where 32-bit operations do not reset upper halves
 		 * of the registers, the verifier needs to zero extend a destination
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 1a0229f754bc..6027e9cca9cc 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -48,7 +48,9 @@
  * see ref_release().
  *
  * All states at a site have to share a location for each release, and the pad has to know whether
- * the resource is held. Only the program counter tells the pad, so all states have to hold it.
+ * the resource is held. If all states hold it, the pad releases it without a test. If a location is
+ * 0 in all states that do not hold it, the pad tests the location first, as a program tests a
+ * pointer for NULL before it releases it. Otherwise the verifier cannot generate the pad.
  *
  * The frames of a program are cancelled one at a time. The pad of a function that the program calls
  * ends in unwind_exit. That returns to the unwind_goto after the call, which leads to the pad of
@@ -325,6 +327,8 @@ struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx
 	if (!plan)
 		return NULL;
 	plan->kind = kind;
+	plan->nulls.regs = U16_MAX;
+	bitmap_fill(plan->nulls.slots, MAX_BPF_STACK_SLOTS);
 	plan->next = aux->pad_plans;
 	aux->pad_plans = plan;
 	return plan;
@@ -485,7 +489,8 @@ static void add_ref_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_r
 	    reg->btf_id == btf_sock_ids[BTF_SOCK_TYPE_MPTCP])
 		return;
 #endif
-	cand[(*nr)++] = (struct bpf_pad_place){ .loc = loc, .at = at, .delta = delta };
+	cand[(*nr)++] = (struct bpf_pad_place){ .loc = loc, .at = at, .delta = delta,
+						.maybe_null = type_may_be_null(reg->type) };
 }
 
 /* Add (@loc, @at) to @cand if @reg points to the stack of the frame of @obj at a constant offset */
@@ -513,13 +518,15 @@ static void add_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_reg_s
 }
 
 /*
- * The places of the current frame of @st that have the handle of @ref, a lock or a pointer, at
- * @insn_idx: R6-R9 and stack slots, then R0-R5, which are dead after a call. If @ref is an object
- * in the stack of a caller @obj is its address.
- * A register or a stack slot that is not live there is no place: the passes that follow use
- * such a register, remove the store to such a slot, and states that differ in it are the same to
- * the main pass. Nor is a slot of the spills around bpf_fastcall calls: they are removed unless the
- * main pass sees another access to the slot, and it does not see the pad.
+ * Find the locations in the current frame of @st that hold the pointer of @ref at @insn_idx: R6-R9
+ * and stack slots, then R0-R5, which a call clobbers. @obj is the address of @ref if that is an
+ * object in the stack of a caller. Returns the number of candidates in @cand.
+ *
+ * A register or a stack slot that is not live at @insn_idx is no location: later passes reuse such
+ * a register and remove the store to such a slot. Nor is a register of which only the lower half is
+ * live: the pad reads 64 bits, and 'w6 = 0' is zero extended only if the program reads the upper
+ * half, see zext_dst. Nor is the slot of a bpf_fastcall spill, which is removed unless the main
+ * pass sees another access to it.
  */
 static int find_cands(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 		      int insn_idx, const struct bpf_reference_state *ref,
@@ -532,7 +539,7 @@ static int find_cands(struct bpf_verifier_env *env, const struct bpf_verifier_st
 	int i, off, nr = 0;
 
 	for (i = BPF_REG_6; i < BPF_REG_FP; i++)
-		if (aux->live_regs_before & BIT(i))
+		if (aux->live_hi32_before & BIT(i))
 			add_cand(cand, &nr, &frame->regs[i], ref, obj, BPF_PLACE_REG, i);
 	for (i = 0; i < bpf_stack_nr_slots(frame); i++) {
 		slot = bpf_stack_slot(frame, i);
@@ -542,7 +549,7 @@ static int find_cands(struct bpf_verifier_env *env, const struct bpf_verifier_st
 			add_cand(cand, &nr, &slot->spilled_ptr, ref, obj, BPF_PLACE_SPILL, off);
 	}
 	for (i = BPF_REG_0; i < BPF_REG_6; i++)
-		if (aux->live_regs_before & BIT(i))
+		if (aux->live_hi32_before & BIT(i))
 			add_cand(cand, &nr, &frame->regs[i], ref, obj, BPF_PLACE_REG, i);
 	return nr;
 }
@@ -661,6 +668,39 @@ static int find_obj_cands(struct bpf_verifier_env *env, const struct bpf_verifie
 	return nr;
 }
 
+static bool reg_is_null(const struct bpf_reg_state *reg)
+{
+	return reg->type == SCALAR_VALUE && tnum_equals_const(reg->var_off, 0);
+}
+
+static void find_nulls(const struct bpf_func_state *frame, struct bpf_pad_nulls *nulls)
+{
+	const struct bpf_stack_state *slot;
+	int i, j;
+
+	memset(nulls, 0, sizeof(*nulls));
+	for (i = BPF_REG_0; i < BPF_REG_FP; i++)
+		if (reg_is_null(&frame->regs[i]))
+			nulls->regs |= BIT(i);
+	for (i = 0; i < bpf_stack_nr_slots(frame); i++) {
+		slot = bpf_stack_slot(frame, i);
+		for (j = 0; j < BPF_REG_SIZE && slot->slot_type[j] == STACK_ZERO; j++)
+			;
+		if (j == BPF_REG_SIZE ||
+		    (bpf_spill_size(slot) == BPF_REG_SIZE && reg_is_null(&slot->spilled_ptr)))
+			__set_bit(i, nulls->slots);
+	}
+}
+
+/* An address in the stack and the address of a map value are never 0 */
+static bool place_is_null(const struct bpf_pad_nulls *nulls, const struct bpf_pad_place *place)
+{
+	if (place->loc == BPF_PLACE_REG)
+		return nulls->regs & BIT(place->at);
+	return place->loc == BPF_PLACE_SPILL &&
+	       test_bit(-place->at / BPF_REG_SIZE - 1, nulls->slots);
+}
+
 /* Copy the candidates for argument @arg that @ent and @new share to @cand. Returns their number. */
 static int common_cands(const struct bpf_pad_ent *ent, const struct bpf_pad_ent *new, int arg,
 			struct bpf_pad_place *cand)
@@ -673,7 +713,8 @@ static int common_cands(const struct bpf_pad_ent *ent, const struct bpf_pad_ent
 			if (old[i].loc != place[j].loc || old[i].at != place[j].at ||
 			    old[i].delta != place[j].delta)
 				continue;
-			cand[n++] = old[i];
+			cand[n] = old[i];
+			cand[n++].maybe_null |= place[j].maybe_null;
 			break;
 		}
 	}
@@ -757,8 +798,6 @@ static int ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 
 	if (!reg)
 		return BPF_CONFLICT_NO_PLACE;
-	if (type_may_be_null(reg->type))
-		return BPF_CONFLICT_NOT_ALWAYS_HELD;
 	if (ref_release(env, ref, reg, false, &ent->release))
 		return BPF_CONFLICT_NO_RELEASE;
 	ent->nr_cands[0] = find_cands(env, st, insn_idx, ref, NULL, ent->cand[0]);
@@ -864,15 +903,115 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
 	return NULL;
 }
 
-/* @new is one more entry of @plan. Returns it, or NULL if there is no memory. */
-static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_pad_ent *new)
+/*
+ * Insert @new into the releases of @plan at @pos. No state that reached the site before held it.
+ * Returns the new release, or NULL if there is no memory.
+ */
+static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_pad_ent *new,
+				   int pos)
 {
+	struct bpf_pad_ent *ent;
+	int i;
+
 	if (!plan->ents)
 		plan->ents = kzalloc_objs(*plan->ents, BPF_PAD_MAX_ENTS, BPF_VERIFIER_GFP);
 	if (!plan->ents)
 		return NULL;
-	plan->ents[plan->nr_ents] = *new;
-	return &plan->ents[plan->nr_ents++];
+	ent = &plan->ents[pos];
+	memmove(ent + 1, ent, (plan->nr_ents++ - pos) * sizeof(*ent));
+	*ent = *new;
+	ent->always = !plan->visited;
+	/* the address of an object in the stack does not tell whether the object is set up */
+	if (ent->class == BPF_PAD_IRQ || ent->class >= BPF_PAD_ITER)
+		return ent;
+	for (i = 0; i < ent->nr_cands[0]; i++)
+		ent->cand[0][i].null = place_is_null(&plan->nulls, &ent->cand[0][i]);
+	return ent;
+}
+
+/*
+ * A state holds the releases @a and @b of @plan and needs @b released before @a. Record that @a
+ * stands before @b. Returns false if another state needs the opposite, directly or through other
+ * releases: no order suits both.
+ */
+static bool put_before(struct bpf_pad_plan *plan, int a, int b)
+{
+	int i;
+
+	if (plan->before[b] & BIT(a))
+		return false;
+	for (i = 0; i < plan->nr_ents; i++)
+		if (i == a || (plan->before[i] & BIT(a)))
+			plan->before[i] |= BIT(b) | plan->before[b];
+	return true;
+}
+
+/* Is @place one of R0-R5, which the calls of a pad clobber? */
+static bool place_is_caller_saved(const struct bpf_pad_place *place)
+{
+	return place->loc == BPF_PLACE_REG && place->at < BPF_REG_6;
+}
+
+/* Is the candidate that settle_ent() is going to take for @ent one of R0-R5? */
+static bool ent_is_clobbered(const struct bpf_pad_ent *ent)
+{
+	int i;
+
+	for (i = 0; i < ent->nr_cands[0] && !ent->always && !ent->cand[0][i].null; i++)
+		;
+	return i < ent->nr_cands[0] && place_is_caller_saved(&ent->cand[0][i]);
+}
+
+/*
+ * Does @a stand before @b where no state orders the two? The pad releases the last one first, and
+ * that has to be the one whose pointer is in R0-R5, see released_first(). Otherwise the one that
+ * came to the frame at the lower insn stands first.
+ */
+static bool ent_stands_before(const struct bpf_pad_ent *a, const struct bpf_pad_ent *b)
+{
+	bool a_clobbered = ent_is_clobbered(a), b_clobbered = ent_is_clobbered(b);
+
+	return a_clobbered != b_clobbered ? b_clobbered : a->origin < b->origin;
+}
+
+/*
+ * All states have reached the site of @plan: sort its releases into an order that suits each state,
+ * see visit_refs(). One exists, because put_before() refused what would close a cycle. Where the
+ * states leave a choice, ent_stands_before() decides, whichever state came first.
+ */
+static int order_ents(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
+{
+	int i, j, k, n = plan->nr_ents, next;
+	u8 row, bit;
+
+	if (plan->ordered)
+		return 0;
+	plan->ordered = true;
+	for (k = 0; k < n; k++) {
+		next = -1;
+		for (i = k; i < n; i++) {
+			for (j = k; j < n; j++)
+				if (plan->before[j] & BIT(i))
+					break;
+			if (j == n && (next < 0 ||
+				       ent_stands_before(&plan->ents[i], &plan->ents[next])))
+				next = i;
+		}
+		/* put_before() keeps cycles out */
+		if (verifier_bug_if(next < 0, env, "the entries of a landing pad have no order"))
+			return -EFAULT;
+		if (next == k)
+			continue;
+		/* swap the two releases, and their rows and columns in 'before' */
+		swap(plan->ents[k], plan->ents[next]);
+		swap(plan->before[k], plan->before[next]);
+		for (i = 0; i < n; i++) {
+			row = plan->before[i];
+			bit = (!!(row & BIT(k)) << next) | (!!(row & BIT(next)) << k);
+			plan->before[i] = (row & ~(BIT(k) | BIT(next))) | bit;
+		}
+	}
+	return 0;
 }
 
 /* Was refs[@child] of @st made from the pointer refs[@parent]? See invalidate_reference(). */
@@ -883,23 +1022,26 @@ static bool ref_is_child(const struct bpf_verifier_state *st, int child, int par
 }
 
 /*
- * The resources with a handle that the current frame of @st acquired: refs[] from
- * entry_refs on, oldest first. Which entry is one of them? What a pad does with an entry is a call
- * with what it finds at a place, so that is what an entry is, like a variable with a destructor. It
- * does not matter which insn acquired what is there: an iterator that is destroyed and made again
- * is one entry, two nodes that one insn in a loop took off a list are two. Where that leaves a
- * choice the origin decides.
- * Every visit has to hold every entry.
- * Locks and irq flags have to be in refs[] in the order of the plan, and so do a pointer and what
- * was made from it.
- * Returns the reason of a conflict.
+ * Add to @plan what the current frame of @st holds at @insn_idx beside its sections: refs[] from
+ * entry_refs on. Returns 0, the enum bpf_pad_conflict that says why the pad cannot be generated, or
+ * a negative errno.
+ *
+ * Each reference is matched with a release of @plan. Two references are one release if the same
+ * call releases them and they share a location, whichever insn acquired them: an iterator that is
+ * destroyed and created again is one release, two nodes that one insn in a loop took off a list are
+ * two. A release need not be held in all states, see settle_ent().
+ *
+ * The pad releases locks and irq flags in the reverse of the order in which a state took them, and
+ * what was made from a pointer before the pointer. Each state records the order of the releases
+ * that it holds, see put_before(), and order_ents() sorts them when all states have been here.
  */
 static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 		      const struct bpf_verifier_state *st, int insn_idx)
 {
 	const struct bpf_reference_state *ref;
-	struct bpf_pad_ent new, *ent;
-	int i, j, arg, pass, pos, err;
+	struct bpf_pad_ent new, *ent, *prev;
+	struct bpf_pad_nulls nulls;
+	int i, j, arg, pass, err;
 
 	/* the pad of a call runs after it: its locations are what is live at the next insn */
 	insn_idx += plan->kind == BPF_SITE_CALL;
@@ -919,34 +1061,45 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 			ent = match_ent(plan, &new, !pass);
 			if (!ent && !pass)
 				continue;
-			if (!ent && plan->visited)
-				return BPF_CONFLICT_NOT_ALWAYS_HELD;
 			if (!ent && plan->nr_ents == BPF_PAD_MAX_ENTS)
 				return BPF_CONFLICT_TOO_MUCH;
-			ent = ent ?: add_ent(plan, &new);
+			if (!ent)
+				ent = add_ent(plan, &new, plan->nr_ents);
 			if (!ent)
 				return -ENOMEM;
 			ent->ref = i;
+			/* the lowest insn that brought it to the frame, in whichever state */
+			ent->origin = min(ent->origin, new.origin);
 			for (arg = 0; arg < BPF_PAD_MAX_ARGS; arg++)
 				ent->nr_cands[arg] = common_cands(ent, &new, arg, ent->cand[arg]);
 		}
 	}
-	for (i = st->frame[st->curframe]->entry_refs, pos = 0; i < st->acquired_refs; i++) {
+	prev = NULL;
+	for (i = st->frame[st->curframe]->entry_refs; i < st->acquired_refs; i++) {
 		ent = held_ent(plan, i);
 		if (!ent || ent->class >= BPF_PAD_REF)
 			continue;
-		if (ent - plan->ents < pos)
+		if (prev && !put_before(plan, prev - plan->ents, ent - plan->ents))
 			return BPF_CONFLICT_ORDER_DIFFERS;
-		pos = ent - plan->ents;
+		prev = ent;
 	}
 	for (i = 0; i < plan->nr_ents; i++)
-		for (j = 0; j < i; j++)
+		for (j = 0; j < plan->nr_ents; j++)
 			if (plan->ents[i].ref >= 0 && plan->ents[j].ref >= 0 &&
-			    ref_is_child(st, plan->ents[j].ref, plan->ents[i].ref))
+			    ref_is_child(st, plan->ents[j].ref, plan->ents[i].ref) &&
+			    !put_before(plan, i, j))
 				return BPF_CONFLICT_ORDER_DIFFERS;
-	for (i = 0; i < plan->nr_ents; i++)
-		if (plan->ents[i].ref < 0)
-			return BPF_CONFLICT_NOT_ALWAYS_HELD;
+	find_nulls(st->frame[st->curframe], &nulls);
+	for (i = 0; i < plan->nr_ents; i++) {
+		ent = &plan->ents[i];
+		if (ent->ref >= 0)
+			continue;
+		ent->always = false;
+		for (j = 0; j < ent->nr_cands[0]; j++)
+			ent->cand[0][j].null &= place_is_null(&nulls, &ent->cand[0][j]);
+	}
+	plan->nulls.regs &= nulls.regs;
+	bitmap_and(plan->nulls.slots, plan->nulls.slots, nulls.slots, MAX_BPF_STACK_SLOTS);
 	return 0;
 }
 
@@ -989,11 +1142,20 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 	return plan;
 }
 
+/* Does the pad test the location of @ent for 0 before the release? */
+static bool ent_is_tested(const struct bpf_pad_ent *ent)
+{
+	return !ent->always || ent->cand[0][0].maybe_null;
+}
+
 /*
- * R@reg = the handle that is at @place. Returns the number of insns.
+ * Emit the insns that load into R@reg the pointer that is at @place. With @test the second insn is
+ * a jump that is taken if the location has 0, and the caller sets its offset. The test comes before
+ * the constant offset of the location is subtracted. Returns the number of insns.
  */
 static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
-		       struct bpf_insn_aux_data *aux, int reg, const struct bpf_pad_place *place)
+		       struct bpf_insn_aux_data *aux, int reg, const struct bpf_pad_place *place,
+		       bool test)
 {
 	const struct bpf_map *map;
 	u64 addr = 0;
@@ -1021,6 +1183,8 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
 		buf[n++] = BPF_MOV64_IMM(reg, place->delta);
 		return n;
 	}
+	if (test)
+		buf[n++] = BPF_JMP_IMM(BPF_JEQ, reg, 0, 0);
 	if (place->delta)
 		buf[n++] = BPF_ALU64_IMM(BPF_ADD, reg, -place->delta);
 	return n;
@@ -1050,18 +1214,22 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 			enum pad_turn turn, struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
 	const struct bpf_pad_ent *ent;
-	int i, arg, n = 0;
+	int i, arg, first, n = 0;
 
 	for (i = plan->nr_ents - 1; i >= 0; i--) {
 		ent = &plan->ents[i];
 		if (release_turn(ent) != turn)
 			continue;
+		first = n;
 		for (arg = 0; arg < BPF_PAD_MAX_ARGS && ent->nr_cands[arg]; arg++)
-			n += load_handle(env, &buf[n], &aux[n], BPF_REG_1 + arg, &ent->cand[arg][0]);
+			n += load_handle(env, &buf[n], &aux[n], BPF_REG_1 + arg, &ent->cand[arg][0],
+					 !arg && ent_is_tested(ent));
 		if (is_obj_drop(&ent->release))
 			aux[n].kptr_struct_meta = btf_find_struct_meta(env->prog->aux->btf,
 								       ent->obj_type);
 		buf[n++] = ent->release;
+		if (ent_is_tested(ent))
+			buf[first + 1].off = n - first - 2;
 	}
 	return n;
 }
@@ -1104,21 +1272,21 @@ static bool released_first(const struct bpf_pad_plan *plan, const struct bpf_pad
 	       (!plan->sections[BPF_PAD_RCU] && !plan->sections[BPF_PAD_PREEMPT]);
 }
 
-/* Is @place one of R0-R5, which the calls of a pad clobber? */
-static bool place_is_caller_saved(const struct bpf_pad_place *place)
-{
-	return place->loc == BPF_PLACE_REG && place->at < BPF_REG_6;
-}
-
 /*
- * The first candidate of @ent is emitted. Can the pad of @plan use it?
- * Returns the reason of a conflict.
+ * Decide how the pad of @plan tells whether @ent is held, see the comment at the top of this file,
+ * and put the candidate that the pad uses first. Returns 0 or why the pad cannot be generated.
  */
 static int settle_ent(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 		      struct bpf_pad_ent *ent)
 {
 	struct bpf_pad_place *cand = ent->cand[0];
+	int i;
 
+	for (i = 0; i < ent->nr_cands[0] && !ent->always && !cand[i].null; i++)
+		;
+	if (i == ent->nr_cands[0])
+		return BPF_CONFLICT_NOT_ALWAYS_HELD;
+	swap(cand[0], cand[i]);
 	if (place_is_caller_saved(&cand[0]) && !released_first(plan, ent))
 		return BPF_CONFLICT_CALLER_SAVED;
 	/* R1 is loaded first */
@@ -1157,7 +1325,10 @@ bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan)
 	return true;
 }
 
-/* 'spin_lock@5(r6-8)': what insn 5 brought to the frame, the arguments of its release */
+/*
+ * Print a release like 'spin_lock@5(r6-8)': what insn 5 brought to the frame, and the locations of
+ * the arguments of its release. 'if not 0' follows if the pad tests the first one.
+ */
 static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *ent)
 {
 	static const char * const class[] = {
@@ -1189,7 +1360,7 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 		if (place->delta && place->loc != BPF_PLACE_IMM)
 			verbose(env, "%+d", -place->delta);
 	}
-	verbose(env, ") ");
+	verbose(env, ")%s ", ent_is_tested(ent) ? " if not 0" : "");
 }
 
 /* Print what the pad of the site at insn @i releases, or why it cannot be generated */
@@ -1239,6 +1410,14 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	struct bpf_pad_plan *plan;
 	int i, err;
 
+	/* the entries take the places that suit all visits, see visit_refs() */
+	for (i = 0; i < env->prog->len; i++) {
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
+			err = order_ents(env, plan);
+			if (err)
+				return err;
+		}
+	}
 	for (i = 0; i < env->prog->len; i++) {
 		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
 			return -EINTR;
-- 
2.53.1-Meta

