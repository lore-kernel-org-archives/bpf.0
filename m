Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100050;
	b=izkjk/F1A034P2w0m+MZyHB6yX1zG0Oa+zYws/yJV3qN99pPlZN/iPFsHAovqztZtoa0
	 pQuiaBw5qvkxfzIcdxJIQ0ati9OuWlp7sOMRWMPDJpZdo2qsG11lQYD5ig+QN/WhyR6eT
	 8I0Wkk9f+Od+Q0cua8dgUnReuBQt9ctRtCiOGr3MelU1eSblH1jp0m/pc0ne2ouE1sCqT
	 G9AgmVLyA4Bj40oq//TsROeczlhR91P3lPd8FCV3dGsP9TQcJXke+I17pvsBcEgqjoamc
	 Do8f3IoTyAlUVeeydaAtsLI0ZCjwYmEDoxqnK0RnGh9qbLuu5NXSVA/1n+8tlx5yhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=1iZv9NKCxarW8JVV92f3RqZtFWahmj189cWShDjztEA=;
	b=aJuh3usI65ZcN+RqnO7ZHohOsZ/heXSWExHPeIl1fWUNdlqr1/cQ3AoafasqtJ3tBJyy
	 VV5c2A/gkvivnmSEH3X7UzuxC4soni7g1lPV18kwfjhytnB5Wt34hdRKm7ZDO7BtUu28J
	 /SaofWU2sSaH0B8FvNo9oRrGIa2gZv+3gu3h+8ng/35/x58OE4D+1xhvfsevaL3BVVWTy
	 etrxThOk7ShvOigDlVgvvLs7iXF2kbtHRax10qEDgAi4TiDj7jWqXIEqWRJu3L3Gul1kE
	 jB7DVq2p7rVzPwH7BvEVPVFQr7AjprlklEDY8S7ZF8YthPjnTggQjvdoSQj9EV4n+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNrr7mhB;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E04606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNrr7mhB
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so2140391eaf.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100048; x=1796704848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1iZv9NKCxarW8JVV92f3RqZtFWahmj189cWShDjztEA=;
        b=SNrr7mhBCU62nf8ZOpAJru9NYG3MzYLSLYqryJ+Y1c8qnqHqo907Eay9xQpxAWKuTT
         tZnQ7ibPEF1D1Vb+Fm7ZnWdmZsiN4a2cUqO6X2guWozlqDP1UhOUoEvJLFNly2WgadLc
         x3anERvZldUkW1hSgAUAqKfGFI0d603oqRkarLJ3gEMtaQBZh56i7ZOcOiZN/1tOlGIz
         dlxqFs2xll3kzIf0zoc36UgFFoce0Gal0ZZlSCYeWl50d9VPoF/jizn6+156JG5fhX/F
         Qk81tdWja5i1XUI2FNbAKnUf4DXCp3rvp5ShkkTow40rlGWPKUsU0Rb14Bsdh/PKNbeQ
         JGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100048; x=1796704848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1iZv9NKCxarW8JVV92f3RqZtFWahmj189cWShDjztEA=;
        b=UwfqCYwSjQ9YZcVN7iRwBHU2t5JMF329uJtAF2+JlBeEZi+37EXdW+cnVStt2eQ5dH
         NAXjQcEqLejt9E+tJoXJ+X1bCvhJAGXvxpAXfQjsdafc1+t3pyW9S2w4VmnD9J+GuOJW
         oNscFY2ewpu/J+8dEtovxJ32jlLMxbuCtIz8Utk3QjN/R5GpE50ryUMg8jxDJPD88wSx
         iXNTiaqkXWcvUnxF40WVFq+E9dF5IYBUBRzye4nvCu0RgDArTfQ756yndU12Un2zlSoZ
         DcTcb06pL53STIhgaueJKiMCnXnrF42QOjYmLj88Y3Jm949X0qt36uDn1Gw16S+a6K6M
         0urQ==
X-Gm-Message-State: APuU4Z/uT1v2ebaUv/FRH1KDOTkJkAH+c+mGi8Yp0U+oIWjBDdPMhcXZ
	J18dx4gAgADc8tjojh7V4EH05h6n6HJqCzdy4+i3DR7JvBBb9oXvLjeDmTV/TW32cvw=
X-Gm-Gg: AZFdTZdsCnQ2DnLi/kLaPJ+4UW5WMEU7bln3JMjYzKTW5WVNTp3fx0ivaQGtuYP3lxa
	uR8A/FH69poaBzQdtTKnblxKHa1NaFUmC7ONzSi8evc5ejL9pKmQOco9waBqT0dtJv0SUxuxKgW
	FCnDUc+Mf1P/wujXntMmNaiWPFCXxURA8yYBtNyNhhlHyshUmNALLvVvfe8BjT60qsE2yIVZ87g
	GQOA72xcS7AlE6qhCoq+oUZXREWhAoscwQ9asXEvV/WD2fOKKUeXuJ9tYqX4WTTeKeRnKXygE9h
	foMwpFB0D2wuQ1FRdY1kHV7cUQJtk9x2yDkQgxlewk1keMEiYGArNChm3HDaM6Wt7nro4SC7Err
	S3m4khgQipcgUXSWDps85mG5y9lQkF2JQZkM+xYjJjead2lc6lFGyhz58TfUGmx8hqk5Wcu8TPl
	tsOk+TEPNwBfsiDOTJHsiKXtO8Fgkcu+i2xKL9bUwnlAtd8Wn5ZTXzRwwnRmtyadqDMNRdHUnLV
	/k9d/Q1Te/oamyBAJjtA0JY/3HVEDD2gDMiTGA69AMQm3BmsHizSY6d5BofsaERE5tKP3RdFloF
	4wxyesJ6Ffoih0Rt3GcjSN3X70PlbOEM5Hb5yGj/IVZRHi7DhmevxGB3f41S534FeJB6v5pG3lq
	VKKEc0zuPCONtT5gheDwwoAkssl+osAgRfuUA
