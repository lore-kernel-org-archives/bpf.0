Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527208;
	b=KX0xWiDZw98GwkSSA5d32fmvrQhv85Q/wmgckUUB65Q/B5sefumgukTtjpkSuk8VYxPO
	 QhRRj5Mm5fLmHhmjXPyoz0iei/c7rd+wpMFTcVsa5gPbXRjaimBpMvpgCtlIJhz7K1rIn
	 dJXxQsULdiobwS5jwJ4zqwBhKZIdcU/YbYNgVmUZxHkB1Ib9+5+UfMD5jhGbXWwLZM4ZM
	 8BywPA1cbYNhNPZwtXc5bakNbApRyPPu6bRAeOacJ6N+cq8OeMtqTZvEWvpYW6lPn94Am
	 XtJ+blmCvPSvw52eRDDCtOebMf+hUYHlfBpMOZJRR19Hwpn0HARKjqsfQ1eCaBdmCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tO8bxGkDqvkIMRBLMuUL6FmE9x1FM/zE4iNTtB4Pa9E=;
	b=0OSSceTG37E7bGvbSoDIOpsltNNWJ3s3Gnn2rOlxkD4bB6cGu2KPkV+1YR3LSFolbPeP
	 qrB5weor3C+o8Oh7LJjYB1b+juyzLQRmXsXb0yRBWu/xiZQfjXqsbpQfiUwjHoTQ2NeHN
	 1zPYy7njxLjkZ+i4tn+nhpornG7k256q2TF6XavKuFwDeuA2cxdOIRmQtjDgSPArI04L0
	 DM+jIk1Z0Vwp+2apz8JyrTdjo7jzuAk6Cva1tUrQWQjMkWf1mJZ4p6DLCATTHx6BD4g9E
	 45Aszkl3ayUoqhAvXTIeiVBONqsF6XSfQSa2yN5imsBm8rXVxrV0lIwYxKPQaXoMYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIDeocA3;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3504606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIDeocA3
Received: by mail-qk2-f10.google.com with SMTP id d75a77b69052e-5365ff8db40so4972411cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527207; x=1798132007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO8bxGkDqvkIMRBLMuUL6FmE9x1FM/zE4iNTtB4Pa9E=;
        b=HIDeocA3fEaMUcSHGUYtb+N7x4ihGwztz0PHgZrUiuAKKg+aycBdD+hGHyaZqjwZS9
         ZU4FyaF1D7jnRNbtMORoYCVwLqtS74IkCk3sKbEyptTCmWYw+/JA68JUEhksoVKTV0UZ
         b9G6MTnVuOiuv2H46VJGmx9PIKgMMp91W1zkYx3N3iiIcZ352jRUibALUDnnX85ualRg
         bFNPzKJ6Ot2rpcX1OjrZGCHfAJs41JDKMhhaeUoOJ/7R4mv+kCE4cLEEVPcoxrhavAit
         fJvLCUKqCgWucql3c/SZBDI5YYLBYgW+ulYOFxZqSTcgPdpB+n45994KzySqBmA+9KzI
         6+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527207; x=1798132007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tO8bxGkDqvkIMRBLMuUL6FmE9x1FM/zE4iNTtB4Pa9E=;
        b=ZAHlbVqPBY9FCM/yvQHseKsjMt1U6ZaKFfUv0vSJKmOygW1VgaV6QRrkbm+CQQnCau
         iiQLP4BQOJGrsfU2XxAhhMyLfvH9UdAyyn0Newrg7/qFmv/Dya/EjnEMyk7uZnBjkpgz
         S+lqX1VfsO8gK+ovcVsXegc68+fH12Q7sr/h7tZNn+zUfL463EzOoupAYM3qaYIdnNFJ
         1awnxQuo8fF8PI1XGgUTVty+Fe+QcA3zymnR1uyR43e/SEpzEV+7Zi79LzL4p6YdijQy
         edjitD9ss1I7TWIWIRsTh2+FyBEY+i8iCYk4b4a+lhyfIMdr71cRZnEcYhbnKDwi8O4L
         FvlQ==
X-Gm-Message-State: AB4q+uELSxuYV/Vkvqr1kw7aP4JOdePfr4R8KzED3IRaO6sl+nSAX5nF
	QgqY5erbOEkb1MG1QE9y+HVhP27jrKBq+tl6pyot+SK15YdFcu6qcDEoWUx7Z7LoQP8=
