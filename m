Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100116;
	b=FdTB3XUGn8+yPWKTySQ6XlkNXj4Tfpw+upKU2IWpiJFZOAkGzIY7AM6QXtDxqmfRSE4F
	 Htv/D+BGA5GQbWbMeX307z5Lr1e+WCQSriP6nl6AyJuhUZO71RKHWJ6lRBDNiFhqzIBdm
	 aJsmfYDc9dEqau4wmt9zd7F8YL8I9aG3CkBl3GdcNbzl1p9zU7FL8fQuxeQpedUkNUloA
	 ELRz7KO45vTsK+OfK26TZYsnalmvID7xDbnWFUf9wEdpU3jpCJIj7u3ouXV8X6BSPm+4N
	 cH+UnSCgE8AKdaj33ARmT3+B/oibC1RsmTs1dTbTkOUsViVBRV1S6pcKVVM66dU+Afw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=EZ+cWJAUElBmIo36WJrcIO8w4p6LiNjUaF1CUl4fXP8=;
	b=T/QdWb1JOuVSf0V+Vzt9TZHCB2+CE3RjjyUQHlwLzBA3MimijDNTwcZ/Acnby6sDOI7O
	 F4OiYq8ZIQv4kSBN9L4VonGmrUf1t/30bWoRTjAUblk0Vp9eIdzse8Knv3nmPjgpQUezZ
	 oQM4tsffRCDAZ3X1kuguw3Qje9B32SickOAa/LogmY3fLukItI20zkbWca2Mm9rcf/DdU
	 ImMiazR+WTy0ZaDV6j1GWRxoM9wflt7mn1bPZWgN342MwaA/ktU8oC2Y5xS74pc89UXzy
	 nkbheeuvJihfM8C/DXVZSoIuh9jbRXD6ByWGbEGIGXBHMldGPgOylblTaEc67M2r9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixySa3wm;
	arc=none smtp.remote-ip=209.85.161.66
