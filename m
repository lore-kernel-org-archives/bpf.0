Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100038;
	b=OQqwRGtDhSk1g3wN9Ambzdml3Vu/asC10hFuIxRwZmfmoQe8G07jM5DME29Mo9M5PFoP
	 QRFOUnw0K4FcK8j34/09PdKHZxg3ejPUGpTQCctXaqv5r4KrvMQZUqOWk4hS0osZiVy/I
	 oPtq0Xh4suWuKQi3fxHmXD7gtkz8oBkxUqjktDfmj9S3b26zXw5qGsHIKmZhXdglJCPiT
	 Bj0ZRPPpLchR3R47/bImBxOvfygqcuejFYvEGJbX2tZncdjwf4/CMNaPhHFoxJo70uFXs
	 l3Wqq2jb9uYlDa8nVrJOEQl/KMCnfoG6pmyP+mkpzUHmHu/ZfUN5ZWOGeZwAYoHA8rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=nAo+Y74Y4AHzAX6aV3uDRGnottAeZiU0WLb7A8mRyZU=;
	b=iBHB/konMGBQeAX3DHT6tFfI4ovDdYEEh+Wrw26v8H4A1PehmMjiv3FkPxrJqZJjSIfj
	 3KjbhcDRUhwQvQvz1s57O2qWs6wHf+7qALliTUOTSXhSkShKJxxUyhzJaJ9p2q8xgS5ON
	 jqMdFOOyBHzXqbbe8CwrmR2JZoHJglzgV3Ln1ljZn3Vk5gis9grVE/PgoPJr0WOWQy/Et
	 /EakNfzgTWOlSJQwLUq6+DIvXk0/YlWH1KbUgJ1+XR0rZ+vfA+IqXzzfJ6RmUBg+SbrUy
	 oNG41kenS9RVmGfrOPh7E3axQ/X26Fu5IlnkJnFnGKrMj2NDwQWKjwlROSFLLC5wjHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0Ysfsrt;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243AE606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0Ysfsrt
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-47bd4bcc3e2so3902694fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100036; x=1796704836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nAo+Y74Y4AHzAX6aV3uDRGnottAeZiU0WLb7A8mRyZU=;
        b=b0YsfsrtlSkjvOoaF/5oPOATorGAXlNoo9se219cRocj+ojQ3Y+rjolD3S6g3QveSV
         phIA2dxBm0CZhjIFn9d1Okm378aQdmld87MY7X56DFjK2f1wFTpP2VGohpB12kEtfYjC
         0E6izXlutanULf2WL9dXnyREa0wlzlxu69HFc+jYtyRbGKfQgo0Rxwt6cpOf9o7vuHtu
         NTbw59yT+B55ce2yOwMC4O4Uf2U6MHem2uukcjsy6jbPKQW61OknyOG34NptODQ0YKG6
         TfJQEIUdvynROikvsXeHRjIH2Rodbv4e+jeI+oNZ1iUMRgeVEztSXnIEnpXbZeJlgZxI
         Vm6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100036; x=1796704836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nAo+Y74Y4AHzAX6aV3uDRGnottAeZiU0WLb7A8mRyZU=;
        b=g1FOKvSnx43gVxmhq+QQpXnZNoW7ewTeifdxxPmfXGgJ5BKotCwOII09ragHjF0Wuu
         p61NcBjUuFsQpOGoSQMmaBkENQoVLiVcrNU/D1vXXKJEMSqxWnzsy3jHrzCqKUfJKVnZ
         Em8nosIwZAOK0RnfFXB2S5nea+uP6NXn/m5pHXkX+coh87DdUYpv2TDFNJ4jgEVHZTMp
         1XkqNKH5iEaHWWhtyRSt6Cljcs3N1CeyF7RZKrsYGP4yL7sOY9zwPMXPDN7gtoTutH0H
         330PAstIhDmY02cXMZ0359lbm+a0+ns6DYURunIdkp7VLb/9vXby+PSTD6jabR8GwYDw
         fQyA==
X-Gm-Message-State: APuU4Z8MUHTRcoInf2BhNVITNcm4V4ipw9D+O1VsJl0haNVAdaltm9qR
	LMCtq+hW8xnG/BJ/Zna1Q634VFG268zL6IXtDVPPg7ChHwwjfdbbYod1waJB33/tqNQ=
X-Gm-Gg: AZFdTZcZIeps9U8fxWKe+/GA4Uo4K6hrUX+XvzzDuxWjjZbt4SYzhq3jjwG50biitqx
	lRx4A6tezPIqm7DP7xkY1pyVhgs+vZ0p4wCF8GGNGOEB6PTn8MG1qZrYSoGGtSTGMfck8iWh3mP
	VG6CLR29XwvKT/zQvYLCUdAjbDLD3wU4UgQ4imTZBpSpkQlvIbH7zrtaSiq1hQeC7URwVAbMYsy
	9YNUbIXZnWA+xH/Lmp80yIuMnnx4DBg7yZ/+ObEMxnVOkXvulgSl16OdHvmjAguSRZ773isLmOv
	x+UeX8ydsfJHM5zfcT3Sy8fccrRplA9XevPvKX1p9QbVIckPcHxGpazO5nPUtrQjkjhq9/ZKiHg
	MUWKHtz72Xm2SS8ULQDg/cCnLkqbDeIEtK89uKKWDZwodTu+vazAWe8erh3s/aU1x2Lgffew7fY
	pxv5ZAhoTBc1txevyxA27QCdfEikk6P00w1l10e6EvF8MCXVi7g+DTyM1CzaMm8RWpEC4VAJq69
	B1WtJbvIbL2KVphhMddHyza70MCnugawSwvKKLSMqU9SZVOqIVMyoRSiJx/QgXG23y9s2oRjZhQ
	WrmnFhI0qHUp75rSGj7Nk6eFqCjplOmJfEmMrP8zLQvRAp4L9OgEyCOZxa6OvvjrZxLTqztRH9P
	aiKg/HQ3qu2PD93Q8CmCfoyYCnLQxnLX3zaI=
X-Received: by 2002:a05:6870:30c:b0:4a6:fb5c:c2fe with SMTP id 586e51a60fabf-4bc85eeeb74mr31270627fac.40.1796100035269;
        Mon, 30 Nov 2026 20:40:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm32713146fac.17.2026.11.30.20.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:33 -0800 (PST)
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
Subject: [PATCH bpf-next v1 13/73] bpf: Emit landing pads that leave RCU sections
Date: Tue,  1 Dec 2026 05:38:40 +0100
Message-ID: <053e15f2f31d56bcf2387a5040ca7fdaa0b5fc27.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=57435; i=memxor@gmail.com; h=from:subject:message-id; bh=vE5neWeW/PkYr1GiMQFR/r4412bGBPPmeqZ5SPXMXS8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb86zudM2LbIzv+8+j9Fvyv9pcpbp/rU2uxmmh4q47e36 mXi4o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABOZ1cvI8PVO/LUZFWbOrFMEPD/+Ml m1QvWDZcTlguRiZpE3C94/nQdUERgpd7ftfx13LUOcAfv/et6PurnXA2eFngtL2MXe+ZMRAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently the kernel can cancel a program only in a frame that holds
nothing. In a frame that holds something, the may_goto that the verifier
adds to a loop leaves the loop when the time is up, and the code after the
loop has to be safe with whatever the loop left behind:

  bpf_rcu_read_lock();
  do { p = bpf_map_lookup_elem(&map, &key); } while (!p);
  v = *p;         <- R0 invalid mem access 'map_value_or_null'
  bpf_rcu_read_unlock();

Generate the code that is missing. A site is an insn at which the kernel
can cancel the program. A landing pad is code that the verifier generates
for a site: it releases what the frame holds there and leaves the frame.
'+' marks what the verifier adds:

  bpf_rcu_read_lock();                          call bpf_rcu_read_lock
  do {                                       1: ...
          p = bpf_map_lookup_elem(...);         call bpf_map_lookup_elem
  } while (!p);                          +      may_goto pad
  v = *p;                                       if r0 == 0 goto 1b
  bpf_rcu_read_unlock();                        r6 = *(u64 *)(r0 + 0)
  return v;                                     call bpf_rcu_read_unlock
                                                r0 = r6
                                                exit
                                         + pad: call bpf_rcu_read_unlock
                                         +      r0 = 0
                                         +      exit

