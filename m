Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100099;
	b=Ry8fK7zcmmhwnl30lZaDLZcV349Mretm3QQwqlzqEZ7FohPlmC2AWuzycAvaV3ya/E5n
	 a1sn3LLEQ5GZGuWEKevYBq5knsb0Xj5iz1gkdxGftlwCNO/wrtxE8QxOSk36xIV40lXPG
	 KB2LErRtWuTNQZ1dMHqNjI/Vxcckd4Phye8N38Tx3keBGELkE8StkMnCPB5ecmX3X4GkY
	 y4bqFQIZK+wZhf/kOaAaZDQ6Y5R9YKh6SifhTUM9J1uIz6nyBpcIgCL/jhEQyNxuaVOny
	 XCQYj5siM2wdWgj99KhRamAm4sAkP6GF6hc69DCydfkmYeX3Iqy/153EXkBcT3V9iSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=73tXi9L2wxpsmFSw75+iE1PCbrWx0EBNtCDEvrvW4uw=;
	b=OasOf0cznUho/fJCyxKjZw/VA1eqObKXi7rIKVgW90Y0SVANV9fg53M6w/yZESku6Wv4
	 suiNp8IgboVfpQ4U36x74wCrwI9lKa2OkRtzF3vDgzBLqBtYwiWsgx6OOaCBCBRONO4Oh
	 LS7CKIuF0OYK1ur2phFrKE+kxLkRC3bphAkRMwg2+TutsAwDZkTanlzdDEOAqYQDxA51c
	 wEP68atAmSyxzrvGKBqqiLw2DCamuqfIsmqeJ+AlkvZ0J8/i8gJZOaPQZaYXuiL1EdMV0
	 3X8ANaWB4njcnkPDGpRlXnvjEcyQyHSUUfiiD+Qun73WZezdrqh+Y0q6cfkyTahSeDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEHAPT6d;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE42F606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE42F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEHAPT6d
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57ec8937737so515811b6e.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100098; x=1796704898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73tXi9L2wxpsmFSw75+iE1PCbrWx0EBNtCDEvrvW4uw=;
        b=wEHAPT6dhUM461sLNptjIjwJo7k+TSOJYryEv0Bk5TSeyOYmFUTLGgcOQEWHAVQBMk
         bqZvH9qxA+wzFa75PYy+qnTcLnADm01KU8NTunx3f+IJSrZD3iI85qa0/Z4VEilUtyNZ
         5CjmEdkCgUvOSpdNWVoSY7XP2mrqzAcPNyYgxlW96Dykm3IaL4W+l+if/QtrEAmy4CIz
         AwlZxdrPOITN1eByKj0K9lgz5s7KwM16SYoF78Tp+GWPOPDuaxyGSqi/8LhyqeN2b4w5
         /BsrC1k+oQzLlsumwN9JVlRCkSmjziiIElyHEr6RDzIKpR3clc8Kl50izbdlkVwQcwXV
         eSTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100098; x=1796704898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73tXi9L2wxpsmFSw75+iE1PCbrWx0EBNtCDEvrvW4uw=;
        b=xJiWCv/vso0+U7WDJQMc53vMMP7UzG8bGtZvh6VsJ1j6bJ3Kugp1+z11ol1/RzHzG8
         qxlK082sbZURNfhd6UK1AMm1fKaFiOTMn0FwmWVACZh5QYyg1RH36ufBfaWXcyviWBpE
         0++bnFCrIjfLAbxA/PSg50poEjV3VtjukZjKrlFQj6UPbrPLreup/GCAmX4S9h/4XcAd
         NAQRwmclGVaCwVaFjhVONFDnxcJWn9cm+5Tt1Tnp0PlzXviFi+/Ij8QmRqWK8RW9PQsl
         RIa5x2m7ss0GPWiDC6DXgIzl53yzf9TZsnaDf/yUVScZiakoEBvLi/tlS0L0nzUQLS/Z
         /49g==
X-Gm-Message-State: APuU4Z/LAyPp5M/oc4QJHdTzq3J+GWud1Z/qYzh6N7FsZ+P4RcVvLHb3
	YQYZjlvS4EpM8cGO+DRcTG9NI80/uKlSNP2+QkaDpNi7SY55zYKe3skG8lFulgxcEE8=