Received: from mail-oo1-f66.google.com (mail-oo1-f66.google.com [209.85.161.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475D7606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixySa3wm
Received: by mail-oo1-f66.google.com with SMTP id 006d021491bc7-71ad2c6491fso6295405eaf.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100114; x=1796704914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZ+cWJAUElBmIo36WJrcIO8w4p6LiNjUaF1CUl4fXP8=;
        b=ixySa3wmAyzHbWJTBcNh3pa6JuIFDf9QKJzmr7vWU199DnBHt+JBj4hCtKBULv/XkM
         1F7kg5/DI3pLiKxCOsXYwYGB75Pe6m3B56VMogDKIHs0OMDjzPjXoi91CfUL6y2xGk6r
         eP0IIMIB45fMSazCCZV+jafhGV23VnkucztNfE2rXTHwiR+n6m043vHuDGyc7wZjmTDp
         HCvQRiIeTjxzuDP+D6amSbws0/OOt/QQ+FkzH9PoMAWxC7nA72DgO0UBQNEqW+Pig2Pv
         uimsmLB4Z7UqDsQWNCrG61VyCTKqQtWKopCPCsBmeo0xV4WZC47tnygwM5bY/6QHKmRp
         LJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100114; x=1796704914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZ+cWJAUElBmIo36WJrcIO8w4p6LiNjUaF1CUl4fXP8=;
        b=h5ljdQntKcluwkLVX0tDEPAc/Upj6AILM64R4CqkH1c+WN+Q+bAd6anrh99MicqH4r
         hGXgwGM1DE3gzWk/0hVi/P/muKKZEk99DxjDOvDHUXcT67HeDbYtjL8gGhxQ88z7NoAI
         VkLKw5n8TVFF+oZ2wuMeP0m9QIOcmcLoNkgpS5rfx+j/Nr0ng0QiCFjhLXve26st/+J+
         MM3f/BmIywO5MRQIRc21QHdzBoGvqTlCpBY02QM2hqcS7n3EWVqy3U51X0g39jkoGC/N
         /JXSv5LIa/+vjGsQdtV41SHW7Bc17Z0NTcSZQ77zVzWeuJrIOsnJQya8HkjLb0zH2VrS
         xNzQ==
X-Gm-Message-State: APuU4Z8WzL0gOPXrjpWXs31DY5ZzHMZ6zw4gP//5abVqc86nFxaVFb+E
	TITdyIay0Rlx26laqbRoHWuUpvtZIJNbaQglvOe4KjZxxm8Jc1GghLplnFmYhWEvx5Q=
X-Gm-Gg: AZFdTZcfl/l8S++rVfBU3Kks2aJSn1kVq9hXAL3r/4pUIYI/Vyto9Nf3B2rvEKa8g+8
	xsnEfF395jbX1yuERoK7jbIlKO3/hFFnY24gE4H7LXfsCyRHItx66QDf+zyQMtDLCDU4Qedjiea
	iczqcsWuR+nm2ESCh7dD/K0aUj+UbOJTVTacUCIVZTyO60gpJJb2t5GWzmxvDKOpnsGTMgUwOPD
	OAg1E38nKTyVRBi313DEC1lphLZhAG2vufqSISFmjvCaikQYzfXIKrq8+NwD6D7OZ4ZnwNnIStn
	yx9zKc/K7qIFjs0TYLNz2KI0bumYZwkjBMYfiLusLgAfmEuXcIYXWV/KF/IXvASeMflpU4oI65k
	lbE/V29keAu/QMdG9uYHouBCM9ZX1iMCJv9fI3ltcT/9G2Lp/cjznfwQPABSpEC5EVdGjh/hJwu
	wxa6rLeWXiQrnZSDDz3css7lpZ+BZK5NJWKKbiHs+LDOU7rYFwVuKVfvVohu9kp1JERT2yrwVu8
	ZUxUh/mIVDS7qidkohUIF7xqiw6H2pEhmODM1Ym8BPsZvvpQPk9gUxb8FB3l0bOA/7CHmwKkjXx
	16qY1C9LJvxAy0GYVNQAUrTITCB7ij2aNEunrWNYwr44rKBTzxuChgOcbBmyFiA2I26hpCE+C2U
	eNXWxaYhPK5otUdj23xeuaAnMKlEiqSFet1FnlxbqB5VjsFOZ8gGDBOmeEhc=
X-Received: by 2002:a05:6820:1606:b0:707:9883:96f1 with SMTP id 006d021491bc7-71b327c5e50mr25258919eaf.60.1796100113032;
        Mon, 30 Nov 2026 20:41:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdbb4fsm29274784fac.5.2026.11.30.20.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:51 -0800 (PST)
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
Subject: [PATCH bpf-next v1 36/73] bpf: Cancel a program at a fault in arena
Date: Tue,  1 Dec 2026 05:39:03 +0100
Message-ID: <85a0e0f6e6efc12be58fd3a7765d8ff07ef58731.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=61757; h=from:subject:message-id; bh=Prk7JJoqcZX9ifsHj67Oo1QH5kp5UnWtihnJiuyl5Ec=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb76X/n/f5nV3lnnExCnOKJEt3S19oJHPLzONU1zWZYXr hI8dpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmEggK8M/62sfVO+YJc+Mem3CXWuuNo U7zefalS7uXWYSkpuymhRtGf5nFB8VjLjrIPxinwEj/4pDDZp/HZWyOgsNp/BdarhUMoUTAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a program that faults in an access to arena continues. The fault
is reported to the stream of the program, a load reads 0, and the program
then uses a value that it never read. sched_ext schedulers keep the first
pages of their arena unmapped so that a NULL pointer faults, and an LSM
program may decide from the value.

Cancel the program there, like one whose loop is out of time. Make an
access to arena a site: the verifier adds unwind_goto after it, as after a
call, and the fault handlers of x86-64 and arm64 go to the landing pad.
'+' marks what the verifier adds:

    t = bpf_task_from_pid(pid);              r6 = r0
    v = node->val;      /* no page */        r1 = *(u64 *)(r7 + 8)
    bpf_task_release(t);              +      unwind_goto pad
                                             ...
                                      + pad: r1 = r6
                                      +      call bpf_task_release
                                      +      r0 = 0; exit

A load, a store and an atomic insn through a pointer to arena are sites,
and so is an access to a stack in arena. The landing pad is generated for
the state before the insn, because the fault comes before the insn writes
anything.

No program is rejected because the verifier cannot generate a landing pad
for an access. Such an access is skipped when it faults, as today:

    at the access                                     a fault
    the frame holds nothing, or one landing pad
      serves all states that reach the access         cancels the program
    the verifier cannot generate a landing pad        is skipped
    a frame that cannot be cancelled reaches it       is skipped
    the JIT is not that of x86-64 or arm64            is skipped

A site that can be skipped gets no hidden slots, because they are stores
on the normal path. A call above such accesses is a site too. If the
verifier cannot generate its landing pad and the functions below the call
are cancelled at accesses to arena only, the program loads and those
accesses are skipped. If one of them can also be cancelled at a site that
cannot be skipped, like a may_goto of the verifier, the missing landing
pad is an error as before, see bpf_pad_must_unwind().

What changes for programs that load today:

 - A program ends at its first fault for which it has a landing pad, with
   the value of its program type.
 - Only fentry can attach to a subprog that can unwind. In a program with
   an arena that is most subprogs now.
 - A program with an unwind_goto of its own after a call can be rejected.
   A fault below the call now arrives at the program's landing pad, which
   has to release what the caller holds. A Rust build of scx_cosmos, not
   in the tree, is rejected that way with "Unreleased reference".

Where no state holds anything at an access, check_arena_site() records
nothing per state, and the access gets a landing pad that releases
nothing. unwind_frame() looks the record of the site up for
release_frame_resources(), which accepts that there is none. One cancelled
copy of the state serves a stretch of insns without a call or a store to
the stack of a caller, because only those change what the caller gets.

A frame that has left a section of its caller is brought back to the
sections of its call at a fault too. The head comment of pads.c shows it
with grow(), which drops the lock of its caller, faults in arena and takes
the lock again in its landing pad.

The verifier repeats a pass when a state reaches an access with something
held after others passed it with nothing held. The landing pad has to test
a pointer that is NULL on the earlier paths, so the repeated pass records
every state. If what is held is not a pointer, no test can tell, and the
access is skipped. A pass is also repeated after skip_faults() marked the
functions below a call, so that their accesses are skipped from the start.

After an access nothing warns when the exception table entry of unwind_goto
is missing: the fault is skipped. So add bpf_check_unwind_gotos(), which
checks the final insns. Every unwind_goto has to follow a call or an access
to arena, and every call or access that got one has to have it still. A
failure is a verifier bug and fails the load.

Tests that look at what a skipped access leaves put the access into nine
RCU sections, see arena_skipped.h. A landing pad leaves at most eight.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  26 ++-
 kernel/bpf/fixups.c                           |  87 ++++++-
 kernel/bpf/join.c                             |   6 +
 kernel/bpf/pads.c                             | 141 ++++++++++--
 kernel/bpf/precision.c                        |   2 +-
 kernel/bpf/verifier.c                         | 214 +++++++++++++++---
 .../testing/selftests/bpf/prog_tests/stream.c |   3 +-
 .../selftests/bpf/progs/arena_atomics.c       |   3 +
 .../selftests/bpf/progs/arena_skipped.h       |  11 +
 .../selftests/bpf/progs/jit_insns_arena.c     |  20 +-
 .../bpf/progs/pro_epilogue_arena_stack.c      |   2 +
 tools/testing/selftests/bpf/progs/stream.c    |  14 +-
 .../selftests/bpf/progs/verifier_arena.c      |  35 +--
 .../bpf/progs/verifier_arena_large.c          |  17 +-
 .../bpf/progs/verifier_arena_stack.c          |   3 +
 .../selftests/bpf/progs/verifier_ldsx.c       |  12 +-
 .../selftests/bpf/progs/verifier_zext.c       |   1 +
 17 files changed, 495 insertions(+), 102 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/arena_skipped.h

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f03ecb8fe288..0b3e9dcd6aef 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -455,6 +455,7 @@ enum bpf_site_kind {
 	BPF_SITE_RECURSION,	/* the stack check at the first insn of a recursive subprog */
 	/* a call without unwind_goto whose callee left with unwind_exit */
 	BPF_SITE_CALL,
+	BPF_SITE_FAULT,		/* an access to arena that faults */
 };
 
 /* The classes of resources that a landing pad releases */
@@ -479,6 +480,7 @@ enum bpf_pad_conflict {
 	BPF_NO_CONFLICT,
 	BPF_CONFLICT_SECTIONS_DIFFER,
 	BPF_CONFLICT_TOO_MUCH,
+	BPF_CONFLICT_SLOTS_FULL,	/* the function has more hidden slots than a pad releases */
 	BPF_CONFLICT_NO_RELEASE,
 	BPF_CONFLICT_NOT_ALWAYS_HELD,
 	BPF_CONFLICT_NO_PLACE,
@@ -762,6 +764,11 @@ struct bpf_func_state {
 	struct bpf_pad_arg call_args[MAX_BPF_FUNC_REG_ARGS];
 	);
 	bool no_stack_arg_load;
+	/*
+	 * A copy of the state was cancelled at an access to arena, and the frame has made no call
+	 * and no store to the stack of a caller since, see check_arena_site()
+	 */
+	bool fault_edge;
 	/*
 	 * Per argument register: 1 + the index in refs[] of a reference of the caller that the
 	 * call can hand over, see bpf_pad_handed_ref(). 0 if none. Not compared between states.
@@ -1278,12 +1285,17 @@ struct bpf_insn_aux_data {
 	u64 non_stack_access:1; /* instruction can access non-stack memory */
 	/* a subprog returned here without a pointer to release, and its R0 may not be 0 */
 	u64 call_brings_nothing:1;
+	/* An access to arena, see check_arena_site() */
+	u64 fault_skips:1; /* a fault is skipped: no pad, or the frame cannot be cancelled */
+	u64 fault_empty:1; /* in this pass a state that holds nothing passed without a record */
+	u64 unwind_goto_follows:1; /* the verifier added an unwind_goto after the insn */
 	);
 
 	/* what one pass gives to the next pass, see bpf_flow_new_pass() */
 	u32 non_speculative_first:1; /* speculative states end here, their fixups did not fit */
 	u32 acquires:1; /* a reference or a lock */
 	u32 releases:1;
+	u32 fault_full:1; /* an access to arena: its plan records every state */
 
 	/* below flags are initialized once */
 	u32 bb_end:1; /* last instruction of a basic block */
@@ -1509,11 +1521,18 @@ struct bpf_subprog_info {
 	 * if a helper without an unwind label calls it, see subprog_cannot_unwind().
 	 */
 	bool bail_unwinds: 1;
+	/* bail_unwinds as it was before the first pass, see check_funcs() */
+	bool bail_unwinds_at_first: 1;
 	/*
 	 * It has an unwind_exit, or a state left it with unwind_exit in this pass, or is expected
 	 * to, see mark_unwind_above(). For a global subprog the bit goes to the next pass.
 	 */
 	bool did_unwind: 1;
+	/*
+	 * It did so at a site with no other way out, see bpf_pads_must_unwind(). A fault in arena
+	 * has one: the access is skipped.
+	 */
+	bool must_unwind: 1;
 	/* it did so at a site that the program keeps for sure, see site_is_certain() */
 	bool unwinds_for_sure: 1;
 	/* scratch of bpf_pads_note_causes(): its insns are searched for causes of the error */
@@ -1728,6 +1747,7 @@ struct bpf_verifier_env {
 	 */
 	bool ref_conflict;
 	bool handed_back;		/* what was handed over was taken back, see try_more() */
+	bool pass_again;		/* the pass is repeated, see pass_needs_restart() */
 	bool fallthrough_first;		/* see find_failing_path() */
 	bool run_has_guess;		/* see run_path_sensitive() */
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
@@ -1753,6 +1773,7 @@ struct bpf_verifier_env {
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
+	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
 	bool pad_releases;		/* see release_frame_resources() */
 	bool calls_joined;		/* see flow_may_add_instance() */
 	bool extra_values;		/* a state can have constants that no run has */
@@ -2269,9 +2290,11 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux);
 void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan);
 void bpf_pad_log_handed_over(struct bpf_verifier_env *env, int subprog, u8 args);
+bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
+void bpf_pads_must_unwind(struct bpf_verifier_env *env);
 void bpf_pads_mark_used(struct bpf_verifier_env *env);
 int bpf_pads_settle(struct bpf_verifier_env *env);
-bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
+bool bpf_pads_conflict(struct bpf_verifier_env *env, const struct bpf_insn_aux_data *aux);
 void bpf_pads_note_causes(struct bpf_verifier_env *env);
 bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
 int bpf_hidden_slots_fit(struct bpf_verifier_env *env);
@@ -2897,6 +2920,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env);
 int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env, const union bpf_attr *attr);
 int bpf_convert_ctx_accesses(struct bpf_verifier_env *env);
 int bpf_jit_subprogs(struct bpf_verifier_env *env);
+int bpf_check_unwind_gotos(struct bpf_verifier_env *env);
 int bpf_fixup_call_args(struct bpf_verifier_env *env);
 int bpf_do_misc_fixups(struct bpf_verifier_env *env);
 int bpf_insn_def32(struct bpf_prog *prog, struct bpf_insn *insn);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 89a6bd52ef35..8e007e4fad99 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -633,6 +633,9 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 		bpf_pad_for_each_callee(plan, s)
 			if (env->subprog_info[s].can_unwind)
 				return true;
+		return false;
+	case BPF_SITE_FAULT:
+		return !env->insn_aux_data[i].fault_skips;
 	}
 	return false;
 }