When the time is up, may_goto jumps to the pad, and the program ends
without getting to '*p'.

For now the sites are a may_goto that the verifier adds and the stack
check at the start of a recursive function. A pad leaves the RCU sections
and the sections with preemption disabled that its frame entered, and
nothing of the callers. Then it leaves the frame the way the function
ends at such a site today. The main program returns the value of its
program type. A function that has an unwind_goto after every call of it
leaves with 'r0 = 0; unwind_exit', and any other function with
'r0 = 0; exit'.

The code at the target of an unwind_goto of the program is called the
program's landing pad here. A C++ or Rust compiler emits it, and it is
verified like any other code. "Landing pad" alone is always one that the
verifier generates.

The verifier does not verify a landing pad, and no insn stands for it in
the main pass. When a state leaves its frame at a site, unwind_frame()
records what the frame holds and does to the state what the pad will do.
After the main pass, bpf_insert_sites() appends the pads of a function
after its last insn. A pad is a fixed list of calls, so it has to be right
for every state at its site.

Three points need care:

- A state that was pruned or joined on the way never gets to the site.
  The pad is right for it too, because a pad depends only on what the
  verifier compares before it lets one state stand for another. Two
  states are pruned or joined only if they are in the same numbers of
  sections.
- When two states at a site have entered different numbers of sections,
  the verifier cannot generate one pad for both. That is an error of the
  pass, like an insn that the pass could not prove, and a later pass that
  keeps more states apart may not have it. If it stays, the program is
  rejected. A later patch lifts this.

    landing pad of may_goto at 7: conflict: the number of sections differs

- No speculative state is verified on the way to a pad, and a pad has no
  nospec barrier. So only a program that is loaded with CAP_PERFMON gets
  landing pads.

What changes for programs that load today:

- Where may_goto left a loop in an RCU or preempt section and the program
  continued, the program now ends. In a frame that holds anything else,
  may_goto still leaves the loop.
- Without CAP_PERFMON the kernel no longer cancels a program at a
  may_goto of the verifier, not even in the main program. may_goto leaves
  the loop, and the program no longer loads if the code after the loop
  needs the result of the jump that leaves the loop.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Co-developed-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  64 +++-
 kernel/bpf/Makefile                           |   2 +-
 kernel/bpf/fixups.c                           | 149 ++++++--
 kernel/bpf/pads.c                             | 319 ++++++++++++++++++
 kernel/bpf/precision.c                        |   4 +-
 kernel/bpf/verifier.c                         | 186 +++++++---
 .../selftests/bpf/progs/verifier_barrier.c    |  44 ---
 .../selftests/bpf/progs/verifier_budget.c     |  59 ++--
 .../selftests/bpf/progs/verifier_loop_latch.c |  14 -
 .../selftests/bpf/progs/verifier_passes.c     |  22 +-
 10 files changed, 673 insertions(+), 190 deletions(-)
 create mode 100644 kernel/bpf/pads.c

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index bc5c9b13fc64..e9db40421411 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -444,6 +444,48 @@ static inline u64 bpf_xreg(u32 frameno, u32 xregno)
  *                                        |  widened |----+
  *                                        +----------+
  */
+/* Landing pads that the verifier generates, see the head comment of kernel/bpf/pads.c */
+
+/* The kinds of site. An insn has at most one site of a kind. */
+enum bpf_site_kind {
+	BPF_SITE_GUARD,		/* a may_goto that the verifier adds before the insn */
+	BPF_SITE_RECURSION,	/* the stack check at the first insn of a recursive subprog */
+};
+
+/* The classes of resources that a landing pad releases */
+enum bpf_pad_class {
+	/* Sections. A state only counts them. */
+	BPF_PAD_RCU,		/* bpf_rcu_read_lock() */
+	BPF_PAD_PREEMPT,	/* bpf_preempt_disable() */
+	BPF_PAD_NR_SECTIONS,
+};
+
+/* Why the verifier cannot generate one landing pad for all states that reach a site */
+enum bpf_pad_conflict {
+	BPF_NO_CONFLICT,
+	BPF_CONFLICT_SECTIONS_DIFFER,
+	BPF_CONFLICT_TOO_MUCH,
+	BPF_CONFLICT_NO_RELEASE,
+};
+
+/* The limits of a landing pad. The 3 of BPF_PAD_MAX_INSNS are the insns that leave the frame. */
+#define BPF_PAD_MAX_SECTIONS	8
+#define BPF_PAD_MAX_INSNS	(BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 3)
+/*
+ * The plan of a site: what a frame holds when it leaves there, and so what the landing pad
+ * releases. bpf_pad_visit() records each state whose frame leaves at the site. One landing pad
+ * has to be right for all of them, and 'conflict' says why the verifier cannot generate it.
+ */
+struct bpf_pad_plan {
+	struct bpf_pad_plan *next;	/* of the same insn */
+	u8 kind;			/* enum bpf_site_kind */
+	u8 conflict;			/* enum bpf_pad_conflict */
+	bool visited;
+	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
+	/* the pad starts that many insns after the last insn of the subprog, once it is emitted */
+	u32 pad;
+};
+
 struct loop_stack_entry {
 	struct bpf_loop *loop;
 	struct bpf_header_state *header_state;	/* see failing_path_trip() */
@@ -1073,6 +1115,8 @@ struct bpf_insn_aux_data {
 	struct bpf_loop *loop;
 	/* the call of a callback, or the first insn of a recursive function */
 	struct bpf_loop *callback_loop, *recursion_loop;
+	/* the plans of the sites at this insn that the pass has reached */
+	struct bpf_pad_plan *pad_plans;
 };
 
 /*
@@ -1893,11 +1937,29 @@ int bpf_flow_edge_unproven(struct bpf_verifier_env *env, struct bpf_verifier_sta
 #define BPF_EXIT_NEEDS_CALLER	1	/* verify the call in the frames of the caller */
 int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *caller,
 		    const struct bpf_verifier_state *exit, int call_idx);
-int bpf_insert_loop_guards(struct bpf_verifier_env *env);
+int bpf_insert_sites(struct bpf_verifier_env *env);
 bool bpf_insn_is_iter_next(struct bpf_verifier_env *env, struct bpf_insn *insn);
 bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
 
+/* pads.c */
+struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind);
+struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
+				      enum bpf_site_kind kind);
+void bpf_pad_plans_free(struct bpf_insn_aux_data *aux);
+void bpf_pads_new_round(struct bpf_verifier_env *env);
+void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pad_plan **plans, bool save);
+void bpf_pads_free_moved(struct bpf_pad_plan **plans, u32 cnt);
+struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
+				   const struct bpf_verifier_state *st, int insn_idx,
+				   enum bpf_site_kind kind);
+int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
+		  struct bpf_insn *buf);
+void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan);
+int bpf_pads_settle(struct bpf_verifier_env *env);
+bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
+void bpf_pads_log(struct bpf_verifier_env *env);
+
 int bpf_copy_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_state *dst_state,
 			    const struct bpf_verifier_state *src);
 void bpf_charge_state(struct bpf_verifier_env *env, struct bpf_verifier_state *st);
diff --git a/kernel/bpf/Makefile b/kernel/bpf/Makefile
index 03f0539490c9..199c8635a71f 100644
--- a/kernel/bpf/Makefile
+++ b/kernel/bpf/Makefile
@@ -11,7 +11,7 @@ obj-$(CONFIG_BPF_SYSCALL) += bpf_iter.o map_iter.o task_iter.o prog_iter.o link_
 obj-$(CONFIG_BPF_SYSCALL) += hashtab.o arraymap.o percpu_freelist.o bpf_lru_list.o lpm_trie.o map_in_map.o bloom_filter.o
 obj-$(CONFIG_BPF_SYSCALL) += local_storage.o queue_stack_maps.o ringbuf.o bpf_insn_array.o
 obj-$(CONFIG_BPF_SYSCALL) += bpf_local_storage.o bpf_task_storage.o
