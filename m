Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005058;
	b=Oq/T+o1hvbG77d6dU2EDb7cz5UX/pAKM0yaZlXwN/Xo2Et4En5d6Q6p4MiTrMhacMr5g
	 jarrJl2Mfn7voiZcKRZytSd/OvQFaxRliEJeNVIUzBd0agVmEUsi6iYp0KJ6G9TWuiO1e
	 K2v1MF+cP96x3+hUoB8OvtLjMshHx5j5XjDKJ4ZS7r3TbI1iT97jOpGv/iHC8OopRUd2j
	 J9+DmYnW/L1OU1UMwIK1Po9oWN+Mj71P3TdGxw2uuFkxVwf9Drhbo8uE8IvoVfgS+W7z7
	 gJLwJXZ23Z2X+KwCx2ax/o2Of9329qDIdJI03P7gHGJN4ZSa7fjeX4SfTiGIe1rkU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=uwrcrNKlBDdUGwjYVn+qkT+FGio4UvlN3qeGHXYY5po=;
	b=XNfuF+sonXDOykRBnntht4Rt5aU5R4QdVYGT7tK4zCWSJg6Es1IJpfEnjcamcUYyVVCC
	 ewU+tGCa9lKoGPforxKvWdRB9HVNKKXq2Z7fCuyA6F1TfqRWU5wzv28ngAGy0stggGprv
	 zs1SkZtzfn1029Cd2RSv3TA6HD8iVvayaE7wtr95N2wIBgFuOSOgDGzE04YKhJzHib0pj
	 tiaoC2AMqDz0Q6758ayLuQvctt4z+n34tZAR9Uk5e0vWBx23l7YsGagLZPpRqUTWYAIhZ
	 KuXi3c/Oi1xKOCmMMw6o2sIBXjTF89rwWojsWxvtlbl4FBnfb45ei68YW8yvFe/bq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqgdT+1P;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBFE606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqgdT+1P
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57cc80785e0so387098b6e.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005057; x=1797609857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwrcrNKlBDdUGwjYVn+qkT+FGio4UvlN3qeGHXYY5po=;
        b=SqgdT+1PIG3wOGPpculaXyqF5sv/COTGEvisvo0o+g084RYKdlNVasWtN0SopUxfCe
         qzPIX6AGfBjWcPZP4zx4BLPSscawT1vF5dhFgfKGyxJ1HnG5D4q3b7GVdYS6m3OAz34P
         QutFBeC7Ldnsj+zxfKlfWtb2cA1JZrFzqAjFMQ3ShUSvs3lHOBJ7t9FjQq4S0J2vbXW+
         KjU6XeJMjOXxT+ShzJnKs8CX8lPrhjd0+VD5QkQc2KFDFDdCBGXtZb4zPBfJvgJeD9C0
         y9PjswcSSwm62F6FMfG56U8nRnJHV8VmPB+ozg1iFVWyOfCX/hREXRMLpWgXaaZvZydz
         7xSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005057; x=1797609857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwrcrNKlBDdUGwjYVn+qkT+FGio4UvlN3qeGHXYY5po=;
        b=L3ZeFHK7RAqupGfxz1u3Wk0TFZG+r/crY0D2YyBQIydnzxo3Vp04S4fTXdoM6q2Iyr
         nNN/kDJrpzKnPYmNsE6Lk3xTrbLQRmeyjmF1iM9w1+G5QuYCVHy7y9C6ZUjSLlWKdWXf
         KlVzs15i/dI6GLIMgsR/xyCeHPg3ocnlAnEi4vmMxw46G+pmkgoyMrgKXAZWST1FFrlk
         IU0/K9BWi7LngPCWuv2X9etWVKANC/nYuKBfgLqN2FIrv1T+KVAi3L7LcGU0QgSbeI5u
         GV91I6wGveMkglJ722ZhuM0PCGrG8VD8mJWibNdZDW0pNhleCEenJyJylyM39oLWzD+3
         KKrQ==
