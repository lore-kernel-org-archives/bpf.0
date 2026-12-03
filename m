Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327926;
	b=gDFrcf7JACawRqLVcJzpRe4pZ+7WjajzUwjpo35GJwPBr+pK7aCIbeqTddI9YFk7Nq4b
	 4PErfrx5LPlzf+0AE6rvLFgdjBhQgmLnofe74j/TjUvI5AxgNU7ihaJjXWrbsAQRA/0fH
	 tOYtWCfpTqzvy4sfeo1k8tBjfmjwmOAjBIWyiNAARxdktxqX3XY8h15nXlb/KkxNGMiVJ
	 ceuI3i0paW5EJFKA8nE555T67TamADsa9TiIBwzIZGX9Q2PCzVv6aHMdf000D9KTrxmC4
	 M133+x8bsE5cZbnFhX3zzHBTbKoE6/oghAOa3Y6R0n6rClQf8rSYfR2Hn+g8x2mvg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FXK7lCrpDDtxeG7oKvDpOAwHku5NR8OAUVVr6XL1WzE=;
	b=IEZf5i70OGToohyF/R7jMEtQyLxN7o/lrvgXRYtccU7QxI/zAsdijdKl6gOncK/IsO5B
	 mGvGoRtFnSf9whuzHIxBNNccCwhbfEtg0E92xj6ioCjWas+omfv+4VS80ZfKGGSdJG8ox
	 41HSwsIgQojwBHAEoLquydQBjqFwPB8zy5YmjT+SalYkRxINMkYn+JG647nUG1h3C/orE
	 7c5yyJDW5VPvUPUxJC4uEhKq/src7k6yVB0WQNZGtVK76bPocUXq6zzcpObAltgTNlM4g
	 RqUhOTyDnTdcoJvwCsPbZjitoFJTNSOkF3PrXdUp9+kmR2DkuAQJGNUxTicbu5JqXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFP2hxvq;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C82B606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 19:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C82B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFP2hxvq
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a05b210703so139289b3a.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 11:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327925; x=1796932725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXK7lCrpDDtxeG7oKvDpOAwHku5NR8OAUVVr6XL1WzE=;
        b=AFP2hxvqaYSZI/P0XSwGuDkM2py4/ME+vHFVzT+aGNb27YlKWS6+xEq6lP7+p/dt/M
         6c9nx1YPkX0WJClwz7y3N8dU6qI8agM1G2M6TTKc4lSZpZskqYSHnFY9aZCa4iE1mXNL
         fy0+AoDdAg7nmX0JZdVbRJHHC5kmuzZtT7XH9CGUSQ3h9po7Bcq28JLIryrjcarlAZ9P
         hZkBvzz8gozE5OmwqODG8Qo1gSAzRjG88OrDOtmISCb1zzvPCeVdExqcTYrVOaZY03G7
         kSLgX5BDJ0F7pBZJUO3ajSNZwd9Scr2C3HOZFK4JHrYo0cByiTRTv4SicN0tTVeaaLfF
         IA4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327925; x=1796932725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FXK7lCrpDDtxeG7oKvDpOAwHku5NR8OAUVVr6XL1WzE=;
        b=uvGYTWiR5I0Dw2xKxxvQe317dGjOZpWkeW94v133C2Ak3BctHzbdcMcvvIz08Gi1gZ
         tEhJHDcSkirx2P+BMjPoWeH4hNz1S0Ef/QaABvL/Wq4Fv23FYVatSH+TRFyp8lA9uhg/
         M3vHWQ9d0qWnbiP47+/UNQgQCNnxIKJq+gzZ/RH7idYE4f+o32NWc8syNGl4IKi9YoVP
         xQI+24781x2bfIJo056ZxPH9/I8IYs+cd5eX8xSH9kZ7TRagFwleZ+QccG/h5VweqJ01
         3hqw2LjeHyvb1BzjF3K1ef255sb8SgbD5nmu8aSD4GaOVyr68X1ErejSZH6sFwbahp0l
         uO0A==