-obj-$(CONFIG_BPF_SYSCALL) += fixups.o cfg.o states.o check_btf.o flow.o join.o
+obj-$(CONFIG_BPF_SYSCALL) += fixups.o cfg.o states.o check_btf.o flow.o join.o pads.o
 obj-$(CONFIG_BPF_SYSCALL) += equation.o
 obj-$(CONFIG_BPF_SYSCALL) += equation_join.o
 obj-$(CONFIG_BPF_SYSCALL) += precision.o
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 54dcfb3faa42..0df3b5630b0b 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -278,7 +278,7 @@ static void patch_list_adj_aux(struct bpf_prog *prog, struct bpf_insn_patch *p,
 		slot[i].seen = last->seen ?: i > p->self;
 		/* messages name the insn of the original program */
 		slot[i].orig_idx = last->orig_idx;
-		/* for may_goto in front of the insn, see bpf_insert_loop_guards() */
+		/* for may_goto before the insn, see bpf_insert_sites() */
 		slot[i].live_regs_before = last->live_regs_before;
 		slot[i].zext_dst = bpf_insn_def32(prog, &patch[i]) >= 0;
 		/*
@@ -569,10 +569,23 @@ int bpf_patch_list_commit(struct bpf_verifier_env *env)
 	return err;
 }
 
-/* How subprog @s leaves when it has to stop, see push_unwind_exit(). Returns the length. */
-static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn *buf)
+/* The insn that subprog @s leaves with when it has to stop: unwind_exit if it can do that */
+static struct bpf_insn unwind_exit_insn(struct bpf_verifier_env *env, int s)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[s];
+	struct bpf_insn insn = BPF_EXIT_INSN();
+
+	if (sub->bail_unwinds) {
+		insn.src_reg = BPF_UNWIND_EXIT;
+		sub->can_unwind = true;
+		env->prog->jit_required = 1;
+	}
+	return insn;
+}
+
+/* How subprog @s leaves when it has to stop, see unwind_frame(). Returns the length. */
+static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn *buf)
+{
 	int n = 0;
 
 	if (!env->bypass_spec_v1)
@@ -580,24 +593,82 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, s));
 	if (bpf_ret_reg_pair(env, s))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
-	buf[n] = BPF_EXIT_INSN();
-	if (sub->bail_unwinds) {
-		buf[n].src_reg = BPF_UNWIND_EXIT;
-		sub->can_unwind = true;
-		env->prog->jit_required = 1;
+	buf[n++] = unwind_exit_insn(env, s);
+	return n;
+}
+
+/*
+ * The landing pad of a site in subprog @s. The only exit of a pad is its last insn. Nothing in a
+ * pad is hardened against a cpu that mispredicts: only a program that is loaded with CAP_PERFMON
+ * gets one, see state_can_unwind().
+ * Returns the number of insns, BPF_PAD_MAX_INSNS + 1 at most.
+ */
+static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_plan *plan,
+		    struct bpf_insn *buf)
+{
+	int n = 0;
+
+	n += bpf_pad_insns(env, plan, s, buf + n);
+	buf[n++] = unwind_exit_insn(env, s);
+	return n;
+}
+
+/*
+ * The landing pads of the sites of subprog @s go after its last insn. Sites whose pads have the
+ * same insns share one. @new has room for a pad. Returns the insns in @pads and their number.
+ */
+static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *new,
+			struct bpf_insn **pads)
+{
+	int last = env->subprog_info[s + 1].start - 1, cnt = 0, i, n, pad, len;
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_insn *buf = *pads, *insn;
+	struct bpf_pad_plan *plan;
+
+	for (i = env->subprog_info[s].start; i <= last; i++) {
+		if (!aux[i].loop_guard || !aux[i].guard_unwinds)
+			continue;
+		/* no state got there in the pass: the empty plan will do */
+		if (!bpf_pad_plan_get(env, i, BPF_SITE_GUARD))
+			return -ENOMEM;
+		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			/* bpf_insert_recursion_checks() emits the pad of the check */
+			if (plan->kind == BPF_SITE_RECURSION)
+				continue;
+			n = emit_pad(env, s, plan, new);
+			for (pad = 0; pad < cnt; pad += len) {
+				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
+				     len++)
+					;
+				if (len == n && !memcmp(&buf[pad], new, n * sizeof(*buf)))
+					break;
+			}
+			plan->pad = pad;
+			if (pad < cnt)
+				continue;
+			insn = kvrealloc(buf, (cnt + n) * sizeof(*buf), BPF_VERIFIER_GFP);
+			if (!insn)
+				return -ENOMEM;
+			*pads = buf = insn;
+			memcpy(&buf[cnt], new, n * sizeof(*buf));
+			cnt += n;
+		}
 	}
-	return n + 1;
+	return cnt;
 }
 
 /*
- * Add may_goto in front of the insns that the main pass marked, see
- * check_loop_guard(). It verified the edge from the insn to where may_goto goes.
+ * Emit what the main pass decided about the sites: may_goto before the insns that it
+ * marked, see check_loop_guard(), and the landing pads. It verified the edge from the insn to
+ * where may_goto goes. What a pad does it did to the states that left the frame at the site, see
+ * unwind_frame().
  *
- *	may_goto to		or	may_goto leave		see push_unwind_exit()
+ *	may_goto to		or	may_goto pad
  *	insn				insn
  *					...
  *					last insn of the subprog
- *				leave:	r0 = 0
+ *				pad:	the releases
+ *					r0 = bpf_cancelled_retval()
  *					exit
  *
  * bpf_do_misc_fixups() keeps the address of the count of may_goto in a register that is
@@ -606,40 +677,59 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
  *  - The guard of a jump goes where the jump goes.
  *  - What is live where the guard at the head of a loop goes is live at the head,
  *    see bpf_head_guard_target().
- *  - On the way out of the subprog R0, and R2 of a pair, are set to 0.
+ *  - A landing pad reads no register.
  */
-int bpf_insert_loop_guards(struct bpf_verifier_env *env)
+int bpf_insert_sites(struct bpf_verifier_env *env)
 {
 	struct bpf_insn patch[2] = { BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, 0, 0, 0) };
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	struct bpf_insn leave[4], *insn;
+	struct bpf_insn *pads = NULL, *new, *insn;
+	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
-	int i, s, n, err;
+	int i, s, cnt, err = 0;
 
