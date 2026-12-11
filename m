Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968269;
	b=NIeYBVRz+OY0djBdLi3PlAs1OGINFHNOE1T97NRTvlk5oFfpUoTL0SJj2+TgaGDZbiEC
	 2zlkPgl/kbyM1/mH5Mc45X7XSv4wSo/iguRRTHHxNziorU+/7WIUI7Jy9X69075ArByjE
	 38Qcc2a7ZefyggG0p1u20JauHwu3+pXcGp1ykpZP+g3qxLDlpv/CvCq4i+gdwkxCVXDZr
	 4e22wLE1fKElluPy86CwIEMPudD/riGRW0t/Pq1wErB7CP2IJUdqij0DY368XGm7mq3EU
	 RJRUiFQF/BOYF7UoIDKd1iO8HghrA8xKZ2V9Qek5kaIFX//GzRmSG4vdgF55H4AYEEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=MuPf2YJkb7P1+UiWbk1XnAy91JP+YJTNMaQ2HmyUx48=;
	b=3AhlvvQRjEB9JoURtfYO25Vt1YgvzfjK6IjOCMmBzHlfbXxnLGmVnGnUCHra5VJqGOV4
	 hq8z/jXb8wrsvgN95aYJTYfpz9a+CK12btRB5bzM3RbcVfQCQnjkk24gwMvw8DzBoPSX2
	 9GXhD8ByaUwGnYWUjOVgq3wy3S1YDDQogzXiGQekAhl1McCjGpgSuIMeBX5groNkWqrD2
	 ZG+hSpXTK4+EMP78wVMmzd6uujiwo661685uUkqD1MGp6dz2D5IQ8Nj1+DM5cyShakECJ
	 JM+XcqettuI8TJL22FDsKl1W+Of2rg8JbQDhhribleUIT8LqVaPZcRPwXAGOOsstgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt5vc9yK;
	arc=none smtp.remote-ip=74.125.231.132