X-Received: by 2002:a05:6820:4403:b0:71a:f64a:2fe2 with SMTP id 006d021491bc7-71b394df59cmr25391610eaf.48.1796100048038;
        Mon, 30 Nov 2026 20:40:48 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37c52ae6sm24287840eaf.0.2026.11.30.20.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:46 -0800 (PST)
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
Subject: [PATCH bpf-next v1 17/73] bpf: Release references in landing pads
Date: Tue,  1 Dec 2026 05:38:44 +0100
Message-ID: <a7ca92501a95cb12865fd4706c4315afa6c3c2ae.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=42055; h=from:subject:message-id; bh=3zwBgFkrFGiuqlGii09pBiX9mrvQXkya9NSMeFo95ag=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb+76jDerRXyDsjrVeyOXLavz1pwX/C2U27vuTnr8HJsJ r5M6SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBH32YwMPQwbz/dXH7Hr64h7r5ZvPq XjT9J3Ja7wX+GT8h+3cR48y/C/+sg9iecFdr2zf5txMcbzXPX1MTnolBehcaj23KXiGae4AQ==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently no landing pad releases a reference: a pointer that a helper or
a kfunc returned and that the program has to release. In a frame that
holds one, a may_goto of the verifier still leaves the loop.

Teach landing pads to release a reference. For a frame that keeps a task
from bpf_task_from_pid() in R6:

  pad: r1 = r6
       call bpf_task_release
       r0 = 0; exit

No frame that holds a reference gets such a pad yet. A later patch turns
that on, once pads also release iterators and dynptrs and test a pointer
for NULL.

The pad calls:

- bpf_sk_release() for a socket from bpf_sk_lookup_tcp(),
  bpf_sk_lookup_udp(), bpf_skc_lookup_tcp() or a map lookup, also after a
  helper has cast it;
- bpf_ringbuf_discard() for a record from bpf_ringbuf_reserve();
- bpf_obj_drop() or bpf_percpu_obj_drop() for an object of the program;
- for a kernel object from a kfunc or bpf_kptr_xchg(), or a __ref
  argument of struct_ops, the kfunc that the new
  btf_find_release_kfunc() finds for its type.

btf_find_release_kfunc() uses a rule that the verifier already has: a
program may release a reference to struct T with any kfunc that is
KF_RELEASE and takes a struct T *, whichever kfunc acquired it. It returns
the first kfunc that the program may call, that has the prototype
void (*)(struct T *), and that has no flag beside KF_RELEASE, KF_SLEEPABLE
and KF_SPINLOCK_SAFE. No subsystem has to register anything. Of the 16
types that have such a kfunc today, only struct cpumask has two, and both
are empty functions.

A pad also serves states that were pruned or joined on the way. So the
choice depends only on what the verifier compares between states: the
type of the pointer, and whether the reference came with a __ref argument.
It does not compare the insn that acquired the reference. That insn is
used only for what the type does not say: which helper made a socket or a
record, and where the BTF of a module is in fd_array.

The pointer has a location, as the address of a lock has. A copy, a
pointer to a node in the object and a cast socket are locations too. So
are R0-R5, but only for the first argument of the first call of the pad,
which clobbers them. That now holds for a lock and for the irq flags of a
caller as well. A pad releases pointers last, after locks, irq flags and
sections, because few functions may be called under a lock and a release
may sleep.

Three cases need care:

- The locks of the callers are still held when the pad releases pointers.
  Under a bpf_spin_lock or a resilient lock the pad calls only what the
  program could call there, a kfunc that is KF_SPINLOCK_SAFE, which no
  release is today. It does free an object of the program there, unless
  the object has a list head, an rb root or a referenced kptr. Without
  them the free only gives the memory back.
- The pad may free an object under the lock of a caller, who may have a
  non-owning reference to it. So non-owning references are invalidated
  when a frame that releases something is cancelled. A function that is
  verified separately records that at its exit (invalidated_non_owning),
  and a caller that holds something has the function verified again in
  its own frames, as for changed_pkt_data.
- A cancelled frame also releases a reference that a subprog acquired and
  returned to it.

The verifier cannot generate a pad when:

- the pointer may be NULL, only some of the states hold it, or no
  location holds it in all states. Later patches lift these;
- a location has pointers of two types, as after a bpf_kptr_xchg() that
  returns two types;
- nothing releases the pointer, as for what bpf_xdp_ct_alloc() returns,
  or a kfunc of a module releases it and the insn that acquired the
  pointer does not say where the BTF of the module is;
- the object has NMI unsafe fields and the program may run in NMI
  context, or it is a per-cpu object of a type with special fields, which
  bpf_percpu_obj_drop() does not free;
- a caller holds a lock under which the pad may not release the pointer.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  18 +-
 include/linux/btf.h          |   6 +
 kernel/bpf/btf.c             |  43 ++++
 kernel/bpf/fixups.c          |   2 +-
 kernel/bpf/pads.c            | 381 +++++++++++++++++++++++++++++++++--
 kernel/bpf/verifier.c        |  39 ++--
 6 files changed, 457 insertions(+), 32 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index b2cd2f42b951..f658a8aeeae0 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -377,8 +377,9 @@ struct bpf_reference_state {
 	 * instruction creates the reference multiple times (eg, via CALL).
 	 */
 	int id;
-	/* Instruction where the allocation of this reference occurred. This
-	 * is used purely to inform the user of a reference leak.
+	/*
+	 * Instruction where the allocation of this reference occurred. It is reported with a
+	 * reference leak, and it tells a landing pad which function releases the reference.
 	 */
 	int insn_idx;
 	u32 diag_id;	/* finds the acquire in the report of a leak, it is not renumbered */
@@ -467,6 +468,7 @@ enum bpf_pad_class {
 	BPF_PAD_RES_LOCK,	/* bpf_res_spin_lock() */
 	BPF_PAD_RES_LOCK_IRQ,	/* bpf_res_spin_lock_irqsave(): two of refs[], one release */
 	BPF_PAD_SPIN_LOCK,	/* bpf_spin_lock() */
+	BPF_PAD_REF,		/* a pointer that a helper or a kfunc returned, REF_TYPE_PTR */
 };
 
 /* Why the verifier cannot generate one landing pad for all states that reach a site */
@@ -479,6 +481,7 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_NO_PLACE,
 	BPF_CONFLICT_ORDER_DIFFERS,
 	BPF_CONFLICT_CANNOT_UNWIND,
+	BPF_CONFLICT_CALLER_SAVED,
 };
 
 /*
@@ -497,6 +500,7 @@ enum bpf_place_loc {
 	BPF_PLACE_REG,		/* a register. R10: the pointer is an address in the stack */
 	BPF_PLACE_SPILL,	/* 8 bytes of the stack of the frame */
 	BPF_PLACE_MAP_VALUE,	/* the address of the only value of a map */
+	BPF_PLACE_IMM,		/* not a pointer: the constant 'delta', the flags of a release */
 };
 
 /* A location: where a landing pad finds the pointer that a release takes */
