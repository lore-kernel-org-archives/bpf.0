Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034223;
	b=UkUWefoMDuYhLXK2sNvpNDYAPGSn2HTJAdzSCJuOBtfPN4YfGhsJybRKolzde5m+bEVa
	 1oZ3ftr5TrcvMlkU0nEK80K1O9Frx01kGWT8X0kI03KKTmKZypS38jUQ+NxjwLI6IyvsY
	 YeviWLVHdJvJSrAlnIbae/441geDTLiWagh7qQqWlEUDz4Eo30oy+b+TjBi/+xhRIxJYk
	 CRyL0xCipeuAPyjcJyubzS5PIJIKvbyZGQCsHvYHjtuyWJfGts82tWtZaLt/uoez+e4av
	 ar07y5KNxG99frBtmai90wKJUpxEG/xkxzWyT4/ZaylI5mddcUqqgRx2tJELExQKSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=T3fTVkFLbSAaM1AfU+Au5a5aiPwkNDm/WFxmBVdZWNk=;
	b=UQ3WhAgJXRIWXbZsE+hpdCY68ZvgauVijy4fIPcYzPLcOaUExn1EM7gpxQumf1nh+e5M
	 nD+ZeLk6rdpXYj8t7ohD5k4hfkkdSEOVb7qlBf15RmOfRbf7QAksv0BCwwzUgZZofDJob
	 iQJWySbHNzXidxV2tKOB8A0LZUpw791Z/VHmArGU18h6YlZpF/yfyKSM3kuLh7zxPA0IA
	 x/eaQql2ea3ccQul0OjCi+mH1vkL8hpz0R7lSAwdsO0SwVv3oURmOUb6BYkJpfspMPlhO
	 u0/9JXhJ5/Hi/LYfu9hyWk+ySkDA817BNWlV2rb/LdAlemV6MRJJYyGEglv+o47hFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkcJiqUk;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E49606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkcJiqUk
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso572507a34.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034222; x=1797639022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3fTVkFLbSAaM1AfU+Au5a5aiPwkNDm/WFxmBVdZWNk=;
        b=PkcJiqUkWycSMwyhF4qopeOqh+b5kvO2vb9uMucIORP3Do/IVGP3AL+fhBoFH22Xis
         bPpJML6IJz2f07s/T2SAsGI7/AU+j5CQbqRFbgcf3bIhgsDcPRSxoA88c0xNHAjilokA
         h9SaP5X54ymtdXh+7hWrxE+09Iytg3nArcLX1kTn65GHQd7gIXgvvij0EOKuoG9fl4DW
         0HWbqdGnhbcf5CAr2u9l96BD+HnWLftoMBAAFpHA34sEkPgJox+MI/qyov5wxCW9ggez
         K5h97dWlySxfKo9chaCtsEsc3mezA1pTAUOVGCxvW1yZEAF04o02tQVEA/cZqrKZiKk3
         f13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034222; x=1797639022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3fTVkFLbSAaM1AfU+Au5a5aiPwkNDm/WFxmBVdZWNk=;
        b=Kmf0kR/N/aWrkwxrjsrFkpZ3KmLgoImvsqohPHtBumoROsZuOd34xz+r+YX44A45dj
         Y1XgLu+hkSX6H63PreDdJ2SOD46EFJbMCXTQ+5M9PPeAfhKw4oz65BIPijaIXYvPwwMR
         R3+CK1GOMxDEzzfg174Iv0cVc8dC1QgyGwEKMoZkBR8Ub+e9otYDo9opKCAQQ5HqpbYL
         I9gX3Tn9L4fUy9PA1g7WH91E5rq5kyog0IFo7zyIVUOhwWsqhHfZvDaQp+Int1XtyLes
         18k+0AnrajRXB91vHmnVorfKPeLgd9rOVw426kYck8wiXbjGUYR/n7dij/arRSUcCMmD
         eEzw==