X-Gm-Gg: AZFdTZdVxf6WSRavqfM2Utce+p34ev43rrJx8hzThPxj63ShWtZJbWNqtxrO11sGw3u
	Usy8oXfD9n/8SsqpKivJ5biCfJZJQuQo0GLkJ1Yt+aL1Rxjvq9aolNY4zFE7a61nRfShhDW0bAf
	dGFQ44okD2tXocqtAq/lC6j26GjPyr3t8qMLiWButJ4RXyx43flObc6uZ9SiLAEkf+ssCCnuY1S
	ixhNCDelizgZxr/yEgItF1Zrd8KPaj6lKvQjgJ8IbDcadNrtJSUdUrhNu5QgeXz42BH/q+Qhr2/
	9GgRQznpoT5O3gUxFByEG5u7g4IyYw+KNBn4LbzY/W11g8Jsv0M65M3BgtvM8ob1js8oq+MMiBP
	u45V8bChGda95m5Ne4uZVMS7eqtESc6IozWsXCEhKz1tRub6YUtxJ/MbYGHlMT7LgSJOLTJf0bE
	RmnAOjZoMwLq4w0Kw3LgpoNp9OcwyvAaT+obhb6VCnoh3UKUxF4c5aVK6ibdHtJxsoLXD3rmwOC
	kKT51Em/cHaigNF/x/1DefMjESpopyCauN0IKIC4WUB6kRsEpNf0EBFE0oND3K4dEay1jAj9JK/
	u9tox8fs56DWwgV6PhJuzpQNuAR1CuWDjS7r6LzlD2QSXzvxFYjGwwYRKdTMaKFKGfqb5N/lcWE
	/f+wLknhMxpgUr9IAZkNCo/1TPh6PNfb0ZbE6+ehuK9fsf1jW9sdZuS9UhQ==
X-Received: by 2002:a05:6808:19a8:b0:564:36f8:ee76 with SMTP id 5614622812f47-57a06b269d2mr34635379b6e.7.1796100097777;
        Mon, 30 Nov 2026 20:41:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34763004sm25319830b6e.8.2026.11.30.20.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:35 -0800 (PST)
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
Subject: [PATCH bpf-next v1 31/73] bpf: Give a callee a hidden slot for the reference that it is handed
Date: Tue,  1 Dec 2026 05:38:58 +0100
Message-ID: <2a0ba738d3b79890759270c0f02f510ffbb28481.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=19733; h=from:subject:message-id; bh=jhK8eOZBRKen/cUousPaPKOSKs9mJB7fDn5R1riJACk=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/5bxtQzi39IfX5h1rLcZLEVv5LwqYsSrww0JcxXhV9O ORnZUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlsaWVk+CqveTzn/dcokbdaHYqP/X 0ELKRq/B9MDfef9NXzWZiDMiPD3F/9uwQ3LF6weu6rSMF99/UcFrOL+5w4o/+lM+PhjHtH2QA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a function that owns a reference which its call hands over gets
no hidden slots for references, because no insn of the function fills a
slot with the pointer. So a callee is rejected when it can be cancelled
where its paths with and without the reference meet, or where no register
or stack slot has the pointer:

        static int consume(struct task_struct *t, bool put)
        {
                if (put)
                        bpf_task_release(t);
                do { ... } while (!p);
                return put;
        }

Give such a function one more slot, which its entry fills from the
argument register. Its release clears the slot like any other, and its
landing pads release through the slots:

        consume:
                *(u64 *)(r10 - 8) = r1
                ...
        pad:    r1 = *(u64 *)(r10 - 8)
                if r1 == 0 goto 1f
                call bpf_task_release
             1: ...

The store at the entry runs however the function is entered. So the
function still gets no slots for references, and is rejected where it
needs them, if it is entered anywhere with nothing to hand over:

- by a call that passes a pointer which the caller does not hold,
- by a call that is verified separately from its callers,
- as a callback or as an exception callback.

A hand-over is no longer free at run time for such a callee. It stores
each argument that it owns at its entry, and its release of one clears the
slot. A callee that needs no hidden slots pays nothing, as before.