-	for (s = 0; s < env->subprog_cnt; s++) {
+	new = kvzalloc_objs(*new, BPF_PAD_MAX_INSNS + 1, BPF_VERIFIER_GFP);
+	if (!new)
+		return -ENOMEM;
+	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
-		for (i = sub->start, n = 0; i < sub[1].start; i++) {
+		cnt = collect_pads(env, s, new, &pads);
+		if (cnt < 0) {
+			err = cnt;
+			break;
+		}
+		/* a pad has no nospec barrier, see emit_pad() */
+		if (verifier_bug_if(cnt && !bpf_may_unwind(env), env,
+				    "func#%d has landing pads without CAP_PERFMON", s)) {
+			err = -EFAULT;
+			break;
+		}
+		for (i = sub->start; i < sub[1].start; i++) {
 			if (!aux[i].loop_guard)
 				continue;
 			/* A jump to itself is a back edge. It goes through may_goto too. */
 			patch[1] = env->prog->insnsi[i];
 			insn = bpf_patch_list_add(env, i, patch, 2);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			if (IS_ERR(insn)) {
+				err = PTR_ERR(insn);
+				goto out;
+			}
 			if (!aux[i].guard_unwinds) {
 				bpf_patch_list_jump(&env->patch_list, insn - 1, aux[i].guard_to, 0);
 				continue;
 			}
-			n = emit_unwind_exit(env, s, leave);
-			bpf_patch_list_jump(&env->patch_list, insn - 1, sub[1].start, n);
+			/* however far the pad is, see bpf_patch_list_jump() */
+			plan = bpf_pad_plan(&aux[i], BPF_SITE_GUARD);
+			bpf_patch_list_jump(&env->patch_list, insn - 1, sub[1].start,
+					    cnt - plan->pad);
 		}
-		if (!n)
-			continue;
-		err = bpf_patch_list_append(env, i - 1, leave, n);
-		if (err)
-			return err;
+		if (cnt)
+			err = bpf_patch_list_append(env, i - 1, pads, cnt);
 	}
-	return bpf_patch_list_commit(env);
+out:
+	kvfree(new);
+	kvfree(pads);
+	return err ?: bpf_patch_list_commit(env);
 }
 
 /*
@@ -781,6 +871,7 @@ void bpf_clear_insn_aux_data(struct bpf_verifier_env *env, int start, int len)
 		free_loop(aux_data[i].callback_loop);
 		free_loop(aux_data[i].recursion_loop);
 		aux_data[i].loop = aux_data[i].callback_loop = aux_data[i].recursion_loop = NULL;
+		bpf_pad_plans_free(&aux_data[i]);
 	}
 }
 
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
new file mode 100644
index 000000000000..26bba616ee50
--- /dev/null
+++ b/kernel/bpf/pads.c
@@ -0,0 +1,319 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Landing pads that the verifier generates.
+ *
+ * The kernel can cancel a BPF program: it ends the program before the program's own code returns. A
+ * SITE is an insn at which that can happen:
+ *   - a may_goto that the verifier adds, when the time of the program is up (BPF_SITE_GUARD)
+ *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
+ * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
+ * the site and leaves the frame. Here the loop gets a may_goto, which jumps to the pad when the
+ * time is up, and the program ends without reading '*p'. '+' marks what the verifier adds:
+ *
+ *	bpf_rcu_read_lock();				   call bpf_rcu_read_lock
+ *	do {						1: ...
+ *		p = bpf_map_lookup_elem(&map, &key);	   call bpf_map_lookup_elem
+ *	} while (!p);				   +	   may_goto pad
+ *	v = *p;						   if r0 == 0 goto 1b
+ *	bpf_rcu_read_unlock();				   ...
+ *	return v;					   exit
+ *						   + pad:  call bpf_rcu_read_unlock
+ *						   +	   r0 = 0; exit
+ *
+ * The verifier does not verify a landing pad, and no insn stands for it in the main pass:
+ *   1. In the main pass, a state that reaches a site is cancelled there. bpf_pad_visit() adds what
+ *      its frame holds to the record of the site (struct bpf_pad_plan). unwind_frame() in
+ *      verifier.c does to the state what the pad will do, and the state leaves its frame as at an
+ *      exit insn.
+ *   2. When a pass ends without an error, bpf_pads_settle() decides for each site whether one
+ *      landing pad serves all states that reached it. If none does, that is an error of
+ *      the pass, like an insn that the pass could not prove: a later pass that keeps more states
+ *      apart may not have it, and if it stays, the program is rejected.
+ *   3. After the main pass, bpf_insert_sites() in fixups.c emits the pads after the last insn of
+ *      their function, with the insns that bpf_pad_insns() makes from the record.
+ * A pad is a fixed list of calls, so it has to be right for every state at its site, also for a
+ * state that was pruned or joined on the way and never got there. It is, because a record uses only
+ * what the verifier compares before it lets one state stand for another: the numbers of sections,
+ * the references, and the registers and stack slots that are live at the site.
+ *
+ * A pad releases what its own frame holds and nothing of the callers. For RCU and preempt sections
+ * the record has a count. A frame that holds anything else is not cancelled.
+ */
+#include <linux/bpf.h>
+#include <linux/bpf_verifier.h>
+#include <linux/btf_ids.h>
+#include <linux/filter.h>
+
+#define verbose(env, fmt, args...) bpf_verifier_log_write(env, fmt, ##args)
+
+/* The kfuncs that release a resource, indexed by enum bpf_pad_class */
+BTF_ID_LIST(pad_kfuncs)
+BTF_ID(func, bpf_rcu_read_unlock)
+BTF_ID(func, bpf_preempt_enable)
+
+/* The insn of a pad that releases one resource of @class */
+static struct bpf_insn release_call(enum bpf_pad_class class)
+{
+	return BPF_CALL_KFUNC(0, pad_kfuncs[class]);
+}
+
+/*
+ * A pad is going to call what @insn calls, if the program can call that. The passes that follow the
+ * emission look for the descriptor of a kfunc, which the program gets here.
+ * Returns the reason of a conflict.
+ */
+static int get_release(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	u32 log_level = env->log.level;
+	struct bpf_call_arg_meta meta;
+	int err;
+
+	env->log.level = 0;
+	err = bpf_add_kfunc_call(env, insn->imm, insn->off);
+	err = err ?: bpf_fetch_kfunc_arg_meta(env, insn->imm, insn->off, &meta);
+	env->log.level = log_level;
+	if (err == -ENOMEM)
+		return err;
+	return err ? BPF_CONFLICT_NO_RELEASE : 0;
+}
+
+struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind)
+{
+	struct bpf_pad_plan *plan;
+
+	for (plan = aux->pad_plans; plan; plan = plan->next)
+		if (plan->kind == kind)
+			return plan;
+	return NULL;
+}
+
+/* Returns the record of the site, which is allocated empty if there is none, or NULL */
+struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
+				      enum bpf_site_kind kind)
+{
+	struct bpf_insn_aux_data *aux = &env->insn_aux_data[insn_idx];
+	struct bpf_pad_plan *plan = bpf_pad_plan(aux, kind);
+
+	if (plan)
+		return plan;
+	plan = kzalloc_obj(*plan, BPF_VERIFIER_GFP);
+	if (!plan)
+		return NULL;
+	plan->kind = kind;
+	plan->next = aux->pad_plans;
+	aux->pad_plans = plan;
+	return plan;
+}
+
+static void free_plans(struct bpf_pad_plan *plan)
+{
+	struct bpf_pad_plan *next;
+
+	for (; plan; plan = next) {
+		next = plan->next;
+		kfree(plan);
+	}
+}
+
+void bpf_pad_plans_free(struct bpf_insn_aux_data *aux)
+{
+	free_plans(aux->pad_plans);
+	aux->pad_plans = NULL;
+}
+
+/* A pass or a path-sensitive run begins */
+void bpf_pads_new_round(struct bpf_verifier_env *env)
+{
+	int i;
+
+	for (i = 0; i < env->prog->len; i++)
+		bpf_pad_plans_free(&env->insn_aux_data[i]);
+}
+
+/*
+ * The plans are what a pass found, like the fixups of the insns, and a pass that is kept can
+ * become the result when a later one has an error. So the plans move with the snapshot of the
+ * pass, see copy_snapshot(): to @plans, which has an entry per insn, if @save, else back from
+ * there. What was at the destination is freed, and the source has no plans after that.
+ */
+void bpf_pads_move(struct bpf_verifier_env *env, struct bpf_pad_plan **plans, bool save)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	int i;
+
+	for (i = 0; i < env->prog->len; i++, aux++) {
+		if (save) {
+			free_plans(plans[i]);
+			plans[i] = aux->pad_plans;
+			aux->pad_plans = NULL;
+		} else {
+			free_plans(aux->pad_plans);
+			aux->pad_plans = plans[i];
+			plans[i] = NULL;
+		}
+	}
+}
+
+/* The snapshot that has @plans of @cnt insns is freed */
+void bpf_pads_free_moved(struct bpf_pad_plan **plans, u32 cnt)
+{
+	u32 i;
+
+	for (i = 0; i < cnt; i++)
+		free_plans(plans[i]);
+}
+
+/* How many sections of @class the current frame of @st has entered and not left */
+static u32 frame_sections(const struct bpf_verifier_state *st, enum bpf_pad_class class)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+
+	if (class == BPF_PAD_RCU)
+		return st->active_rcu_locks - frame->entry_rcu_locks;
+	return st->active_preempt_locks - frame->entry_preempt_locks;
+}
+
+/*
+ * The current frame of @st is about to be cancelled at the site of @kind at @insn_idx. Add what it
+ * holds to the record of the site, also if it holds nothing. Returns the record, whose 'conflict'
+ * says why the pad cannot be generated, or an ERR_PTR().
+ *
+ * Sections: the pad leaves as many as the frame has entered. That is a number of calls in the
+ * code of the pad, so it has to be the same on all visits.
+ *
+ * Returns the plan. It tells whether there is a conflict.
+ */
+struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
+				   const struct bpf_verifier_state *st, int insn_idx,
+				   enum bpf_site_kind kind)
+{
+	struct bpf_pad_plan *plan;
+	u32 class, nr;
+
+	plan = bpf_pad_plan_get(env, insn_idx, kind);
+	if (!plan)
+		return ERR_PTR(-ENOMEM);
+	if (plan->conflict)
+		return plan;
+	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++) {
+		nr = frame_sections(st, class);
+		if (nr > BPF_PAD_MAX_SECTIONS)
+			plan->conflict = BPF_CONFLICT_TOO_MUCH;
+		else if (plan->visited && plan->sections[class] != nr)
+			plan->conflict = BPF_CONFLICT_SECTIONS_DIFFER;
+		plan->sections[class] = nr;
+	}
+	plan->visited = true;
+	return plan;
+}
+
+/*
+ * The insns of the landing pad of @plan, a site in @subprog, but for the last one, which leaves the
+ * frame. Returns their number, less than BPF_PAD_MAX_INSNS.
+ */
+int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
+		  struct bpf_insn *buf)
+{
+	int class, i, n = 0;
+
+	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
+		for (i = 0; i < plan->sections[class]; i++)
+			buf[n++] = release_call(class);
+	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, subprog));
+	if (bpf_ret_reg_pair(env, subprog))
+		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
+	return n;
+}
+
+/* All states have reached the site of @plan. Returns 0 or why its pad cannot be generated. */
+static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
+{
+	struct bpf_insn release;
+	int class, err = plan->conflict;
+
+	for (class = 0; !err && class < BPF_PAD_NR_SECTIONS; class++) {
+		release = release_call(class);
+		if (plan->sections[class])
+			err = get_release(env, &release);
+	}
+	return err;
+}
+
+/* Print what the pad of the site at insn @i releases, or why it cannot be generated */
+static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+{
+	static const char * const kind[] = {
+		[BPF_SITE_GUARD]		= "may_goto",
+		[BPF_SITE_RECURSION]		= "recursion check",
+	};
+	static const char * const why[] = {
+		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
+		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+		[BPF_CONFLICT_NO_RELEASE]	= "the program can call nothing that releases a resource",
+	};
+
+	verbose(env, "landing pad of %s at %d: ", kind[plan->kind], i);
+	if (plan->conflict)
+		verbose(env, "conflict: %s\n", why[plan->conflict]);
+	else
+		verbose(env, "rcu=%d preempt=%d\n", plan->sections[BPF_PAD_RCU],
+			plan->sections[BPF_PAD_PREEMPT]);
+}
+
+/* Log what the pad of the site of @plan at @insn_idx releases, or why it cannot be generated */
+void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan)
+{
+	print_plan(env, insn_idx, plan);
+}
+
+/*
+ * A pass that counts is over: all states have visited the plans. A state whose visit made a
+ * conflict was unproven at the site, see unwind_frame(). A conflict that shows only now is an
+ * error of the pass as well, and its site is an unproven insn for the next one, see
+ * bpf_find_unproven_after_pass().
+ */
+int bpf_pads_settle(struct bpf_verifier_env *env)
+{
+	struct bpf_pad_plan *plan;
+	int i, err;
+
+	for (i = 0; i < env->prog->len; i++) {
+		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
+			return -EINTR;
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
+			err = settle_plan(env, plan);
+			if (err < 0)
+				return err;
+			plan->conflict = err;
+			if (plan->conflict) {
+				print_plan(env, i, plan);
+				return -EINVAL;
+			}
+		}
+	}
+	return 0;
+}
+
+/* A site at the insn has no landing pad that serves all states, see bpf_pads_settle() */
+bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux)
+{
+	const struct bpf_pad_plan *plan;
+
+	for (plan = aux->pad_plans; plan; plan = plan->next)
+		if (plan->conflict)
+			return true;
+	return false;
+}
+
+/* The plans of the program */
+void bpf_pads_log(struct bpf_verifier_env *env)
+{
+	const struct bpf_pad_plan *plan;
+	int i;
+
+	if (!(env->log.level & BPF_LOG_LEVEL2))
+		return;
+	for (i = 0; i < env->prog->len; i++)
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
+			print_plan(env, i, plan);
+}
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index 225dabbd4e70..042ae3ddef92 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -668,7 +668,7 @@ static void note_unproven_after_pass(struct bpf_verifier_env *env, u32 idx)
 	suspect_loops_of_insn(env, idx);
 }
 