X-Gm-Gg: AZFdTZeYErvUuf6aC0bOwOSf20ovUcjo4005HawLCD9/FFUXFz7LF96PIUaCm5NZxXF
	dqcf6ehCUwMc2NxWuNiTezLYc1YRjOTHgwYujtu8zd5MNum2aZpQTYD5IHbinZSBXc3VZ3zF2i/
	aSwHuqmpjmWJGuaiBHO7eJhdSmatkYDEn9ChNqIMyasj2lwlhTjsbLwzdJkrphqqXMoScuqDYVw
	GIJwDjjj5btWl9c18FlfxYqrvOsZeWCYRt/dGFTVZ9NrnkMzZQOGKtzXVCDZoBMFLDEId4wqa1N
	O6SHKViyuHoI0JuV6xezudvxowbXVW8WSbYGfi1d9R3LMxQOfxuuJJj3Hn7nIuugG4/hDvcAROn
	qycF3ZE8Ik6p8/U5XAYEW4HNo5TW8Bp3/C3oQdNXued0G2wm5wUlbfzFafn/0UHA1ZXgIMNX8ej
	Pm1DOGuLw+ufCQYWI9H52Abl57hBIIlrS3OGlPZd2gSSkIc8Khda5+QDcRBo4DliZ5Iua927oyF
	qOqRk+4di4rGDJDooFYTgdIz9/L1cMOt78o9EcZNKwKn0bPzs/IVGDP1jtqByi+JcQJuIBDLnNF
	9g21YPmOe6nHCn+Sq45KZK+cKCNVOUd0ETGVPCgfUHXLuIowOLhMr7U05xKHwLEwSsaFaQksTPF
	raB9lUyJL1KnFe2VXc61GGozmALf59ZAnYsJEFHHe5gcJdmOuZwQ+5gmudQ==
X-Received: by 2002:a05:622a:1aa6:b0:560:1f2f:d190 with SMTP id d75a77b69052e-56050a11b01mr43591491cf.18.1797527206705;
        Thu, 17 Dec 2026 09:06:46 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cef6sm49453201cf.11.2026.12.17.09.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:46 -0800 (PST)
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
Subject: [PATCH bpf-next v1 01/36] bpf: Allow the atomic exchange instruction on kptr fields
Date: Thu, 17 Dec 2026 18:06:03 +0100
Message-ID: <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10112; h=from:subject:message-id; bh=CFl9ymEtf+yguWcMtIj+qd10gmuFcuVbdMkN+6jaq5g=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTCV1ierGe/vP+FalCe1YpqX1Mr7KvCpAYIGLmoN30dqM 7OcdpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmMiaVIZ/pr1C2WvqpnlFv+aZeuLsz1 kfF7/Oq+YK61z7pEhoY7RfGsM/RY+VKoGqoYX3T/rXfl4hsyb5yY8VsyM5Qzp0N2Wwn9rJAgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A referenced kptr moves into and out of its field with bpf_kptr_xchg().
The JITs that support it inline the helper to a single atomic exchange
instruction. A program can emit that instruction itself, for example
with __sync_lock_test_and_set() on a kptr field, but it is rejected:
an atomic access to a kptr field is not allowed. Accepting it lets such
programs avoid the helper call, and gives the verifier one set of rules
for both forms.

Accept 'src_reg = xchg(dst_reg + off, src_reg)' on a referenced kptr
field, for the destinations that bpf_kptr_xchg() takes and with its
rules. src_reg is NULL or a referenced pointer of the field's type. It
gets the old pointer, which may be NULL and which the program owns from
then on. The instruction is accepted only for JITed programs with
CAP_BPF on 64-bit JITs that inline bpf_kptr_xchg().

In front of a call that releases a reference, the verifier adds
instructions that clear the hidden slot of the reference, with R0 as a
temporary register, since the call clobbers R0 anyway. The exchange
instruction releases a reference without clobbering R0, so a function
in which it releases a reference gets no hidden slots for references.
Its landing pads release through the registers and stack slots that
hold the pointers, and the program is rejected where that is not
enough.

The instruction can also move a reference of a caller into the field
without a call. check_arena_site() pushes one cancelled copy of the
state for a stretch of accesses to arena in which nothing changes what
the callers hold, and a call ends the stretch. Such a release ends it
too.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c     |  10 ++++
 kernel/bpf/verifier.c | 126 ++++++++++++++++++++++++++++++++++++++++--
 2 files changed, 130 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index b7cb5186fd8c..bd5d9e0dfa24 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1920,6 +1920,16 @@ void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
 		released_arg_of_caller(env, idx);
 		return;
 	}