@@ -511,6 +515,7 @@ struct bpf_pad_ent {
 	u32 origin;		/* the lowest 'origin' of the references that it stands for */
 	int ref;		/* its index in refs[] of the state that is being recorded, or -1 */
 	struct bpf_insn release; /* the call that releases it */
+	u32 obj_type;		/* the BTF id of the type, if it is an object of the program */
 	u8 class;		/* enum bpf_pad_class */
 	/* per argument of the call: the locations that all states share. The pad uses the first. */
 	u8 nr_cands[BPF_PAD_MAX_ARGS];
@@ -723,7 +728,11 @@ struct bpf_verifier_state {
 	 * and their packet pointers are not in the state, see bpf_flow_return().
 	 */
 	bool changed_pkt_data;
-	u8 unused;	/* the join_key has no holes */
+	/*
+	 * The same for non-owning references: the function invalidated them while a lock stayed
+	 * held, which may be a lock of its caller.
+	 */
+	bool invalidated_non_owning;
 	);
 	/* Not zero in a function that is verified on its own, see bpf_flow_call() */
 	u32 instance_id;
@@ -2031,6 +2040,7 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan);
 int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
+bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
 void bpf_pads_log(struct bpf_verifier_env *env);
 
 int bpf_copy_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_state *dst_state,
@@ -2361,6 +2371,8 @@ static inline int bpf_head_guard_target(const struct bpf_verifier_env *env, int
 }
 bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
 int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog);
+bool bpf_prog_may_run_in_nmi(const struct bpf_verifier_env *env);
+bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id);
 
 /* The first field that ends behind 'off'. The fields are sorted and do not overlap. */
 static inline u32 btf_record_first_field(const struct btf_record *rec, s64 off)
diff --git a/include/linux/btf.h b/include/linux/btf.h
index 7bb3cc973c1f..6014282feacb 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -623,6 +623,7 @@ struct btf *bpf_prog_get_target_btf(const struct bpf_prog *prog);
 u32 *btf_kfunc_flags(const struct btf *btf, u32 kfunc_btf_id, const struct bpf_prog *prog);
 int btf_kfunc_check_flag(const struct btf *btf, u32 kfunc_btf_id, u32 flag);
 bool btf_kfunc_is_allowed(const struct btf *btf, u32 kfunc_btf_id, const struct bpf_prog *prog);
