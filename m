Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022821;
	b=YRA2KXSfqwbOPyb4EyAJH7d8tgKOaAzTugLeXicbakNsphCormTu1g2JpmlNQxzkNrUS
	 Ut9tUylDjuR5HjNMZn1g0Ribw3ggGdpaeQGP19FLo/h8uHzJUaKPsV1XY1UWM0ORL7r5S
	 3NYPeU4SqM2UjfLHqFXn9lpDdWh7mkPgNYH94AFAiQpzX+K2kgHPnF/NaLYSdsszNnaxL
	 IYDSRnc2NS/YbXv/h2VHLRpO6BJYC8Jau7h1+al0LSySJUlK4jMxSjvGz71isiMKUFZJ1
	 6kBv20kHU/dZWxQyP+bkb6hjm9nige3O8pXmNMKeEkgnPo6POwZLlOH85xBwVJ1l3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EyDw87OZa0qXaT10HCoLDAqnvxCNznVis3j6bgY/vWM=;
	b=kUsGDstwyAJYgScdR6ZYp5d7Ubmabywd+T81ZTfqhb0v49Wf7Zk07dxhJKU7+s5Vq0m+
	 XyuLtDjajUGgQ9oyKYDIncgXnSre+pdWhF3BH3yasGvuq2fztyrUA25CjpRBtk3UiW4e8
	 PRHYCJ6Z8qelDWIxEq4n0Hay06+bl1mu6qcp519C3VO9lQ17PyL90tTuERKcHXJovsXKR
	 dfhHoICFXlyaVLD/iRTpYX97Wb1JrxEjCwPfInn3kvcr9rEF3USIO7q3LhO9lGmFdukG3
	 CSNsYA6m9PjW265wv2H5Sb2UjKYjqpaquGO9V0ozvTx1w4AFO6pm89C6U5ovjby4Ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPpdKfAh;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F06606A32F
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F06606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPpdKfAh
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f034f191cbso747452e0c.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022820; x=1797627620; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyDw87OZa0qXaT10HCoLDAqnvxCNznVis3j6bgY/vWM=;
        b=WPpdKfAhRN2IjmGGa2TkAgFMdt5fGLuq6t2sKvxZ8ME/S9dXi3nEU1CSetyctS1a55
         62BRVblUbuzpmDMflTx6SHQhlAGbXm9itCyFz9AZ/RanSt9n1EBUEppQpIU2Raw5Hsnl
         DAN5+Er769FpLxOwFpDtjBVfoF3ttoAV0mIgF86IeIzH/3D/ZDpkmX0HnJexhVavUANM
         4oBhJaws7/uWY4Ol2m1K5zULVs5JX6TKlrNbhzCcTaoTLqaZHZg/4xsUUC8GB5oWWngj
         qugMIiPge51dx1RrGOGvhw0pKYvw70mauOiOYmna+a99/wG/vuc+0VQTsn5gcXjHnsOh
         R0qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022820; x=1797627620;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyDw87OZa0qXaT10HCoLDAqnvxCNznVis3j6bgY/vWM=;
        b=jEyiVZr7yo+ODS6jq/jZ+GZ/qkumOwQCCZ8Uv4KmlGye9CF+5+SmzFoGsUGrLsXJIm
         YaIOOPSAmp3SKG3xPMxYga6q4zae2apd3Ma4aOR/HpkPe4Unu9jZUFqnBQZtS+UYsaI7
         cpWqb+39EaqZn3mwCGDKWbKH05zaf77m1bZOQjrhonxBM3e/Q3yMxKdjbBVacy/fG7Lx
         dyGdV9L7GEXt4LhJAp00uNYRZWFWcWqJk6FSvoMgYwSDaF0zKvZuAhus2gqqQu+xRlWD
         VcyLikRV0dLgEEe5gYQCIOEBKrsF+pYifpk+UXbxvKo0IcjuSGWk9fISChb/A0wHYR0h
         We2g==
X-Forwarded-Encrypted: i=1; AL+hErGZaMIK+is3w4Fpo0In00E308aFmpsKqhoeWtaGYPPnVNnjx/3xHYX7AKTO6KgrJHHK1nI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6pRihg6IspUwsOeTiOMSO3CXBqKOriFRvTNw4xhDj0yGsauI
	DJ1Yh1gTRxrBm7bmwIH0oe43gbD2ye3dl2A/WquS+12WCwN7s1SAUYzM