@@ -658,7 +661,8 @@ void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
 			if (sub->can_unwind || !sub->bail_unwinds)
 				continue;
 			for (i = sub->start; i < sub[1].start && !sub->can_unwind; i++) {
-				sub->can_unwind = aux[i].loop_guard;
+				sub->can_unwind = aux[i].loop_guard ||
+						  (aux[i].fault_empty && !aux[i].fault_skips);
 				for (plan = aux[i].pad_plans; plan; plan = plan->next)
 					sub->can_unwind |= bpf_site_is_used(env, i, plan);
 			}
@@ -704,6 +708,9 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	for (i = env->subprog_info[s].start; i <= last; i++) {
 		if (aux[i].loop_guard && !unvisited_plan(env, i, BPF_SITE_GUARD))
 			return -ENOMEM;
+		/* nothing is held there: the same */
+		if (aux[i].fault_empty && !unvisited_plan(env, i, BPF_SITE_FAULT))
+			return -ENOMEM;
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
 			if (!plan_has_pad(env, i, plan))
 				continue;
@@ -733,9 +740,20 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	return cnt;
 }
 
+/* The plan of insn @i if it is a site that has unwind_goto after it: a call, an access to arena */
+static const struct bpf_pad_plan *unwind_goto_plan(struct bpf_verifier_env *env, int i)
+{
+	const struct bpf_insn_aux_data *aux = &env->insn_aux_data[i];
+	const struct bpf_pad_plan *plan;
+
+	plan = bpf_pad_plan(aux, BPF_SITE_CALL) ?: bpf_pad_plan(aux, BPF_SITE_FAULT);
+	return plan && bpf_site_is_used(env, i, plan) ? plan : NULL;
+}
+
 /*
- * Add unwind_goto after the calls that are sites, see check_unwound_arrival(). Nothing stands
- * between a call and its unwind_goto, and jumps to the insn that follows the call go past it.
+ * Add unwind_goto after the calls that are sites, see check_unwound_arrival(), and after the
+ * accesses to arena that are, see check_arena_site(). Nothing stands between such an insn and its
+ * unwind_goto, and jumps to the insn that follows it go past unwind_goto.
  * The pads are in the program: a call that has may_goto before it would need two jumps of one
  * patch, see bpf_patch_list_jump(). @added: how many insns the pads after each subprog have.
  *
@@ -745,7 +763,6 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 {
 	struct bpf_insn unwind_goto = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);
-	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_patch_list *pl = &env->patch_list;
 	const struct bpf_subprog_info *sub;
 	const struct bpf_pad_plan *plan;
@@ -755,13 +772,15 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
 		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++) {
-			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
-			if (!plan || !bpf_site_is_used(env, i, plan))
+			plan = unwind_goto_plan(env, i);
+			if (!plan)
 				continue;
-			/* the insn that follows the call may be dead code, what is appended is not */
+			/* what is appended to the site is not dead code, the next insn may be */
 			err = bpf_patch_list_append(env, i, &unwind_goto, 1);
 			if (err)
 				return err;
+			/* for bpf_check_unwind_gotos() */
+			env->insn_aux_data[i].unwind_goto_follows = true;
 			p = &pl->patches[pl->cnt - 1];
 			bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
 					    sub[1].start - added[s] + plan->pad, 0);
@@ -831,9 +850,9 @@ static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf
 
 /*
  * Emit what the main pass decided about the sites: may_goto before the insns that it
- * marked, see check_loop_guard(), unwind_goto after calls, the landing pads, and the stores to the
- * hidden slots that the pads read. What a pad does it did to the states that left the frame at the
- * site, see unwind_frame().
+ * marked, see check_loop_guard(), unwind_goto after calls and after accesses to arena, the landing
+ * pads, and the stores to the hidden slots that the pads read. What a pad does it did to the states
+ * that left the frame at the site, see unwind_frame().
  *
  *	may_goto pad		before an insn of a loop, see check_loop_guard(). A may_goto
  *	insn			of the program that is a site jumps to its pad too.
@@ -2266,6 +2285,54 @@ int bpf_jit_subprogs(struct bpf_verifier_env *env)
 	return err;
 }
 
+/* Is @insn a load, a store or an atomic insn in arena? The native code of these can fault. */
+static bool is_arena_access(const struct bpf_insn *insn)
+{
+	u8 class = BPF_CLASS(insn->code), mode = BPF_MODE(insn->code);
+
+	if (class == BPF_LDX)
+		return mode == BPF_PROBE_MEM32 || mode == BPF_PROBE_MEM32SX;
+	if (class == BPF_ST)
+		return mode == BPF_PROBE_MEM32;
+	return class == BPF_STX && (mode == BPF_PROBE_MEM32 || mode == BPF_PROBE_ATOMIC);
+}
+
+/* A call or an access to arena: the exception table can have an entry for the end of the insn */
+static bool can_have_unwind_goto(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_JMP | BPF_CALL) || bpf_is_callx(insn) || is_arena_access(insn);
+}
+
+/*
+ * unwind_goto is no code. It is an entry of the exception table, which a JIT keys at the end of
+ * the insn in front: a call, or an access to arena. No pass may put anything between the two.
+ * After a call that would be a lost unwind_exit, which bpf_unwind_target() warns about when it
+ * happens. After an access nothing would tell: a fault finds no entry, see
+ * bpf_fault_unwind_target(), and the access is skipped as if no pad had been planned for it.
+ * So look at the insns once they are final, from both sides: unwind_goto has such an insn in
+ * front, and such an insn that the verifier gave unwind_goto still has it behind. An insn that a
+ * pass has replaced by other code is no site any more: the inlined bpf_loop() has unwind_goto of
+ * its own, see inline_bpf_loop().
+ */
+int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn *insn = env->prog->insnsi;
+	int i, len = env->prog->len;
+
+	for (i = 0; i < len; i++, insn++) {
+		if (bpf_is_unwind_goto(insn) &&
+		    verifier_bug_if(!i || !can_have_unwind_goto(insn - 1), env,
+				    "unwind_goto at insn %d follows no call and no access to arena",
+				    i))
+			return -EFAULT;
+		if (env->insn_aux_data[i].unwind_goto_follows && can_have_unwind_goto(insn) &&
+		    verifier_bug_if(i + 1 == len || !bpf_is_unwind_goto(insn + 1), env,
+				    "insn %d has lost its unwind_goto", i))
+			return -EFAULT;
+	}
+	return 0;
+}
+
 int bpf_fixup_call_args(struct bpf_verifier_env *env)
 {
 #ifndef CONFIG_BPF_JIT_ALWAYS_ON
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index d07019e9e764..0d88c3477652 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -248,6 +248,12 @@ int bpf_states_join(struct bpf_verifier_env *env, struct bpf_verifier_state *dst
 			  env->insn_aux_data[bpf_frame_insn_idx(dst, j.fr)].live_regs_before);
 	bpf_equations_post_join(env, dst, src);
 	dst->max_held_cnt = max(dst->max_held_cnt, src->max_held_cnt);
+	/*
+	 * The joined state has frames of callers that no cancelled copy had, so the next access to
+	 * arena cancels a copy of it again, see check_arena_site().
+	 */
+	dst->frame[dst->curframe]->fault_edge &= src->frame[src->curframe]->fault_edge &&
+						 !dst->curframe;
 	/* no equation is found over a limit */
 	if (env->test_reg_invariants && !bpf_state_subsumes(env, dst, src) &&
 	    verifier_bug_if(!bpf_check_limits(env), env, "join at %d", dst->insn_idx))
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 60de6a42c756..c213e68ff8cb 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -6,6 +6,7 @@
  * SITE is an insn at which that can happen:
  *   - a may_goto that the verifier adds, when the time of the program is up (BPF_SITE_GUARD)
  *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
+ *   - an access to arena that faults (BPF_SITE_FAULT)
  *   - a call whose callee was cancelled (BPF_SITE_CALL)
  * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
  * the site and leaves the frame. Here the loop gets a may_goto, which jumps to the pad when the
@@ -101,6 +102,18 @@
  *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
  * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
+ * Here grow() is called with preemption disabled, and its load from arena can fault. The fault
+ * handler finds the pad through the unwind_goto after the load:
+ *
+ *	static void *grow(struct pool *pool)		grow:
+ *	{						   call bpf_preempt_enable
+ *		unlock(pool);				   ...
+ *		p = bpf_arena_alloc_pages(...);		   r1 = *(u64 *)(r0 + 0)
+ *		v = *p;				   +	   unwind_goto pad
+ *		lock(pool);				   call bpf_preempt_disable
+ *		return p;				   exit
+ *	}					   + pad:  call bpf_preempt_disable
+ *						   +	   r0 = 0; unwind_exit
  *
  * A subprog can acquire or release for its caller, as lock() and unlock() functions do. Where the
  * caller has hidden slots, the call stands for what the subprog does, like the call of a kfunc. The
@@ -2351,6 +2364,43 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 	return err;
 }
 