-/* check_after_pass() found an error. Which insns caused it? */
+/* check_after_pass() or bpf_pads_settle() found an error. Which insns caused it? */
 void bpf_find_unproven_after_pass(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
@@ -678,7 +678,7 @@ void bpf_find_unproven_after_pass(struct bpf_verifier_env *env)
 	for (i = 0; i < env->subprog_cnt; i++)
 		note_unproven_after_pass(env, env->subprog_info[i].deepest_insn);
 	for (i = 0; i < env->prog->len; i++, insn++, aux++) {
-		if (aux->pessimized) {
+		if (aux->pessimized || bpf_pads_conflict(aux)) {
 			note_unproven_after_pass(env, i);
 		} else if (aux->seen && (bpf_calls_function(env, i) || is_stack_arg_st(insn) ||
 					 is_stack_arg_stx(insn))) {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 72670bf3c129..d8c2d239867a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -198,6 +198,7 @@ struct bpf_verifier_stack_elem {
 	struct bpf_verifier_state st;
 	int insn_idx; /* -1: the state leaves its frame at 'prev_insn_idx', see unwind_frame() */
 	int prev_insn_idx;
+	enum bpf_site_kind site_kind; /* the kind of the site at 'prev_insn_idx' */
 	bool again;	/* see bpf_flow_deliver() */
 	struct bpf_verifier_stack_elem *next;
 };
@@ -21512,9 +21513,9 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 }
 
 /*
- * What @subprog returns when it is unwound, see push_unwind_exit(). No code of the program chooses
- * that value, so for the main program it is the one that refuses, drops or changes nothing. That
- * is 0, but:
+ * What @subprog returns when it is unwound, see unwind_frame(). No code of the program chooses that
+ * value, so for the main program it is the one that refuses, drops or changes nothing. That is 0,
+ * but:
  *
  *	tc					TC_ACT_SHOT, 0 is TC_ACT_OK
  *	lwt, flow dissector			BPF_DROP, 0 is BPF_OK
@@ -21567,6 +21568,30 @@ int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog)
 	return 0;
 }
 
+/*
+ * The kernel called the current frame of @st, or it is the main program of an extension or the
+ * exception callback. The program ends when this frame leaves.
+ */
+static bool frame_is_top(const struct bpf_verifier_state *st)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+
+	if (st->curframe)
+		return false;
+	return !frame->subprogno || frame->in_async_callback_fn ||
+	       frame->in_exception_callback_fn;
+}
+
+/* The current frame of @st holds resources that it acquired since its entry */
+static bool frame_holds_resources(const struct bpf_verifier_state *st)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+
+	return st->acquired_refs != frame->entry_refs ||
+	       st->active_rcu_locks != frame->entry_rcu_locks ||
+	       st->active_preempt_locks != frame->entry_preempt_locks;
+}
+
 /*
  * A loop or a recursion is out of budget in the current frame of @st. What the
  * program computed so far is not what it was meant to compute, so it's better
@@ -21575,7 +21600,8 @@ int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog)
  * hold, or the program is rejected.
  *
  * False when it cannot:
- * - There is no landing pad for what this frame took itself.
+ * - This frame acquired something itself, and there is no landing pad for that: the verifier
+ *   emits one for sections only.
  * - There is a call of the subprog that unwind_goto doesn't follow. That is every
  *   program that is compiled without unwinding.
  * - A helper that calls a callback doesn't expect it to unwind.
@@ -21594,17 +21620,14 @@ static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 	/* unwind_frame() needs an insn at which the state leaves the function. */
 	if (sub->exit_idx == U32_MAX)
 		return false;
-	if (st->acquired_refs != frame->entry_refs ||
-	    st->active_rcu_locks != frame->entry_rcu_locks ||
-	    st->active_preempt_locks != frame->entry_preempt_locks)
+	/* A landing pad has no nospec barrier, so only a loader with CAP_PERFMON gets one. */
+	if (!bpf_may_unwind(env))
+		return false;
+	if (st->acquired_refs != frame->entry_refs)
 		return false;
 	if (frame->in_callback_fn)
 		return false;
-	/* the kernel called it: either exit ends it */
-	if (!st->curframe && (!frame->subprogno || frame->in_async_callback_fn ||
-			      frame->in_exception_callback_fn))
-		return true;
-	return sub->bail_unwinds || or_exit;
+	return frame_is_top(st) || sub->bail_unwinds || or_exit;
 }
 
 /* May_goto at the head of a loop skips the body. Does it go to code that reads what is not set? */