X-Gm-Message-State: APuU4Z8jouwg06iYeKED4HXoPfDe9vFwZlSQs1md809ynqGdB6Oszr5E
	vES5CHYnFyhBhKSvfXEwcEEudND3SLqgk2U3oe2U6gW45GMgDcKTSceUavVH36wVk04=
X-Gm-Gg: AZFdTZfPr2opuJvhrTMsWZB5G6urJGukYyOM/log6+23b2Vk1o2oEh06mEW2INbKt/R
	lNSnhS7RvisxgzWYEE6Ygw22b4ZLfu/tcFkXFMyKRIlxODNdKuQrt31Rl0i2CU+tR/clDlstXRq
	kNmWW+T+fN/ZX2K/diYm3Qt5TiM9TxMm0svbqvegsovV2/JyH816KBWqddREwCoyFLI2gmHkHn1
	Tk/zKYco2eJISMni8J8ckgb33vYQrYZnakcIGyu8gl2VvQMnEZ5huNsFgwl0oynymV8bw6jEFQJ
	rJ7IATFYAooXVW+wBf0TdXL0NurRVaL4R6sVKdRveEYdehWRZdt2ugP0WBf86ge+L7Pgq3Anh3e
	WN0bhsXtIPuvBEpqo1Qa4ZJq/7eWQc2KHaiDFjj3Ho5uAALT4YBFwfvW9fRx3uNtkUnvDZxbW5S
	mYMrUCJoAgEHQFtfnhnoVkSbayfy7wYiR858a+v5+KMbpXYObjqsyonf2BkTo4EhJPlOGqM0hsA
	VHj0kQcsQ3RxA5CFfFs5t0ualfaSk8RE+7tVx05m1VQ4/rL2U9ndY3Dd32I/OU6Uj0iIny+Pex6
	i821cTVDW7UdjEr/na+XYyiH+mXazNrFdzJqEWlEtwStS/thz9y3nJs/OhD9Dmbm9rnSo9mTzkH
	OyPpyYURPycwzf1wwoHIdLnoT8xKan8I1lyW0
X-Received: by 2002:a05:6820:221a:b0:71b:7787:a1ea with SMTP id 006d021491bc7-71c4cf97e63mr3329791eaf.62.1797034222201;
        Fri, 11 Dec 2026 16:10:22 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dcf3db6sm258231eaf.14.2026.12.11.16.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:21 -0800 (PST)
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
Subject: [PATCH bpf-next v3 12/12] bpf: Raise the limit of releases in a landing pad to 64
Date: Sat, 12 Dec 2026 01:09:46 +0100
Message-ID: <f69f5699ef25707b13b1a2cf61fd9f73c78d5b26.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13142; h=from:subject:message-id; bh=0bB9raP+AWTyU7/aY6gezpFdy/eKYOVtEVjZ1BPFFDs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT8zo2AHpvzYG3E0i80p/Z9xbVMOdkvn7+k7dPMtrp8qT qw91lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCKv5jP8FVpb0uizM4GtQW+dU25zec 3MM7y9f1p3919ZkRC4aebkQIb/uXp7fl24fLygPUtmThpH6CF5ibln3n2ftefjf+eZxk3tXAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad can release at most eight resources (BPF_PAD_MAX_ENTS),
and a program whose frame holds more than that at a site is rejected:

    landing pad of call at 44: conflict: too much is held

The verifier has no other limit on how much a frame can hold. A program
that holds nine references, iterators, dynptrs, locks or saved irq flags
at a may_goto, or across a call to a function that can be cancelled,
used to load before there were landing pads.

The limit of eight is not fundamental. It comes from how the releases of
a site are stored: their order is kept in one byte of bits per release
in struct bpf_pad_plan, and the array of releases is allocated at its
full size, 124 bytes per release, as soon as a site has one.