X-Gm-Message-State: APuU4Z82n0nU0esDaDh3WHVoR2iTwlmRNxlbXkx857lv3a4R/EM0H6nW
	CxHglnNlsbf1speUDAHVN7YDlwwpla5zs8bs9UatOsMHJyYW0es7kdj757UQHQ==
X-Gm-Gg: AZFdTZe1ojbVumYttH3NadbNPsfsxmYPWxdYA1dLVlTM7Y7zL+aTo3trD3gHcP3VnNx
	u+IOPJt8kn6M/9YZMAYOfLjwzh2STrNdGhZ94Ym7QJVRQKcnidJfQJuJDD2KWnJF2bkWb+d6lwo
	ceOG8+CC2pNGD75jSFiOmVqGETtUUHeZULz6gWFCK4SlAEhwSN9zMl87Ej1gwx1X73zF2dPtY7F
	RBOngv3OW5M59zKKYBn9bp6vUn3RBRZfOT9GRyL1nPytQMe9tFfAZQcVJbhsznTFWGVrPkZq7LZ
	0IesAxh+KJKCuOjpXSqMFFV3W6mQSzBXt0Yk+qDeHWkG93lRUefi1Sx9KxV2Sxviq8jnasWctZ9
	fEov1mPAk2zrAx1Fd/ke076r0mqo6IJgrSu95LnjmheJmzEKJXtFW+h3kuFXnIqSUV3W22Aaq1z
	gaXk5alKZgXqhxxylyT80RvxBNIMzoEa7I4sG44FUa1/08EOlbdZR3wPF5wc2wflMLZDVgUzQZX
	spE3eV4veIKNGjH6tLutM2WPhgKIN85IL8g1nsePdbzrCI6t19IqL/lenTPTyqkNay6uhClPDoc
	pCVe4QXeLcFa7VxKyIwMa7+69ZzdZA4N9cSH3OCl083ZgiBRvfFT7NlqLNUhINIwXiPt2UVznFY
	xS+NuZXSk033tXCOWW7tTMxcAJe7js2/VK3ZLhswXFdcVBciIGwQkkuFZK54pzVLM4nhnlfDOTw
	==
X-Received: by 2002:a05:6a00:e05:b0:8dd:38ac:1907 with SMTP id d2e1a72fcca58-8dd38ac1df3mr2130473b3a.4.1796327925132;
        Thu, 03 Dec 2026 11:58:45 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1388210asm103721b3a.53.2026.12.03.11.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:44 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 3/4] bpf: Join pointers to values of two maps
Date: Thu,  3 Dec 2026 19:58:22 +0000
Message-ID: <20261203195823.4058490-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
References: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

  s = idle ? bpf_map_lookup_elem(&hash, &key) :
             bpf_task_storage_get(&storage, task, ..);

The join of two objects is unreadable, so such states stay apart, and N
pointers give 2^N states.

A value with no special fields that the program can read and write is
only a number of bytes. So is mem that nothing invalidates. Join two
pointers to such memory to mem of the smaller size, and let this mem
subsume them. They need the same id: it tells which pointers have one
object. The value of an array with one element is known by its map, so
it is not joined. Objects of two sizes stay apart until the budget of
live types is used up. The masks against speculation need the map, so
the join needs bypass_spec_v1.

If an insn that reads such mem is unproven, the next pass keeps the maps
apart, as for an unreadable register.
Numbers that go with the map are joined now, as they are for one map.

wprof_task_switch: 128858 -> 94077 insns, Cilium: -4 %.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/bpf/verifier.rst |  7 +++---
 include/linux/bpf_verifier.h   | 13 ++++++++++++
 kernel/bpf/join.c              | 20 ++++++++++++++++-
 kernel/bpf/precision.c         | 23 +++++++++++++++++---
 kernel/bpf/states.c            | 39 +++++++++++++++++++++++++++++++++-
 kernel/bpf/verifier.c          |  8 +------
 6 files changed, 95 insertions(+), 15 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index 4351fe4b7010..dbe61497acc1 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -347,6 +347,7 @@ The *join* of two states has all values of both, see ``bpf_states_join()``::
   buf + 0      |  buf + 8       ->  buf + 0..8
   map_value    |  scalar        ->  unreadable
   buf          |  other_buf     ->  unreadable