+s32 btf_find_release_kfunc(const struct btf *btf, u32 btf_id, const struct bpf_prog *prog);
 u32 *btf_kfunc_is_modify_return(const struct btf *btf, u32 kfunc_btf_id,
 				const struct bpf_prog *prog);
 int register_btf_kfunc_id_set(enum bpf_prog_type prog_type,
@@ -723,6 +724,11 @@ static inline s32 btf_find_dtor_kfunc(struct btf *btf, u32 btf_id)
 {
 	return -ENOENT;
 }
+static inline s32 btf_find_release_kfunc(const struct btf *btf, u32 btf_id,
+					 const struct bpf_prog *prog)
+{
+	return -ENOENT;
+}
 static inline int register_btf_id_dtor_kfuncs(const struct btf_id_dtor_kfunc *dtors,
 					      u32 add_cnt, struct module *owner)
 {
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index f2d2f4fdeca5..477947829b25 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -10211,6 +10211,49 @@ int btf_kfunc_check_flag(const struct btf *btf, u32 kfunc_btf_id, u32 flag)
 	return res;
 }
 
+/* Does @func_id of @btf have the prototype void (*)(struct T *), where T is @btf_id? */
+static bool btf_kfunc_takes_only(const struct btf *btf, u32 func_id, u32 btf_id)
+{
+	const struct btf_type *proto, *t;
+	u32 arg_id;
+
+	proto = btf_type_by_id(btf, btf_type_by_id(btf, func_id)->type);
+	if (btf_type_vlen(proto) != 1 || !btf_type_is_void(btf_type_by_id(btf, proto->type)))
+		return false;
+	t = btf_type_skip_modifiers(btf, btf_params(proto)[0].type, NULL);
+	if (!btf_type_is_ptr(t))
+		return false;
+	t = btf_type_skip_modifiers(btf, t->type, &arg_id);
+	return __btf_type_is_struct(t) && arg_id == btf_id;
+}
+
+/*
+ * Find a kfunc of @btf that @prog may call to release a reference to struct @btf_id. A program may
+ * release a reference with any KF_RELEASE kfunc that takes the type, whichever kfunc acquired it,
+ * so the first one that takes nothing else will do. A kfunc with a flag other than KF_SLEEPABLE or
+ * KF_SPINLOCK_SAFE is skipped: such a flag asks for what the caller may not have, like a
+ * capability or an RCU section. Returns the BTF id of the kfunc, or -ENOENT.
+ */
+s32 btf_find_release_kfunc(const struct btf *btf, u32 btf_id, const struct bpf_prog *prog)
+{
+	enum btf_kfunc_hook hooks[] = { BTF_KFUNC_HOOK_COMMON,
+					bpf_prog_type_to_kfunc_hook(resolve_prog_type(prog)) };
+	const struct btf_id_set8 *set;
+	u32 i, h, id;
+
+	for (h = 0; btf->kfunc_set_tab && h < ARRAY_SIZE(hooks); h++) {
+		set = hooks[h] < BTF_KFUNC_HOOK_MAX ? btf->kfunc_set_tab->sets[hooks[h]] : NULL;
+		for (i = 0; set && i < set->cnt; i++) {
+			id = set->pairs[i].id;
+			if ((set->pairs[i].flags & ~(KF_SLEEPABLE | KF_SPINLOCK_SAFE)) == KF_RELEASE &&
+			    btf_kfunc_takes_only(btf, id, btf_id) &&
+			    __btf_kfunc_is_allowed(btf, hooks[h], id, prog))
+				return id;
+		}
+	}
+	return -ENOENT;
+}
+
 u32 *btf_kfunc_is_modify_return(const struct btf *btf, u32 kfunc_btf_id,
 				const struct bpf_prog *prog)
 {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 9e4e4a239ed9..25c0b0552b4d 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -699,7 +699,7 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 			if (!plan_has_pad(env, i, plan))
 				continue;
 			n = emit_pad(env, s, plan, new, new_aux);
-			for (pad = 0; pad < cnt; pad += len) {
+			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
 				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
 				     len++)
 					;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index bd6d1b2cd642..b13ba84269ff 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -41,10 +41,11 @@
  * the record has a count. Every other resource is one release of the record (struct bpf_pad_ent): a
  * call, and for each argument a LOCATION (struct bpf_pad_place). A location is a register or a
  * stack slot of the program that holds the pointer at the site, plus a constant offset. For a frame
- * that holds a lock at R6 the pad is 'r1 = r6; call bpf_spin_unlock; r0 = 0; exit'. A pointer into
+ * that keeps a task in R6 the pad is 'r1 = r6; call bpf_task_release; r0 = 0; exit'. A pointer into
  * a map value is a location for the lock in that value, and R10 is one for an object in the stack
  * of the frame. A location has to be live at the site, because later passes reuse dead registers
- * and remove dead stores, see find_cands().
+ * and remove dead stores, see find_cands(). The type of a pointer says which function releases it,
+ * see ref_release().
  *
  * All states at a site have to share a location for each release, and the pad has to know whether
  * the resource is held. Only the program counter tells the pad, so all states have to hold it.
@@ -80,12 +81,16 @@ BTF_ID(func, bpf_local_irq_restore)
 BTF_ID(func, bpf_res_spin_unlock)
 BTF_ID(func, bpf_res_spin_unlock_irqrestore)
 
+BTF_ID_LIST(pad_obj_drop)
+BTF_ID(func, bpf_obj_drop)
+BTF_ID(func, bpf_percpu_obj_drop)
+
 static struct bpf_insn helper_call(enum bpf_func_id func_id)
 {
 	return BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, func_id);
 }
 
-/* The insn of a pad that releases one resource of @class */
+/* The call that releases a section, a lock or irq flags of @class */
 static struct bpf_insn release_call(enum bpf_pad_class class)
 {
 	if (class == BPF_PAD_SPIN_LOCK)
@@ -93,6 +98,123 @@ static struct bpf_insn release_call(enum bpf_pad_class class)
 	return BPF_CALL_KFUNC(0, pad_kfuncs[class]);
 }
 
+static bool is_obj_drop(const struct bpf_insn *insn)
+{
+	return bpf_pseudo_kfunc_call(insn) && !insn->off &&
+	       (insn->imm == pad_obj_drop[0] || insn->imm == pad_obj_drop[1]);
+}
+
+/* Does the helper that @insn calls take flags as its second argument? */
+static bool takes_flags(const struct bpf_insn *insn)
+{
+	if (!bpf_helper_call(insn))
+		return false;
+	switch (insn->imm) {
+	case BPF_FUNC_ringbuf_discard:
+	case BPF_FUNC_ringbuf_discard_dynptr:
+		return true;
+	}
+	return false;
+}
+
+/* Does bpf_sk_release() take @reg: a socket, or what a helper has cast a socket to? */
+static bool reg_is_sock(const struct bpf_reg_state *reg)
+{
+	if (type_is_sk_pointer(base_type(reg->type)))
+		return true;
+#ifdef CONFIG_NET
+	if (base_type(reg->type) == PTR_TO_BTF_ID && btf_is_vmlinux(reg->btf))
+		for (int i = 0; i < MAX_BTF_SOCK_TYPE; i++)
+			if (reg->btf_id == btf_sock_ids[i])
+				return true;
+#endif
+	return false;
+}
+
+/*
+ * Set *@release to the call that releases the pointer in @reg, by its type alone: an object of the
+ * program is freed, and for a kernel object btf_find_release_kfunc() finds the kfunc, in the BTF of
+ * a module before that of vmlinux. @off is the index in fd_array of the BTF of the module whose
+ * kfunc returned the pointer, or 0. Returns 0, or a negative errno if nothing releases the pointer.
+ */
+static int type_release(struct bpf_verifier_env *env, const struct bpf_reg_state *reg, s16 off,
+			struct bpf_insn *release)
+{
+	const struct btf *btf = reg->btf;
+	s32 id = -ENOENT;
+
+	if (base_type(reg->type) != PTR_TO_BTF_ID)
+		return -ENOENT;
+	if (!btf_is_kernel(btf)) {
+		*release = BPF_CALL_KFUNC(0, pad_obj_drop[!!(reg->type & MEM_PERCPU)]);
+		return 0;
+	}
+	if (btf_is_module(btf)) {
+		id = btf_find_release_kfunc(btf, reg->btf_id, env->prog);
+		/* the module has the kfunc, and nothing says where its BTF is in fd_array */
+		if (id >= 0 && !off)
+			return -ENOENT;
+		if (id < 0) {
+			btf = btf_base_btf(btf);
+			off = 0;
+		}
+	}
+	if (id < 0)
+		id = btf_find_release_kfunc(btf, reg->btf_id, env->prog);
+	*release = BPF_CALL_KFUNC(off, id);
+	return min(id, 0);
+}
+
+/*
+ * The call that releases the pointer @ref, which is in @reg.
+ * What the main pass compares before one state stands for another decides: the type of what is in
+ * @reg and whether @ref came with a __ref argument, see same_refs() and bpf_same_join_key(). The
+ * insn that acquired @ref is not compared, and a join keeps one of two.
+ * It is asked what the type leaves open:
+ *   - Which helper made a socket or a record of a ring buffer. That is believed only where @reg
+ *     is what such a helper returns.
+ *   - Where the BTF of a module is in fd_array, if the insn is a call of a kfunc. Its index is
+ *     taken as it is, with no test of @reg. R0 of a kfunc has the BTF of that kfunc, see
+ *     check_kfunc_call(), a helper that casts a socket gives it a type of vmlinux, and a join
+ *     keeps a register only where both states have one type in it. So a pointer to a type of
+ *     a module that a kfunc acquired came out of a kfunc of that module, and the index is that
+ *     of the BTF in which type_release() finds the kfunc. Where @reg has a type of vmlinux and
+ *     the index is one of a module, the kfunc is looked up in the sets of that module like any
+ *     call of the program, see get_release(): unless the module has registered that very
+ *     function it is no kfunc there, and that is a conflict.
+ */
+static int ref_release(struct bpf_verifier_env *env, const struct bpf_reference_state *ref,
+		       const struct bpf_reg_state *reg, struct bpf_insn *release)
+{
+	const struct bpf_insn *insn = &env->prog->insnsi[ref->insn_idx];
+
+	/* no insn acquired a __ref argument of struct_ops */
+	if (ref->ctx_arg)
+		return type_release(env, reg, 0, release);
+	if (bpf_pseudo_kfunc_call(insn))
+		return type_release(env, reg, insn->off, release);
+	if (!bpf_helper_call(insn))
+		return type_release(env, reg, 0, release);
+	switch (insn->imm) {
+	case BPF_FUNC_sk_lookup_tcp:
+	case BPF_FUNC_sk_lookup_udp:
+	case BPF_FUNC_skc_lookup_tcp:
+	case BPF_FUNC_map_lookup_elem:
+		if (!reg_is_sock(reg))
+			break;
+		*release = helper_call(BPF_FUNC_sk_release);
+		return 0;
+	case BPF_FUNC_ringbuf_reserve:
+		if (base_type(reg->type) != PTR_TO_MEM || !(reg->type & MEM_RINGBUF))
+			break;
+		*release = helper_call(BPF_FUNC_ringbuf_discard);
+		return 0;
+	case BPF_FUNC_kptr_xchg:
+		return type_release(env, reg, 0, release);
+	}
+	return -ENOENT;
+}
+
 /*
  * Check that the program may call what @insn calls, and add the kfunc descriptor that the passes
  * after the emission look up. Returns 0, BPF_CONFLICT_NO_RELEASE or -ENOMEM.
@@ -256,6 +378,8 @@ static u32 frame_sections(const struct bpf_verifier_state *st, enum bpf_pad_clas
 static int ref_class(const struct bpf_reference_state *ref)
 {
 	switch (ref->type) {
+	case REF_TYPE_PTR:
+		return BPF_PAD_REF;
 	case REF_TYPE_IRQ:
 		return BPF_PAD_IRQ;
 	case REF_TYPE_LOCK:
@@ -306,6 +430,28 @@ static void add_lock_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_
 	cand[(*nr)++] = (struct bpf_pad_place){ .loc = loc, .at = at, .delta = delta };
 }
 
+/*
+ * Add (@loc, @at) to @cand if @reg, which is there, is the pointer of @ref plus a constant: a copy,
+ * a pointer to a node in the object, a socket that a helper has cast. The result of
+ * bpf_skc_to_mptcp_sock() does not count: it has the id of the socket and is another socket.
+ */
+static void add_ref_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_reg_state *reg,
+			 const struct bpf_reference_state *ref, enum bpf_place_loc loc, int at)
+{
+	s64 delta = reg->var_off.value;
+
+	if (*nr == BPF_PAD_MAX_CANDS || reg->id != ref->id || reg->type == SCALAR_VALUE ||
+	    reg->type == NOT_INIT || !tnum_is_const(reg->var_off) ||
+	    delta < -S32_MAX || delta > S32_MAX)
+		return;
+#ifdef CONFIG_NET
+	if (base_type(reg->type) == PTR_TO_BTF_ID && btf_is_vmlinux(reg->btf) &&
+	    reg->btf_id == btf_sock_ids[BTF_SOCK_TYPE_MPTCP])
+		return;
+#endif
+	cand[(*nr)++] = (struct bpf_pad_place){ .loc = loc, .at = at, .delta = delta };
+}
+
 /* Add (@loc, @at) to @cand if @reg points to the stack of the frame of @obj at a constant offset */
 static void add_obj_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_reg_state *reg,
 			 const struct bpf_reg_state *obj, enum bpf_place_loc loc, int at)