X-Gm-Gg: AZFdTZeJWjyBj1tZ2vECnGTI/9Aqjm6uH+mSWNNu++93AvumAkxTMJqZxnm6n858C+a
	ZwGnv6AdN6gdpfMMYBeeWqQEXqJ9vv70FjxEwkyG++xA56ZEaH6Bew2fQ7bTG6Ol/pRCbB/CM5S
	HqEVgr3DD32weJ+PclId3PKTZKb2RuqRUnza4is8fPiNlLK8zUlGfuAnQQ5a8zf7BcI0vKWqMfS
	TJiZhYEpY2ZCs6ktTrFadz98SFpYiiNDfm9BlG51kiBW9jg700lCSpm8DelBBRhWypw/+EPUR1k
	PIrY/gkR6PnvRO63ASjMTS4dIgspEHYNGX3mH26ODZNuqC4jS3zsw8VCAUV3adZGzg4ApDp5cTl
	Q99GnndmVEnndt+QVpel9fLuur6yL6ROM5KEuE0fzf3M3t+K0Y+kvFGNiazJEZiS9Zj7QkzPmdy
	pt26qlfiJyWVWn3wAfoqviT+kTc/SvYksjGrB8ydaXXnaCh4htpul8hXcSBq29hktRvoWHwSiCM
	27fyaoiD9daOidR/1EUr45axp65i0StnQlEqbqM9lY8wpk3Psgb7yDoI4eqxFNW0qdm+ytNwHRy
	c/XvgTy3FjquzysGx/BK8XXlFpbTn/tEMzodc5IP5/CpPgC0ofXwyh9I6NOqNnOlCC6CTkr8XQQ
	pOiPWsRuBko/JMkw3XmJrx8/G1pAjBgfpRw==
X-Received: by 2002:a05:6122:1d05:b0:5e9:5e79:aa5 with SMTP id 71dfb90a1353d-5f17cb6d8e9mr167642e0c.7.1797022819910;
        Fri, 11 Dec 2026 13:00:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c4cadadsm191570e0c.3.2026.12.11.13.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:00:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:59:56 -0800
Message-Id: <DNI7EZU0O3KQ.H5YS074BDGA2@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <kkd@meta.com>, <kernel-team@meta.com>
Subject: Re: [PATCH bpf-next v2 11/11] bpf: Raise the limit of releases in a
 landing pad to 64
In-Reply-To: <b5a1a3625aaa7d1daff6398896daab5f68144cb3.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com> <b5a1a3625aaa7d1daff6398896daab5f68144cb3.1796973424.git.memxor@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 08:03 AM Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> Everything that is sized by the limit grows with it. A pad can have up
> to 408 insns before the one that leaves the frame, and the stores for
> the hidden slots at one call up to 589, so the buffers that
> bpf_insert_sites() allocates for a load grow from 22 KB to 123 KB. A

... and every prog pays for it, even a prog without pads.
118 KB of that is pad_aux. collect_pads() writes to it and nothing
reads it. Let's drop pad_aux

> function can have 64 hidden slots if its stack has room for them, and

That can take the verifier far over BPF_MAX_MEM (2 GB).
Say a function has 33 slots and 500K arena accesses in an RCU section:

  subprog_take_slots()
    for each of 500K plans
      plan_take_slots()     ents[] grows to 8 KB
      charge_plan()         adds it to env->mem, doesn't check max_mem

That's 4 GB. The loop needs bpf_check_limits().

