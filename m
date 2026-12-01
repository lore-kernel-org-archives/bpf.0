Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100056;
	b=DqW8HBR+/UAaPwV72/6IBAHNlsANppcPLVwjKu+t8nclQ/qMHSbQH8KdEH8OwlWVPCpQ
	 d6pS+hqbyymdjl8L1GlTwH0Xqo/HI93yx/rdac9b/cpw44rGUIQ6eC0WGNWGQtWhRhVSS
	 ehJ8qfQ90hcy4HX9iY8ieJA4Tu6daWAkWp4ivw/Tn+zScwZpvHuImUQOa0AYY+7FdInQ8
	 GIIZ4J1U6tQmjJ+C8+qA56Rv0INJ4ZMKSyhV9uzeBMTgOFP5Z7eKmUdodnX1w20GdjEFz
	 +fD6nXohaKx9DynYWR/g+btpTQfqDCqVbJd9IWNpa44N9H6dkHerk4Pu4BGUGNfYt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=06mP+mubWnkeqx87qMTubFKwTYIZo5nPP0SiqEOWe4M=;
	b=KKovoab+BD2a/GdmTfQIelFJq/zG2OVlSewk0mYUIxpBSycsNdjQpqJrhZ3s7m9hkLZJ
	 XdVVgwec4qRyGRTz5nY9F9+7zNEygyrWu6GsEBadJXjZeqPP8hwj+AbaFV5XJTpXmYmrX
	 t8+eWpPhauTduJyB/Qb/cc6szyCMVnJulpwD82++bT9lUFuMTxLvkPbE/JgvW4hBrA8h2
	 aPEr13VCAC80zAJ7PbPw+MsjcCfIu2zfnm868t2oauBzMf6frP/Ab/KsDRTtnQsNmdpkH
	 N9tsl7Eqyw67fcSHOO8Dnz9qtKp40TiEv2rpJW4Sq6TrhcB52csmKoBlPlyE6pwzIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJ2ym44m;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C583E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C583E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJ2ym44m
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-462dec1c4c5so4791012fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100055; x=1796704855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06mP+mubWnkeqx87qMTubFKwTYIZo5nPP0SiqEOWe4M=;
        b=RJ2ym44mVH074RSZL2XAMS+AdU4F4YN/pFO5vttwErHExe5yV161U3U1zyTZkf1oRx
         cv9G0nMsP/NhhV4So3vmpofHd30yymNUbJUMpLKd9wo70sIqlehRfLczQqiDYQmDt94d
         Guc8S2g/zJput31RMWk6GyQRf7EX7/HVlvPRV8IW9HL/qPOPxV03A/pF5uOCeII+jfUE
         qpZ8c6tPTEGFs5NhEohuHRvTUD5nUY5XYRJjRxyqYXIMW7eJ0hytHg1bCfrFLu1foIJi
         /sQh9vLjpyUvIm0nOCMMdPSd/3ZKQvDgTpmCNSBpyAeOyiPElpw6VgkyeR7nMIDxqKTN
         HBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100055; x=1796704855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=06mP+mubWnkeqx87qMTubFKwTYIZo5nPP0SiqEOWe4M=;
        b=Pm3nvhD4QI6FsKvzxNINBK9bLSfZ/HdgNXTaMeMYO4zIfADbi+Skn0c07x5lvowP7X
         yd/d6I8vnRlyOFetClwPK6qxhSwVIsLjgKWB2Yoa886PnBEbZdFNrUzLbvlc92KqwjMn
         duNdRT7di+ENzPEorny0G21wNh6hf1AT6SftSF4A6FgOcK4eZCwVSOyP7+h+Txu/SNs1
         BmSAvFzF8/UFR/pAM+lwee/uTP9FeH01p5OMFu8uLJhwrJQmPRSNdCEH40CiZTZcFFRR
         4fI9J+IwhuRfg3CDr1Kbi0WzqOrgAXEqHVg11xZ67nIgs1SEoIp3ZAdBsiQ/IfBRKZ+f
         ie4A==