@@ -324,13 +470,16 @@ static void add_cand(struct bpf_pad_place *cand, int *nr, const struct bpf_reg_s
 {
 	if (obj)
 		add_obj_cand(cand, nr, reg, obj, loc, at);
+	else if (ref->type == REF_TYPE_PTR)
+		add_ref_cand(cand, nr, reg, ref, loc, at);
 	else
 		add_lock_cand(cand, nr, reg, ref, loc, at);
 }
 
 /*
- * The places of the current frame of @st that have the address of the lock @ref at @insn_idx: R6-R9
- * and stack slots. If @ref is an object in the stack of a caller @obj is its address.
+ * The places of the current frame of @st that have the handle of @ref, a lock or a pointer, at
+ * @insn_idx: R6-R9 and stack slots, then R0-R5, which are dead after a call. If @ref is an object
+ * in the stack of a caller @obj is its address.
  * A register or a stack slot that is not live there is no place: the passes that follow use
  * such a register, remove the store to such a slot, and states that differ in it are the same to
  * the main pass. Nor is a slot of the spills around bpf_fastcall calls: they are removed unless the
@@ -356,6 +505,9 @@ static int find_cands(struct bpf_verifier_env *env, const struct bpf_verifier_st
 		    off >= fastcall_off)
 			add_cand(cand, &nr, &slot->spilled_ptr, ref, obj, BPF_PLACE_SPILL, off);
 	}
+	for (i = BPF_REG_0; i < BPF_REG_6; i++)
+		if (aux->live_regs_before & BIT(i))
+			add_cand(cand, &nr, &frame->regs[i], ref, obj, BPF_PLACE_REG, i);
 	return nr;
 }
 
@@ -381,6 +533,28 @@ static int find_lock_cands(struct bpf_verifier_env *env, const struct bpf_verifi
 	return ref->id ? find_cands(env, st, insn_idx, ref, NULL, cand) : nr;
 }
 
+/*
+ * Returns a register of the current frame of @st, spilled or not, live or not, that holds the
+ * pointer of @ref: it tells the type. R0-R5 are tried last. NULL if there is none.
+ */
+static const struct bpf_reg_state *ref_reg(const struct bpf_verifier_state *st,
+					   const struct bpf_reference_state *ref)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	const struct bpf_stack_state *slot;
+	int i;
+
+	for (i = 0; i < bpf_stack_nr_slots(frame); i++) {
+		slot = bpf_stack_slot(frame, i);
+		if (bpf_is_spilled_reg(slot) && slot->spilled_ptr.id == ref->id)
+			return &slot->spilled_ptr;
+	}
+	for (i = BPF_REG_9; i >= BPF_REG_0; i--)
+		if (frame->regs[i].type != NOT_INIT && frame->regs[i].id == ref->id)
+			return &frame->regs[i];
+	return NULL;
+}
+
 /* Is slot @spi of @frame the irq flags @ref? */
 static bool slot_is_obj(const struct bpf_func_state *frame, int spi,
 			const struct bpf_reference_state *ref)
@@ -447,6 +621,93 @@ static int common_cands(const struct bpf_pad_ent *ent, const struct bpf_pad_ent
 	return n;
 }
 