+/*
+ * Is the pad the only way out of the site of @plan? An access to arena that faults can be skipped.
+ * So can all of them below a call, unless a subprog comes back to the call that is left elsewhere.
+ */
+bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+{
+	int s;
+
+	if (plan->kind != BPF_SITE_CALL)
+		return plan->kind != BPF_SITE_FAULT;
+	bpf_pad_for_each_callee(plan, s)
+		if (env->subprog_info[s].must_unwind)
+			return true;
+	return false;
+}
+
+/* What a subprog is left for may be found after its callers were unwound: look at them again */
+void bpf_pads_must_unwind(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *sub;
+	const struct bpf_pad_plan *plan;
+	bool changed;
+	int i, s;
+
+	do {
+		changed = false;
+		for (s = 0; s < env->subprog_cnt; s++) {
+			sub = &env->subprog_info[s];
+			for (i = sub->start; i < sub[1].start && !sub->must_unwind; i++) {
+				plan = bpf_pad_plan(&env->insn_aux_data[i], BPF_SITE_CALL);
+				sub->must_unwind = plan && bpf_pad_must_unwind(env, plan);
+				changed |= sub->must_unwind;
+			}
+		}
+	} while (changed);
+}
+
 /*
  * Does an insn of @sub acquire an iterator or a dynptr? If none does, a reference of its frame that
  * has no location is always a pointer, and the hidden slot of the call that returned it holds it.
@@ -2370,7 +2420,8 @@ static bool acquires_stack_obj(struct bpf_verifier_env *env, const struct bpf_su
 
 /*
  * The groups of which @plan has something that its pad cannot tell whether it is held, or where.
- * None for a site that the program does not have.
+ * Slots are stores on the normal path: none where there is another way out, and none for a site
+ * that the program does not have.
  * @all_ptrs: no insn of the function acquires an iterator or a dynptr.
  */
 static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
@@ -2379,7 +2430,7 @@ static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_pl
 	u8 groups = plan->sections_differ;
 	int i, err;
 
-	if (!plan->used || plan->conflict)
+	if (!plan->used || plan->conflict || !bpf_pad_must_unwind(env, plan))
 		return 0;
 	if (plan->no_place && all_ptrs)
 		groups |= BIT(BPF_PAD_GROUP_REFS);
@@ -2431,6 +2482,16 @@ static bool plan_has_slots(const struct bpf_pad_plan *plan)
 	return plan->kind != BPF_SITE_RECURSION && !plan->conflict;
 }
 
+/* Does @plan have room for @slots releases instead of those that it has of @group? */
+static bool plan_has_room(const struct bpf_pad_plan *plan, int group, int slots)
+{
+	int i;
+
+	for (i = 0; i < plan->nr_ents; i++)
+		slots += class_group(plan->ents[i].class) != group;
+	return slots <= BPF_PAD_MAX_ENTS;
+}
+
 /*
  * Make the pad of @plan release what the frame holds of @group through the hidden slots of the @nr
  * calls in @notes, and in no other way. Each slot becomes a release that is tested for 0. To fit
@@ -2505,7 +2566,7 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_pad_note *head, *note, *notes[BPF_PAD_MAX_ENTS];
 	bool all_ptrs = group == BPF_PAD_GROUP_REFS && !acquires_stack_obj(env, sub);
-	int i, j, k, err, left, nr = 0, slots = 0, words = 0, pend_off = 0;
+	int i, k, err, nr = 0, slots = 0, words = 0, pend_off = 0;
 	struct bpf_pad_plan *plan;
 	u8 hold, nohold;
 
@@ -2574,15 +2635,11 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 	if (pend_off)
 		pend_off = sub->pend_off ?:
 			   -(int)bpf_stack_depth_with_slots(sub) - ++words * BPF_REG_SIZE;
-	for (i = sub->start; i < sub[1].start; i++) {
-		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
-			for (j = 0, left = 0; j < plan->nr_ents; j++)
-				left += class_group(plan->ents[j].class) != group;
+	for (i = sub->start; i < sub[1].start; i++)
+		for (plan = aux[i].pad_plans; plan; plan = plan->next)
 			if (plan->used && plan_has_slots(plan) &&
-			    left + slots > BPF_PAD_MAX_ENTS)
+			    !plan_has_room(plan, group, slots) && bpf_pad_must_unwind(env, plan))
 				return 0;
-		}
-	}
 	sub->hidden_words += words;
 	err = bpf_hidden_slots_fit(env);
 	if (err <= 0) {
@@ -2593,6 +2650,9 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 		sub->pend_off = pend_off;
 	for (i = sub->start; i < sub[1].start; i++) {
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+			/* it has another way out */
+			if (plan_has_slots(plan) && !plan_has_room(plan, group, slots))
+				plan->conflict = BPF_CONFLICT_SLOTS_FULL;
 			err = plan_has_slots(plan) ?
 			      plan_take_slots(plan, group, notes, nr, all_ptrs) : 0;
 			charge_plan(env, plan);
@@ -2935,10 +2995,13 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_SITE_GUARD]		= "may_goto",
 		[BPF_SITE_RECURSION]		= "recursion check",
 		[BPF_SITE_CALL]			= "call",
+		[BPF_SITE_FAULT]		= "arena access",
 	};
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
 		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+		[BPF_CONFLICT_SLOTS_FULL]	=
+			"the function has more hidden slots than a pad has entries",
 		[BPF_CONFLICT_NO_RELEASE]	= "the program can call nothing that releases a resource",
 		[BPF_CONFLICT_NOT_ALWAYS_HELD]	= "a resource is held on some paths only",
 		[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
@@ -2994,6 +3057,47 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 	print_plan(env, insn_idx, plan);
 }
 
+/*
+ * The site of @plan, at insn @i, has no pad. An access to arena: it is skipped when it faults.
+ * What follows the access was verified, and less unwinds than the main pass looked at.
+ * Or it is a call, and only accesses to arena unwind below it. They are skipped: what came back to
+ * the call cannot unwind, nor can what came back to the calls in there. The pass is done again,
+ * and they cannot from its start, see check_funcs().
+ */
+static int skip_faults(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	int s, c, cnt = env->subprog_cnt;
+	struct bpf_subprog_info *sub;
+	unsigned long *todo;
+
+	if (plan->kind == BPF_SITE_FAULT) {
+		aux[i].fault_skips = true;
+		return 0;
+	}
+	todo = bitmap_zalloc(cnt, BPF_VERIFIER_GFP);
+	if (!todo)
+		return -ENOMEM;
+	env->faults_late = true;
+	bpf_pad_for_each_callee(plan, c)
+		__set_bit(c, todo);
+	while ((s = find_first_bit(todo, cnt)) < cnt) {
+		__clear_bit(s, todo);
+		sub = &env->subprog_info[s];
+		if (!sub->bail_unwinds)
+			continue;
+		sub->bail_unwinds = false;
+		for (i = sub->start; i < sub[1].start; i++) {
+			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
+			if (plan)
+				bpf_pad_for_each_callee(plan, c)
+					__set_bit(c, todo);
+		}
+	}
+	bitmap_free(todo);
+	return 0;
+}
+
 /*
  * Mark the records of the sites that the program keeps ('used'). The main pass cancels states at
  * more sites than that: the first pass takes the edge of may_goto in every loop that nothing else
@@ -3024,6 +3128,7 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	struct bpf_pad_plan *plan;
 	int i, s, err;
 
+	bpf_pads_must_unwind(env);
 	/* sort the releases first: hidden slots are inserted into that order */
 	for (i = 0; i < env->prog->len; i++) {
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
@@ -3045,14 +3150,17 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 			if (err < 0)
 				return err;
 			plan->conflict = err;
-			if (plan->conflict) {
+			if (plan->conflict && bpf_pad_must_unwind(env, plan)) {
 				print_plan(env, i, plan);
 				return -EINVAL;
 			}
+			err = plan->conflict ? skip_faults(env, i, plan) : 0;
+			if (err)
+				return err;
 		}
 	}
 	/* all accesses of the program to its stack are known: the hidden words go below them */
