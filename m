Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034221;
	b=WJ3/lQEbG/91VM3YTuNpEHE+oqDcuDrJWhJjZ7PdoJg/MGcaYdwbW4D3T3u3spwy+ITH
	 5boISxoP2b1lPuk0d1J1toaQqUodev7AoiOyHdrmJ+SQQN9AeYCGZ9/BFSF1lGkEt3Kgd
	 Wb7lj+fugmQS+Qy0npO8mR/gC+yYsAnnzVS42DuSSlP4bHTJDhv4k4GjUedqi6wuVOayU
	 JmnPT0+7AP2m/eQ0PyyKt7YLZSQSaB2MkkHN4YFMo8pKFduHa6WyfW/f7ccIGnyeX4ETK
	 mLt6kIlLkoESpcBIzuVLvy4dAa++4zmF8olC/Pp0ot2CpovSnG7JMiaf7IuJ7JFH5pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=eTcqVOPzl5QW8cVYEBv+rew1c7lqirmkipSUrRhEL5k=;
	b=kGDirfhvonG8xVM+HB0tmZG+NRFFNnvxnkaT2JRwMtui/Qjykp2YvcVANfwV5Y75l185
	 xsJ8Z3Zk1O5f99Bn14zttqwR3P0Pimg7rGzMCKhuK6U1dKsjpvnM6oVJKy0zgJRpfabzl
	 amPnSy7i+mOmCZjmwcNp+DJYTluISWqdZd5/hVqEnKLVaJq4QRsRdBc2OtiidTNkmd7Ai
	 Hwdsn2+9IO7I4kMyiLJpuvhQIfdnnqdgsAji9YGM5Xf+I/E7kyj218DHKw9xujXsaURsi
	 23bYtANcOn4bn802JaXDydLcoCaHqdyZYAQFFim/OV9XiPOUJjBBAihVgWlKRNu7g2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUnbwRUf;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17471606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17471606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUnbwRUf
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f0ac44a9so607754a34.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034220; x=1797639020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eTcqVOPzl5QW8cVYEBv+rew1c7lqirmkipSUrRhEL5k=;
        b=gUnbwRUfspVpPyj/pYm0hNtN2t9W4ifrkCjn6Vfg6QFJ28YiXmsAfuHDxiXYdjquKt
         1DdeSUnMBPxbYZwOnoC56ZYLfPtkB6DisBmcYqkYwLQRgrD9SeyhvjC2vjZ2BR533hUo
         XdrKPdI/68P8t4uC2HGbjDi1pENxLU6wKfbLFKSO0XBY4WphUZ/w/49SztGiv+RrIPLe
         P3JtgwCdqZXqiQL+kH0h/N4UsT5XQ51SE5CBsdsNP+qpZnMHoKs35YmVLWhup6M8Oikg
         4ZFundiAmAj+pGTFT1PK+izArHVYEW8Qcyyo+yTxzNLY6Urh5Lzc+PYdY8AypXvUW4Sh
         Zn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034220; x=1797639020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eTcqVOPzl5QW8cVYEBv+rew1c7lqirmkipSUrRhEL5k=;
        b=o+J5ESGrYnlUsAW2OgWURTRFxJg37S/Y+UR1YGBtdvrzdX9+69tjwxY2zNZ666jAV+
         h9yA+YEX2/WmWg3BaGHH/3dWd5WgsFW1WyVNrGaXwO3KWDQnDBxHxMfqdZ0rS0Hk/nRV
         0l6F5DA82OcmcWCTrdVlDvrpm5oG2yiaJ5Boh1vBZ6qwac+98c0k0AVh3GP0S0m++qLw
         lw03E1FdEzpAlygCpQvqd+6YYer5DXj9U3Rx9s2PXGO8RJ748arToWQ3SkGZoj3qkCrM
         vagyMho8L73QAVmY72Tjco+HBaKTB+2Pl2O/UtYVJpz0kudijADC/SIXcPriDzeAiKee
         J6ow==
X-Gm-Message-State: APuU4Z/KjX8cCvpMLMCWYmAwW+kpdrEs/h5tXiZzrBErLZ9rtSAz7Zi6
	2sVoKTKzXevZDKYFEsMvPpHj3bF2yvJrR5zoxEfbLqZZXELt0Qp4wWMWd/bZ0DC71Nk=
X-Gm-Gg: AZFdTZeu3G8V8ru4qDZtfghLFNDTAfpv1uagLFz+wpCGFzN5pkR6x+XA1E/+izR6B/O
	bsK6DW3GbWNsGrXz9qGDWD7zDYZ7nw4OmV3xKOzIoGeWdzuaugGJxIOeAl8RG6Sln4MifR6fyfC
	5mraShWyHqL9OZpwcKlNqD7RwJrq711V1PBE3JVqRmGBxKHkIUaUZa9U8Hx0byARbG29pZFlCfv
	/hGhqU1LXKKCUhTPTrPfni3R1p9xHaLo80Ji0inJsENrDJl6s0cYeJnZQMtZe1Ff3rgWSE2LAkK
	hmCCwiDnfNlrUEJtTZ9NC97qJtYodVg4s2epUr/IBiUq6zsZsJva1JVvBgQMgSrOyI7WpeKOXXI
	lp43j1uuontPaDLFbOGU4nu4VWzCbUIYhtxjkPXIeFesmyUoLpD3e8EFbu9EOo6+ZB5OGBJ1Qna
	8aXLQ3cuQx2iDvwJXMkFsgih+6cxkhdKz7g7ORCktJWh4DpzYYSWog3sRoJQVUvCQnvTC7VgxV+
	pMJ+qlq9GubShdDt+BGrznQwRFdBCuvSvIg+tzCtQjTfh0AGVIrVYTqr8Cm4oH1Rox9N8pVFHyx
	wkK2iBHFUO9R19UwJBzgcGzomWnDbwr0tRvMW3FcexE0ULvtRrCNmKGhS4XDqKeIqPQViEbiU/u
	v5FjgRP5v3Z+XM44d9dls/F3N/pxmve6GID0B