+/*
+ * Can a pad free an object of type @btf_id of the program with the call @release? The free runs the
+ * destructors of the fields. A program that may run in NMI context must not do that to fields that
+ * are not NMI safe, see check_kfunc_call(). And bpf_fixup_kfunc_call() takes bpf_percpu_obj_drop()
+ * of a type with special fields for a verifier bug.
+ */
+static bool can_free_obj(struct bpf_verifier_env *env, const struct bpf_insn *release, u32 btf_id)
+{
+	const struct btf *btf = env->prog->aux->btf;
+	const struct btf_struct_meta *meta = btf_find_struct_meta(btf, btf_id);
+
+	if (meta && release->imm == pad_obj_drop[1])
+		return false;
+	if (meta && bpf_prog_may_run_in_nmi(env) && btf_record_has_nmi_unsafe_fields(meta->record))
+		return false;
+	return true;
+}
+
+/*
+ * Can a pad of @frame make the call of @ent, which releases a pointer, an iterator or a dynptr,
+ * under the locks of its callers? What the callers hold is in the first entry_refs of refs[] of
+ * @st. The pad has released the locks of its own frame by then.
+ * Under a lock a program may call only a kfunc that is KF_SPINLOCK_SAFE, see do_check_insn(), and
+ * so may its pad: the release of a kernel object runs code of its owner. The program has no such
+ * call for an object of its own. The pad frees one there all the same if that runs no destructor
+ * of a field, see bpf_obj_free_runs_dtor(): it only gives the memory back.
+ */
+static bool can_release_under_lock(struct bpf_verifier_env *env,
+				   const struct bpf_verifier_state *st,
+				   const struct bpf_func_state *frame, const struct bpf_pad_ent *ent)
+{
+	struct bpf_call_arg_meta meta;
+	u32 i;
+
+	if (ent->class < BPF_PAD_REF)
+		return true;
+	for (i = 0; i < frame->entry_refs && !(st->refs[i].type & REF_TYPE_LOCK_MASK); i++)
+		;
+	if (i == frame->entry_refs)
+		return true;
+	if (is_obj_drop(&ent->release))
+		return !bpf_obj_free_runs_dtor(env->prog->aux->btf, ent->obj_type);
+	return bpf_pseudo_kfunc_call(&ent->release) &&
+	       !bpf_fetch_kfunc_arg_meta(env, ent->release.imm, ent->release.off, &meta) &&
+	       (meta.kfunc_flags & KF_SPINLOCK_SAFE);
+}
+
+/*
+ * Set what the release of @ent needs beside the pointer, which is in @reg: 0 for the flags of a
+ * helper, and for a free of an object of the program the BTF id of its type. The type is aux data
+ * of the call, see kptr_struct_meta, so one call of a pad frees one type. Returns 0 or why the pad
+ * cannot be generated.
+ */
+static int ent_imm(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
+		   const struct bpf_reg_state *reg)
+{
+	if (is_obj_drop(&ent->release)) {
+		if (reg->btf != env->prog->aux->btf)
+			return BPF_CONFLICT_NO_PLACE;
+		if (!can_free_obj(env, &ent->release, reg->btf_id))
+			return BPF_CONFLICT_NO_RELEASE;
+		ent->obj_type = reg->btf_id;
+	}
+	if (takes_flags(&ent->release))
+		ent->cand[1][ent->nr_cands[1]++] = (struct bpf_pad_place){ .loc = BPF_PLACE_IMM };
+	return 0;
+}
+
+/* The part of ref_ent() for @ref that is a pointer */
+static int ptr_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
+		   const struct bpf_verifier_state *st, int insn_idx,
+		   const struct bpf_reference_state *ref)
+{
+	const struct bpf_reg_state *regs = st->frame[st->curframe]->regs, *reg = ref_reg(st, ref);
+
+	if (!reg)
+		return BPF_CONFLICT_NO_PLACE;
+	if (type_may_be_null(reg->type))
+		return BPF_CONFLICT_NOT_ALWAYS_HELD;
+	if (ref_release(env, ref, reg, &ent->release))
+		return BPF_CONFLICT_NO_RELEASE;
+	ent->nr_cands[0] = find_cands(env, st, insn_idx, ref, NULL, ent->cand[0]);
+	if (!ent->nr_cands[0] && reg >= &regs[BPF_REG_0] && reg <= &regs[BPF_REG_5])
+		return BPF_CONFLICT_CALLER_SAVED;
+	return ent_imm(env, ent, reg);
+}
+
 /*
  * Fill @ent with the release of @ref, one of refs[] of @st, for a pad at @insn_idx: the call that
  * releases it, and the candidate locations of its arguments in the current frame. Returns 0, the
@@ -457,18 +718,21 @@ static int ref_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		   const struct bpf_reference_state *ref)
 {
 	const struct bpf_stack_state *obj = NULL;
-	int class = ref_class(ref);
+	int class = ref_class(ref), err = 0;
 
 	if (verifier_bug_if(class < 0, env, "no landing pad releases reference type %d", ref->type))
 		return -EFAULT;
 	memset(ent, 0, sizeof(*ent));
 	ent->origin = ref->origin;
 	ent->class = class;
-	ent->release = release_call(class);
-	if (class == BPF_PAD_IRQ)
+	if (class != BPF_PAD_REF)
+		ent->release = release_call(class);
+	if (class == BPF_PAD_REF || class == BPF_PAD_IRQ)
 		ent->nr_cands[0] = find_obj_cands(env, st, insn_idx, ref, ent->cand[0], &obj);
 	else
 		ent->nr_cands[0] = find_lock_cands(env, st, insn_idx, ref, ent->cand[0]);
+	if (class == BPF_PAD_REF)
+		err = ptr_ent(env, ent, st, insn_idx, ref);
 	if (class == BPF_PAD_RES_LOCK_IRQ) {
 		/* the same insn saved irq flags, the next of refs[]: the second argument */
 		if (verifier_bug_if(ref + 1 == st->refs + st->acquired_refs ||
@@ -479,7 +743,11 @@ static int ref_ent(struct bpf_verifier_env *env, struct bpf_pad_ent *ent,
 		if (!ent->nr_cands[1])
 			return BPF_CONFLICT_NO_PLACE;
 	}
-	return ent->nr_cands[0] ? 0 : BPF_CONFLICT_NO_PLACE;
+	if (!err && !can_release_under_lock(env, st, st->frame[st->curframe], ent))
+		return BPF_CONFLICT_NO_RELEASE;
+	if (!err && !ent->nr_cands[0])
+		return BPF_CONFLICT_NO_PLACE;
+	return err;
 }
 
 /* Returns the release of @plan that refs[@ref] of the current state was matched with, or NULL */
@@ -508,7 +776,8 @@ static struct bpf_pad_ent *match_ent(const struct bpf_pad_plan *plan, const stru
 	for (i = 0; i < plan->nr_ents; i++) {
 		ent = &plan->ents[i];
 		if (ent->ref >= 0 || (origin && ent->origin != new->origin) ||
-		    memcmp(&ent->release, &new->release, sizeof(ent->release)))
+		    memcmp(&ent->release, &new->release, sizeof(ent->release)) ||
+		    ent->obj_type != new->obj_type)
 			continue;
 		for (arg = 0; arg < BPF_PAD_MAX_ARGS; arg++)
 			if (new->nr_cands[arg] && !common_cands(ent, new, arg, cand))
@@ -578,7 +847,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	}
 	for (i = st->frame[st->curframe]->entry_refs, pos = 0; i < st->acquired_refs; i++) {
 		ent = held_ent(plan, i);
-		if (!ent)
+		if (!ent || ent->class >= BPF_PAD_REF)
 			continue;
 		if (ent - plan->ents < pos)
 			return BPF_CONFLICT_ORDER_DIFFERS;
@@ -657,23 +926,45 @@ static int load_handle(struct bpf_verifier_env *env, struct bpf_insn *buf,
 					(u32)addr);
 		buf[n++] = BPF_RAW_INSN(0, 0, 0, 0, addr >> 32);
 		return n;
+	case BPF_PLACE_IMM:
+		buf[n++] = BPF_MOV64_IMM(reg, place->delta);
+		return n;
 	}
 	if (place->delta)
 		buf[n++] = BPF_ALU64_IMM(BPF_ADD, reg, -place->delta);
 	return n;
 }
 