+  map_value    |  other map's   ->  mem, see bpf_plain_mem_size()
   ctx + 0      |  ctx + 8       ->  unreadable, ctx has no range of offsets
 
 If an insn reads the unreadable xreg, the insn is unproven, and the next pass
@@ -399,7 +400,7 @@ This code is common::
 If the two states are joined, an error is almost sure, and it costs a pass. So
 states with two types or two objects in a live xreg stay apart already in pass
 0, see ``bpf_hash_live_types()``. The same holds for a packet pointer with and
-without checked bytes.
+without checked bytes. Values of two maps that have a join to mem are joined.
 
 N such xregs can make 2^N states. So this rule has a budget. If a pass is over
 it, the pass joins from there on, and so do the next passes. The states that the
@@ -1192,8 +1193,8 @@ calls this trace partitioning. More precision costs more. So
 this list that adds something.
 
 ADD_DEPS
-  Add the deps of the unproven insns. If the insn reads an unreadable xreg,
-  keep only the types apart first.
+  Add the deps of the unproven insns. If the insn reads an unreadable xreg
+  or joined mem, keep only the types apart first.
 
 PEEL
   Peel the suspects. If the last trip is known: all trips. Else one trip, then
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index acef0bd410b1..39a0868c66be 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1964,6 +1964,7 @@ struct bpf_verifier_env {
 	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
 	bool pad_releases;		/* see release_frame_resources() */
 	bool calls_joined;		/* see flow_may_add_instance() */
+	bool joined_mem;		/* see join_plain_mem() */
 	bool extra_values;		/* a state can have constants that no run has */
 	bool new_linear_xreg;		/* see bpf_same_insns_unproven() */
 	/* from here on: of all main progs */
@@ -2323,6 +2324,18 @@ bool bpf_add_pkt_pair(struct bpf_verifier_env *env, const struct bpf_pkt_pair *p
 bool bpf_state_subsumes(struct bpf_verifier_env *env, const struct bpf_verifier_state *old,
 			const struct bpf_verifier_state *cur);
 bool bpf_scalar_subsumes(const struct bpf_reg_state *old, const struct bpf_reg_state *cur);
+
+/*
+ * A plain single-element array has one stable value address,
+ * but not when BPF_F_INNER_MAP is set, see arraymap.c:array_map_meta_equal().
+ */
+static inline bool bpf_map_has_one_value(const struct bpf_map *map)
+{
+	return map->map_type == BPF_MAP_TYPE_ARRAY && map->max_entries == 1 &&
+	       !(map->map_flags & BPF_F_INNER_MAP);
+}
+
+u32 bpf_plain_mem_size(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
 bool bpf_same_type_and_object(struct bpf_verifier_env *env, const struct bpf_reg_state *a,
 			      const struct bpf_reg_state *b);
 bool bpf_same_join_key(const struct bpf_verifier_state *a, const struct bpf_verifier_state *b);
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index 466693fa0b80..1383eb531567 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -9,6 +9,7 @@
  *  p+1, p+2, ... at header -> p+unknown  -+
  *
  * Values of one type and object differ only in a number, see bpf_same_type_and_object().
+ * Two objects that are plain memory give mem, see join_plain_mem().
  * Numbers are joined. At a loop header they are widened, so the sequence of states ends.
  *
  * bpf_clean_verifier_state() cleans the inputs: dead xregs are the same in both.
@@ -130,11 +131,28 @@ static void join_pkt(struct join *j, struct bpf_reg_state *dst, const struct bpf
 		dst->id = bpf_new_id(j->env);
 }
 
+/* Two pointers to plain memory point to mem of the smaller size */
+static bool join_plain_mem(struct bpf_verifier_env *env, struct bpf_reg_state *dst,
+			   const struct bpf_reg_state *src)
+{
+	u32 size = min(bpf_plain_mem_size(env, dst), bpf_plain_mem_size(env, src));
+
+	if (!size || type_flag(dst->type) != type_flag(src->type) || dst->id != src->id)
+		return false;
+	dst->type = PTR_TO_MEM | type_flag(dst->type);
+	memset(&dst->raw, 0, sizeof(dst->raw));
+	dst->mem_size = size;
+	dst->map_uid = 0;
+	env->joined_mem = true;
+	return true;
+}
+
 static void join_reg(struct join *j, struct bpf_reg_state *dst, const struct bpf_reg_state *src)
 {
 	bool from_unproven = dst->from_unproven || (src && src->from_unproven);
 
-	if (!src || dst->type == NOT_INIT || !bpf_same_type_and_object(j->env, dst, src))
+	if (!src || dst->type == NOT_INIT ||
+	    !(bpf_same_type_and_object(j->env, dst, src) || join_plain_mem(j->env, dst, src)))
 		bpf_mark_reg_not_init(j->env, dst);
 	else if (type_is_pkt_pointer(dst->type))
 		join_pkt(j, dst, src);
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index a5cc813817c4..afd04c774141 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -155,6 +155,8 @@ static u64 hash_type(const struct bpf_reg_state *reg, u64 hash)
  *		\			/
  *		 if (r6 == 0) goto out;		two states
  *
+ * Plain memory of one size has a join, see join_plain_mem().
+ *
  * N such xregs can give 1 << N states. If a pass is over the budget, it joins from there on,
  * and so do the next passes. Then an error selects the xregs, see add_deps().
  */
@@ -167,6 +169,7 @@ u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_
 	unsigned long live[XREG_WORDS];
 	struct bpf_reg_state tmp;
 	u32 fr, xregno, bits;
+	u64 size;
 
 	if (env->path_sensitive)
 		return hash;
@@ -182,7 +185,15 @@ u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_
 			/* a slot with no spill hashes like a slot that is not allocated */
 			if (!reg || reg == &tmp || reg->type == SCALAR_VALUE)
 				continue;
-			hash = hash_type(reg, hash + fr * MAX_BPF_XREG + xregno);
+			hash += fr * MAX_BPF_XREG + xregno;
+			size = bpf_plain_mem_size(env, reg);
+			if (size) {
+				size |= (u64)reg->id << 32;
+				hash = bpf_hash64(&size, sizeof(size),
+						  hash + type_flag(reg->type));
+				continue;
+			}
+			hash = hash_type(reg, hash);
 			if (type_is_pkt_pointer(reg->type) && pkt_has_bytes_left(reg) &&
 			    pkt_bytes_left(reg) > 0)
 				hash = ~hash;
@@ -611,6 +622,7 @@ void bpf_note_unproven_insn(struct bpf_verifier_env *env,
 	struct bpf_subprog_info *sub = bpf_find_containing_subprog(env, idx);
 	struct bpf_precision *prec = env->precision;
 	const struct loop_stack_entry *e;
+	const struct bpf_reg_state *reg;
 	u32 i, fr;
 
 	if (!sub)
@@ -638,11 +650,16 @@ void bpf_note_unproven_insn(struct bpf_verifier_env *env,
 		__set_bit(idx, prec->bad_value_insns);
 	if (!st->holds_too_much)
 		__set_bit(idx, prec->err_insns);
-	for (i = BPF_REG_0; st->frame[0] && i < BPF_REG_FP; i++)
+	for (i = BPF_REG_0; st->frame[0] && i < BPF_REG_FP; i++) {
+		reg = &st->frame[st->curframe]->regs[i];
+		/* the insn can need what the join of two maps forgot */
 		if ((env->insn_aux_data[idx].use_regs & BIT(i)) &&
 		    !test_bit(idx, prec->bad_read_insns_done) &&
-		    st->frame[st->curframe]->regs[i].type == NOT_INIT)
+		    (reg->type == NOT_INIT ||
+		     (env->joined_mem && base_type(reg->type) == PTR_TO_MEM &&
+		      bpf_plain_mem_size(env, reg))))
 			__set_bit(idx, prec->this_pass.bad_read_insns);
+	}
 }
 
 /* The state that set the fixup is gone. The leftover of a loop possibly made it up. */
diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 9201e3cbc448..4a2dbe48b26d 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -299,6 +299,42 @@ bool bpf_same_type_and_object(struct bpf_verifier_env *env, const struct bpf_reg
 	return scalar_equal(scalar_of(a), scalar_of(b));
 }
 
+/*
+ * The size of the object, if @reg points to plain memory: bytes that the program can read and
+ * write, with no special field, and that no insn invalidates. A join can forget the map of such
+ * a pointer. The id stays: it tells which pointers have one object. Else 0.
+ * The masks against speculation need the map.
+ */
+u32 bpf_plain_mem_size(struct bpf_verifier_env *env, const struct bpf_reg_state *reg)
+{
+	struct bpf_map *map = reg->map_ptr;
+
+	if (!env->bypass_spec_v1 || reg->parent_id || !bpf_id_is_xreg(reg->id))
+		return 0;
+	switch (reg->type & ~PTR_MAYBE_NULL) {
+	case PTR_TO_MEM:
+		return reg->mem_size;
+	case PTR_TO_MAP_VALUE:
+		if (!IS_ERR_OR_NULL(map->record) || map->map_type == BPF_MAP_TYPE_INSN_ARRAY ||
+		    bpf_map_has_one_value(map) ||
+		    (map->map_flags & (BPF_F_RDONLY_PROG | BPF_F_WRONLY_PROG)))
+			return 0;
+		return map->value_size;
+	default:
+		return 0;
+	}
+}
+
+/* See join_plain_mem() */
+static bool plain_mem_subsumes(struct bpf_verifier_env *env, const struct bpf_reg_state *old,
+			       const struct bpf_reg_state *cur)
+{
+	u32 size = bpf_plain_mem_size(env, old);
+
+	return size && size <= bpf_plain_mem_size(env, cur) && old->id == cur->id &&
+	       old->type == (PTR_TO_MEM | type_flag(cur->type));
+}
+
 /* Returns true if (rold safe implies rcur safe) */
 static bool regsafe(struct bpf_verifier_env *env, const struct bpf_reg_state *rold,
 		    const struct bpf_reg_state *rcur)
@@ -307,7 +343,8 @@ static bool regsafe(struct bpf_verifier_env *env, const struct bpf_reg_state *ro
 	if (rold->type == NOT_INIT)
 		/* nothing can be done with it */
 		return true;
-	if (!rcur || !bpf_same_type_and_object(env, rold, rcur))
+	if (!rcur || !(bpf_same_type_and_object(env, rold, rcur) ||
+		       plain_mem_subsumes(env, rold, rcur)))
 		return false;
 	/* The offset is not tracked. */
 	if (base_type(rold->type) == PTR_TO_ARENA)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7cdd1ba36805..832f2efcbce4 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -18916,13 +18916,7 @@ bool bpf_same_memory_origin(const struct bpf_reg_state *reg_a,
 			return false;
 		if (reg_a->id && reg_a->id == reg_b->id)
 			return true;
-		/*
-		 * A plain single-element array has one stable value address,
-		 * but not when BPF_F_INNER_MAP is set, see arraymap.c:array_map_meta_equal().
-		 */
-		if (reg_a->map_ptr->map_type == BPF_MAP_TYPE_ARRAY &&
-		    reg_a->map_ptr->max_entries == 1 &&
-		    !(reg_a->map_ptr->map_flags & BPF_F_INNER_MAP))
+		if (bpf_map_has_one_value(reg_a->map_ptr))
 			return true;
 		/*
 		 * The rules above can be simplified / relaxed if:
-- 
2.55.0