+	/*
+	 * The insns in front of a call that releases a reference clear its slot, with R0 for a
+	 * temporary register, which the call clobbers anyway. The atomic exchange insn of a kptr
+	 * releases without a call, see check_kptr_xchg(), and the program may still need R0 there.
+	 * So the function gets no hidden slots for references.
+	 */
+	if (env->prog->insnsi[env->insn_idx].code != (BPF_JMP | BPF_CALL)) {
+		sub->no_slots |= BIT(group);
+		return;
+	}
 	obj = find_obj(st, ref, &addr);
 	/* irq flags that a lock saved are the second word of its slot */
 	if (ref->type == REF_TYPE_IRQ && obj && obj->spilled_ptr.irq.kfunc_class == IRQ_LOCK_KFUNC)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cc2aa0391b43..41734573670c 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -211,6 +211,8 @@ static int acquire_reference(struct bpf_verifier_env *env, int insn_idx, int par
 static int __release_reference_nomark(struct bpf_verifier_state *state, int id);
 static int release_reference_nomark(struct bpf_verifier_env *env, int id);
 static int release_reference(struct bpf_verifier_env *env, int id);
+static int release_reg(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
+		       bool convert_rcu, bool release_dynptr);
 static int invalidate_reference(struct bpf_verifier_env *env, int id);
 static u32 reg_lifetime_id(struct bpf_verifier_env *env,
 			   const struct bpf_reg_state *reg);
@@ -8171,10 +8173,97 @@ static int check_store_reg(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	return err;
 }
 
+static bool is_kptr_xchg_dest(enum bpf_reg_type type);
+
+/*
+ * 'src_reg = xchg(dst_reg + off, src_reg)' on a referenced kptr field is bpf_kptr_xchg() as an
+ * instruction, the one that the helper is inlined to. Returns the field, or NULL if the insn is
+ * not such an exchange and is checked as any other atomic.
+ */
+static struct btf_field *kptr_xchg_field(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	const struct bpf_reg_state *reg = reg_state(env, insn->dst_reg);
+	const struct btf_record *rec;
+
+	if (insn->imm != BPF_XCHG || BPF_SIZE(insn->code) != BPF_DW ||
+	    !tnum_is_const(reg->var_off))
+		return NULL;
+	if (!is_kptr_xchg_dest(reg->type))
+		return NULL;
+	rec = reg_btf_record(reg);
+	if (IS_ERR_OR_NULL(rec))
+		return NULL;
+	return btf_record_find(rec, reg->var_off.value + insn->off,
+			       BPF_KPTR_REF | BPF_KPTR_PERCPU);
+}
+
+/*
+ * The field takes the pointer of src_reg, which is NULL or one that the program owns. src_reg
+ * gets the old pointer, which may be NULL and which the program owns from then on, like R0 of
+ * bpf_kptr_xchg().
+ */
+static int check_kptr_xchg(struct bpf_verifier_env *env, struct bpf_insn *insn,
+			   struct btf_field *field)
+{
+	struct bpf_reg_state *regs = cur_regs(env), *src = &regs[insn->src_reg];
+	bool convert_rcu;
+	int err, id;
+
+	/* only these JITs inline bpf_kptr_xchg() to this insn */
+	if (!env->bpf_capable || !env->prog->jit_requested || BITS_PER_LONG != 64 ||
+	    !bpf_jit_supports_ptr_xchg()) {
+		verbose(env, "atomic exchange of the kptr at off=%u needs CAP_BPF and a JIT that inlines bpf_kptr_xchg(), use bpf_kptr_xchg()\n",
+			field->offset);
+		return -EOPNOTSUPP;
+	}
+	if (insn->src_reg == insn->dst_reg) {
+		verbose(env, "R%d cannot be exchanged with a kptr of its own object\n",
+			insn->src_reg);
+		return -EACCES;
+	}
+	if (!bpf_register_is_null(src)) {
+		if (!reg_is_referenced(env, src)) {
+			verbose(env, "R%d must be NULL or a referenced pointer for the kptr at off=%u\n",
+				insn->src_reg, field->offset);
+			return -EACCES;
+		}
+		if (map_kptr_match_type(env, field, src, insn->src_reg))
+			return -EACCES;
+	}
+	err = save_aux_ptr_type(env, regs[insn->dst_reg].type, false);
+	if (err)
+		return err;
+	mark_non_stack_access(env, env->insn_idx);
+	convert_rcu = in_rcu_cs(env) && (src->type & MEM_ALLOC) && (src->type & MEM_PERCPU);
+	err = release_reg(env, src, convert_rcu, false);
+	if (err)
+		return err;
+
+	err = check_reg_arg(env, insn->src_reg, DST_OP);
+	if (err)
+		return err;
+	mark_reg_known_zero(env, regs, insn->src_reg);
+	src->type = PTR_TO_BTF_ID | PTR_MAYBE_NULL;
+	if (!btf_is_kernel(field->kptr.btf)) {
+		src->type |= MEM_ALLOC;
+		if (field->type == BPF_KPTR_PERCPU)
+			src->type |= MEM_PERCPU;
+	}
+	src->btf = field->kptr.btf;
+	src->btf_id = field->kptr.btf_id;
+	id = acquire_reference(env, env->insn_idx, 0);
+	if (id < 0)
+		return id;
+	src->id = id;
+	bpf_pad_note_acquire(env, src);
+	return 0;
+}
+
 static int check_atomic_rmw(struct bpf_verifier_env *env,
 			    struct bpf_insn *insn)
 {
 	struct bpf_reg_state *dst_reg;
+	struct btf_field *kptr_field;
 	int load_reg;
 	int err;
 
@@ -8207,7 +8296,8 @@ static int check_atomic_rmw(struct bpf_verifier_env *env,
 		}
 	}
 
-	if (is_pointer_value(env, insn->src_reg)) {
+	kptr_field = kptr_xchg_field(env, insn);
+	if (!kptr_field && is_pointer_value(env, insn->src_reg)) {
 		verbose(env, "R%d leaks addr into mem\n", insn->src_reg);
 		return -EACCES;
 	}
@@ -8224,6 +8314,9 @@ static int check_atomic_rmw(struct bpf_verifier_env *env,
 	if (err)
 		return err;
 
+	if (kptr_field)
+		return check_kptr_xchg(env, insn, kptr_field);
+
 	load_reg = bpf_atomic_load_reg(insn);
 	if (load_reg >= 0) {
 		/* check and record load of old value */
@@ -9748,6 +9841,21 @@ static const struct bpf_reg_types *compatible_reg_types[__BPF_ARG_TYPE_MAX] = {
 	[ARG_PTR_TO_CTX_OUT]		= &ctx_out_types,
 };
 
+/*
+ * Is @type a destination that bpf_kptr_xchg() takes, see check_reg_type()? The atomic exchange
+ * insn takes the same ones, see kptr_xchg_field().
+ */
+static bool is_kptr_xchg_dest(enum bpf_reg_type type)
+{
+	const struct bpf_reg_types *dest = compatible_reg_types[ARG_KPTR_XCHG_DEST];
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dest->types) && dest->types[i] != NOT_INIT; i++)
+		if (type == dest->types[i])
+			return true;
+	return false;
+}
+
 static void bpf_diag_call_arg(struct bpf_verifier_env *env, u32 insn_idx, argno_t argno,
 			      const char *call_name, const char *reason,
 			      const char *suggestion)
@@ -11526,9 +11634,14 @@ static int release_reference_nomark(struct bpf_verifier_env *env, int id)
 	struct bpf_verifier_state *state = env->cur_state;
 	int i;
 
-	for (i = 0; i < state->acquired_refs; i++)
-		if (state->refs[i].type == REF_TYPE_PTR && state->refs[i].id == id)
-			bpf_pad_note_release(env, i);
+	for (i = 0; i < state->acquired_refs; i++) {
+		if (state->refs[i].type != REF_TYPE_PTR || state->refs[i].id != id)
+			continue;
+		bpf_pad_note_release(env, i);
+		/* A caller holds less from here on, see check_arena_site(). */
+		if (i < cur_func(env)->entry_refs)
+			cur_func(env)->fault_edge = false;
+	}
 	return __release_reference_nomark(state, id);
 }
 
@@ -22540,8 +22653,9 @@ static int check_may_goto_site(struct bpf_verifier_env *env)
  * A program can have thousands of such accesses. So nothing is recorded where no state holds
  * anything: the landing pad releases nothing. If a state that holds something comes after states
  * that passed without a record, the pass is repeated and all states record, see bpf_pad_visit().
- * And one cancelled copy of the state serves a stretch of insns without a call or a store to the
- * stack of a caller ('fault_edge'), because only those change what the caller gets.
+ * And one cancelled copy of the state serves a stretch of insns without a call, a store to the stack
+ * of a caller or a release of a reference of a caller ('fault_edge'), because only those change
+ * what the caller gets. The exchange insn of a kptr releases without a call.
  */
 static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg)
 {
-- 
2.53.1-Meta