-	for (s = 0; s < env->subprog_cnt; s++) {
+	for (s = 0; !env->faults_late && s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
 		if (!sub->hidden_words)
 			continue;
@@ -3063,13 +3171,13 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	return 0;
 }
 
-/* A site at the insn has no landing pad that serves all states, see bpf_pads_settle() */
-bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux)
+/* Does a site at the insn of @aux reject the program, see bpf_pads_settle()? */
+bool bpf_pads_conflict(struct bpf_verifier_env *env, const struct bpf_insn_aux_data *aux)
 {
 	const struct bpf_pad_plan *plan;
 
 	for (plan = aux->pad_plans; plan; plan = plan->next)
-		if (plan->used && plan->conflict)
+		if (plan->used && plan->conflict && bpf_pad_must_unwind(env, plan))
 			return true;
 	return false;
 }
@@ -3235,7 +3343,8 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 	env->ref_conflict = false;
 	for (i = 0; i < env->prog->len; i++)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
-			if (plan->failed || (plan->used && plan->conflict))
+			if (plan->failed || (plan->used && plan->conflict &&
+					     bpf_pad_must_unwind(env, plan)))
 				note_causes(env, i, plan);
 	note_causes_below(env);
 	/* The caller checks the limits before the next pass. This is for a load that ends here. */
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index 2576ba62da5d..feaab0485bdb 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -709,7 +709,7 @@ void bpf_find_unproven_after_pass(struct bpf_verifier_env *env)
 	for (i = 0; i < env->subprog_cnt; i++)
 		note_unproven_after_pass(env, env->subprog_info[i].deepest_insn);
 	for (i = 0; i < env->prog->len; i++, insn++, aux++) {
-		if (aux->pessimized || bpf_pads_conflict(aux)) {
+		if (aux->pessimized || bpf_pads_conflict(env, aux)) {
 			note_unproven_after_pass(env, i);
 		} else if (aux->seen && (bpf_calls_function(env, i) || is_stack_arg_st(insn) ||
 					 is_stack_arg_stx(insn))) {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 478fdc2d6642..07fdc4fc7ebc 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -224,6 +224,7 @@ static bool is_trusted_reg(struct bpf_verifier_env *env, const struct bpf_reg_st
 static inline bool in_sleepable_context(struct bpf_verifier_env *env);
 static bool in_rcu_callback(struct bpf_verifier_env *env);
 static const char *non_sleepable_context_description(struct bpf_verifier_env *env);
+static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
 
 static void bpf_map_ptr_store(struct bpf_insn_aux_data *aux,
 			      struct bpf_map *map,
@@ -3409,12 +3410,17 @@ static bool is_indirect_call(const struct bpf_insn *insn)
 static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+	bool did_unwind = sub->did_unwind && sub->bail_unwinds;
 
-	if (sub->did_unwind) {
+	if (did_unwind)
+		bpf_pads_must_unwind(env);
+	if (did_unwind && sub->must_unwind) {
 		verbose(env, "callback cannot unwind at insn %d: %s() does\n",
 			env->insn_idx, bpf_subprog_name(env, subprog));
 		return -EINVAL;
 	}
+	/* It did at accesses to arena only. They are skipped, and the pass is done again. */
+	env->faults_late |= did_unwind;
 	sub->bail_unwinds = false;
 	return 0;
 }
@@ -4408,6 +4414,8 @@ static int check_stack_write(struct bpf_verifier_env *env,
 	int max_off = reg_smax(reg) + off + size;
 	int err;
 
+	if (state != cur_func(env))
+		cur_func(env)->fault_edge = false;
 	if (tnum_is_const(reg->var_off)) {
 		off += reg->var_off.value;
 		err = check_stack_write_fixed_off(env, state, off, size,
@@ -6147,7 +6155,15 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
 				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
 				      (cg.marks[s] & CALLED));
-		si[s].did_unwind = si[s].unwinds_for_sure = si[s].can_unwind;
+		si[s].bail_unwinds_at_first = si[s].bail_unwinds;
+		si[s].must_unwind = si[s].unwinds_for_sure = si[s].can_unwind;
+		/*
+		 * The callers of a global subprog are verified ahead of it, see unwind_frame().
+		 * Where there is an arena expect it to unwind, that saves a pass.
+		 */
+		si[s].did_unwind = si[s].can_unwind ||
+				   (env->prog->aux->arena && si[s].bail_unwinds &&
+				    bpf_subprog_is_global(env, s));
 	}
 
 	for (s = 0; s < cnt; s++) {
@@ -7795,6 +7811,10 @@ static int check_load_mem(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		return err;
 
 	src_reg_type = regs[insn->src_reg].type;
+	err = check_arena_site(env, &regs[insn->src_reg]);
+	if (err)
+		return err;
+
 	/* A flexible array has no end, see btf_struct_access(). A far load from it can fault. */
 	if (base_type(src_reg_type) == PTR_TO_BTF_ID && offset_is_far(&regs[insn->src_reg])) {
 		if (BPF_CLASS(insn->code) != BPF_LDX) {
@@ -7865,6 +7885,9 @@ static int check_store_reg(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		return err;
 
 	dst_reg_type = regs[insn->dst_reg].type;
+	err = check_arena_site(env, &regs[insn->dst_reg]);
+	if (err)
+		return err;
 
 	/* Check if (dst_reg + off) is writeable. */
 	err = check_mem_access(env, env->insn_idx, regs + insn->dst_reg,
@@ -7924,6 +7947,11 @@ static int check_atomic_rmw(struct bpf_verifier_env *env,
 		return -EACCES;
 	}
 
+	/* load_reg may be dst_reg. Look at dst_reg before it's marked as unknown. */
+	err = check_arena_site(env, cur_regs(env) + insn->dst_reg);
+	if (err)
+		return err;
+
 	load_reg = bpf_atomic_load_reg(insn);
 	if (load_reg >= 0) {
 		/* check and record load of old value */
@@ -21134,6 +21162,11 @@ static int check_arena_sp_insn(struct bpf_verifier_env *env, struct bpf_insn *in
 		return err;
 	}
 
+	/* An access to the stack in arena can fault like any access to arena: it is a site. */
+	err = check_arena_site(env, &arena);
+	if (err)
+		return err;
+
 	if (is_arena_sp_ldx(insn)) {
 		err = check_reg_arg(env, insn->dst_reg, DST_OP_NO_MARK);
 		if (err)
@@ -21199,6 +21232,9 @@ static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 			return err;
 
 		dst_reg_type = cur_regs(env)[insn->dst_reg].type;
+		err = check_arena_site(env, cur_regs(env) + insn->dst_reg);
+		if (err)
+			return err;
 
 		err = check_mem_access(env, env->insn_idx, cur_regs(env) + insn->dst_reg,
 				       argno_from_reg(insn->dst_reg),
@@ -21214,6 +21250,7 @@ static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 		u8 opcode = BPF_OP(insn->code);
 
 		if (opcode == BPF_CALL) {
+			cur_func(env)->fault_edge = false;
 			if (env->cur_state->active_locks) {
 				/* similar to static subprog calls callx is allowed under a lock */
 				if (!bpf_is_callx(insn) &&
@@ -21936,6 +21973,79 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	return err;
 }
 
+/* Is all that the current frame of @st holds a pointer, which is NULL where nothing is held? */
+static bool frame_holds_pointers_only(const struct bpf_verifier_state *st)
+{
+	const struct bpf_func_state *frame = st->frame[st->curframe];
+	int i;
+
+	for (i = frame->entry_refs; i < st->acquired_refs; i++)
+		if (st->refs[i].type != REF_TYPE_PTR)
+			return false;
+	return st->active_rcu_locks == frame->entry_rcu_locks &&
+	       st->active_preempt_locks == frame->entry_preempt_locks;
+}
+
+/*
+ * An access through an arena pointer, @reg, faults when the page is not mapped. Then the program
+ * is unwound. The site is the access itself, with the state before it takes effect, since the
+ * fault precedes any write of its result.
+ *
+ * This site has another way out, which costs nothing: the access is skipped, a load reads 0. It
+ * is taken where the frame cannot unwind and where no pad serves all states: a conflict here does
+ * not reject the program. There are many of them. The normal path pays nothing, the main pass little:
+ *
+ *   The frame holds nothing, in all states that get here: there is no plan and no visit.
+ *
+ *   It holds something: each state visits the plan, as it is. If states went by without a visit
+ *   the plan does not know what is NULL where nothing is held, see visit_refs(). All is done again,
+ *   and then all states visit. Unless what is held is no pointer: no test tells.
+ *
+ *   A copy of the state leaves the frame, see unwind_frame(), once per stretch of insns
+ *   without a call and without a store to the stack of a caller. They alone change what gets to the
+ *   caller: what the frame holds is dropped, R0 is set. See 'fault_edge', and bpf_states_join().
+ */
+static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg)
+{
+	struct bpf_insn_aux_data *aux = cur_aux(env);
+	struct bpf_verifier_state *st = env->cur_state;
+	struct bpf_func_state *frame = cur_func(env);
+	struct bpf_pad_plan *plan;
+	bool visits;
+
+	/* frame_cannot_unwind() does not ask the JIT about a frame that the kernel called. */
+	if (reg->type != PTR_TO_ARENA || aux->fault_skips ||
+	    !bpf_jit_supports_unwind())
+		return 0;
+	visits = frame_holds_resources(st) || aux->fault_full || bpf_pad_plan(aux, BPF_SITE_FAULT);
+	if (!visits) {
+		aux->fault_empty = true;
+		if (frame->fault_edge)
+			return 0;
+	}
+	if (frame_cannot_unwind(env, st)) {
+		aux->fault_skips = true;
+		return 0;
+	}
+	if (visits) {
+		if (aux->fault_empty && !aux->fault_full) {
+			if (!frame_holds_pointers_only(st)) {
+				aux->fault_skips = true;
+				return 0;
+			}
+			aux->fault_full = true;
+			env->faults_late = true;
+		}
+		plan = bpf_pad_visit(env, st, env->insn_idx, BPF_SITE_FAULT);
+		if (IS_ERR(plan))
+			return PTR_ERR(plan);
+		if (plan->conflict || frame->fault_edge)
+			return 0;
+	}
+	frame->fault_edge = true;
+	return push_unwind_edge(env, BPF_SITE_FAULT);
+}
+
 /*
  * A landing pad releases the irq flags or the iterator with @id. The object can be in the stack of
  * a caller, so invalidate its stack slots in every frame.
@@ -21963,11 +22073,11 @@ static void unmark_stack_obj(struct bpf_verifier_env *env, int id)
 }
 
 /*
- * The current frame is left at a site, and its landing pad releases what the frame acquired since
- * its entry. Do to the current state what the calls of the pad do to it, with the functions that
- * such a call of the program ends up in, and unmark_stack_obj(). The callers may have pointers that
- * are good as long as a lock or a section is held.
- * @plan: the plan of the site that the state has visited.
+ * The current frame leaves at a site. Do to the current state what the landing pad does: release
+ * what the frame acquired since its entry, youngest first, and bring the state back to the sections
+ * that it was in at the call. Pointers of the callers that are valid only under a lock or in a
+ * section are invalidated like after a release by the program.
+ * @plan: the record of the site, or NULL at an access to arena where no state holds anything.
  */
 static int release_frame_resources(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
@@ -22003,8 +22113,10 @@ static int release_frame_resources(struct bpf_verifier_env *env, const struct bp
 	 */
 	rcu = min(st->active_rcu_locks, frame->call_rcu_locks);
 	preempt = min(st->active_preempt_locks, frame->call_preempt_locks);
-	rcu -= min(rcu, plan->outside[BPF_PAD_RCU]);
-	preempt -= min(preempt, plan->outside[BPF_PAD_PREEMPT]);
+	if (plan) {
+		rcu -= min(rcu, plan->outside[BPF_PAD_RCU]);
+		preempt -= min(preempt, plan->outside[BPF_PAD_PREEMPT]);
+	}
 	st->active_rcu_locks = rcu;
 	st->active_preempt_locks = preempt;
 	if (!in_rcu_cs(env))
@@ -22051,7 +22163,9 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
  *
  * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
  * goes on, and a pass that keeps more apart may have no such state.
- * A frame that cannot unwind is a conflict.
+ * A frame that cannot unwind is a conflict. At an access to arena check_arena_site() saw to both.
+ * At a call that has only such accesses below it a conflict is no error: @st is dropped, and
+ * bpf_pads_settle() has the accesses skipped.
  * Nor is it one at a site that the program may not have in the end, see site_is_certain(): @st is
  * dropped, the plan keeps the conflict, and bpf_pads_settle() makes it an error of the pass if the
  * site is still there.
@@ -22062,34 +22176,37 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	struct bpf_func_state *frame = st->frame[st->curframe];
 	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	struct bpf_verifier_state *cur = env->cur_state;
-	int cur_idx = env->insn_idx, err;
-	struct bpf_pad_plan *plan;
-	bool print_state, certain;
+	int cur_idx = env->insn_idx, err = 0;
+	struct bpf_pad_plan *plan = NULL;
+	bool print_state, certain = false;
 	u32 cnt;
 
 	env->cur_state = st;
 	env->insn_idx = insn_idx;
-	/* its suspects are those of a conflict that only bpf_pads_settle() finds */
-	env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
-	plan = bpf_pad_visit(env, st, insn_idx, kind);
-	err = PTR_ERR_OR_ZERO(plan);
-	if (err)
-		goto out;
-	/* there is no other way out */
-	if (!plan->conflict)
-		plan->conflict = frame_cannot_unwind(env, st);
-	certain = site_is_certain(env, plan, insn_idx);
-	if (plan->conflict && certain) {
-		bpf_pad_log(env, insn_idx, plan);
-		/* for bpf_pads_note_causes() */
-		plan->failed = true;
-		err = -EINVAL;
-		goto unproven;
+	if (kind != BPF_SITE_FAULT) {
+		/* Keep the suspects for an error that only bpf_pads_settle() raises. */
+		env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
+		plan = bpf_pad_visit(env, st, insn_idx, kind);
+		err = PTR_ERR_OR_ZERO(plan);
+		if (err)
+			goto out;
+		if (!plan->conflict)
+			plan->conflict = frame_cannot_unwind(env, st);
+		certain = site_is_certain(env, plan, insn_idx);
+		/* there is no other way out */
+		if (plan->conflict && bpf_pad_must_unwind(env, plan) && certain) {
+			bpf_pad_log(env, insn_idx, plan);
+			/* for bpf_pads_note_causes() */
+			plan->failed = true;
+			err = -EINVAL;
+			goto unproven;
+		}
+		if (plan->conflict)
+			goto out;
 	}
-	if (plan->conflict)
-		goto out;
 
-	err = release_frame_resources(env, plan);
+	/* At an access to arena check_arena_site() has recorded the state, if anything is held. */
+	err = release_frame_resources(env, bpf_pad_plan(&env->insn_aux_data[insn_idx], kind));
 	if (err)
 		goto out;
 	bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0],
@@ -22110,7 +22227,8 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		env->pads_late = true;
 	}
 	sub->did_unwind |= st->unwound;
-	sub->unwinds_for_sure |= st->unwound && certain;
+	sub->must_unwind |= st->unwound && plan && bpf_pad_must_unwind(env, plan);
+	sub->unwinds_for_sure |= st->unwound && plan && bpf_pad_must_unwind(env, plan) && certain;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
@@ -22649,7 +22767,7 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 static bool pass_needs_restart(struct bpf_verifier_env *env)
 {
 	return (env->restart && bpf_flow_loops_lost_bound(env)) || env->guards_late ||
-	       env->pads_late;
+	       env->pads_late || env->faults_late;
 }
 
 /*
@@ -24301,10 +24419,25 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 		/* did_unwind and did_cancel of a global subprog go to the next pass. */
 		if (bpf_subprog_is_global(env, i))
 			initial->subprogs[i].did_unwind |= env->subprog_info[i].did_unwind;
+		/*
+		 * The accesses to arena in it are skipped and the pass is done again, see
+		 * subprog_cannot_unwind() and skip_faults(). The second run has to know from its
+		 * start that the subprog cannot unwind, or it finds out late once more.
+		 * No other run knows: like all else about a subprog that is what one pass finds. A
+		 * pass that keeps more apart, and a path-sensitive run, may not get to the call
+		 * that has no landing pad for the subprog, or may have no conflict at its
+		 * caller. Then the subprog is left where it has to unwind, and it can.
+		 */
+		if (!env->pass_again)
+			initial->subprogs[i].bail_unwinds =
+				initial->subprogs[i].bail_unwinds_at_first;
+		else if (env->faults_late)
+			initial->subprogs[i].bail_unwinds &= env->subprog_info[i].bail_unwinds;
 		/* releases_args adds up. asks_args is that of the last pass with an error. */
 		initial->subprogs[i].releases_args |= env->subprog_info[i].releases_args;
 		initial->subprogs[i].asks_args = env->subprog_info[i].asks_args;
 	}
+	env->pass_again = false;
 	restore_snapshot(env, initial);
 	kvfree(env->callx_edges);
 	kvfree(env->callx_index.slots);
@@ -24338,7 +24471,11 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	 * function, so the landing pads are settled before the stack is checked.
 	 */
 	mark_used_sites(env, initial);
-	ret = bpf_pads_settle(env) ?: check_after_pass(env);
+	ret = bpf_pads_settle(env);
+	/* accesses to arena are skipped after all, see skip_faults() */
+	if (!ret && pass_needs_restart(env))
+		return 0;
+	ret = ret ?: check_after_pass(env);
 	if (ret) {
 		bpf_find_unproven_after_pass(env);
 		bpf_pads_note_causes(env);
@@ -24605,8 +24742,10 @@ static int do_check_all(struct bpf_verifier_env *env)
 			bpf_restore_precision(env);
 		} else if (!ret) {
 			bpf_flow_drop_guards(env);
-			if (pass_needs_restart(env))
+			if (pass_needs_restart(env)) {
+				env->pass_again = true;
 				continue;
+			}
 			if (env->for_log && (!offload || replay))
 				break;
 			max_cost = good_pass ? max_cost : env->max_cost;
@@ -26839,6 +26978,9 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 								     : false;
 	}
 
+	if (ret == 0)
+		ret = bpf_check_unwind_gotos(env);
+
 	if (ret == 0)
 		ret = bpf_fixup_call_args(env);
 
diff --git a/tools/testing/selftests/bpf/prog_tests/stream.c b/tools/testing/selftests/bpf/prog_tests/stream.c
index ae400dcfbf24..b1ad2dfe432f 100644
--- a/tools/testing/selftests/bpf/prog_tests/stream.c
+++ b/tools/testing/selftests/bpf/prog_tests/stream.c
@@ -623,7 +623,8 @@ static void test_address(struct bpf_program *prog, unsigned long *fault_addr_p)
 
 	ret = bpf_prog_test_run_opts(prog_fd, &opts);
 	ASSERT_OK(ret, "ret");
-	ASSERT_OK(opts.retval, "retval");
+	/* the fault ends the prog: what the kernel unwinds does not return 0 to user space */
+	ASSERT_EQ((int)opts.retval, -ECANCELED, "retval");
 
 	sprintf(fault_addr, "0x%lx", *fault_addr_p);
 
diff --git a/tools/testing/selftests/bpf/progs/arena_atomics.c b/tools/testing/selftests/bpf/progs/arena_atomics.c
index 2a9664f54399..c12f7e6894e9 100644
--- a/tools/testing/selftests/bpf/progs/arena_atomics.c
+++ b/tools/testing/selftests/bpf/progs/arena_atomics.c
@@ -8,6 +8,7 @@
 #include <bpf_arena_common.h>
 #include "../../../include/linux/filter.h"
 #include "bpf_misc.h"
+#include "arena_skipped.h"
 
 struct {
 	__uint(type, BPF_MAP_TYPE_ARENA);
@@ -298,6 +299,7 @@ int uaf(const void *ctx)
 	uaf_r0_after_src_r0 = 1;
 	uaf_reread = 1;
 
+	skip_faults();
 	page32 = (__u32 __arena *)page;
 	uaf_sink += __sync_fetch_and_add(page32, 1);
 	uaf_recovery_fails -= 1;
@@ -417,6 +419,7 @@ int uaf(const void *ctx)
 	: : [page]"r"(page64),
 	    __imm_addr(uaf_reread)
 	: "r1", "r2", "r3", "memory");
+	unwind_faults();
 #endif
 
 	return 0;
diff --git a/tools/testing/selftests/bpf/progs/arena_skipped.h b/tools/testing/selftests/bpf/progs/arena_skipped.h
new file mode 100644
index 000000000000..8b0a265ec6aa
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/arena_skipped.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#pragma once
+
+extern void bpf_rcu_read_lock(void) __ksym;
+extern void bpf_rcu_read_unlock(void) __ksym;
+
+/* A fault in the arena ends the prog. In nine RCU sections it is skipped: a pad leaves eight. */
+#define __nine(x) ({ x; x; x; x; x; x; x; x; x; })
+#define skip_faults()	__nine(bpf_rcu_read_lock())
+#define unwind_faults()	__nine(bpf_rcu_read_unlock())
+#define skipped(expr)	({ long __v; skip_faults(); __v = (expr); unwind_faults(); __v; })
diff --git a/tools/testing/selftests/bpf/progs/jit_insns_arena.c b/tools/testing/selftests/bpf/progs/jit_insns_arena.c
index 8f71d907ee57..b3dbe53eb2f0 100644
--- a/tools/testing/selftests/bpf/progs/jit_insns_arena.c
+++ b/tools/testing/selftests/bpf/progs/jit_insns_arena.c
@@ -149,13 +149,25 @@ int cast_to_user(void *ctx)
 	return res != 0;
 }
 
+/*
+ * What a prog returns whose last insn is a load behind the pages of the arena:
+ * where the JIT can unwind, the fault ends the prog with the value of an
+ * unwound prog of its type, -ECANCELED. Elsewhere the load is skipped and
+ * reads 0.
+ */
+#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)
+#define LAST_LOAD_FAULTS	-125
+#else
+#define LAST_LOAD_FAULTS	0
+#endif
+
 /*
  * Every form of the arena address computation: offsets the add, the sub, the
  * shifted add and a move take, the end of the second 4K page, the narrow sizes
  * and immediate stores, each checked through r2 at the same address.
  */
 SEC("syscall")
-__success __retval(0)
+__success __retval(LAST_LOAD_FAULTS)
 __naked void arena_offsets(void)
 {
 	asm volatile ("					\
@@ -331,11 +343,9 @@ __naked void arena_offsets(void)
 	r1 = *(u32 *)(r2 + 0);				\
 	w1 ^= -1;					\
 	r9 |= r1;					\
-	r1 = *(u64 *)(r7 + 0x2000);			\
-	r9 |= r1;					\
-	r0 = 0;						\
-	if r9 == 0 goto 9f;				\
 	r0 = 1;						\
+	if r9 != 0 goto 9f;				\
+	r0 = *(u64 *)(r7 + 0x2000);			\
 9:	exit;						\
 "	:
 	: __imm_addr(arena)
diff --git a/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c b/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
index 40fbcc004608..e901282c53a3 100644
--- a/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
@@ -82,6 +82,8 @@ __xlated("w12 += 16")
 __xlated("*(u64 *)(r12 -8) = 10")
 __xlated("...")
 __xlated("call pc+")
+/* a fault in the stack of the subprog unwinds */
+__xlated("unwind_goto pc+")
 /* give the stack back, then the epilogue */
 __xlated("w12 += -16")
 __xlated("if w12 & 0x10 goto pc+5")
diff --git a/tools/testing/selftests/bpf/progs/stream.c b/tools/testing/selftests/bpf/progs/stream.c
index 8c49a130150b..949c1b2fa6c0 100644
--- a/tools/testing/selftests/bpf/progs/stream.c
+++ b/tools/testing/selftests/bpf/progs/stream.c
@@ -37,6 +37,8 @@ struct {
 
 #define ENOSPC 28
 #define E2BIG 7
+/* what a syscall prog returns when the kernel unwinds it */
+#define ECANCELED 125
 #define _STR "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
 #define _X64 "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
 /* 1024 bytes: truncated by bstr_printf, must return -E2BIG. */
@@ -170,7 +172,7 @@ int stream_oversize(void *ctx)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena WRITE access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
@@ -196,7 +198,7 @@ int stream_arena_write_fault(void *ctx)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena READ access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
@@ -221,7 +223,7 @@ int stream_arena_read_fault(void *ctx)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena READ access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
@@ -257,7 +259,7 @@ int stream_arena_load_acquire_fault(void *ctx)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena WRITE access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
@@ -299,7 +301,7 @@ int stream_arena_xchg_fault(void *ctx)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena WRITE access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
@@ -351,7 +353,7 @@ static __noinline void subprog(void)
 SEC("syscall")
 __arch_x86_64
 __arch_arm64
-__success __retval(0)
+__success __retval(-ECANCELED)
 __stderr("ERROR: Arena WRITE access at unmapped address 0x{{.*}}")
 __stderr("CPU: {{[0-9]+}} UID: 0 PID: {{[0-9]+}} Comm: {{.*}}")
 __stderr("Call trace:\n"
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena.c b/tools/testing/selftests/bpf/progs/verifier_arena.c
index 99856ee10795..e46ce213c34d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena.c
@@ -9,6 +9,7 @@
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
 #include <bpf_arena_common.h>
+#include "arena_skipped.h"
 
 #define private(name) SEC(".bss." #name) __hidden __attribute__((aligned(8)))
 
@@ -80,7 +81,7 @@ int basic_alloc1(void *ctx)
 	bpf_arena_free_pages(&arena, (void __arena *)page2, 1);
 	if (*page1 != 1)
 		return 6;
-	if (*page2 != 0) /* use-after-free should return 0 */
+	if (skipped(*page2) != 0) /* use-after-free should return 0 */
 		return 7;
 	page3 = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
 	if (!page3)
@@ -136,24 +137,24 @@ int basic_alloc2_nosleep(void *ctx)
 	page4 = page1 - __PAGE_SIZE;
 	*page1 = 1;
 	*page2 = 2;
-	*page3 = 3;
-	*page4 = 4;
+	skipped(*page3 = 3);
+	skipped(*page4 = 4);
 	if (*page1 != 1)
 		return 1;
 	if (*page2 != 2)
 		return 2;
-	if (*page3 != 0)
+	if (skipped(*page3) != 0)
 		return 3;
-	if (*page4 != 0)
+	if (skipped(*page4) != 0)
 		return 4;
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 2);
-	if (*page1 != 0 && *page1 != 1)
+	if (skipped(*page1) != 0 && skipped(*page1) != 1)
 		return 5;
-	if (*page2 != 0 && *page2 != 2)
+	if (skipped(*page2) != 0 && skipped(*page2) != 2)
 		return 6;
-	if (*page3 != 0)
+	if (skipped(*page3) != 0)
 		return 7;
-	if (*page4 != 0)
+	if (skipped(*page4) != 0)
 		return 8;
 	return 0;
 }
@@ -173,24 +174,24 @@ int basic_alloc2(void *ctx)
 	page4 = page1 - __PAGE_SIZE;
 	*page1 = 1;
 	*page2 = 2;
-	*page3 = 3;
-	*page4 = 4;
+	skipped(*page3 = 3);
+	skipped(*page4 = 4);
 	if (*page1 != 1)
 		return 1;
 	if (*page2 != 2)
 		return 2;
-	if (*page3 != 0)
+	if (skipped(*page3) != 0)
 		return 3;
-	if (*page4 != 0)
+	if (skipped(*page4) != 0)
 		return 4;
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 2);
-	if (*page1 != 0)
+	if (skipped(*page1) != 0)
 		return 5;
-	if (*page2 != 0)
+	if (skipped(*page2) != 0)
 		return 6;
-	if (*page3 != 0)
+	if (skipped(*page3) != 0)
 		return 7;
-	if (*page4 != 0)
+	if (skipped(*page4) != 0)
 		return 8;
 	return 0;
 }
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_large.c b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
index 89f32a7772ac..73dc5ac69a82 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_large.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_large.c
@@ -8,6 +8,7 @@
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
 #include <bpf_arena_common.h>
+#include "arena_skipped.h"
 
 #define ARENA_SIZE (1ull << 32)
 #define LARGE_PAGE_CNT 1025
@@ -61,7 +62,7 @@ int big_alloc1(void *ctx)
 	bpf_arena_free_pages(&arena, (void __arena *)page1, 1);
 	if (*page2 != 2)
 		return 6;
-	if (*page1 != 0) /* use-after-free should return 0 */
+	if (skipped(*page1) != 0) /* use-after-free should return 0 */
 		return 7;
 	page3 = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
 	if (!page3)
@@ -71,13 +72,13 @@ int big_alloc1(void *ctx)
 		return 9;
 	if (*page2 != 2)
 		return 10;
-	if (*(page1 + PAGE_SIZE) != 0)
+	if (skipped(*(page1 + PAGE_SIZE)) != 0)
 		return 11;
-	if (*(page1 - PAGE_SIZE) != 0)
+	if (skipped(*(page1 - PAGE_SIZE)) != 0)
 		return 12;
-	if (*(page2 + PAGE_SIZE) != 0)
+	if (skipped(*(page2 + PAGE_SIZE)) != 0)
 		return 13;
-	if (*(page2 - PAGE_SIZE) != 0)
+	if (skipped(*(page2 - PAGE_SIZE)) != 0)
 		return 14;
 	return 0;
 }
@@ -102,7 +103,7 @@ int access_reserved(void *ctx)
 
 	/* Try to dirty reserved memory. */
 	for (i = 0; i < len && can_loop; i++)
-		*page = 0x5a;
+		skipped(*page = 0x5a);
 
 	for (i = 0; i < len && can_loop; i++) {
 		page = (volatile char __arena *)(base + i * PAGE_SIZE);
@@ -111,10 +112,10 @@ int access_reserved(void *ctx)
 		 * Error out in case either the write went through,
 		 * or the address has random garbage.
 		 */
-		if (*page == 0x5a)
+		if (skipped(*page) == 0x5a)
 			return 2 + 2 * i;
 
-		if (*page)
+		if (skipped(*page))
 			return 2 + 2 * i + 1;
 	}
 	return 0;
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
index 6d188a19206f..c7d613669c38 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
@@ -47,6 +47,7 @@ SEC("syscall")
 __description("arena stack: load and store")
 __success __retval(12)
 __xlated("r0 = *(u64 *)(r12 -16)")
+__xlated("unwind_goto pc+")
 __xlated("r2 = *(u64 *)(r12 -8)")
 __naked void load_store(void)
 {
@@ -919,6 +920,8 @@ __success __retval(60)
 __load_if_JITed()
 /* the end of the main program, the first insn of loops_far_from_r12_cb() */
 __xlated("r0 = r6")
+__xlated("...")
+__xlated("r0 = r6")
 __xlated("exit")
 __xlated("r3 = r2")
 __xlated("...")
diff --git a/tools/testing/selftests/bpf/progs/verifier_ldsx.c b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
index 232082428cb9..acf4f0471e4c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ldsx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
@@ -325,9 +325,19 @@ __naked void arena_ldsx_disasm(void *ctx)
 	);
 }
 
+/*
+ * The store faults. Where the JIT can unwind that ends the prog, with the value of an unwound prog
+ * of its type, -ECANCELED. Elsewhere the store is skipped, and the load that follows reads 0.
+ */
+#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)
+#define ARENA_FAULT_RETVAL	-125
+#else
+#define ARENA_FAULT_RETVAL	0
+#endif
+
 SEC("syscall")
 __description("Arena LDSX Exception")
-__success __retval(0)
+__success __retval(ARENA_FAULT_RETVAL)
 __arch_x86_64
 __arch_arm64
 __arch_riscv64
diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/testing/selftests/bpf/progs/verifier_zext.c
index 9fce1dd8ef7b..fc8594542845 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -361,6 +361,7 @@ __naked void arena_ptr(void)
 SEC("socket")
 __success
 __xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
+__xlated("unwind_goto pc+")
 __xlated("w0 = w0")
 __naked void zext_arena_cmpxchg32(void)
 {
-- 
2.53.1-Meta