> +	/* few frames hold much: the array starts with room for 8 and doubles */
> +	if (plan->nr_ents == plan->max_ents) {

No need for max_ents, I think.
krealloc() keeps the same object until its kmalloc bucket is full.

> +	/* each reference was matched against the releases, and each release against the others */
> +	bpf_add_cost(env, (pos + plan->nr_ents) * plan->nr_ents, BPF_COST_SCAN);

ref_ent() also walks the stack for every reference.
That's still not charged, it seems.

The diff below has all four changes. Memory use:

                            today     this patch  diff below
  ------------------------  --------  ----------  ----------
  every prog load           22 KB     123 KB      5 KB
  ents[] with one release   1 KB      1 KB        128 bytes
  500K sites with 33 slots  rejected  4 GB        -E2BIG

collect_pads() is quadratic, so it gets a resched point too.
The diff is on top of this patch.

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -621,7 +621,6 @@ struct bpf_pad_plan {
 	u8 no_place;
 	u8 no_irq_place;		/* the same for irq flags in the stack of a caller */
 	u8 nr_ents;
-	u8 max_ents;			/* the room in 'ents', see add_ent() */
 	bool ordered;			/* see order_ents() */
 	struct bpf_pad_ent *ents;	/* oldest first. The pad releases the last one first. */
 	struct bpf_pad_nulls nulls;	/* in all states so far */
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -630,7 +630,7 @@ static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_pl
 	int cb = env->exception_callback_subprog;
 	int n = 0;
 
-	n += bpf_pad_insns(env, plan, s, buf + n, aux + n);
+	n += bpf_pad_insns(env, plan, s, buf, aux);
 	if (bpf_subprog_is_main(env, s) && cb) {
 		bool cancels = bpf_subprog_cancels(&env->subprog_info[cb]);
 
@@ -762,11 +762,10 @@ static struct bpf_pad_plan *unvisited_plan(struct bpf_verifier_env *env, int i,
 
 /*
  * The landing pads of the sites of subprog @s go after its last insn. Sites whose pads have the
- * same insns share one. @new and @new_aux have room for a pad. Returns the insns in @pads and
- * their number.
+ * same insns share one. @new has room for a pad. Returns the insns in @pads and their number.
  */
 static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *new,
-			struct bpf_insn_aux_data *new_aux, struct bpf_insn **pads)
+			struct bpf_insn **pads)
 {
 	int last = env->subprog_info[s + 1].start - 1, cnt = 0, i, n, pad, len;
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
@@ -794,7 +793,9 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 			if (verifier_bug_if(!plan->used || plan->conflict, env,
 					    "the landing pad of insn %d was not settled", i))
 				return -EFAULT;
-			n = emit_pad(env, s, plan, new, new_aux);
+			if (bpf_must_abort())
+				return -EINTR;
+			n = emit_pad(env, s, plan, new, NULL);
 			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
 				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
 				     len++)
@@ -1018,7 +1019,7 @@ static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf
 int bpf_insert_sites(struct bpf_verifier_env *env)
 {
 	struct bpf_insn patch[2] = { BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, 0, 0, 0) };
-	struct bpf_insn_aux_data *aux = env->insn_aux_data, *pad_aux;
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_insn *pads = NULL, *new, *insn;
 	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
@@ -1029,8 +1030,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 	added = kvzalloc_objs(int, env->subprog_cnt, BPF_VERIFIER_GFP);
 	new = kvzalloc_objs(*new, max(BPF_PAD_MAX_INSNS + 2, BPF_PAD_MAX_SLOT_INSNS),
 			    BPF_VERIFIER_GFP);
-	pad_aux = kvzalloc_objs(*pad_aux, BPF_PAD_MAX_INSNS + 2, BPF_VERIFIER_GFP);
-	if (!added || !new || !pad_aux) {
+	if (!added || !new) {
 		err = -ENOMEM;
 		goto out;
 	}
@@ -1041,7 +1041,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				     env->subprog_info[0].can_cancel;
 	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
-		cnt = collect_pads(env, s, new, pad_aux, &pads);
+		cnt = collect_pads(env, s, new, &pads);
 		if (cnt < 0) {
 			err = cnt;
 			break;
@@ -1104,7 +1104,6 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 out:
 	kvfree(added);
 	kvfree(new);
-	kvfree(pad_aux);
 	kvfree(pads);
 	return err;
 }
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -379,7 +379,7 @@ static void charge_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
 	u32 bytes = sizeof(*plan);
 
-	bytes += plan->max_ents * sizeof(*plan->ents);
+	bytes += kmalloc_size_roundup(plan->nr_ents * sizeof(*plan->ents));
 	if (plan->nr_callees)
 		bytes += roundup_pow_of_two(plan->nr_callees) * sizeof(*plan->callee);
 	env->mem += bytes - (s64)plan->bytes;
@@ -501,7 +501,7 @@ static int copy_plans(struct bpf_verifier_env *env, struct bpf_pad_plan **to,
 		env->mem += plan->bytes;
 		(*to)->next = NULL;
 		(*to)->ents = !plan->ents ? NULL :
-			kmemdup_array(plan->ents, plan->max_ents, sizeof(*plan->ents),
+			kmemdup_array(plan->ents, plan->nr_ents, sizeof(*plan->ents),
 				      BPF_VERIFIER_GFP);
 		(*to)->callee = !plan->callee ? NULL :
 			kmemdup_array(plan->callee, roundup_pow_of_two(plan->nr_callees),
@@ -1155,17 +1155,13 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
 static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_pad_ent *new,
 				   int pos)
 {
-	int i, room = max(2 * plan->max_ents, 8);
 	struct bpf_pad_ent *ent;
+	int i;
 
-	/* few frames hold much: the array starts with room for 8 and doubles */
-	if (plan->nr_ents == plan->max_ents) {
-		ent = krealloc_array(plan->ents, room, sizeof(*ent), BPF_VERIFIER_GFP);
-		if (!ent)
-			return NULL;
-		plan->ents = ent;
-		plan->max_ents = room;
-	}
+	ent = krealloc_array(plan->ents, plan->nr_ents + 1, sizeof(*ent), BPF_VERIFIER_GFP);
+	if (!ent)
+		return NULL;
+	plan->ents = ent;
 	ent = &plan->ents[pos];
 	memmove(ent + 1, ent, (plan->nr_ents++ - pos) * sizeof(*ent));
 	*ent = *new;
@@ -1316,6 +1312,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 				continue;
 			if (held_ent(plan, i))
 				continue;
+			bpf_add_cost(env, bpf_xreg_cnt(st), BPF_COST_SCAN);
 			err = ref_ent(env, &new, st, insn_idx, ref);
 			/* no location: a hidden slot may hold it, see plan_needs_slots() */
 			if (ref->type == REF_TYPE_PTR &&
@@ -2262,8 +2259,10 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
 		map = env->used_maps[place->at];
 		map->ops->map_direct_value_addr(map, &addr, -place->delta);
 		addr -= place->delta;
-		aux[n].map_index = place->at;
-		aux[n].map_off = -place->delta;
+		if (aux) {
+			aux[n].map_index = place->at;
+			aux[n].map_off = -place->delta;
+		}
 		buf[n++] = BPF_RAW_INSN(BPF_LD | BPF_DW | BPF_IMM, reg, BPF_PSEUDO_MAP_VALUE, 0,
 					(u32)addr);
 		buf[n++] = BPF_RAW_INSN(0, 0, 0, 0, addr >> 32);
@@ -2317,12 +2316,13 @@ static int pad_enters(const struct bpf_pad_plan *plan, enum bpf_pad_class class)
 	return max(-plan->sections[class], 0) + plan->outside[class];
 }
 
-/* Emit the releases of @plan whose turn it is, the last one first. Returns the number of insns. */
+/* Emit at @n the releases of @plan whose turn it is, the last one first. Returns the new @n. */
 static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
-			enum pad_turn turn, struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
+			enum pad_turn turn, struct bpf_insn *buf, struct bpf_insn_aux_data *aux,
+			int n)
 {
 	const struct bpf_pad_ent *ent;
-	int i, arg, first, n = 0;
+	int i, arg, first;
 
 	for (i = plan->nr_ents - 1; i >= 0; i--) {
 		ent = &plan->ents[i];
@@ -2330,9 +2330,9 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 			continue;
 		first = n;
 		for (arg = 0; arg < BPF_PAD_MAX_ARGS && ent->nr_cands[arg]; arg++)
-			n += load_handle(env, &buf[n], &aux[n], BPF_REG_1 + arg, &ent->cand[arg][0],
-					 !arg && ent_is_tested(ent));
-		if (is_obj_drop(&ent->release))
+			n += load_handle(env, &buf[n], aux ? &aux[n] : NULL, BPF_REG_1 + arg,
+					 &ent->cand[arg][0], !arg && ent_is_tested(ent));
+		if (aux && is_obj_drop(&ent->release))
 			aux[n].kptr_struct_meta = btf_find_struct_meta(env->prog->aux->btf,
 								       ent->obj_type);
 		buf[n++] = ent->release;
@@ -2408,12 +2408,12 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 			buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_2,
 					       value_off + BPF_REG_SIZE);
 	}
-	n += release_ents(env, plan, PAD_TURN_RCU_ITERS, &buf[n], &aux[n]);
-	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
+	n = release_ents(env, plan, PAD_TURN_RCU_ITERS, buf, aux, n);
+	n = release_ents(env, plan, PAD_TURN_LOCKS, buf, aux, n);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_leaves(plan, class); i++)
 			buf[n++] = release_call(class);
-	n += release_ents(env, plan, PAD_TURN_POINTERS, &buf[n], &aux[n]);
+	n = release_ents(env, plan, PAD_TURN_POINTERS, buf, aux, n);
 	/* the sections of the callers: last, a release of a pointer may sleep */
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_enters(plan, class); i++)
@@ -2970,6 +2970,7 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 			err = plan_has_slots(plan) ?
 			      plan_take_slots(plan, group, notes, nr, all_ptrs) : 0;
 			charge_plan(env, plan);
+			err = err ?: bpf_check_limits(env);
 			if (err)
 				return err;
 		}

pw-bot: cr