Received: from mail-oo2-f4.google.com (mail-oo2-f4.google.com [74.125.231.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5082B606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5082B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt5vc9yK
Received: by mail-oo2-f4.google.com with SMTP id 46e09a7af769-8643e3f135bso106818a34.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968268; x=1797573068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MuPf2YJkb7P1+UiWbk1XnAy91JP+YJTNMaQ2HmyUx48=;
        b=mt5vc9yKzhKxD7IrW477ZD7+ydDvvy/AL1Gt2KmwICXq65aeLz9bQ/lQAs/Z1pvSF0
         inReGUMI+csR/REJlap87OzcXNjod7TkjHOJMJpjDF6JqAqsLaqCpeFRn2S/OQGVDSi3
         TJSwSzJTmi66yPO8fLw6F3KDdkji8Xc1Ay3bMCyJBeKMB7pq+IiOrD3KTSjhTUd7G9W/
         6k5VTCMToJFVDznICGK6piW8XPDqfhBnxpFMp5KkOk7tUcrC/uyWxB4TgPSJmGUVeQqV
         ug1W7Gjyli6MDL5Q6RbhfVrGdwLlK6fMUAkS/6ccyopPI459KCH9bOpoxsZFmsmGoqsY
         YWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968268; x=1797573068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MuPf2YJkb7P1+UiWbk1XnAy91JP+YJTNMaQ2HmyUx48=;
        b=QX1+7kpccjy9g+0SwhMigo2nBbKaTeFK+bdjHFnrw4X92ipQjWMu9dxiZuwm3qtUrh
         wRTQZPK1SbY9j6vvcrtwH8aGwe51sCN/copo1PJ55fiWIP2xXZXc0H6/Pz249Uqulx+0
         +mbe1ujHqp56ulFzxcyiwW5teLoaMjzfhmL5P2o+evfBSPKPTTzsNyjQagmm3g9kgbs1
         pYziafpGMOzlC4xFyXBxT8GBj1euZcYVqhjG4b23nhLjpPqYaIGEANuLrG6a7Yz+ICPf
         Gnz8HF/D9RQ3fI2iHV1hIK1CQPypWEgLP/uLpdBuGY5PHmidyZFM3M8FAjZ2aQI8MPsp
         8fMw==
X-Gm-Message-State: APuU4Z9Qcyvs3D0qyAgtAuMZ5ujEDheGc7E3CG4/hzM5VdLcgy2RftHo
	5J14tBhYWcvp/Mc61PsmW7dJHLNYMjyxI0aR2lSMPgK8N7tA/k4AKMqWARwAHAu1NcQ=
X-Gm-Gg: AZFdTZcps18u/DuFtONL0637gWystUHep04elw21wvCtUyR2lWXPsAU89lV+1v4fo/x
	ZNfKQWJkg5c4HynKd5Xhduuw5dq6f61i4kg0SDhk9mRANU02yMSvobRIQaPuVmzIxGx5FnuBA1P
	xLsGqWu6ELkwe+Aeh3rlOLACIOhw7Vh2IIgUuwc5rVepNHcJ6szvjwFDY2LHN3kalrrqPnvioZI
	TNmxdIKJiK082SSVSHVlm44OAu0s8IdPaMjXVm9Tuc1e+SR1ohhqM8rCuCtVVSi2C9paKqsyWhs
	OL55y7UrCNN0l7wbcNWkbNyUWcgpFhmz9m7GXsQEy8DBEtxCks6otaO4ae+XjKm3elw3x64PoxZ
	BJfYP0zIj52cxtu4Z91z/4wL9207sL22njGxufMAVqkDRKX7DtCb42tYXe1p06BMEvh/IH1Oasu
	1L40Xxn5NHHmd8yQkpMYedg76RIwc1S0FqYcOfoP51CafWF4Tuxlqc7fyvAjq3YjJ3zlmCB7ZXp
	YgC9ygGeePg0+qRBMju5by3tI+VSMvgvO4+vg5MSGo1anpZvRAdKnOkBx0EQe4GZDAFlFqdgmVv
	FywMq2B1rMZ6clmXNZLTaeAOQcNKg3RnGO0gm1WDWBJQEPgsiMkrV7BbL+towRaj93qngalwkQs
	XMYXt/MDl5msF7b4W+n+AexPiXjQi2ueVKMc=
X-Received: by 2002:a05:6820:1896:b0:71b:40c:9d86 with SMTP id 006d021491bc7-71c4cf25902mr996674eaf.44.1796968268117;
        Thu, 10 Dec 2026 21:51:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm841373eaf.7.2026.12.10.21.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:51:06 -0800 (PST)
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
Subject: [PATCH bpf-next v1 12/12] bpf: Let a landing pad make 64 releases
Date: Fri, 11 Dec 2026 06:50:27 +0100
Message-ID: <1dece004eb013f52a057998f1388c53ea2adeed9.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10164; h=from:subject:message-id; bh=kNcBfJAzKlnUAhonWYoMinYaPpgSDNs8C2RY9iGDzNs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r+3looj4xOZPn65vMYhPPicyf+ok4aMJU1XMl3k8mpFf dzWoo5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABM5+p/hn6JX1L1/IepKi6K5xLZy7Z vO3R7H8MjssO037m2FmZ92rWX4K35dSTjIesHfoDzmoxW/BWpyfr719Fr2ttdNrkPvVx4bFwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad has at most eight releases (BPF_PAD_MAX_ENTS), and a frame
that holds more at a site rejects the program:

    landing pad of call at 44: conflict: too much is held

The verifier has no other limit on what a frame holds. A program that
holds nine references, iterators, dynptrs, locks or sets of irq flags
at a may_goto, or at a call of a function that can be cancelled, loaded
before there were landing pads and is rejected now.

Nothing in a pad needs the limit to be eight. It is the size of two
things that are kept for each site. The order of the releases is one
byte of bits per release, 'before' of struct bpf_pad_plan. And the
releases of a site are allocated for the limit when the site gets its
first one, 124 bytes each.

Raise the limit to 64. Keep the bits in a u64 of each release, 'before'
of struct bpf_pad_ent, so order_ents() swaps them with the release. Let
the array of releases start with room for eight and double. With 'rcu'
and 'always' as bits a release is 128 bytes, so a site that holds eight
things or less takes 1024 bytes for them, 992 before.

order_ents() finds the next release with a loop over the releases that
are left for each of them, which is 89440 tests of a bit for 64
releases. Collect the bits of the releases that are left first, so that
it takes 4160 steps. bpf_pads_settle() sorts the releases of every site
in one loop: let it reschedule there, as its next loop does.

What is sized by the limit follows it. A pad has up to 408 insns before
the one that leaves the frame, and the stores of the hidden slots at one
call up to 589, so bpf_insert_sites() allocates 123 KB of buffers for a
load, 22 KB before. A function can have 64 hidden slots if its stack has
the room, and subprog_take_slots() and insert_slot_stores() each have 64
pointers on the stack for them.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  2 +-
 include/linux/bpf_verifier.h   | 15 +++++-----
 kernel/bpf/pads.c              | 55 ++++++++++++++++++----------------
 3 files changed, 39 insertions(+), 33 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index 5269becab69d..b1cd851f7336 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -979,7 +979,7 @@ Landing pads
 
 A state that gets to a site leaves its frame there, see ``unwind_frame()``. The
 verifier does not check the insns of the landing pad. The pad is a fixed list
-of calls, so it has to be right for all states at its site. It makes at most 8
+of calls, so it has to be right for all states at its site. It makes at most 64
 releases, and it calls only what the program could call at the site, for
 example under a lock of a caller. For each release the pad has to know two
 things:
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 03c1f012797e..4d0942ca9178 100644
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
index 59759bb75b8f..4ed9cd9c46af 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -382,8 +382,7 @@ static void charge_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
 	u32 bytes = sizeof(*plan);
 
-	if (plan->ents)
-		bytes += BPF_PAD_MAX_ENTS * sizeof(*plan->ents);
+	bytes += plan->max_ents * sizeof(*plan->ents);
 	if (plan->nr_callees)
 		bytes += roundup_pow_of_two(plan->nr_callees) * sizeof(*plan->callee);
 	env->mem += bytes - (s64)plan->bytes;
@@ -505,7 +504,7 @@ static int copy_plans(struct bpf_verifier_env *env, struct bpf_pad_plan **to,
 		env->mem += plan->bytes;
 		(*to)->next = NULL;
 		(*to)->ents = !plan->ents ? NULL :
-			kmemdup_array(plan->ents, BPF_PAD_MAX_ENTS, sizeof(*plan->ents),
+			kmemdup_array(plan->ents, plan->max_ents, sizeof(*plan->ents),
 				      BPF_VERIFIER_GFP);
 		(*to)->callee = !plan->callee ? NULL :
 			kmemdup_array(plan->callee, roundup_pow_of_two(plan->nr_callees),
@@ -1159,13 +1158,17 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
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
@@ -1185,13 +1188,15 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_p
  */
 static bool put_before(struct bpf_pad_plan *plan, int a, int b)
 {
+	struct bpf_pad_ent *ents = plan->ents;
 	int i;
 
-	if (plan->before[b] & BIT(a))
+	BUILD_BUG_ON(BPF_PAD_MAX_ENTS > BITS_PER_TYPE(ents->before));
+	if (ents[b].before & BIT_ULL(a))
 		return false;
 	for (i = 0; i < plan->nr_ents; i++)
-		if (i == a || (plan->before[i] & BIT(a)))
-			plan->before[i] |= BIT(b) | plan->before[b];
+		if (i == a || (ents[i].before & BIT_ULL(a)))
+			ents[i].before |= BIT_ULL(b) | ents[b].before;
 	return true;
 }
 
@@ -1230,34 +1235,32 @@ static bool ent_stands_before(const struct bpf_pad_ent *a, const struct bpf_pad_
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
@@ -3510,6 +3513,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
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