-/* The insns that release the entries of @plan, the youngest first */
+/*
+ * The turns of a pad. Few functions can be called under a lock, and a release may sleep: locks and
+ * irq flags go first, then the pad leaves the sections, pointers go last.
+ */
+enum pad_turn {
+	PAD_TURN_LOCKS,
+	PAD_TURN_POINTERS,
+};
+
+static enum pad_turn release_turn(const struct bpf_pad_ent *ent)
+{
+	return ent->class < BPF_PAD_REF ? PAD_TURN_LOCKS : PAD_TURN_POINTERS;
+}
+
+/* Emit the releases of @plan whose turn it is, the last one first. Returns the number of insns. */
 static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
-			struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
+			enum pad_turn turn, struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
 	const struct bpf_pad_ent *ent;
 	int i, arg, n = 0;
 
 	for (i = plan->nr_ents - 1; i >= 0; i--) {
 		ent = &plan->ents[i];
+		if (release_turn(ent) != turn)
+			continue;
 		for (arg = 0; arg < BPF_PAD_MAX_ARGS && ent->nr_cands[arg]; arg++)
 			n += load_handle(env, &buf[n], &aux[n], BPF_REG_1 + arg, &ent->cand[arg][0]);
+		if (is_obj_drop(&ent->release))
+			aux[n].kptr_struct_meta = btf_find_struct_meta(env->prog->aux->btf,
+								       ent->obj_type);
 		buf[n++] = ent->release;
 	}
 	return n;
@@ -689,16 +980,56 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 {
 	int class, i, n;
 
-	n = release_ents(env, plan, buf, aux);
+	n = release_ents(env, plan, PAD_TURN_LOCKS, buf, aux);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < plan->sections[class]; i++)
 			buf[n++] = release_call(class);
+	n += release_ents(env, plan, PAD_TURN_POINTERS, &buf[n], &aux[n]);
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, subprog));
 	if (bpf_ret_reg_pair(env, subprog))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	return n;
 }
 
+/* Is the release of @ent the first call of the pad of @plan? See bpf_pad_insns(). */
+static bool released_first(const struct bpf_pad_plan *plan, const struct bpf_pad_ent *ent)
+{
+	const struct bpf_pad_ent *other;
+	int i;
+
+	for (i = 0; i < plan->nr_ents; i++) {
+		other = &plan->ents[i];
+		if (release_turn(other) < release_turn(ent) ||
+		    (release_turn(other) == release_turn(ent) && other > ent))
+			return false;
+	}
+	return release_turn(ent) != PAD_TURN_POINTERS ||
+	       (!plan->sections[BPF_PAD_RCU] && !plan->sections[BPF_PAD_PREEMPT]);
+}
+
+/* Is @place one of R0-R5, which the calls of a pad clobber? */
+static bool place_is_caller_saved(const struct bpf_pad_place *place)
+{
+	return place->loc == BPF_PLACE_REG && place->at < BPF_REG_6;
+}
+
+/*
+ * The first candidate of @ent is emitted. Can the pad of @plan use it?
+ * Returns the reason of a conflict.
+ */
+static int settle_ent(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
+		      struct bpf_pad_ent *ent)
+{
+	struct bpf_pad_place *cand = ent->cand[0];
+
+	if (place_is_caller_saved(&cand[0]) && !released_first(plan, ent))
+		return BPF_CONFLICT_CALLER_SAVED;
+	/* R1 is loaded first */
+	if (ent->nr_cands[1] && place_is_caller_saved(&ent->cand[1][0]))
+		return BPF_CONFLICT_CALLER_SAVED;
+	return get_release(env, &ent->release);
+}
+
 /* All states have reached the site of @plan. Returns 0 or why its pad cannot be generated. */
 static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 {
@@ -706,7 +1037,7 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	int i, class, err = plan->conflict;
 
 	for (i = 0; !err && i < plan->nr_ents; i++)
-		err = get_release(env, &plan->ents[i].release);
+		err = settle_ent(env, plan, &plan->ents[i]);
 	for (class = 0; !err && class < BPF_PAD_NR_SECTIONS; class++) {
 		release = release_call(class);
 		if (plan->sections[class])
@@ -715,6 +1046,20 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	return err;
 }
 
+/*
+ * Sites whose pads have the same insns share one pad. A pad that frees an object of the program is
+ * not shared: the same insns free another type at another site, see ent_imm().
+ */
+bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan)
+{
+	int i;
+
+	for (i = 0; i < plan->nr_ents; i++)
+		if (is_obj_drop(&plan->ents[i].release))
+			return false;
+	return true;
+}
+
 /* 'spin_lock@5(r6-8)': what insn 5 brought to the frame, the arguments of its release */
 static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *ent)
 {
@@ -723,6 +1068,7 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 		[BPF_PAD_RES_LOCK]		= "res_lock",
 		[BPF_PAD_RES_LOCK_IRQ]		= "res_lock_irq",
 		[BPF_PAD_SPIN_LOCK]		= "spin_lock",
+		[BPF_PAD_REF]			= "ref",
 	};
 	const struct bpf_pad_place *place;
 	int arg;