Raise the limit to 64. Move the order bits into a u64 in struct
bpf_pad_ent, where order_ents() swaps them together with the release.
Turn 'rcu' and 'always' into bit-fields so that a release is 128 bytes,
and grow the array by one release at a time: krealloc() keeps the object
until its kmalloc bucket is full, so the room in the array need not be
tracked. A site with one release now uses 128 bytes for it instead of
1 KB, and a site with eight still uses 1 KB.

order_ents() picks the next release by scanning all remaining ones for
each candidate, which is 89440 bit tests for 64 releases. Collect the
bits of the remaining releases once per step instead, which takes 4160
steps. bpf_pads_settle() sorts the releases of every site in one loop,
so add a resched point there, as in the loop that follows it.
collect_pads() compares each new pad with the pads that its function
already has, and a pad can now be eight times as long, so add a resched
point there too.

put_before() keeps the order transitively closed, so it has nothing to
do when the two releases are already ordered. Return early in that case.
visit_refs() matches every reference of a state against the releases of
the site, and the releases against each other, which is up to 64 times
more work at the new limit. Charge it to the cost of the load, together
with the walk over the registers and stack slots of the state that
ref_ent() does for each reference.

Everything that is sized by the limit grows with it. A pad can have up
to 408 insns before the one that leaves the frame, and the stores for
the hidden slots at one call up to 589, so the buffer that
bpf_insert_sites() allocates for them grows from 680 to 4712 bytes. A
function can have 64 hidden slots if its stack has room for them, and
subprog_take_slots() and insert_slot_stores() each keep 64 pointers on
the kernel stack.

Each hidden slot is a release at every site of its function, so
subprog_take_slots() can now add up to 8 KB to the record of each site,
and it does not check the memory limit of the load while it does so.
Call bpf_check_limits() in that loop.

res_spin_lock_test_held_lock_max, whose loops hold up to 34 locks, now
takes 47714 insns to verify instead of 30645. The may_goto sites of
these loops end in a conflict as before, but visit_refs() no longer
fails at the ninth lock, so more of each loop is verified before the
conflict is found.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  2 +-
 include/linux/bpf_verifier.h   | 14 ++++-----
 kernel/bpf/fixups.c            |  2 ++
 kernel/bpf/pads.c              | 55 ++++++++++++++++++++--------------
 4 files changed, 42 insertions(+), 31 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index dbe61497acc1..d6af2f6308b3 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -976,7 +976,7 @@ Landing pads
 
 A state that gets to a site leaves its frame there, see ``unwind_frame()``. The
 verifier does not check the insns of the landing pad. The pad is a fixed list
-of calls, so it has to be right for all states at its site. It makes at most 8
+of calls, so it has to be right for all states at its site. It makes at most 64
 releases, and it calls only what the program could call at the site, for
 example under a lock of a caller. For each release the pad has to know two
 things:
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 9ff88b5e1323..1de208632d06 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -531,13 +531,14 @@ enum bpf_stuck_by {
 };
 
 /*
- * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
- * the call. The 8 are two insns that save the value, three that tell the struct_ops, two that
+ * The limits of a landing pad. BPF_PAD_MAX_ENTS: a release has one bit for each other release, see
+ * 'before' of struct bpf_pad_ent. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test
+ * and the call. The 8 are two insns that save the value, three that tell the struct_ops, two that
  * load the value, and 'r2 = 0'. emit_pad() adds the insn that leaves the frame, or the call of
  * the exception callback.
  */
 #define BPF_PAD_MAX_SECTIONS	8
-#define BPF_PAD_MAX_ENTS	8
+#define BPF_PAD_MAX_ENTS	64
 #define BPF_PAD_MAX_ARGS	2
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
 				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 8)