The caller and the frames above it get no slots for references, as before:
a slot of the caller would keep the pointer that the callee releases. If
the callee passes the pointer on to a function that releases it, that call
clears the slot which the entry filled, like any other slot of its caller.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  6 ++-
 include/linux/bpf_verifier.h   |  7 +++
 kernel/bpf/pads.c              | 92 +++++++++++++++++++++++++++-------
 kernel/bpf/verifier.c          | 77 +++++++++++++++-------------
 4 files changed, 129 insertions(+), 53 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index d2ea1b4c2a61..447df36c380b 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -1032,7 +1032,11 @@ with ``unwind_exit`` while it owns the reference.
 
 Where a call hands over, the caller and the functions above it get no hidden
 slots for references: a slot of the caller would keep the pointer that the
-callee releases. The callee gets none either.
+callee releases. The callee can have them. Its entry then stores the argument
+register in one more slot, however the function is entered. So the callee gets
+no such slots if it is entered anywhere with nothing to hand over: as a
+callback, by a call that is checked on its own, or with a pointer that the
+caller does not hold.
 
 A hand-over does not help where the caller needs a hidden slot at a site of its
 own. There the call clears the slot for the callee::
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 0f68e01ce036..79b0d5f7d4fa 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -658,6 +658,11 @@ struct bpf_pad_note {
 	u8 keep_r0: 2;
 	/* The insn releases a reference of a caller of the frame, see took_ref_of_caller() */
 	u8 for_caller: 1;
+	/*
+	 * A note of the first insn of a function: its call hands over the reference in R'src', and
+	 * a store at the first insn fills the slot, see bpf_pad_note_entry()
+	 */
+	u8 entry: 1;
 };
 
 /* The plans and the notes of an insn in the snapshot of a pass, see bpf_pads_move() */
@@ -2241,6 +2246,8 @@ int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee);
 void bpf_pad_no_slots(struct bpf_verifier_env *env, enum bpf_pad_group group);
 void bpf_pad_note_acquire(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
 void bpf_pad_note_release(struct bpf_verifier_env *env, int idx);
+void bpf_pad_note_entry(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+			int regno, int idx);
 bool bpf_pad_reg_is_handle(const struct bpf_reg_state *reg, const struct bpf_reference_state *ref);
 void bpf_pad_states_meet(struct bpf_verifier_env *env, const struct bpf_verifier_state *a,
 			 const struct bpf_verifier_state *b);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 7d768e4aa8fd..985369fbb57c 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1437,6 +1437,19 @@ static struct bpf_pad_note *pad_note_get(struct bpf_verifier_env *env, int insn_
 	return aux->pad_note;
 }
 
+/* One more note for the insn of @head. NULL if there is no memory. */
+static struct bpf_pad_note *chain_note(struct bpf_verifier_env *env, struct bpf_pad_note *head)
+{
+	struct bpf_pad_note *note = kzalloc_obj(*note, BPF_VERIFIER_GFP);
+
+	if (!note)
+		return NULL;
+	env->mem += sizeof(*note);
+	note->next = head->next;
+	head->next = note;
+	return note;
+}
+
 /*
  * Returns the note of the insn at @insn_idx for what it acquires of @group, or NULL if there is no
  * memory. An insn has one note. With @chain, for the call of a subprog, it has one per group: the
@@ -1450,15 +1463,9 @@ static struct bpf_pad_note *acquire_note_get(struct bpf_verifier_env *env, int i
 	if (!head || !chain)
 		return head;
 	for (note = head; note; note = note->next)
-		if (!note->acquires || class_group(note->ent.class) == group)
+		if (!note->entry && (!note->acquires || class_group(note->ent.class) == group))
 			return note;
-	note = kzalloc_obj(*note, BPF_VERIFIER_GFP);
-	if (!note)
-		return NULL;
-	env->mem += sizeof(*note);
-	note->next = head->next;
-	head->next = note;
-	return note;
+	return chain_note(env, head);
 }
 
 /* Does the insn of @aux acquire something of @group, itself or through its callee? */
@@ -1467,7 +1474,7 @@ static bool insn_acquires(const struct bpf_insn_aux_data *aux, int group)
 	const struct bpf_pad_note *note;
 
 	for (note = aux->pad_note; note; note = note->next)
-		if (note->acquires && class_group(note->ent.class) == group)
+		if (note->acquires && !note->entry && class_group(note->ent.class) == group)
 			return true;
 	return false;
 }