@@ -21620,30 +21643,17 @@ static bool guard_reads_unset_reg(struct bpf_verifier_env *env,
 	return false;
 }
 
-/*
- * The current frame leaves with 0 in place of the result: with unwind_exit if the subprog
- * can do that, with exit otherwise. The insns are added when the main pass is over.
- * What the kernel called leaves with bpf_cancelled_retval().
- */
-static int push_unwind_exit(struct bpf_verifier_env *env)
+/* This insn is a site of @kind. Push a copy of the current state that leaves its frame here. */
+static int push_unwind_edge(struct bpf_verifier_env *env, enum bpf_site_kind kind)
 {
-	struct bpf_subprog_info *sub = &env->subprog_info[cur_func(env)->subprogno];
 	struct bpf_verifier_state *branch;
-	struct bpf_reg_state *regs;
 
 	if (env->cur_state->speculative)
 		return 0;
 	branch = push_stack(env, -1, env->insn_idx, false);
 	if (IS_ERR(branch))
 		return PTR_ERR(branch);
-	branch->unwound = sub->bail_unwinds;
-	regs = branch->frame[branch->curframe]->regs;
-	bpf_mark_reg_known_scalar(&regs[BPF_REG_0],
-				  bpf_cancelled_retval(env, cur_func(env)->subprogno));
-	if (bpf_ret_reg_pair(env, cur_func(env)->subprogno))
-		__mark_reg_const_zero(&regs[BPF_REG_2]);
-	bpf_equations_forget_xreg(env, branch, bpf_xreg(branch->curframe, BPF_REG_0));
-	bpf_equations_forget_xreg(env, branch, bpf_xreg(branch->curframe, BPF_REG_2));
+	env->head->site_kind = kind;
 	return 0;
 }
 
@@ -21720,7 +21730,7 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	if (aux->guard_no_unwind)
 		err = PTR_ERR_OR_ZERO(push_stack(env, aux->guard_to, env->insn_idx, false));
 	else
-		err = push_unwind_exit(env);
+		err = push_unwind_edge(env, BPF_SITE_GUARD);
 	/* more peeled trips can show that the edge is dead */
 	if (!err && env->head)
 		env->head->st.suspect_loops |= loop->suspect_bit;
@@ -21728,24 +21738,73 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 }
 
 /*
- * The current frame of @st is left at @insn_idx, where the program has no exit: the verifier
- * emits one after the main pass. @st->unwound tells which one. No insn stands for it in the
- * main pass. What an exit does to a state is done to @st here, and what is left of @st goes
- * where the frame returns to, through the worklist like every other state. @st is taken.
+ * The current frame is left at a site, and its landing pad releases what the frame acquired since
+ * its entry. Do to the current state what the calls of the pad do to it, with the functions that
+ * such a call of the program ends up in. The callers may have pointers that are good as long as a
+ * lock or a section is held.
  */
-static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx)
+static int release_frame_resources(struct bpf_verifier_env *env)
+{
+	struct bpf_verifier_state *st = env->cur_state;
+	struct bpf_func_state *frame = cur_func(env);
+
+	st->active_rcu_locks = frame->entry_rcu_locks;
+	st->active_preempt_locks = frame->entry_preempt_locks;
+	if (!in_rcu_cs(env))
+		invalidate_rcu_protected_refs(env);
+	return 0;
+}
+
+/*
+ * The current frame of @st is left at @insn_idx, a site of @kind. The program has no code for
+ * that: the verifier emits a landing pad after the main pass, see kernel/bpf/pads.c. No insn
+ * stands for it in the main pass. @st visits the plan of the site, which notes what the pad has to
+ * do. Then what the pad does to a state is done to @st: the releases, see
+ * release_frame_resources(), the value in place of the result, then unwind_exit if the subprog can
+ * do that, exit otherwise. What is left of @st goes where the frame returns to, through the
+ * worklist like every other state. @st is taken.
+ *
+ * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
+ * goes on, and a pass that keeps more apart may have no such state.
+ */
+static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
+			enum bpf_site_kind kind)
 {
 	struct bpf_func_state *frame = st->frame[st->curframe];
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err;
+	struct bpf_pad_plan *plan;
 	bool print_state;
 	u32 cnt;
 
+	env->cur_state = st;
+	env->insn_idx = insn_idx;
+	/* its suspects are those of a conflict that only bpf_pads_settle() finds */
+	env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
+	plan = bpf_pad_visit(env, st, insn_idx, kind);
+	err = PTR_ERR_OR_ZERO(plan);
+	if (err)
+		goto out;
+	if (plan->conflict) {
+		bpf_pad_log(env, insn_idx, plan);
+		err = -EINVAL;
+		goto unproven;
+	}
+
+	err = release_frame_resources(env);
+	if (err)
+		goto out;
+	bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0],
+				  bpf_cancelled_retval(env, frame->subprogno));
+	if (bpf_ret_reg_pair(env, frame->subprogno))
+		__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
+	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
+	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
+
+	st->unwound = env->subprog_info[frame->subprogno].bail_unwinds;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
-	env->cur_state = st;
-	env->insn_idx = insn_idx;
 	if (!st->curframe && st->instance_id) {
 		/*
 		 * The states that leave the function are compared as if they were at one exit, so
@@ -21765,9 +21824,11 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		err = bpf_flow_deliver(env, st, env->insn_idx, insn_idx, false);
 	else if (err == PROCESS_BPF_EXIT)
 		err = 0;
-	else if (err < 0 && st->frame[0])
-		/* the check of an exit failed for this state, see flow_apply_exit() */
+unproven:
+	/* The site is an unproven insn for @st, also if a check of the exit failed. */
+	if (err < 0 && st->frame[0])
 		err = min(bpf_flow_edge_unproven(env, st, insn_idx, err), 0);
+out:
 	env->cur_state = cur;
 	/* On an error env->insn_idx stays at the site, where the error is recorded. */
 	if (err >= 0)
@@ -21786,7 +21847,7 @@ static int flow_drain(struct bpf_verifier_env *env)
 		if (err)
 			;
 		else if (elem->insn_idx < 0)
-			err = unwind_frame(env, &elem->st, elem->prev_insn_idx);
+			err = unwind_frame(env, &elem->st, elem->prev_insn_idx, elem->site_kind);
 		else
 			err = bpf_flow_deliver(env, &elem->st, elem->insn_idx,
 					       elem->prev_insn_idx, elem->again);
@@ -21808,7 +21869,10 @@ static int check_recursion_guard(struct bpf_verifier_env *env)
 
 	if (!sub->recursive || env->insn_idx != sub->start)
 		return 0;
-	return push_unwind_exit(env);
+	/* It got here by a jump, which goes past the check: at its entry a frame holds nothing. */
+	if (frame_holds_resources(env->cur_state))
+		return 0;
+	return push_unwind_edge(env, BPF_SITE_RECURSION);
 }
 
 static bool is_error_of_state(struct bpf_verifier_env *env, int err)