@@ -735,11 +1081,13 @@ static void print_ent(struct bpf_verifier_env *env, const struct bpf_pad_ent *en
 			verbose(env, "*fp%d", place->at);
 		else if (place->loc == BPF_PLACE_MAP_VALUE)
 			verbose(env, "map#%d", place->at);
+		else if (place->loc == BPF_PLACE_IMM)
+			verbose(env, "%d", place->delta);
 		else if (place->at == BPF_REG_FP)
 			verbose(env, "fp");
 		else
 			verbose(env, "r%d", place->at);
-		if (place->delta)
+		if (place->delta && place->loc != BPF_PLACE_IMM)
 			verbose(env, "%+d", -place->delta);
 	}
 	verbose(env, ") ");
@@ -761,6 +1109,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
 		[BPF_CONFLICT_ORDER_DIFFERS]	= "the order of the releases differs",
 		[BPF_CONFLICT_CANNOT_UNWIND]	= "the frame cannot unwind",
+		[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
 	};
 	int j;
 
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6a3c539ebead..1419f5e3fe2d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11223,6 +11223,9 @@ static void invalidate_non_owning_refs(struct bpf_verifier_env *env)
 			mark_reg_invalid(env, reg);
 		}
 	}));
+	/* Verified separately, the lock that is still held may be a caller's: tell the caller. */
+	if (env->cur_state->instance_id && env->cur_state->active_locks)
+		env->cur_state->invalidated_non_owning = true;
 }
 
 static void invalidate_rcu_protected_refs(struct bpf_verifier_env *env)
@@ -11898,9 +11901,11 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 	/*
 	 * Keep only what the function held all the time. The state at its exit looks the same if
 	 * the function released a lock and acquired it again. Else verify the function in the
-	 * instance of the caller.
+	 * instance of the caller. The caller has non-owning references only under a lock, which
+	 * is one of what it holds.
 	 */
-	if (callee->entry_refs < nheld || callee->entry_rcu_locks < caller->active_rcu_locks ||
+	if (callee->entry_refs < nheld || (exit->invalidated_non_owning && nheld) ||
+	    callee->entry_rcu_locks < caller->active_rcu_locks ||
 	    callee->entry_preempt_locks < caller->active_preempt_locks) {
 		if (exit->speculative)
 			return -EACCES;
@@ -16004,7 +16009,7 @@ static int check_return_code(struct bpf_verifier_env *env, int regno, const char
  * destructors of a list head and of an rb root take the bpf_spin_lock in the object, and the
  * destructor of a kptr releases another object. No other field runs code when it is freed.
  */
-static bool obj_free_runs_dtor(const struct btf *btf, u32 btf_id)
+bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id)
 {
 	const struct btf_struct_meta *meta = btf_find_struct_meta(btf, btf_id);
 
@@ -16016,7 +16021,6 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			    int *insn_idx_p)
 {
 	bool sleepable, rcu_lock, rcu_unlock, preempt_disable, preempt_enable, nmi_prog;
-	enum bpf_prog_type prog_type = resolve_prog_type(env->prog);
 	struct bpf_reg_state *regs = cur_regs(env), unwound_r0;
 	const char *func_name, *ptr_type_name;
 	const struct btf_type *t, *ptr_type;
@@ -16133,10 +16137,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	if (err)
 		return err;
 
-	nmi_prog = is_tracing_prog_type(prog_type) ||
-		   /* is_tracing_prog_type() for now doesn't cover non-iterator tracing progs. */
-		   (prog_type == BPF_PROG_TYPE_TRACING && env->prog->expected_attach_type != BPF_TRACE_ITER
-		    && !env->prog->sleepable);
+	nmi_prog = bpf_prog_may_run_in_nmi(env);
 	if ((is_bpf_obj_drop_kfunc(meta.func_id) ||
 	     is_bpf_percpu_obj_drop_kfunc(meta.func_id)) && nmi_prog) {
 		struct_meta = btf_find_struct_meta(meta.arg_btf, meta.arg_btf_id);
@@ -16179,7 +16180,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		 * the lock in the node, and bpf_spin_locks of a cpu share one word for irq flags.
 		 */
 		if (bpf_subprog_unwinds(&env->subprog_info[meta.subprogno]) &&
-		    obj_free_runs_dtor(meta.arg_btf, meta.arg_btf_id)) {
+		    bpf_obj_free_runs_dtor(meta.arg_btf, meta.arg_btf_id)) {
 			verbose(env,
 				"%s with a comparator that unwinds cannot be used on types that take a lock when freed\n",
 				func_name);
@@ -21845,14 +21846,16 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 {
 	struct bpf_verifier_state *st = env->cur_state;
 	struct bpf_func_state *frame = cur_func(env);
-	u32 locks = st->active_locks;
+	u32 refs = st->acquired_refs;
 	struct bpf_reference_state *ref;
 	int id, err;
 
 	while (st->acquired_refs > frame->entry_refs) {
 		ref = &st->refs[st->acquired_refs - 1];
 		id = ref->id;
-		if (ref->type == REF_TYPE_IRQ)
+		if (ref->type == REF_TYPE_PTR)
+			err = release_reference(env, ref->id);
+		else if (ref->type == REF_TYPE_IRQ)
 			err = release_irq_state(env, ref->id);
 		else
 			err = release_lock_state(env, ref->type, ref->id, ref->ptr);
@@ -21860,7 +21863,8 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 			return -EFAULT;
 		unmark_stack_obj(env, id);
 	}
-	if (st->active_locks != locks)
+	/* A lock is gone, or an object was freed under the lock of a caller who may point to it. */
+	if (st->acquired_refs != refs)
 		invalidate_non_owning_refs(env);
 	st->active_rcu_locks = frame->entry_rcu_locks;
 	st->active_preempt_locks = frame->entry_preempt_locks;
@@ -22762,6 +22766,17 @@ static bool is_tracing_prog_type(enum bpf_prog_type type)
 	}
 }
 
+/* A program that may run in NMI context must not free an object with NMI unsafe fields. */
+bool bpf_prog_may_run_in_nmi(const struct bpf_verifier_env *env)
+{
+	enum bpf_prog_type prog_type = resolve_prog_type(env->prog);
+
+	return is_tracing_prog_type(prog_type) ||
+	       /* is_tracing_prog_type() for now doesn't cover non-iterator tracing progs. */
+	       (prog_type == BPF_PROG_TYPE_TRACING &&
+		env->prog->expected_attach_type != BPF_TRACE_ITER && !env->prog->sleepable);
+}
+
 static bool bpf_map_is_cgroup_storage(struct bpf_map *map)
 {
 	return (map->map_type == BPF_MAP_TYPE_CGROUP_STORAGE ||
-- 
2.53.1-Meta