X-Gm-Message-State: APuU4Z/LaUA0bBnLHW3eBIyqLjCYjbplaJ+w43lUxL83nGiFLDfow43n
	0e1pLVoETvNzvdFQ1CIQ5DFekCOCT27DLgMNnEJHEjLUCAgOOwv+vD2tRJ646Eyf/7U=
X-Gm-Gg: AZFdTZdYM6uqvBmQv0sQqCS7IwRS1SRvTOv/YOfG++YJGlIu2w1lUVrVCVzEFQOgbc/
	GYBrPuEFlw4ldW64TAQ4bmn1UIclZvyU9sPOuootZg+wIEYeogKyLKwRp4Jz+31+cQE4KGUakHG
	js1EVw7mMTb195S0KNl8ACo5VS2M0a3W7GGBPFSVlDPNiPDDeLlG1ktg3h0f8retatRJcNQ5W3C
	34MovOtp3BStpi13kkS+hu1KcESxCLATNgREBIRB9LgrLumfzWbv41qr197KyHOGlkzZZN1FAYG
	NQh0RwIhlhNLQswbaoSZOeb0ajirlAhyCw7GH7MescOxv59ggfffDWKUEXT1nBVF7a0xdc2jOpc
	sVmslk6EGBuBFCiaX6o3+oV4Bi5knazIZLPqtKJVUVh0oqUOZf5vivTLtBzMvD+VrjadRkVINIY
	w2MyKZ4RG9yBXVg0yMtZ7bqQdk28E3FmXspbMHyaGUt26lhTVbxwE7vmtYnyplkEyds6vjX2MCt
	eN2DyNOAvLZGduCqlofhyeHRbEiFdDVNn0wv18Wg27g43Y37JcLw9slTpX3LFxFzRZZjdQbhmSo
	Ho7OgBQdaQAG5q4c4UzEgXE8oCbwFwqTk9LnKhR5ldImxJ8J6oxc6Md59SQcmdxSMmiqYbalJrr
	VxdjS+6ebpyPNeyMX+UAHxdCxou8JT8O2EVXI
X-Received: by 2002:a05:6870:d285:b0:4a2:4c5c:ff22 with SMTP id 586e51a60fabf-4bc872cdc66mr35685930fac.56.1796100054603;
        Mon, 30 Nov 2026 20:40:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm32480202fac.11.2026.11.30.20.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:53 -0800 (PST)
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
Subject: [PATCH bpf-next v1 18/73] bpf: Release iterators and dynptrs in landing pads
Date: Tue,  1 Dec 2026 05:38:45 +0100
Message-ID: <f32dcb0322ac1c989f9709dd3862fa49e24e2f26.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=23049; h=from:subject:message-id; bh=VHf9nzhx4HMT/azNkL2shtLQ7vnbZzdvtu3ciyi4bUA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb+5+br+a6roOtksXxe4anYi+cWi+aa714XUL52zY/fTZ HsMPHaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZiIbC7DP63ZNTf2HQ7pqBY/cNg0vC 5S4vCqIw8tL305dLCz8qcStxsjw6EwZcHQK2ZhPVurri/d2y5a82W+2ILvqmsrDqZ1FjId4gYA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently no landing pad releases an open-coded iterator, or a dynptr that
has to be released: the dynptr of a ring buffer or of a file. To the
verifier both are references, but their release takes the address of the
object in the stack. Release them where they are, as irq flags are
released. For the iterator of a bpf_for_each(scx_dsq, ...) loop:

  pad: r1 = r10
       r1 += -48
       call bpf_iter_scx_dsq_destroy
       r0 = 0; exit

The release function follows from what the verifier compares between
states: bpf_iter_<type>_destroy() for the type of an iterator, and
bpf_ringbuf_discard_dynptr() or bpf_dynptr_file_discard() for the kind of
a dynptr. The location is R10 plus an offset, or a pointer to the object
when a caller has it.