X-Received: by 2002:a05:6820:198e:b0:6b7:8415:d790 with SMTP id 006d021491bc7-71c4cf7ad02mr4227243eaf.59.1797034219948;
        Fri, 11 Dec 2026 16:10:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67559sm105928a34.16.2026.12.11.16.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:18 -0800 (PST)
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
Subject: [PATCH bpf-next v3 11/12] bpf: Drop the unused aux data buffer of bpf_insert_sites()
Date: Sat, 12 Dec 2026 01:09:45 +0100
Message-ID: <3041b823e33c738d4bfc9ba874a749c0c51ede61.1797033492.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8215; h=from:subject:message-id; bh=aCATvHrL2EBBtiiPdrAIJ7HX4WU07fWmUAryXyl+ngU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT2xrdWRkwopnV/VmP1i2MZU30TnLN9mIL2jzP52Mg5U2 9swdpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmIjteob/MRv0Q7ifOus/P99VIWBueG fr+gvTPESaL536U8Vaff+ZGyPDhSWTH1V+2yurdGiB/fLdWy87fZHiNktlOFfX3RV0c4IUNwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

bpf_insert_sites() allocates two scratch buffers for collect_pads(): one
for the insns of a landing pad, and pad_aux for the aux data of these
insns. collect_pads() emits the pad of each site into them to find the
sites that can share a pad, and it only compares the insns. Nothing
reads pad_aux: once the pads are in the program, bpf_insert_sites()
emits each pad again, straight into the aux data of the program.

pad_aux holds one struct bpf_insn_aux_data for every insn that a pad can
have, about 21 KB, and every program load allocates it, also for a
program without landing pads.

Remove the buffer and let collect_pads() pass NULL. load_handle() and
release_ents() skip the aux data then. release_ents() now takes the
index of the next insn instead of pointers into the two buffers, so that
it does not offset a NULL pointer.

The program that is generated does not change.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/fixups.c | 17 +++++++----------
 kernel/bpf/pads.c   | 28 ++++++++++++++++------------
 2 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 82eb9185c3a8..241699c2e70d 100644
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
@@ -794,7 +793,7 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 			if (verifier_bug_if(!plan->used || plan->conflict, env,
 					    "the landing pad of insn %d was not settled", i))
 				return -EFAULT;
-			n = emit_pad(env, s, plan, new, new_aux);
+			n = emit_pad(env, s, plan, new, NULL);
 			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
 				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
 				     len++)
@@ -1018,7 +1017,7 @@ static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf
 int bpf_insert_sites(struct bpf_verifier_env *env)
 {
 	struct bpf_insn patch[2] = { BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, 0, 0, 0) };
-	struct bpf_insn_aux_data *aux = env->insn_aux_data, *pad_aux;
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_insn *pads = NULL, *new, *insn;
 	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
@@ -1029,8 +1028,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 	added = kvzalloc_objs(int, env->subprog_cnt, BPF_VERIFIER_GFP);
 	new = kvzalloc_objs(*new, max(BPF_PAD_MAX_INSNS + 2, BPF_PAD_MAX_SLOT_INSNS),
 			    BPF_VERIFIER_GFP);
-	pad_aux = kvzalloc_objs(*pad_aux, BPF_PAD_MAX_INSNS + 2, BPF_VERIFIER_GFP);
-	if (!added || !new || !pad_aux) {
+	if (!added || !new) {
 		err = -ENOMEM;
 		goto out;
 	}
@@ -1041,7 +1039,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				     env->subprog_info[0].can_cancel;
 	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
-		cnt = collect_pads(env, s, new, pad_aux, &pads);
+		cnt = collect_pads(env, s, new, &pads);
 		if (cnt < 0) {
 			err = cnt;
 			break;
@@ -1104,7 +1102,6 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 out:
 	kvfree(added);
 	kvfree(new);
-	kvfree(pad_aux);
 	kvfree(pads);
 	return err;
 }
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 6bdbf542c6b9..2d7fbdf1a26c 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2254,8 +2254,10 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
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
@@ -2309,12 +2311,13 @@ static int pad_enters(const struct bpf_pad_plan *plan, enum bpf_pad_class class)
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
@@ -2322,9 +2325,9 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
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
@@ -2377,7 +2380,8 @@ static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_
 /*
  * Emit the insns of the pad of @plan, a site in @subprog, except the last one, which leaves the
  * frame. The main pass does not see these insns, so the aux data that later passes look up for them
- * goes to @aux, one element per insn. Returns the number of insns, at most BPF_PAD_MAX_INSNS.
+ * goes to @aux, one element per insn. @aux is NULL if only the insns are needed, see
+ * collect_pads(). Returns the number of insns, at most BPF_PAD_MAX_INSNS.
  */
 int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
@@ -2400,12 +2404,12 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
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
-- 
2.53.1-Meta