@@ -577,10 +578,11 @@ struct bpf_pad_ent {
 	u32 origin;		/* the lowest 'origin' of the references that it stands for */
 	int ref;		/* its index in refs[] of the state that is being recorded, or -1 */
 	struct bpf_insn release; /* the call that releases it */
+	u64 before;		/* bits of the releases that it stands before, see put_before() */
 	u32 obj_type;		/* the BTF id of the type, if it is an object of the program */
 	u8 class;		/* enum bpf_pad_class */
-	bool rcu;		/* an iterator that RCU protects: it is destroyed first */
-	bool always;		/* all states hold it */
+	bool rcu:1;		/* an iterator that RCU protects: it is destroyed first */
+	bool always:1;		/* all states hold it */
 	/* per argument of the call: the locations that all states share. The pad uses the first. */
 	u8 nr_cands[BPF_PAD_MAX_ARGS];
 	struct bpf_pad_place cand[BPF_PAD_MAX_ARGS][BPF_PAD_MAX_CANDS];
@@ -620,8 +622,6 @@ struct bpf_pad_plan {
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
-	/* before[i]: bits of the entries that entry i must stand before, see put_before() */
-	u8 before[BPF_PAD_MAX_ENTS];
 	struct bpf_pad_nulls nulls;	/* in all states so far */
 	/* the subprogs that came back to the call in the way of 'kind', in ascending order */
 	u32 *callee;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 241699c2e70d..2acb07f92746 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -793,6 +793,8 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 			if (verifier_bug_if(!plan->used || plan->conflict, env,
 					    "the landing pad of insn %d was not settled", i))
 				return -EFAULT;
+			if (bpf_must_abort())
+				return -EINTR;
 			n = emit_pad(env, s, plan, new, NULL);
 			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
 				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 2d7fbdf1a26c..b7cb5186fd8c 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -379,8 +379,7 @@ static void charge_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
 	u32 bytes = sizeof(*plan);
 
-	if (plan->ents)
-		bytes += BPF_PAD_MAX_ENTS * sizeof(*plan->ents);
+	bytes += kmalloc_size_roundup(plan->nr_ents * sizeof(*plan->ents));
 	if (plan->nr_callees)
 		bytes += roundup_pow_of_two(plan->nr_callees) * sizeof(*plan->callee);
 	env->mem += bytes - (s64)plan->bytes;
@@ -502,7 +501,7 @@ static int copy_plans(struct bpf_verifier_env *env, struct bpf_pad_plan **to,
 		env->mem += plan->bytes;
 		(*to)->next = NULL;
 		(*to)->ents = !plan->ents ? NULL :
-			kmemdup_array(plan->ents, BPF_PAD_MAX_ENTS, sizeof(*plan->ents),
+			kmemdup_array(plan->ents, plan->nr_ents, sizeof(*plan->ents),
 				      BPF_VERIFIER_GFP);
 		(*to)->callee = !plan->callee ? NULL :
 			kmemdup_array(plan->callee, roundup_pow_of_two(plan->nr_callees),
@@ -1159,10 +1158,11 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_p
 	struct bpf_pad_ent *ent;
 	int i;
 
-	if (!plan->ents)
-		plan->ents = kzalloc_objs(*plan->ents, BPF_PAD_MAX_ENTS, BPF_VERIFIER_GFP);
-	if (!plan->ents)
+	/* krealloc() keeps the object until its kmalloc bucket is full */
+	ent = krealloc_array(plan->ents, plan->nr_ents + 1, sizeof(*ent), BPF_VERIFIER_GFP);
+	if (!ent)
 		return NULL;
+	plan->ents = ent;
 	ent = &plan->ents[pos];
 	memmove(ent + 1, ent, (plan->nr_ents++ - pos) * sizeof(*ent));
 	*ent = *new;
@@ -1182,13 +1182,18 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_p
  */
 static bool put_before(struct bpf_pad_plan *plan, int a, int b)
 {
+	struct bpf_pad_ent *ents = plan->ents;
 	int i;
 
-	if (plan->before[b] & BIT(a))
+	BUILD_BUG_ON(BPF_PAD_MAX_ENTS > BITS_PER_TYPE(ents->before));
+	if (ents[b].before & BIT_ULL(a))
 		return false;
+	/* already recorded, along with everything that follows from it */
+	if (ents[a].before & BIT_ULL(b))
+		return true;
 	for (i = 0; i < plan->nr_ents; i++)
-		if (i == a || (plan->before[i] & BIT(a)))
-			plan->before[i] |= BIT(b) | plan->before[b];
+		if (i == a || (ents[i].before & BIT_ULL(a)))
+			ents[i].before |= BIT_ULL(b) | ents[b].before;
 	return true;
 }
 
@@ -1227,34 +1232,32 @@ static bool ent_stands_before(const struct bpf_pad_ent *a, const struct bpf_pad_
  */
 static int order_ents(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
-	int i, j, k, n = plan->nr_ents, next;
-	u8 row, bit;
+	int i, k, n = plan->nr_ents, next;
+	u64 row, bit, after;
 
 	if (plan->ordered)
 		return 0;
 	plan->ordered = true;
 	for (k = 0; k < n; k++) {
+		/* what the releases that are left stand before */
+		for (i = k, after = 0; i < n; i++)
+			after |= plan->ents[i].before;
 		next = -1;
-		for (i = k; i < n; i++) {
-			for (j = k; j < n; j++)
-				if (plan->before[j] & BIT(i))
-					break;
-			if (j == n && (next < 0 ||
-				       ent_stands_before(&plan->ents[i], &plan->ents[next])))
+		for (i = k; i < n; i++)
+			if (!(after & BIT_ULL(i)) && (next < 0 ||
+			    ent_stands_before(&plan->ents[i], &plan->ents[next])))
 				next = i;
-		}
 		/* put_before() keeps cycles out */
 		if (verifier_bug_if(next < 0, env, "the entries of a landing pad have no order"))
 			return -EFAULT;
 		if (next == k)
 			continue;
-		/* swap the two releases, and their rows and columns in 'before' */
+		/* swap the two releases, and their bits in 'before' of each release */
 		swap(plan->ents[k], plan->ents[next]);
-		swap(plan->before[k], plan->before[next]);
 		for (i = 0; i < n; i++) {
-			row = plan->before[i];
-			bit = (!!(row & BIT(k)) << next) | (!!(row & BIT(next)) << k);
-			plan->before[i] = (row & ~(BIT(k) | BIT(next))) | bit;
+			row = plan->ents[i].before;
+			bit = ((row >> k & 1) << next) | ((row >> next & 1) << k);
+			plan->ents[i].before = (row & ~(BIT_ULL(k) | BIT_ULL(next))) | bit;
 		}
 	}
 	return 0;
@@ -1310,6 +1313,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 				continue;
 			if (held_ent(plan, i))
 				continue;
+			bpf_add_cost(env, bpf_xreg_cnt(st), BPF_COST_SCAN);
 			err = ref_ent(env, &new, st, insn_idx, ref);
 			/* no location: a hidden slot may hold it, see plan_needs_slots() */
 			if (ref->type == REF_TYPE_PTR &&
@@ -1343,6 +1347,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 				ent->nr_cands[arg] = common_cands(ent, &new, arg, ent->cand[arg]);
 		}
 	}
+	/* each reference was matched against the releases, and each release against the others */
+	bpf_add_cost(env, (pos + plan->nr_ents) * plan->nr_ents, BPF_COST_SCAN);
 	prev = NULL;
 	for (i = st->frame[st->curframe]->entry_refs; i < st->acquired_refs; i++) {
 		ent = held_ent(plan, i);
@@ -2963,6 +2969,7 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 			err = plan_has_slots(plan) ?
 			      plan_take_slots(plan, group, notes, nr, all_ptrs) : 0;
 			charge_plan(env, plan);
+			err = err ?: bpf_check_limits(env);
 			if (err)
 				return err;
 		}
@@ -3507,6 +3514,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 		return err;
 	/* sort the releases first: hidden slots are inserted into that order */
 	bpf_for_each_pass_insn(env, i) {
+		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
+			return -EINTR;
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
 			err = order_ents(env, plan);
 			if (err)
-- 
2.53.1-Meta