X-Gm-Message-State: APuU4Z/IXtbbQQ0hvDn5hWQgcxCP7J7/wqNEfjJxCln1opnrTnZ1Ua4g
	Ko77PHhfghXOD5K+seyHpbrJqAa58/8/USQ9/N5OcAvPRwKrZyH1r40ek9IHxOjvGaQ=
X-Gm-Gg: AZFdTZfAu4LXBpcPqz8yq9ghjMUNTAg6ssdyaASzSpjARqYkcvH3QTAVxFesvE3g5x6
	Uk3t5iO4/1NEqbUKx51+1VQeiRFanzYcvvFF8e6/EAk+yrpQbZ0RyYvbcxOmztkgclvTnn9U+es
	ziO3bZo1D2/jz4MCu9YomAuxnu0e/g880e7lRO1FGZY3qEf7MrJX4LF4b0BhnZ82922iXS7Baqp
	VMEeYCyQLU8lvIb0Usz1f5aWC9dgM3IbM8WFRrBp/sLbh/dxDjurGO4krzx1koq0fFqZBk6hrnY
	reevjI/fIdotLIFfw9BPgi+cEY++ARFxr/cVsD642yHrDyXUBcS+V+avMyvs/o7LgOH71HhCwup
	80jPRpxL/eXFHsPZE0Eltf3ai6uc/PKn4ArsW7KA4vJEjYDwTjW/4sVnJE96zNExinnWJdLFnyK
	UptfNOXtGaeQxCCnX60yKpxx8YGwWWEHSx4k8JSxmRfwU2LyuSs1YfGieFPlwLV254OB6ox8bYp
	7SjSFcOYpz0TfcETlt1SrraLJsyqb3WnCFA9QaryuhPPkS9kgCJVr+DBIZwJJMn6OZuFkn2Veid
	vpiqek3VKnf4/D4SrW2l11EuIdgGzkZV5hqU/HltUZ/96c+HasV05vsWv31jhm34mlv6gN9UafV
	o3i/z2r/3mrWO2XfLiZV+pJnOvimVNlkCIwX7
X-Received: by 2002:a05:6808:199e:b0:57e:b862:3857 with SMTP id 5614622812f47-57fc62ee676mr3172707b6e.24.1797005056995;
        Fri, 11 Dec 2026 08:04:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2182862fac.0.2026.12.11.08.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:16 -0800 (PST)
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
Subject: [PATCH bpf-next v2 11/11] bpf: Raise the limit of releases in a landing pad to 64
Date: Fri, 11 Dec 2026 17:03:54 +0100
Message-ID: <b5a1a3625aaa7d1daff6398896daab5f68144cb3.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11186; h=from:subject:message-id; bh=Hrug6+xrayVaL632sFsRE1pTRgTmNfpp2ML2pdtgFcY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6cWG78CMWtXj9LT11j94+UHo2dWvVtxm8bRGtzvUuhlNt H1V3lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCI/qhgZfi70uuB/+pDFLVnfMu5rmp O36p/wLLx+vL6PQ3lD5970QkaGVS+kDj4LObwnbG7LZ6njDxfWPp4gqPAxODFDt8bBpE6VEQA=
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
bpf_pad_ent, where order_ents() swaps them together with the release,
and let the array start with room for eight releases and double when it
is full. Turn 'rcu' and 'always' into bit-fields so that a release is
128 bytes. A site with up to eight releases then uses 1024 bytes for
them, compared to 992 before.

order_ents() picks the next release by scanning all remaining ones for
each candidate, which is 89440 bit tests for 64 releases. Collect the
bits of the remaining releases once per step instead, which takes 4160
steps. bpf_pads_settle() sorts the releases of every site in one loop,
so add a resched point there, as in the loop that follows it.

put_before() keeps the order transitively closed, so it has nothing to
do when the two releases are already ordered. Return early in that case.
visit_refs() matches every reference of a state against the releases of
the site, and the releases against each other, which is up to 64 times
more work at the new limit. Charge it to the cost of the load.