@@ -1574,7 +1581,8 @@ bool bpf_pad_reg_is_handle(const struct bpf_reg_state *reg, const struct bpf_ref
  * the pointer at offset 0, the call took another reference before, or a callback is on the way,
  * which returns to a helper.
  * And false until the program would be rejected without it: these are stores on the normal path,
- * and a call that hands the reference over needs none, see try_more() in verifier.c.
+ * and a call that hands the reference over needs none in its caller, see try_more() in
+ * verifier.c.
  */
 static bool took_ref_of_caller(struct bpf_verifier_env *env, int idx)
 {
@@ -1644,11 +1652,10 @@ static bool slot_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
  * agree on them, or @sub gets no hidden slots for the group. It gets none for locks either if a
  * frame can hold two of them at once: slots do not record the order of release.
  */
-static void note_acquire(struct bpf_verifier_env *env, struct bpf_subprog_info *sub, int insn_idx,
-			 const struct bpf_pad_ent *ent, int src, int held, bool chain, bool by_callee)
+static void note_fill(struct bpf_subprog_info *sub, struct bpf_pad_note *note, int insn_idx,
+		      const struct bpf_pad_ent *ent, int src, int held, bool by_callee)
 {
 	int group = class_group(ent->class);
-	struct bpf_pad_note *note = acquire_note_get(env, insn_idx, group, chain);
 
 	if (!note) {
 		sub->no_slots |= BIT(group);
@@ -1672,6 +1679,50 @@ static void note_acquire(struct bpf_verifier_env *env, struct bpf_subprog_info *
 		note->held = max_t(int, note->held, held);
 }
 
+static void note_acquire(struct bpf_verifier_env *env, struct bpf_subprog_info *sub, int insn_idx,
+			 const struct bpf_pad_ent *ent, int src, int held, bool chain, bool by_callee)
+{
+	note_fill(sub, acquire_note_get(env, insn_idx, class_group(ent->class), chain), insn_idx,
+		  ent, src, held, by_callee);
+}
+
+/*
+ * The call that created the current frame of @st hands refs[@idx] over in R@regno, see
+ * hand_over_refs() in verifier.c. No insn of the function acquires that reference. If the function
+ * has hidden slots for references, its first insns fill a slot from the register, and its pads
+ * release the pointer by its type. The store runs however the function is entered, so every call
+ * has to hand the argument over, or the function gets no such slots, see enter_empty_handed() in
+ * verifier.c.
+ */
+void bpf_pad_note_entry(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+			int regno, int idx)
+{
+	const struct bpf_func_state *callee = st->frame[st->curframe];
+	struct bpf_subprog_info *sub = &env->subprog_info[callee->subprogno];
+	const struct bpf_reg_state *reg = &st->frame[st->curframe - 1]->regs[regno];
+	struct bpf_pad_note *head = pad_note_get(env, sub->start), *note;
+	struct bpf_pad_place place;
+	struct bpf_pad_ent ent;
+	int nr = 0;
+
+	for (note = head; note && !(note->entry && note->src == regno); note = note->next)
+		;
+	if (head && !note) {
+		note = chain_note(env, head);
+		if (note) {
+			note->entry = true;
+			note->src = regno;
+		}
+	}
+	/* not another socket with the id of the reference, see add_ref_cand() */
+	add_ref_cand(&place, &nr, reg, &st->refs[idx], BPF_PLACE_REG, regno);
+	if (!nr || !slot_ent(env, &ent, st, &st->refs[idx], reg, true) ||
+	    !can_release_under_lock(env, st, callee, &ent))
+		sub->no_slots |= BIT(BPF_PAD_GROUP_REFS);
+	else
+		note_fill(sub, note, sub->start, &ent, regno, 0, false);
+}
+
 /*
  * The current insn acquired the youngest of refs[]. Record it for the hidden slots. @reg holds the
  * pointer that the release takes: R0, or the argument with the address of the lock or of the object
@@ -2629,16 +2680,23 @@ int bpf_pad_slot_notes(struct bpf_verifier_env *env, int s, const struct bpf_pad
 
 /*
  * The entry of a function: all words of its hidden slots are 0. The frame holds nothing of its own,
- * and a pad reads all slots, also at a site that is before the calls that fill them.
+ * and a pad reads all slots, also at a site that is before the calls that fill them. But for the
+ * slot of a reference that the call hands over: it takes the argument register.
  */
 int bpf_pad_entry_insns(const struct bpf_pad_note **notes, int nr, struct bpf_insn *buf)
 {
 	int i, k, n = 0;
 
-	for (i = 0; i < nr; i++)
+	for (i = 0; i < nr; i++) {
+		/* what the call handed over, see bpf_pad_note_entry() */
+		if (notes[i]->entry) {
+			buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, notes[i]->src, notes[i]->off);
+			continue;
+		}
 		for (k = 0; k < notes[i]->nr_slots * slot_words(notes[i]); k++)
 			buf[n++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, notes[i]->off - k * BPF_REG_SIZE,
 					      0);
+	}
 	return n;
 }
 
@@ -2728,7 +2786,7 @@ int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pa
 	if (note && (note->takes & sub->slots & BIT(BPF_PAD_GROUP_REFS)))
 		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, note->take_arg, sub->pend_off);
 	for (; note; note = note->next) {
-		if (!note_has_slots(sub, note))
+		if (!note_has_slots(sub, note) || note->entry)
 			continue;
 		/*
 		 * The callee saves irq flags where the argument points. The address waits in the
@@ -2788,7 +2846,7 @@ int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad
 					      notes[i]->off - k * BPF_REG_SIZE, 0);
 	}
 	for (; note; note = note->next) {
-		if (!note_has_slots(sub, note))
+		if (!note_has_slots(sub, note) || note->entry)
 			continue;
 		if (note->by_callee) {
 			first = n;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index ab7658f943bb..478fdc2d6642 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11673,6 +11673,17 @@ static int check_cb_unwind(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	return 0;
 }
 
+/*
+ * @subprog is entered without a call that hands a reference over: as a callback, or verified
+ * separately from its callers. If it owns an argument, the store at its entry would fill a hidden
+ * slot with a pointer that the frame does not hold. So it gets no hidden slots for references.
+ */
+static void enter_empty_handed(struct bpf_verifier_env *env, int subprog)
+{
+	if (env->subprog_info[subprog].owns_args)
+		env->subprog_info[subprog].no_slots |= BIT(BPF_PAD_GROUP_REFS);
+}
+
 static int push_callback_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			      int insn_idx, int subprog,
 			      set_callee_state_fn set_callee_state_cb)
@@ -11700,6 +11711,7 @@ static int push_callback_call(struct bpf_verifier_env *env, struct bpf_insn *ins
 	 * callbacks
 	 */
 	env->subprog_info[subprog].is_cb = true;
+	enter_empty_handed(env, subprog);
 	if (bpf_pseudo_kfunc_call(insn) &&
 	    !is_callback_calling_kfunc(insn->imm)) {
 		verifier_bug(env, "kfunc %s#%d not marked as callback-calling",
@@ -11920,6 +11932,7 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 
 	account_current_path(env);
 	env->subprog_info[subprog].on_its_own = true;
+	enter_empty_handed(env, subprog);
 	err = bpf_flow_call(env, state, &entry, subprog, insn_idx);
 	bpf_free_verifier_state(env, &entry, false);
 	/* the call waits, there is nothing to go on with */
@@ -12074,39 +12087,42 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 }
 
 /*
- * The call that made the current frame of @state has pointers in its argument registers whose
- * references the caller holds, see bpf_pad_handed_ref(). The frame notes each of them, for
- * bpf_pad_note_release(). Where the function owns the argument, see hand_over_more(), the call
- * HANDS the reference OVER, see kernel/bpf/pads.c: its entry goes to the end of refs[], where what
- * a frame acquires is, and the frame of the callee was entered without it. All that looks at
- * refs[] takes the reference for one of the callee from here on: its landing pads release it, and
- * when it returns with the reference the caller holds it again, as it holds what a callee acquired
- * and returned with. The id stays, so the registers of every frame mean what they meant, and the
- * locks and irq flags stay in their order.
- * No store follows a reference from one frame to another: the functions on the stack get no hidden
- * slots for references.
+ * At the entry of the current frame of @state, record which argument registers have a pointer whose
+ * reference the caller holds (arg_refs[]). If the function owns such an argument, see
+ * hand_over_more(), the call hands the reference over: it moves to the end of refs[] and counts as
+ * acquired by the callee, whose landing pads release it. The caller holds it again if the callee
+ * returns with it. No store follows a reference from one frame to another, so the callers get no
+ * hidden slots for references. Nor does the callee if a call passes an owned argument that the
+ * caller does not hold.
  */
 static void hand_over_refs(struct bpf_verifier_env *env, struct bpf_verifier_state *state)
 {
 	const struct bpf_func_state *caller = state->frame[state->curframe - 1];
 	struct bpf_func_state *callee = state->frame[state->curframe];
-	u8 owns = env->subprog_info[callee->subprogno].owns_args;
+	struct bpf_subprog_info *sub = &env->subprog_info[callee->subprogno];
+	u8 owns = sub->owns_args;
 	struct bpf_reference_state ref;
-	int i, idx;
+	int i, f, idx;
 
 	for (i = 0; i < MAX_BPF_FUNC_REG_ARGS; i++) {
 		idx = bpf_pad_handed_ref(env, state, caller, callee->subprogno, BPF_REG_1 + i);
-		if (idx < 0)
+		if (idx < 0) {
+			if (owns & BIT(i))
+				sub->no_slots |= BIT(BPF_PAD_GROUP_REFS);
 			continue;
+		}
 		callee->arg_refs[i] = idx < U8_MAX ? idx + 1 : 0;
 		if (!bpf_pad_reg_is_handle(&caller->regs[BPF_REG_1 + i], &state->refs[idx]))
 			callee->args_off |= BIT(i);
 		if (!(owns & BIT(i)))
 			continue;
+		bpf_pad_note_entry(env, state, BPF_REG_1 + i, idx);
 		ref = state->refs[idx];
 		release_reference_state(state, idx);
 		state->refs[state->acquired_refs++] = ref;
-		bpf_pad_no_slots(env, BPF_PAD_GROUP_REFS);
+		for (f = 0; f < state->curframe; f++)
+			env->subprog_info[state->frame[f]->subprogno].no_slots |=
+				BIT(BPF_PAD_GROUP_REFS);
 	}
 }
 
@@ -23855,6 +23871,7 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 			BPF_MAIN_FUNC /* callsite */,
 			0 /* frameno */,
 			subprog);
+	enter_empty_handed(env, subprog);
 	state->last_insn_idx = -1;
 
 	regs = state->frame[state->curframe]->regs;
@@ -24468,26 +24485,16 @@ static bool hand_over_more(struct bpf_verifier_env *env, struct bpf_snapshot *in
 }
 
 /*
- * The answer would be REJECT. What is tried then, each step where the one before it has nothing
- * more to give:
- *   - Calls hand over what the last pass with an error asks for, see hand_over_more(). That
- *     stores nothing at run time.
- *   - A call clears the hidden slot of a reference that its callee releases, see
- *     took_ref_of_caller() in pads.c. These are stores on the normal path, so hand-over comes
- *     first. Once on, it stays on for the load.
- *   - What was handed over is taken back, once: a callee that holds what it was handed can be
- *     what stands in the way, where its landing pad would release under a lock of the caller.
- *     The caller releases then, out of its hidden slots, and from there on calls hand over
- *     again what the passes ask for.
- * The last two are only for a load in which a callee released a reference that its call had in
- * a register, and whose last pass with an error had a landing pad that has no place for a
- * reference, cannot tell whether it is held, or can call nothing that releases what the frame
- * holds: any other program is rejected as it was. They happen once per load, and a function
- * only ever owns more in between, so this comes to an end.
- * Each step costs at most about as many passes as the round before it took: a round starts from
- * what is kept apart and ends as soon as the program loads. A program whose calls hand over
- * again after the take-back pays those rounds a second time.
- * Returns true if the passes are to go on.
+ * The load would end in a reject. Try three steps, each when the one before it has nothing more to
+ * give. Returns true if the passes are to continue.
+ *   1. Calls hand over what the last pass with an error asks for, see hand_over_more().
+ *   2. Calls clear the hidden slot of a reference that their callee releases, see
+ *      took_ref_of_caller() in pads.c. These are stores on the normal path, so they come second.
+ *   3. What was handed over is taken back, once: a callee that owns a reference can be what stands
+ *      in the way. Calls then hand over again what the following passes ask for.
+ * Steps 2 and 3 happen once per load. They need a callee that released a reference which its call
+ * had in a register ('could_take_refs'), and a last pass with an error that failed at a landing
+ * pad because of a reference ('ref_conflict').
  */
 static bool try_more(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
-- 
2.53.1-Meta