The order of a pad gets two rules. An iterator that RCU protects is
destroyed first, because irq flags or a section may be all that protects
it. All other iterators and the dynptrs are released with the pointers,
and a dynptr before the pointer that it was made from.

Three cases need care:

- An iterator that RCU protects is destroyed under the locks of the
  frame, where only a kfunc that is KF_SPINLOCK_SAFE may be called. No
  such destructor has the flag today, so the verifier cannot generate a
  pad for a frame that holds such an iterator and a lock.
- The pad may be the only caller of the destructor, and then no other
  check looks at the iterator. So the pad destroys an iterator only if
  bpf_iter_slots_valid_init() accepts it. That is the check of the
  argument of the destructor, split out of is_iter_reg_valid_init().
- For an iterator type of a module, the insn that acquired the iterator
  has to be a kfunc call of the same BTF, which gives the index of the
  BTF in fd_array. Otherwise the verifier cannot generate the pad.

Nothing changes for programs yet: a frame that holds a reference still
gets no landing pad.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |   6 ++
 kernel/bpf/pads.c            | 179 +++++++++++++++++++++++++++--------
 kernel/bpf/verifier.c        |  40 +++++---
 3 files changed, 173 insertions(+), 52 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f658a8aeeae0..dc4694dc55f9 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -469,6 +469,9 @@ enum bpf_pad_class {
 	BPF_PAD_RES_LOCK_IRQ,	/* bpf_res_spin_lock_irqsave(): two of refs[], one release */
 	BPF_PAD_SPIN_LOCK,	/* bpf_spin_lock() */
 	BPF_PAD_REF,		/* a pointer that a helper or a kfunc returned, REF_TYPE_PTR */
+	/* Objects in the stack, which are REF_TYPE_PTR too */
+	BPF_PAD_ITER,		/* bpf_iter_<type>_new() */
+	BPF_PAD_DYNPTR,		/* bpf_ringbuf_reserve_dynptr(), bpf_dynptr_from_file() */
 };
 
 /* Why the verifier cannot generate one landing pad for all states that reach a site */
@@ -517,6 +520,7 @@ struct bpf_pad_ent {
 	struct bpf_insn release; /* the call that releases it */
 	u32 obj_type;		/* the BTF id of the type, if it is an object of the program */
 	u8 class;		/* enum bpf_pad_class */
+	bool rcu;		/* an iterator that RCU protects: it is destroyed first */
 	/* per argument of the call: the locations that all states share. The pad uses the first. */
 	u8 nr_cands[BPF_PAD_MAX_ARGS];
 	struct bpf_pad_place cand[BPF_PAD_MAX_ARGS][BPF_PAD_MAX_CANDS];
@@ -2373,6 +2377,8 @@ bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
 int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog);
 bool bpf_prog_may_run_in_nmi(const struct bpf_verifier_env *env);
 bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id);
+int bpf_iter_slots_valid_init(const struct bpf_func_state *state, int spi, const struct btf *btf,
+			      u32 btf_id, int nr_slots);
 
 /* The first field that ends behind 'off'. The fields are sorted and do not overlap. */
 static inline u32 btf_record_first_field(const struct btf_record *rec, s64 off)
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index b13ba84269ff..1a0229f754bc 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -85,6 +85,9 @@ BTF_ID_LIST(pad_obj_drop)
 BTF_ID(func, bpf_obj_drop)
 BTF_ID(func, bpf_percpu_obj_drop)
 
+/* Releases the dynptr of bpf_dynptr_from_file() */
+BTF_ID_LIST_SINGLE(pad_file_discard, func, bpf_dynptr_file_discard)
+
 static struct bpf_insn helper_call(enum bpf_func_id func_id)
 {
 	return BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, func_id);
@@ -117,6 +120,30 @@ static bool takes_flags(const struct bpf_insn *insn)
 	return false;
 }
 