@@ -23704,6 +23768,7 @@ struct bpf_snapshot {
 	struct bpf_env_per_pass env;
 	struct bpf_prog_aux aux;
 	struct bpf_insn_fixups *insns;
+	struct bpf_pad_plan **plans;	/* per insn, see bpf_pads_move() */
 	struct bpf_subprog_info *subprogs;
 	struct bpf_func_info_aux *funcs;
 	struct bpf_prog prog;
@@ -23735,6 +23800,7 @@ static void copy_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *sna
 	COPY_AUX(kprobe_write_ctx);
 	for (i = 0; i < env->prog->len; i++)
 		COPY(snapshot->insns[i], env->insn_aux_data[i].fixups);
+	bpf_pads_move(env, snapshot->plans, save);
 	for (i = 0, sub = env->subprog_info; i < env->subprog_cnt; i++, sub++) {
 		/* the sum over all passes */
 		snapshot->subprogs[i].insns_total = sub->insns_total;
@@ -23752,23 +23818,35 @@ static struct bpf_snapshot *save_snapshot(struct bpf_verifier_env *env,
 					  struct bpf_snapshot *snapshot)
 {
 	size_t insns = array_size(env->prog->len, sizeof(*snapshot->insns));
+	size_t plans = array_size(env->prog->len, sizeof(*snapshot->plans));
 	size_t subprogs = env->subprog_cnt * sizeof(*snapshot->subprogs);
 
 	if (!snapshot) {
-		snapshot = kvmalloc(sizeof(*snapshot) + insns + subprogs +
-				    env->prog->aux->func_info_cnt * sizeof(*snapshot->funcs),
+		snapshot = kvmalloc(size_add(sizeof(*snapshot) + subprogs +
+					     env->prog->aux->func_info_cnt *
+					     sizeof(*snapshot->funcs), size_add(insns, plans)),
 				    BPF_VERIFIER_GFP);
 		if (!snapshot)
 			return NULL;
-		env->mem += insns + subprogs;
+		env->mem += insns + plans + subprogs;
 		snapshot->insns = (void *)(snapshot + 1);
-		snapshot->subprogs = (void *)snapshot->insns + insns;
+		snapshot->plans = (void *)snapshot->insns + insns;
+		memset(snapshot->plans, 0, plans);
+		snapshot->subprogs = (void *)snapshot->plans + plans;
 		snapshot->funcs = (void *)snapshot->subprogs + subprogs;
 	}
 	copy_snapshot(env, snapshot, true);
 	return snapshot;
 }
 
+static void free_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *snapshot)
+{
+	if (!snapshot)
+		return;
+	bpf_pads_free_moved(snapshot->plans, env->prog->len);
+	kvfree(snapshot);
+}
+
 static void restore_snapshot(struct bpf_verifier_env *env, struct bpf_snapshot *snapshot)
 {
 	copy_snapshot(env, snapshot, false);
@@ -23839,6 +23917,7 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 	env->callx_edges = NULL;
 	env->callx_index = (struct bpf_index){};
 	bpf_flow_new_pass(env);
+	bpf_pads_new_round(env);
 	ret = do_check_main(env) ?: do_check_subprogs(env) ?: bpf_check_limits(env);
 	env->log.level = level;
 	env->pass_max_cost = U64_MAX;
@@ -23855,9 +23934,12 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	ret = check_funcs(env, initial);
 	if (ret || pass_needs_restart(env))
 		return ret;
-	ret = check_after_pass(env);
+	/* a state that never gets to a site makes no conflict there */
+	ret = check_after_pass(env) ?: bpf_pads_settle(env);
 	if (ret)
 		bpf_find_unproven_after_pass(env);
+	else
+		bpf_pads_log(env);
 	env->err = ret;
 	return ret;
 }
@@ -24018,7 +24100,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	initial = save_snapshot(env, NULL);
 	if (!initial || bpf_precision_init(env)) {
 		bpf_precision_free(env);
-		kvfree(initial);
+		free_snapshot(env, initial);
 		return -ENOMEM;
 	}
 	env->max_mem = min(env->max_mem, env->mem + BPF_PASS_MEM_BASE +
@@ -24068,7 +24150,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 		}
 		if (!ret || good_pass) {
 			/* The driver sees a pass without errors. It can refuse an insn. */
-			kvfree(good_pass);
+			free_snapshot(env, good_pass);
 			good_pass = NULL;
 			env->max_cost = max_cost;
 			env->replay = replayed = true;
@@ -24132,8 +24214,8 @@ static int do_check_all(struct bpf_verifier_env *env)
 	if (!err && env->sleepable_async_cb)
 		mark_sleepable_async_cb(env);
 	bpf_precision_free(env);
-	kvfree(initial);
-	kvfree(good_pass);
+	free_snapshot(env, initial);
+	free_snapshot(env, good_pass);
 	return err;
 }
 
@@ -26236,14 +26318,14 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret == 0 && bpf_prog_is_offloaded(env->prog->aux))
 		ret = bpf_prog_offload_finalize(env);
 
-	if (ret == 0)
-		ret = bpf_insert_loop_guards(env);
-
 skip_full_check:
 	/* instruction rewrites happen after this point */
 	if (ret == 0)
 		ret = bpf_remove_fastcall_spills_fills(env);
 
+	if (ret == 0)
+		ret = bpf_insert_sites(env);
+
 	if (ret == 0)
 		ret = bpf_optimize_bpf_loop(env);
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 2cf55613406d..aaef593976ec 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -132,13 +132,6 @@ __naked void exit_of_callback(void)
 SEC("tc")
 __description("barrier: on the way out of a loop that is out of budget")
 __success SPECULATES __success_unpriv
-#ifdef SPEC_V1
-__xlated_unpriv("r0 = 1")
-__xlated_unpriv("exit")
-__xlated_unpriv("nospec")
-__xlated_unpriv("r0 = 2")
-__xlated_unpriv("exit")
-#endif
 __naked void unwind_exit(void)
 {
 	ASM(START
@@ -168,25 +161,6 @@ __naked void in_front_of_guard(void)
 	"exit;");
 }
 
-/* The code after the loop needs the result of the jump: may_goto has to leave the program */
-SEC("tc")
-__description("barrier: a speculative state does not select the way of may_goto")
-__success SPECULATES __success_unpriv
-__naked void way_of_guard(void)
-{
-	ASM(START
-	"call bpf_rcu_read_lock;"
-	NEVER("1f")
-	"call bpf_rcu_read_unlock;"
-"1:	r1 = *(u64 *)(r6 + 8);"
-	"if r1 > 7 goto 1b;"
-	"r1 <<= 3;"
-	"r6 += r1;"
-	"r0 = *(u64 *)(r6 + 0);"
-	"r0 = 0;"
-	"exit;");
-}
-
 static __naked __noinline __used int recurse(void)
 {
 	ASM(START
@@ -815,24 +789,6 @@ __naked void far_fall(void)
 	"exit;");
 }
 
-SEC("tc")
-__description("barrier: on the far exit that is out of budget")
-__success __arch_x86_64 __caps_unpriv(CAP_BPF | CAP_NET_ADMIN) __success_unpriv
-#ifdef SPEC_V1
-__xlated_unpriv("16: gotol pc+32810")
-__xlated_unpriv("...")
-__xlated_unpriv("32827: nospec")
-#endif
-__naked void far_unwind_exit(void)
-{
-	ASM(START
-"1:	r1 = *(u64 *)(r6 + 8);"
-	"if r1 != 0 goto 1b;"
-	DIVS
-	"r0 = 1;"
-	"exit;");
-}
-
 /* the kfuncs have to be in BTF */
 void __kfunc_btf_root(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 4f38518de92a..3b75af1d1fbd 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -7,9 +7,10 @@
 /*
  * The verifier adds may_goto to a loop that it cannot count and a check of
  * the stack to a recursive subprog. What the program does when it is out of budget:
- * - it unwinds, when unwind_goto follows every call of the subprog and the subprog
- *   holds nothing of its own. The pads of the callers are verified.
+ * - it unwinds, when unwind_goto follows every call of the subprog. The pads of the callers are
+ *   verified.
  * - the main prog and an async callback end
+ * - what the frame holds takes a landing pad, which the verifier emits
  * - otherwise it leaves the loop, or returns 0 from the subprog
  *
  * It takes unwinding, per-cpu insns and timed may_goto in JIT. Some of the progs never end
@@ -95,30 +96,6 @@ __naked void loop_in_main_dead_exit(void)
 	);
 }
 
-SEC("socket")
-__description("budget: a loop in the main prog that holds something is left")
-__arch_x86_64
-__arch_arm64
-__success __retval(1)
-__naked void loop_in_main_rcu(void)
-{
-	asm volatile (
-		"r6 = %[zero] ll;"
-		"call %[bpf_rcu_read_lock];"
-	"1:"
-		"r1 = *(u64 *)(r6 + 0);"
-		"if r1 != 0 goto 1b;"
-		"call %[bpf_rcu_read_unlock];"
-		"r0 = 1;"
-		"exit;"
-		:
-		: __imm_addr(zero),
-		  __imm(bpf_rcu_read_lock),
-		  __imm(bpf_rcu_read_unlock)
-		: __clobber_all
-	);
-}
-
 /* 0 is not what this prog may return */
 SEC("cgroup/recvmsg4")
 __description("budget: a loop in the main prog that can only return 1 ends it with 1")
@@ -146,15 +123,21 @@ __naked void loop_in_main_retval(void)
 }
 
 /*
- * do { p = lookup(); } while (!p); return *p;
- * may_goto must not go where the loop goes when it's over: p may be NULL. Something is held, so
- * it cannot end the prog either: there is no way out.
+ * rcu_read_lock(); do { p = lookup(); } while (!p); v = *p; rcu_read_unlock(); return v;
+ * may_goto must not go where the loop goes when it's over: p may be NULL. It ends the prog, by way
+ * of a landing pad that leaves the RCU section.
  */
 SEC("socket")
-__description("budget: something is held and the code behind the loop counts on its exit")
+__description("budget: an RCU section is held and the code behind the loop counts on its exit")
 __arch_x86_64
 __arch_arm64
-__failure __msg("R0 invalid mem access 'map_value_or_null'")
+__success __retval(0)
+__xlated("...")
+__xlated("r0 = r6")
+__xlated("exit")
+__xlated("call kernel-function")
+__xlated("r0 = 0")
+__xlated("exit")
 __naked void exit_of_loop_checks_null_rcu(void)
 {
 	asm volatile (
@@ -285,7 +268,7 @@ __naked void pad_forgets(void)
 	);
 }
 
-/* There is no pad for what the subprog took itself */
+/* The verifier emits the pad for what the subprog took itself. It goes on to the pad of the caller. */
 __naked __noinline __used
 static unsigned long spins_locked(void)
 {
@@ -306,10 +289,10 @@ static unsigned long spins_locked(void)
 }
 
 SEC("socket")
-__description("budget: a loop in a subprog that holds something is left")
+__description("budget: a loop in a subprog leaves the section and unwinds to the pad of the prog")
 __arch_x86_64
 __arch_arm64
-__success __retval(7)
+__success __retval(42)
 __naked void loop_in_subprog_locked(void)
 {
 	asm volatile (
@@ -1552,8 +1535,8 @@ __naked void two_callers_two_passes(void)
 
 /*
  * if (x) lock(); do { p = lookup(); } while (!p); if (x) { unlock(); return 0; } return *p;
- * looks(0) holds nothing: may_goto unwinds. looks(1) cannot, so may_goto leaves the loop, in
- * looks(0) too, and p is NULL.
+ * looks(0) holds nothing at may_goto, looks(1) is in a section: the program counter does not tell
+ * the landing pad what to do.
  */
 __naked __noinline __used
 static unsigned long looks(unsigned long x)
@@ -1587,10 +1570,10 @@ static unsigned long looks(unsigned long x)
 }
 
 SEC("socket")
-__description("budget: a subprog finds out late that something is held")
+__description("budget: a subprog is in a section on some paths")
 __arch_x86_64
 __arch_arm64
-__failure __msg("R0 invalid mem access 'map_value_or_null'")
+__failure __msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
 __naked void unwinds_then_cannot(void)
 {
 	asm volatile (
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_latch.c b/tools/testing/selftests/bpf/progs/verifier_loop_latch.c
index e1281d00b431..967ba9c2a295 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_latch.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_latch.c
@@ -534,20 +534,6 @@ NO_COUNT("more: a back edge that doesn't test the flag")
 LOOP(more_back_edge, "w8 = 0;",
      MORE(UP_TO(2047), RND "if w0 == 3 goto 5f;") "goto 9f; 5: if w8 == 2048 goto 1b;")
 
-/* A nested loop can get may_goto. It goes where a jump of that loop goes, whatever the flag is. */
-NO_COUNT("more: the way out leads through a nested loop")
-LOOP(more_nested, "w8 = 0; call %[bpf_rcu_read_lock];",
-     "w8 += 1; w9 = 0; if w8 > 2047 goto 2f; w9 = 1;"
-     "2: if w9 == 5 goto 4f; if w9 != 0 goto 3f; if w9 == 0 goto 8f; 3: goto 2b;"
-     "4: if w8 <= w7 goto 1b; 8: call %[bpf_rcu_read_unlock];")
-
-/* May_goto at the head of the first loop goes to 7 with w9 = 1. The program gets there with 0. */
-NO_COUNT("more: a flag that is a constant without may_goto")
-LOOP(more_stale, "call %[bpf_rcu_read_lock];" RND "w4 = w0; w8 = 0; w9 = 0;"
-     "5: if w4 == 0 goto 6f; w9 = 0; if w4 == 1 goto 7f; w9 = 1; goto 5b; 6: w9 = 1; goto 5b; 7:",
-     "w5 = w9; w8 += 1; if w8 > 2047 goto 2f; w5 = 1;"
-     "2: if w8 > w7 goto 8f; if w5 != 0 goto 1b; 8: call %[bpf_rcu_read_unlock];")
-
 NO_COUNT("a flag, another way to the jump that counts")
 LOOP(flag_two_ways, "w8 = -2048;",
      "w8 += 1; w2 = 0; if r7 != 0 goto 3f; w2 = 1; 3: if w8 == 0 goto 2f; w2 = 0; 2: if w2 != 1 goto 1b;")
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 8d42c250d24e..8938135698b4 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1829,9 +1829,11 @@ __naked void spilled_iv_is_no_guess(void)
 }
 
 /*
- * With @bound 7 no execution disables preemption. The joined state does, and then may_goto of
- * the loop at 3 cannot return 0. It goes to the load, with r0 = NULL.
- * With @bound 8 an execution with r6 == 8 disables preemption, so the error is real.
+ * With @bound 7 no execution disables preemption. The joined state does, and then the landing
+ * pad of may_goto of the loop at 3 has two numbers of sections to leave: a conflict. A pass
+ * that keeps r6 apart has none.
+ * With @bound 8 an execution with r6 == 8 disables preemption, once for each trip of the loop
+ * at 2, so the conflict is real.
  */
 #define GUARD_OF_THE_JOIN(bound)					\
 	asm volatile (							\
@@ -1867,7 +1869,7 @@ __naked void spilled_iv_is_no_guess(void)
 	:: OPS, __imm(bpf_preempt_disable) : __clobber_all)
 
 SEC("tc")
-__description("failing_path: a joined state selects the target of may_goto")
+__description("failing_path: a joined state is in a section at may_goto")
 __success
 __naked void guess_takes_target_of_join(void)
 {
@@ -1875,17 +1877,19 @@ __naked void guess_takes_target_of_join(void)
 }
 
 SEC("tc")
-__description("failing_path: a real state selects the target of may_goto")
-__failure __msg("R0 invalid mem access 'map_value_or_null'") __msg("this path has a guess")
+__description("failing_path: a real state is in a section at may_goto")
+__failure
+__msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
+__not_msg("this path has a guess")
 __naked void guess_takes_real_target(void)
 {
 	GUARD_OF_THE_JOIN(8);
 }
 
 SEC("tc")
-__description("failing_path: level 2 marks a path with a guess")
-__failure __log_level(2) __msg("path-sensitive run after pass 0")
-__msg("this path has a guess") __msg("pass 1")
+__description("failing_path: level 2 has the path-sensitive run and the next pass")
+__failure __log_level(2) __msg("path-sensitive run after pass 0") __msg("pass 1")
+__msg("landing pad of may_goto at {{[0-9]+}}: conflict: the number of sections differs")
 __naked void guess_in_level_2(void)
 {
 	GUARD_OF_THE_JOIN(8);
-- 
2.53.1-Meta