Everything that is sized by the limit grows with it. A pad can have up
to 408 insns before the one that leaves the frame, and the stores for
the hidden slots at one call up to 589, so the buffers that
bpf_insert_sites() allocates for a load grow from 22 KB to 123 KB. A
function can have 64 hidden slots if its stack has room for them, and
subprog_take_slots() and insert_slot_stores() each keep 64 pointers on
the kernel stack.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  2 +-
 include/linux/bpf_verifier.h   | 15 +++++----
 kernel/bpf/pads.c              | 60 ++++++++++++++++++++--------------
 3 files changed, 44 insertions(+), 33 deletions(-)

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
index 9c213759cdae..469d95045e42 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -532,13 +532,14 @@ enum bpf_stuck_by {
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
@@ -578,10 +579,11 @@ struct bpf_pad_ent {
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
@@ -619,10 +621,9 @@ struct bpf_pad_plan {
 	u8 no_place;
 	u8 no_irq_place;		/* the same for irq flags in the stack of a caller */
 	u8 nr_ents;
+	u8 max_ents;			/* the room in 'ents', see add_ent() */
 	bool ordered;			/* see order_ents() */
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
-	/* before[i]: bits of the entries that entry i must stand before, see put_before() */
-	u8 before[BPF_PAD_MAX_ENTS];
 	struct bpf_pad_nulls nulls;	/* in all states so far */
 	/* the subprogs that came back to the call in the way of 'kind', in ascending order */
 	u32 *callee;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 1646a2e79378..85ac01e5b859 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -379,8 +379,7 @@ static void charge_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
 	u32 bytes = sizeof(*plan);
 
-	if (plan->ents)
-		bytes += BPF_PAD_MAX_ENTS * sizeof(*plan->ents);
+	bytes += plan->max_ents * sizeof(*plan->ents);
 	if (plan->nr_callees)
 		bytes += roundup_pow_of_two(plan->nr_callees) * sizeof(*plan->callee);
 	env->mem += bytes - (s64)plan->bytes;
@@ -502,7 +501,7 @@ static int copy_plans(struct bpf_verifier_env *env, struct bpf_pad_plan **to,
 		env->mem += plan->bytes;
 		(*to)->next = NULL;
 		(*to)->ents = !plan->ents ? NULL :
-			kmemdup_array(plan->ents, BPF_PAD_MAX_ENTS, sizeof(*plan->ents),
+			kmemdup_array(plan->ents, plan->max_ents, sizeof(*plan->ents),
 				      BPF_VERIFIER_GFP);
 		(*to)->callee = !plan->callee ? NULL :
 			kmemdup_array(plan->callee, roundup_pow_of_two(plan->nr_callees),
@@ -1156,13 +1155,17 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
 static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_pad_ent *new,
 				   int pos)
 {
+	int i, room = max(2 * plan->max_ents, 8);
 	struct bpf_pad_ent *ent;
-	int i;
 
-	if (!plan->ents)
-		plan->ents = kzalloc_objs(*plan->ents, BPF_PAD_MAX_ENTS, BPF_VERIFIER_GFP);
-	if (!plan->ents)
-		return NULL;
+	/* few frames hold much: the array starts with room for 8 and doubles */
+	if (plan->nr_ents == plan->max_ents) {
+		ent = krealloc_array(plan->ents, room, sizeof(*ent), BPF_VERIFIER_GFP);
+		if (!ent)
+			return NULL;
+		plan->ents = ent;
+		plan->max_ents = room;
+	}
 	ent = &plan->ents[pos];
 	memmove(ent + 1, ent, (plan->nr_ents++ - pos) * sizeof(*ent));
 	*ent = *new;
@@ -1182,13 +1185,18 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_p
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
 
@@ -1227,34 +1235,32 @@ static bool ent_stands_before(const struct bpf_pad_ent *a, const struct bpf_pad_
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
@@ -1343,6 +1349,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 				ent->nr_cands[arg] = common_cands(ent, &new, arg, ent->cand[arg]);
 		}
 	}
+	/* each reference was matched against the releases, and each release against the others */
+	bpf_add_cost(env, (pos + plan->nr_ents) * plan->nr_ents, BPF_COST_SCAN);
 	prev = NULL;
 	for (i = st->frame[st->curframe]->entry_refs; i < st->acquired_refs; i++) {
 		ent = held_ent(plan, i);
@@ -3507,6 +3515,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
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