+/*
+ * Returns the BTF id of bpf_iter_<type>_destroy() for the iterator whose first slot is @iter, or a
+ * negative errno. For a type of a module, *@off gets the index of its BTF in fd_array. It is taken
+ * from @insn, which has to be a call of a kfunc of the same BTF.
+ */
+static s32 iter_destroy_kfunc(struct bpf_verifier_env *env, const struct bpf_reg_state *iter,
+			      const struct bpf_insn *insn, s16 *off)
+{
+	const struct btf *btf = iter->iter.btf;
+	const struct btf_type *t = btf_type_by_id(btf, iter->iter.btf_id);
+	struct bpf_call_arg_meta meta;
+	char name[128];
+
+	*off = 0;
+	if (btf_is_module(btf)) {
+		if (!bpf_pseudo_kfunc_call(insn) || !insn->imm ||
+		    bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta) || meta.btf != btf)
+			return -ENOENT;
+		*off = insn->off;
+	}
+	snprintf(name, sizeof(name), "%s_destroy", btf_name_by_offset(btf, t->name_off));
+	return btf_find_by_name_kind(btf, name, BTF_KIND_FUNC);
+}
+
 /* Does bpf_sk_release() take @reg: a socket, or what a helper has cast a socket to? */
 static bool reg_is_sock(const struct bpf_reg_state *reg)
 {
@@ -166,28 +193,37 @@ static int type_release(struct bpf_verifier_env *env, const struct bpf_reg_state
 }
 
 /*
- * The call that releases the pointer @ref, which is in @reg.
- * What the main pass compares before one state stands for another decides: the type of what is in
- * @reg and whether @ref came with a __ref argument, see same_refs() and bpf_same_join_key(). The
- * insn that acquired @ref is not compared, and a join keeps one of two.
- * It is asked what the type leaves open:
- *   - Which helper made a socket or a record of a ring buffer. That is believed only where @reg
- *     is what such a helper returns.
- *   - Where the BTF of a module is in fd_array, if the insn is a call of a kfunc. Its index is
- *     taken as it is, with no test of @reg. R0 of a kfunc has the BTF of that kfunc, see
- *     check_kfunc_call(), a helper that casts a socket gives it a type of vmlinux, and a join
- *     keeps a register only where both states have one type in it. So a pointer to a type of
- *     a module that a kfunc acquired came out of a kfunc of that module, and the index is that
- *     of the BTF in which type_release() finds the kfunc. Where @reg has a type of vmlinux and
- *     the index is one of a module, the kfunc is looked up in the sets of that module like any
- *     call of the program, see get_release(): unless the module has registered that very
- *     function it is no kfunc there, and that is a conflict.
+ * Set *@release to the call that releases the reference @ref, whose pointer is in @reg. For an
+ * object in the stack @reg is its first slot, and @iter says that it is an iterator. Returns 0, or
+ * a negative errno if nothing releases it.
+ *
+ * The choice depends only on what the verifier compares before it merges two states: the type in
+ * @reg, the kind of the object, and whether @ref is a __ref argument of struct_ops. The insn that
+ * acquired @ref is not compared. It only says which helper made a socket or a record of a ring
+ * buffer, which is believed only if @reg has the type that the helper returns, and where the BTF of
+ * a module is in fd_array. get_release() looks a kfunc up there like any call of the program.
  */
 static int ref_release(struct bpf_verifier_env *env, const struct bpf_reference_state *ref,
-		       const struct bpf_reg_state *reg, struct bpf_insn *release)
+		       const struct bpf_reg_state *reg, bool iter, struct bpf_insn *release)
 {
 	const struct bpf_insn *insn = &env->prog->insnsi[ref->insn_idx];
+	s16 off;
+	s32 id;
 
+	if (iter) {
+		id = iter_destroy_kfunc(env, reg, insn, &off);
+		*release = BPF_CALL_KFUNC(off, id);
+		return min(id, 0);
+	}
+	if (reg->type == CONST_PTR_TO_DYNPTR) {
+		if (reg->dynptr.type == BPF_DYNPTR_TYPE_FILE)
+			*release = BPF_CALL_KFUNC(0, pad_file_discard[0]);
+		else if (reg->dynptr.type == BPF_DYNPTR_TYPE_RINGBUF)
+			*release = helper_call(BPF_FUNC_ringbuf_discard_dynptr);
+		else
+			return -ENOENT;
+		return 0;
+	}
 	/* no insn acquired a __ref argument of struct_ops */
 	if (ref->ctx_arg)
 		return type_release(env, reg, 0, release);
@@ -555,7 +591,23 @@ static const struct bpf_reg_state *ref_reg(const struct bpf_verifier_state *st,
 	return NULL;
 }
 
-/* Is slot @spi of @frame the irq flags @ref? */
+/*
+ * Slot @spi of @frame is the first slot of an iterator. Does its destructor accept it? Not if the
+ * program wrote to another of its slots, or left what protects an iterator that RCU protects.
+ */
+static bool iter_is_valid(const struct bpf_func_state *frame, int spi)
+{
+	const struct bpf_reg_state *reg = &bpf_stack_slot(frame, spi)->spilled_ptr;
+	const struct btf_type *t = btf_type_by_id(reg->iter.btf, reg->iter.btf_id);
+
+	return !bpf_iter_slots_valid_init(frame, spi, reg->iter.btf, reg->iter.btf_id,
+					  t->size / BPF_REG_SIZE);
+}
+
+/*
+ * Is slot @spi of @frame the first slot of the object @ref: irq flags, an iterator or a dynptr? A
+ * store to a slot of irq flags or of a dynptr leaves nothing of them.
+ */
 static bool slot_is_obj(const struct bpf_func_state *frame, int spi,
 			const struct bpf_reference_state *ref)
 {
@@ -564,15 +616,22 @@ static bool slot_is_obj(const struct bpf_func_state *frame, int spi,
 	switch (bpf_stack_slot(frame, spi)->slot_type[BPF_REG_SIZE - 1]) {
 	case STACK_IRQ_FLAG:
 		return reg->id == ref->id;
+	case STACK_ITER:
+		return reg->id == ref->id && iter_is_valid(frame, spi);
+	case STACK_DYNPTR:
+		/* any other dynptr is made from a pointer, and @ref is that pointer */
+		return reg->dynptr.first_slot && reg->parent_id == ref->id &&
+		       (reg->dynptr.type == BPF_DYNPTR_TYPE_RINGBUF ||
+			reg->dynptr.type == BPF_DYNPTR_TYPE_FILE);
 	}
 	return false;
 }
 
 /*
- * If @ref is an object in the stack: the places that have its address at @insn_idx. R10 if the
- * current frame of @st has the object. If a caller has it, what find_cands() finds: the function
- * got a pointer and made the object there, like the constructor of a guard.
- * *@obj: the first slot of the object.
+ * If @ref is an object in the stack, find the locations of its address at @insn_idx and set *@obj
+ * to its first slot. The location is R10 if the current frame of @st has the object. If a caller
+ * has it, the function got a pointer to it, like the constructor of a guard, which find_cands()
+ * finds. A clone of a dynptr is one more location. Returns the number of candidates in @cand.
  */
 static int find_obj_cands(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			  int insn_idx, const struct bpf_reference_state *ref,
@@ -641,25 +700,25 @@ static bool can_free_obj(struct bpf_verifier_env *env, const struct bpf_insn *re
 
 /*
  * Can a pad of @frame make the call of @ent, which releases a pointer, an iterator or a dynptr,
- * under the locks of its callers? What the callers hold is in the first entry_refs of refs[] of
- * @st. The pad has released the locks of its own frame by then.
- * Under a lock a program may call only a kfunc that is KF_SPINLOCK_SAFE, see do_check_insn(), and
- * so may its pad: the release of a kernel object runs code of its owner. The program has no such
- * call for an object of its own. The pad frees one there all the same if that runs no destructor
- * of a field, see bpf_obj_free_runs_dtor(): it only gives the memory back.
+ * under the locks that are held then? The pad has released the locks of its own frame, so those are
+ * the locks of the callers, in the first entry_refs of refs[] of @st. An iterator that RCU protects
+ * is destroyed first, see enum pad_turn, so every lock in refs[] counts for it. Under a lock a pad
+ * calls what the program may call there, a kfunc that is KF_SPINLOCK_SAFE. It also frees an object
+ * of the program if that runs no destructor of a field and only gives the memory back, see
+ * bpf_obj_free_runs_dtor().
  */
 static bool can_release_under_lock(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st,
 				   const struct bpf_func_state *frame, const struct bpf_pad_ent *ent)
 {
+	u32 i, nr = ent->rcu ? st->acquired_refs : frame->entry_refs;
 	struct bpf_call_arg_meta meta;
-	u32 i;
 
 	if (ent->class < BPF_PAD_REF)
 		return true;
-	for (i = 0; i < frame->entry_refs && !(st->refs[i].type & REF_TYPE_LOCK_MASK); i++)
+	for (i = 0; i < nr && !(st->refs[i].type & REF_TYPE_LOCK_MASK); i++)
 		;
-	if (i == frame->entry_refs)
+	if (i == nr)
 		return true;
 	if (is_obj_drop(&ent->release))
 		return !bpf_obj_free_runs_dtor(env->prog->aux->btf, ent->obj_type);
@@ -700,7 +759,7 @@ static int ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		return BPF_CONFLICT_NO_PLACE;
 	if (type_may_be_null(reg->type))
 		return BPF_CONFLICT_NOT_ALWAYS_HELD;
-	if (ref_release(env, ref, reg, &ent->release))
+	if (ref_release(env, ref, reg, false, &ent->release))
 		return BPF_CONFLICT_NO_RELEASE;
 	ent->nr_cands[0] = find_cands(env, st, insn_idx, ref, NULL, ent->cand[0]);
 	if (!ent->nr_cands[0] && reg >= &regs[BPF_REG_0] && reg <= &regs[BPF_REG_5])
@@ -708,6 +767,21 @@ static int ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 	return ent_imm(env, ent, reg);
 }
 
+/* The part of ref_ent() for @ref that is an iterator or a dynptr. @slot is its first slot. */
+static int obj_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
+		   const struct bpf_reference_state *ref, const struct bpf_stack_state *slot)
+{
+	if (ref_release(env, ref, &slot->spilled_ptr, slot->slot_type[0] == STACK_ITER, &ent->release))
+		return BPF_CONFLICT_NO_RELEASE;
+	if (slot->slot_type[0] == STACK_ITER) {
+		ent->class = BPF_PAD_ITER;
+		ent->rcu = slot->spilled_ptr.type & MEM_RCU;
+	} else {
+		ent->class = BPF_PAD_DYNPTR;
+	}
+	return ent_imm(env, ent, &slot->spilled_ptr);
+}
+
 /*
  * Fill @ent with the release of @ref, one of refs[] of @st, for a pad at @insn_idx: the call that
  * releases it, and the candidate locations of its arguments in the current frame. Returns 0, the
@@ -731,7 +805,9 @@ static int ref_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		ent->nr_cands[0] = find_obj_cands(env, st, insn_idx, ref, ent->cand[0], &obj);
 	else
 		ent->nr_cands[0] = find_lock_cands(env, st, insn_idx, ref, ent->cand[0]);
-	if (class == BPF_PAD_REF)
+	if (class == BPF_PAD_REF && obj)
+		err = obj_ent(env, ent, ref, obj);
+	else if (class == BPF_PAD_REF)
 		err = ptr_ent(env, ent, st, insn_idx, ref);
 	if (class == BPF_PAD_RES_LOCK_IRQ) {
 		/* the same insn saved irq flags, the next of refs[]: the second argument */
@@ -777,7 +853,7 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
 		ent = &plan->ents[i];
 		if (ent->ref >= 0 || (origin && ent->origin != new->origin) ||
 		    memcmp(&ent->release, &new->release, sizeof(ent->release)) ||
-		    ent->obj_type != new->obj_type)
+		    ent->obj_type != new->obj_type || ent->rcu != new->rcu)
 			continue;
 		for (arg = 0; arg < BPF_PAD_MAX_ARGS; arg++)
 			if (new->nr_cands[arg] && !common_cands(ent, new, arg, cand))
@@ -799,13 +875,23 @@ static struct bpf_pad_ent *add_ent(struct bpf_pad_plan *plan, const struct bpf_p
 	return &plan->ents[plan->nr_ents++];
 }
 
+/* Was refs[@child] of @st made from the pointer refs[@parent]? See invalidate_reference(). */
+static bool ref_is_child(const struct bpf_verifier_state *st, int child, int parent)
+{
+	return st->refs[child].type == REF_TYPE_PTR && st->refs[parent].type == REF_TYPE_PTR &&
+	       st->refs[child].parent_id == st->refs[parent].id;
+}
+
 /*
  * The resources with a handle that the current frame of @st acquired: refs[] from
  * entry_refs on, oldest first. Which entry is one of them? What a pad does with an entry is a call
  * with what it finds at a place, so that is what an entry is, like a variable with a destructor. It
- * does not matter which insn acquired what is there. Where that leaves a choice the origin decides.
+ * does not matter which insn acquired what is there: an iterator that is destroyed and made again
+ * is one entry, two nodes that one insn in a loop took off a list are two. Where that leaves a
+ * choice the origin decides.
  * Every visit has to hold every entry.
- * Locks and irq flags have to be in refs[] in the order of the plan.
+ * Locks and irq flags have to be in refs[] in the order of the plan, and so do a pointer and what
+ * was made from it.
  * Returns the reason of a conflict.
  */
 static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
@@ -813,7 +899,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 {
 	const struct bpf_reference_state *ref;
 	struct bpf_pad_ent new, *ent;
-	int i, arg, pass, pos, err;
+	int i, j, arg, pass, pos, err;
 
 	/* the pad of a call runs after it: its locations are what is live at the next insn */
 	insn_idx += plan->kind == BPF_SITE_CALL;
@@ -853,6 +939,11 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 			return BPF_CONFLICT_ORDER_DIFFERS;
 		pos = ent - plan->ents;
 	}
+	for (i = 0; i < plan->nr_ents; i++)
+		for (j = 0; j < i; j++)
+			if (plan->ents[i].ref >= 0 && plan->ents[j].ref >= 0 &&
+			    ref_is_child(st, plan->ents[j].ref, plan->ents[i].ref))
+				return BPF_CONFLICT_ORDER_DIFFERS;
 	for (i = 0; i < plan->nr_ents; i++)
 		if (plan->ents[i].ref < 0)
 			return BPF_CONFLICT_NOT_ALWAYS_HELD;
@@ -936,16 +1027,21 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
 }
 
 /*
- * The turns of a pad. Few functions can be called under a lock, and a release may sleep: locks and
- * irq flags go first, then the pad leaves the sections, pointers go last.
+ * The order of the releases in a pad. Few functions may be called under a lock, and a release may
+ * sleep. So locks and irq flags go first, then the pad leaves the sections, and pointers and
+ * objects go last. An iterator that RCU protects goes before all of them, under the locks of the
+ * frame: a section or irq flags may be all that protects it, see in_rcu_cs().
  */
 enum pad_turn {
+	PAD_TURN_RCU_ITERS,
 	PAD_TURN_LOCKS,
 	PAD_TURN_POINTERS,
 };
 
 static enum pad_turn release_turn(const struct bpf_pad_ent *ent)
 {
+	if (ent->rcu)
+		return PAD_TURN_RCU_ITERS;
 	return ent->class < BPF_PAD_REF ? PAD_TURN_LOCKS : PAD_TURN_POINTERS;
 }
 
@@ -980,7 +1076,8 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 {
 	int class, i, n;
 
-	n = release_ents(env, plan, PAD_TURN_LOCKS, buf, aux);
+	n = release_ents(env, plan, PAD_TURN_RCU_ITERS, buf, aux);
+	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < plan->sections[class]; i++)
 			buf[n++] = release_call(class);
@@ -1069,6 +1166,8 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 		[BPF_PAD_RES_LOCK_IRQ]		= "res_lock_irq",
 		[BPF_PAD_SPIN_LOCK]		= "spin_lock",
 		[BPF_PAD_REF]			= "ref",
+		[BPF_PAD_ITER]			= "iter",
+		[BPF_PAD_DYNPTR]		= "dynptr",
 	};
 	const struct bpf_pad_place *place;
 	int arg;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 1419f5e3fe2d..7549ddd3968c 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -1143,15 +1143,11 @@ static bool is_iter_reg_valid_uninit(struct bpf_verifier_env *env,
 	return true;
 }
 
-static int is_iter_reg_valid_init(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
-				   struct btf *btf, u32 btf_id, int nr_slots)
+/* Returns 0 if the @nr_slots stack slots of @state from @spi down hold an iterator of @btf_id. */
+int bpf_iter_slots_valid_init(const struct bpf_func_state *state, int spi, const struct btf *btf,
+			      u32 btf_id, int nr_slots)
 {
-	struct bpf_func_state *state = bpf_func(env, reg);
-	int spi, i, j;
-
-	spi = iter_get_spi(env, reg, nr_slots);
-	if (spi < 0)
-		return -EINVAL;
+	int i, j;
 
 	for (i = 0; i < nr_slots; i++) {
 		struct bpf_stack_state *slot = bpf_stack_slot(state, spi - i);
@@ -1175,6 +1171,16 @@ static int is_iter_reg_valid_init(struct bpf_verifier_env *env, struct bpf_reg_s
 	return 0;
 }
 
+static int is_iter_reg_valid_init(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
+				   struct btf *btf, u32 btf_id, int nr_slots)
+{
+	int spi = iter_get_spi(env, reg, nr_slots);
+
+	if (spi < 0)
+		return -EINVAL;
+	return bpf_iter_slots_valid_init(bpf_func(env, reg), spi, btf, btf_id, nr_slots);
+}
+
 static int acquire_irq_state(struct bpf_verifier_env *env, int insn_idx);
 static int release_irq_state(struct bpf_verifier_env *env, int id);
 
@@ -21820,17 +21826,27 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	return err;
 }
 
-/* Irq flags, @id, are released. A caller may have the object: it is none any more. */
+/*
+ * A landing pad releases the irq flags or the iterator with @id. The object can be in the stack of
+ * a caller, so invalidate its stack slots in every frame.
+ */
 static void unmark_stack_obj(struct bpf_verifier_env *env, int id)
 {
-	u32 mask = 1 << STACK_IRQ_FLAG;
+	u32 mask = (1 << STACK_IRQ_FLAG) | (1 << STACK_ITER);
 	struct bpf_stack_state *slot;
 	struct bpf_func_state *frame;
 	struct bpf_reg_state *reg;
+	int nr;
 
 	bpf_for_each_reg_in_vstate_mask(env->cur_state, frame, reg, slot, mask, ({
-		if (slot && reg->id == id) {
-			bpf_mark_reg_not_init(env, reg);
+		/* a lock in a global variable has no id, nor have the other slots of an iterator */
+		if (!slot || !id || reg->id != id)
+			continue;
+		nr = 1;
+		if (slot->slot_type[0] == STACK_ITER)
+			nr = btf_type_by_id(reg->iter.btf, reg->iter.btf_id)->size / BPF_REG_SIZE;
+		for (; nr; nr--, slot--) {
+			bpf_mark_reg_not_init(env, &slot->spilled_ptr);
 			memset(slot->slot_type, STACK_INVALID, sizeof(slot->slot_type));
 		}
 	}));
-- 
2.53.1-Meta

