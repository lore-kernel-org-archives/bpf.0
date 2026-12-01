Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100126;
	b=QAjsvR1Eg/PjdEILvImstBMCVE9KPqeCi2mWacA5KaDkRw3bSKbkIsZRo9XV5JjyeZZ0
	 gymEqXCUDAxFW/OgQHGVPrAc21Xwx8aefnEOeQ186wW2dGdl3OssqOpXWHufnYLWplg8V
	 ML55/3Srtl36S4C0QwENC9kzPr/g67k4fN6mB1WSJ9QMoZLYh6Da8bQsvOLLmcBrcDd08
	 RbwObexnyKt0Mm07MpXzfSJpG+pf81PzNsy3kjMpu3cTux2ob5eG+R+CO+Fw/vGPCfP27
	 WV48kQajR9ZS1So+Qc27uFunmM1hrlRvBdeCA3QVC822vCDrLUdnOkQK/XAd4CwnNxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=bo2+Wu3cbV/dQClJZEnHSvFYGtuU9WDk1mrtaDgzVAI=;
	b=exThm5rLWOS+L83r65jzdKiVoyAxvLSIDzLLTG7ILBgd34iuu3ISLp8njGF/XgAZfYeI
	 oWRtllJfBW0xk73+CM4s9dTQpq3F8Gpje9Jq35dF/myCbp6MJayoUFmZCn0bIN366laS2
	 DfTPMlImbFb3N/kyzhe8X93gcDmmLfYzuuBn15zlvHdHfJAqTzG0j7HLc8Fku09uk1J5z
	 FSIZ3XrWMaJ/CfdFYHk/SSispZR5Eksf7hsByrKWQMNBQtB+wg9I4nWemXugKYVh/ohFb
	 iML8oh5AJxAWNC2toTGBuWVBCKBo43D9osi2uFEmjoTyMEn6eXI/GV61+c5/PiTV4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXxNWNZu;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B48606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXxNWNZu
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso3561133a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100125; x=1796704925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo2+Wu3cbV/dQClJZEnHSvFYGtuU9WDk1mrtaDgzVAI=;
        b=DXxNWNZub3VZMbdSZtkfff7Zm0Fm5syHPH5KUYcffcS+QNqgERQ/MCXCBKeV5DsNNH
         K74yi95ute+KTO+nrGfh0BQ/Yl4mvybCb13hdOwJGhpJk34a48PNe2Cf7uQSFTR8fdOO
         LZVcFNIoidrc1JmclSUGdNyf05utjBtD+HEesz0JF3+KnizzBCeAUATyC4OgZI0YqbW1
         BDvuKakFT2ZJv4+eH1OKyvG10LnM2Yo3Nwk+knFGAdaeUlWGzsMk7S2di5ztRa/usIs0
         mnsX7M2hqZiRVeMKHtjPPtB3R+/zEOGcZ9gwt2iYPnnKsMCdVIwIN2+HNpGIlz8RqU+z
         huYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100125; x=1796704925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo2+Wu3cbV/dQClJZEnHSvFYGtuU9WDk1mrtaDgzVAI=;
        b=nQ5c2fAXodBbTtqek9VIVN77SKtN7yoesT5hmnPgjwaD2yPlEEeHavgDdlvyQ8RQ7E
         1IXhbBF9FlusPj2aKoltdlnG3roVvycgjYu7ymhzxuK84pBXaBdKuoTfdwn461oPRs0C
         rnXLRDo9RRnQNhR115FmpIG57Duv+kfdoAmF8WCX7dfA+DAu5LRZKjKGayJlJQJK9DH8
         MC+kOC2xs/Hv7HRP2cDozYdJP2IBCv3qkHaIR0jK2hikAi5zprKzqCsCb6JHPSZMcLwL
         N1mK0lN+0+mDkFKBDKI2PoUAAUnN7uJXUatXpAEJUBIVzICCmy9hwrONDo9LhScFE1xN
         PtBA==
X-Gm-Message-State: APuU4Z84LPLcMDIuP+aCNvHcKb048cOeMU8a1N7Ff7wKipYHGntE9oAP
	L9c9hCa0qQK8wiyxj9EWQ1j8NewAqDcAbjOjsmvbEuzvRPFI3Z5blzA07kYjrzbVsbM=
X-Gm-Gg: AZFdTZdqQkXU2/VSbyUlNjqk/P1ilJu3bh/UsFgTDtGomCKcGizeU54Y/UI24+yY78I
	U0zQjToeYIXUC0emZZ3GUc2TBa3yDxySlVQfcCwM0gzrslieZRrggk6MQ0a2th61OHXod0J+ng4
	S6hfy2VSvcS3AP9ed4WM0Qg1ElXTOXn3EhWYkdv1vhMKWmyKmuOf2gR1gL4vQFglOxFnhBXW0kE
	JrRJqt5LWHDP5vWn3T8u6zf4BOX62+551ADQx/Va0df9TFjn9V+ENKwx7d4GqNDhPjl6IP8JSXH
	1+OIG7f58WzSjTrHhB/3L9tJs0SzEPQK12bdaDwvceOHl9XPjXnLtE6Ho3kLAOxiaSQPPfftcje
	2uMcZIUGbgpDEQ7AJGOg3I6Aim996ImH4/QmgrbdupZkrJh3qOiuJjv/AVF6u+6U+h2bzr5+1JO
	LReZHSDamPgwGHQUc4Oc4Q6nZhAl5NFHc8GOecoloAh47KnP4JGB1jAPp+owqDCKF5MK/ncAUux
	nwPtSbYDVMsVQKs+hjGSXr896qQaA657JorxoAH8lYDK8H8N0LU+a9a4uXf3bZCSDsSa9/eZc+l
	Azspj4i3APn9hxDJeVEY83NyODrSREzepbXXDnV4FSwzOjEL+Ka8RW1vYUgYPRdEeoA5n9b+33F
	eEk977rZXrfNuuQxPrexnf35R5ICLKI84ZVZ6dCqQ3Woyt+YaZhJRvISDnw==
X-Received: by 2002:a05:6820:1518:b0:71b:7b42:845d with SMTP id 006d021491bc7-71b7b428bfbmr16149193eaf.28.1796100124426;
        Mon, 30 Nov 2026 20:42:04 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm26700070a34.22.2026.11.30.20.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:03 -0800 (PST)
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
Subject: [PATCH bpf-next v1 40/73] bpf: Let landing pads pass on the value of unwind_exit
Date: Tue,  1 Dec 2026 05:39:07 +0100
Message-ID: <c5f4b5cf5524039b76b9dd30e1ebd8066c45a100.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=25340; i=memxor@gmail.com; h=from:subject:message-id; bh=QKCAklVmk55iD+jaMcDKB/NTw82jF/tdygWymH74wkQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb8HNmIilV0WS/675bc71YdPm6Sr5z/y/f+UMLt097eHD FbwVHaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZjIjihGhp/b24VvLZLd+2hvUd3+BW 0HrnHsU7Nq3G78oikhfSaH9k+G/wVsezRiK97emrnnF1szj5LV5Cjvr59c2+3+ya0+su/KbQ4A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a generated landing pad drops what its callee left in R0. A pad
of a subprog ends in 'r0 = 0; unwind_exit' and a pad of the main program
in 'r0 = V; exit', where V is the value of the program type,
bpf_cancelled_retval(). For bpf_throw(7) to go through landing pads, the 7
has to get from the frame that throws to the main program.

Let a landing pad after a call pass on the R0 that it is entered with.
unwind_exit, the unwind labels of the helpers and the inlined bpf_loop()
keep R0 already. The calls of a pad clobber R0, so the pad keeps the
value in a hidden word of the frame, the value word. Like a hidden slot
it lies below the stack of the function, where no access of the program
reaches, and only the landing pads of the function write it:

  today                              now
       call leaf                          call leaf
       unwind_goto pad                    unwind_goto pad
       ...                                ...
  pad: call bpf_rcu_read_unlock      pad: *(u64 *)(r10 - 8) = r0
       r0 = 0                             call bpf_rcu_read_unlock
       unwind_exit                        r0 = *(u64 *)(r10 - 8)
                                          unwind_exit

The first frame that is exited sets the value. A pad of a may_goto, a
recursion check or a fault in arena loads V, also in a subprog, where it
loaded 0. A program that unwinds with 'r0 = x; unwind_exit' sets x, and
the verifier checks x at that insn like R0 at the exit of the main
program. No value is checked in an async callback, whose return value
nobody reads.

Only a program that calls bpf_throw() needs to return anything but V. In
any other program x is not checked, and a pad after a call still drops it
and ends in 'r0 = V'.

Three rejections are new:

 - In every program, unwind_exit of a global subprog needs a scalar or a
   pointer to arena in R0, also in a function that returns void.
 - In a program with bpf_throw(), a landing pad after a call must not be
   entered with a pointer in R0.
 - In a program with bpf_throw(), the stack of a function needs room for
   the value word.

Liveness finds R0 dead after a call whose result the program does not
use. So in a program with bpf_throw(), bpf_frame_live_regs() adds R0 for
a state whose callee left with unwind_exit.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 41 +++++++++++++++++++++---
 kernel/bpf/const_fold.c      |  2 +-
 kernel/bpf/fixups.c          |  9 +++---
 kernel/bpf/helpers.c         |  2 +-
 kernel/bpf/join.c            |  2 +-
 kernel/bpf/pads.c            | 46 +++++++++++++++++++++++++--
 kernel/bpf/precision.c       |  2 +-
 kernel/bpf/states.c          | 13 +++-----
 kernel/bpf/verifier.c        | 61 +++++++++++++++++++++++++++---------
 9 files changed, 138 insertions(+), 40 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 91d8831de4e9..e53a9f8618f6 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -489,17 +489,19 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_NO_EXIT,
 	BPF_CONFLICT_NO_PERFMON,
 	BPF_CONFLICT_CALLER_SAVED,
+	BPF_CONFLICT_NO_VALUE,
+	BPF_CONFLICT_NO_ROOM,
 };
 
 /*
  * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
- * the call. The 3 are the insns that leave the frame.
+ * the call. The 4 are one insn that saves the value and three that leave the frame.
  */
 #define BPF_PAD_MAX_SECTIONS	8
 #define BPF_PAD_MAX_ENTS	8
 #define BPF_PAD_MAX_ARGS	2
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
-				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 3)
+				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 4)
 #define BPF_PAD_MAX_CANDS	6
 /*
  * The most insns that keep hidden slots up to date at one call: nine for each of at most
@@ -1460,10 +1462,14 @@ struct bpf_subprog_info {
 	u16 stack_extra;
 	u16 arena_stack_depth; /* size of the frame in the stack in arena */
 	u32 cycle; /* the first subprog of its cycle of the call graph, 0 if it is on none */
+	/*
+	 * The hidden words of its frame, as offsets from R10. 0: it has none.
+	 * The value word: its landing pads keep the value there over their calls.
+	 */
+	s16 value_off;
 	/*
 	 * The pending word: an argument waits there over the call of a subprog, the address of irq
-	 * flags that the subprog saves or a pointer that it releases, see bpf_pad_note_return().
-	 * An offset from R10, 0: none.
+	 * flags that the subprog saves or a pointer that it releases, see bpf_pad_note_return()
 	 */
 	s16 pend_off;
 	u32 insns_total;
@@ -1819,6 +1825,7 @@ struct bpf_verifier_env {
 	bool bypass_spec_v4;
 	/* a global function is verified for BPF_FUNC_CTX_NO_RCU_LOCK */
 	bool no_rcu_read_lock;
+	bool has_throw;			/* the program has a call of bpf_throw() */
 	bool signature;
 	u8 bug:1;			/* ends the load, see bpf_note_bug() */
 	u8 log_level:7;			/* of the user */
@@ -2267,6 +2274,16 @@ bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
 
 /* pads.c */
+
+/*
+ * Is the landing pad of a site of @kind entered with the value that the program is to return?
+ * Only in a program with bpf_throw(), after a call whose callee did not return.
+ */
+static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, enum bpf_site_kind kind)
+{
+	return env->has_throw && kind == BPF_SITE_CALL;
+}
+
 struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind);
 struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
 				      enum bpf_site_kind kind);
@@ -2369,6 +2386,20 @@ static inline u32 bpf_frame_insn_idx(const struct bpf_verifier_state *st, u32 fr
 	       : st->frame[frame + 1]->callsite;
 }
 
+/*
+ * The registers of @frame that are live where @st is. A state whose callee did not return goes to
+ * a landing pad that is not in the program yet and that reads R0, see bpf_site_has_value().
+ */
+static inline u16 bpf_frame_live_regs(const struct bpf_verifier_env *env,
+				      const struct bpf_verifier_state *st, u32 frame)
+{
+	u16 live = env->insn_aux_data[bpf_frame_insn_idx(st, frame)].live_regs_before;
+
+	if (st->unwound && env->has_throw && frame == st->curframe)
+		live |= BIT(BPF_REG_0);
+	return live;
+}
+
 static inline bool bpf_is_spilled_reg(const struct bpf_stack_state *stack)
 {
 	return stack->slot_type[BPF_REG_SIZE - 1] == STACK_SPILL;
@@ -2618,7 +2649,7 @@ const char *bpf_subprog_name(const struct bpf_verifier_env *env, int subprog);
 struct bpf_iarray *bpf_insn_successors(struct bpf_verifier_env *env, u32 idx);
 
 bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
-int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog);
+int bpf_cancelled_retval(struct bpf_verifier_env *env);
 bool bpf_prog_may_run_in_nmi(const struct bpf_verifier_env *env);
 bool bpf_obj_free_runs_dtor(const struct btf *btf, u32 btf_id);
 int bpf_iter_slots_valid_init(const struct bpf_func_state *state, int spi, const struct btf *btf,
diff --git a/kernel/bpf/const_fold.c b/kernel/bpf/const_fold.c
index 1a84ba1d27bf..17d208f1ed0e 100644
--- a/kernel/bpf/const_fold.c
+++ b/kernel/bpf/const_fold.c
@@ -306,7 +306,7 @@ int bpf_compute_const_regs(struct bpf_verifier_env *env)
 			 */
 			if (r == BPF_REG_0 && i + 1 < insn_cnt &&
 			    bpf_is_sync_callback_calling_insn(&insns[i]) &&
-			    bpf_is_unwind_goto(&insns[i + 1]))
+			    (bpf_is_unwind_goto(&insns[i + 1]) || env->has_throw))
 				continue;
 			switch (c->state) {
 			case CONST_ARG_CONST: {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index a20830a628e7..233eca6e0df0 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -597,7 +597,7 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 {
 	int n = 0;
 
-	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, s));
+	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env));
 	if (bpf_ret_reg_pair(env, s))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	buf[n++] = unwind_exit_insn(env, s);
@@ -1009,8 +1009,8 @@ static int emit_stack_check(struct bpf_insn *buf, int off)
  *	if (r10 is in the upper half of the kernel stack) goto body;
  *	bpf_prog_report_recursion();
  * bail:
- *	r0 = 0;
- *	exit;
+ *	r0 = bpf_cancelled_retval();
+ *	cancel_exit;			or exit, see emit_unwind_exit()
  * body:
  *
  * It is the stack as it is: whatever is there is counted, be it the callers of the prog in the
@@ -1022,8 +1022,7 @@ static int emit_stack_check(struct bpf_insn *buf, int off)
  * check_max_stack_depth() looked at together with that frame.
  *
  * A subprog that calls itself twice doesn't have to go deep to go on forever: hence may_goto.
- * Once the time slice of the invocation is over every call returns at once, and the frames
- * that are there come to an end.
+ * Once the time slice of the invocation is over the next call cancels the program.
  */
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env)
 {
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index bc6f2a8da05e..1b55e9158332 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1275,7 +1275,7 @@ static enum hrtimer_restart bpf_timer_cb(struct hrtimer *hrtimer)
 
 	key = map_key_from_value(map, value, &idx);
 
-	/* The verifier checked that return value is zero. */
+	/* The return value is ignored. It need not be 0 after unwind_exit or a cancellation. */
 	bpf_run_async_cb(prog, callback_fn, map, key, value);
 
 	this_cpu_write(hrtimer_running, NULL);
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index 0d88c3477652..466693fa0b80 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -245,7 +245,7 @@ int bpf_states_join(struct bpf_verifier_env *env, struct bpf_verifier_state *dst
 	bpf_equations_pre_join(env, dst, src, leftover_loop, leftover_loop && widen);
 	for (j.fr = 0; j.fr <= dst->curframe; j.fr++)
 		join_func(&j, dst->frame[j.fr], src->frame[j.fr],
-			  env->insn_aux_data[bpf_frame_insn_idx(dst, j.fr)].live_regs_before);
+			  bpf_frame_live_regs(env, dst, j.fr));
 	bpf_equations_post_join(env, dst, src);
 	dst->max_held_cnt = max(dst->max_held_cnt, src->max_held_cnt);
 	/*
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index c213e68ff8cb..ba402a4e10e9 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -99,6 +99,8 @@
  * cancellation on from its unwind label to the unwind_goto after its own call, see bpf_call_cb().
  * The frame that the kernel called leaves with exit, and the program returns the value of the
  * cancellation: bpf_cancelled_retval(), which goes by the program type.
+ * In a program with bpf_throw() the pad after a call passes on the R0 that it is
+ * entered with, and keeps it over its calls in a hidden word, the value word.
  *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
  * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
@@ -2268,6 +2270,13 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	return n;
 }
 
+/* The calls of the pad of @plan clobber the value that it has to pass on */
+static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+{
+	return bpf_site_has_value(env, plan->kind) &&
+	       (plan->nr_ents || plan->sections[BPF_PAD_RCU] || plan->sections[BPF_PAD_PREEMPT]);
+}
+
 /*
  * Emit the insns of the pad of @plan, a site in @subprog, except the last one, which leaves the
  * frame. The main pass does not see these insns, so the aux data that later passes look up for them
@@ -2276,9 +2285,12 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
-	int class, i, n;
+	int value_off = env->subprog_info[subprog].value_off;
+	int class, i, n = 0;
 
-	n = release_ents(env, plan, PAD_TURN_RCU_ITERS, buf, aux);
+	if (plan_saves_value(env, plan))
+		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_0, value_off);
+	n += release_ents(env, plan, PAD_TURN_RCU_ITERS, &buf[n], &aux[n]);
 	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_leaves(plan, class); i++)
@@ -2288,7 +2300,10 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_enters(plan, class); i++)
 			buf[n++] = enter_call(class);
-	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, subprog));
+	if (plan_saves_value(env, plan))
+		buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_FP, value_off);
+	else if (!bpf_site_has_value(env, plan->kind))
+		buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env));
 	if (bpf_ret_reg_pair(env, subprog))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	return n;
@@ -2682,6 +2697,7 @@ static int settle_slots(struct bpf_verifier_env *env)
 	for (s = 0; s < env->subprog_cnt; s++) {
 		env->subprog_info[s].slots = 0;
 		env->subprog_info[s].hidden_words = 0;
+		env->subprog_info[s].value_off = 0;
 		env->subprog_info[s].pend_off = 0;
 	}
 	for (s = 0; s < env->subprog_cnt; s++) {
@@ -3011,6 +3027,8 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_CONFLICT_NO_EXIT]		= "the function has no exit",
 		[BPF_CONFLICT_NO_PERFMON]	= "the program is loaded without CAP_PERFMON",
 		[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
+		[BPF_CONFLICT_NO_VALUE]		= "the value of unwind_exit is not a number",
+		[BPF_CONFLICT_NO_ROOM]		= "no room in the stack for the value",
 	};
 	int j;
 
@@ -3098,6 +3116,26 @@ static int skip_faults(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	return 0;
 }
 
+/*
+ * The pads of @sub keep the value over their calls in a hidden word of the frame, below the
+ * hidden slots. Nothing else writes it. Returns the reason of a conflict.
+ */
+static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info *sub)
+{
+	int err;
+
+	if (sub->value_off)
+		return 0;
+	sub->hidden_words++;
+	err = bpf_hidden_slots_fit(env);
+	if (err <= 0) {
+		sub->hidden_words--;
+		return err ?: BPF_CONFLICT_NO_ROOM;
+	}
+	sub->value_off = -(int)bpf_stack_depth_with_slots(sub);
+	return 0;
+}
+
 /*
  * Mark the records of the sites that the program keeps ('used'). The main pass cancels states at
  * more sites than that: the first pass takes the edge of may_goto in every loop that nothing else
@@ -3147,6 +3185,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 			if (!plan->used)
 				continue;
 			err = settle_plan(env, plan);
+			if (!err && plan_saves_value(env, plan))
+				err = take_value_word(env, bpf_find_containing_subprog(env, i));
 			if (err < 0)
 				return err;
 			plan->conflict = err;
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index feaab0485bdb..776fb82b11ec 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -177,7 +177,7 @@ u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_
 		aux = &env->insn_aux_data[bpf_frame_insn_idx(st, fr)];
 		bits = bpf_spi_to_xreg(bpf_stack_nr_slots(st->frame[fr]));
 		bitmap_zero(live, bits);
-		live[0] = aux->live_regs_before & XREG_REGS;
+		live[0] = bpf_frame_live_regs(env, st, fr) & XREG_REGS;
 		bpf_add_slots(live, aux->live_stack_before, bits);
 		bpf_add_cost(env, bitmap_weight(live, bits), BPF_COST_COPY);
 		for_each_set_bit(xregno, live, bits) {
diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 18f82546fa09..9201e3cbc448 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -269,12 +269,8 @@ int bpf_clean_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_s
 	err = bpf_live_stack_query_init(env, st);
 	if (err)
 		return err;
-	for (i = 0; i <= st->curframe; i++) {
-		u32 ip = bpf_frame_insn_idx(st, i);
-		u16 live_regs = env->insn_aux_data[ip].live_regs_before;
-
-		__clean_func_state(env, st->frame[i], live_regs, i);
-	}
+	for (i = 0; i <= st->curframe; i++)
+		__clean_func_state(env, st->frame[i], bpf_frame_live_regs(env, st, i), i);
 	bpf_equations_clean(env, st);
 	return bpf_renumber_ids(env, st);
 }
@@ -626,9 +622,8 @@ static bool loop_stack_safe(struct bpf_func_state *old, struct bpf_func_state *c
  * the type in the current state is meaningful.
  */
 static bool func_states_equal(struct bpf_verifier_env *env, struct bpf_func_state *old,
-			      struct bpf_func_state *cur, u32 insn_idx)
+			      struct bpf_func_state *cur, u16 live_regs)
 {
-	u16 live_regs = env->insn_aux_data[insn_idx].live_regs_before;
 	u16 i;
 
 	if (old->callback_depth > cur->callback_depth ||
@@ -664,7 +659,7 @@ bool bpf_state_subsumes(struct bpf_verifier_env *env, const struct bpf_verifier_
 
 	for (i = 0; i <= old->curframe; i++)
 		if (!func_states_equal(env, old->frame[i], cur->frame[i],
-				       bpf_frame_insn_idx(old, i)))
+				       bpf_frame_live_regs(env, old, i)))
 			return false;
 
 	if (!bpf_equations_subsume(env, old, cur))
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 784810772b11..9b000754ae2f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3489,6 +3489,7 @@ static int check_unwind_insns(struct bpf_verifier_env *env)
 			bpf_find_containing_subprog(env, i)->can_unwind = true;
 			seen = true;
 		}
+		env->has_throw |= bpf_is_throw_kfunc(insn);
 		if (!bpf_is_unwind_goto(insn))
 			continue;
 		seen = true;
@@ -12329,6 +12330,10 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			if (IS_ERR(branch))
 				return PTR_ERR(branch);
 			branch->unwound = true;
+			/* R0 has the value of the unwinding, also after a void function. */
+			if (env->has_throw)
+				mark_reg_unknown(env, branch->frame[branch->curframe]->regs,
+						 BPF_REG_0);
 		}
 
 		if (env->subprog_info[subprog].might_throw) {
@@ -20541,7 +20546,12 @@ static int check_global_subprog_return_code(struct bpf_verifier_env *env)
 	u32 i, nregs;
 	int err;
 
-	if (subprog_returns_void(env, subprog))
+	/*
+	 * R0 is checked at unwind_exit in a void function too: the landing pads of the callers
+	 * read it as a scalar, see check_func_call().
+	 */
+	if (subprog_returns_void(env, subprog) &&
+	    !bpf_is_unwind_exit(&env->prog->insnsi[env->insn_idx]))
 		return 0;
 
 	nregs = bpf_ret_reg_pair(env, subprog) ? 2 : 1;
@@ -20940,6 +20950,18 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
 }
 
 
+/*
+ * The program starts to unwind with the value in R@regno. In a program with bpf_throw() the landing
+ * pads that the verifier emits pass the value on, and the main program returns it. Nobody
+ * looks at what an async callback returns.
+ */
+static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name)
+{
+	if (env->cur_state->frame[0]->in_async_callback_fn)
+		return 0;
+	return check_return_code(env, regno, reg_name);
+}
+
 static int process_bpf_exit_full(struct bpf_verifier_env *env,
 				 bool *do_print_state,
 				 bool exception_exit)
@@ -21297,6 +21319,11 @@ static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 				env->insn_idx += insn->imm + 1;
 			return INSN_IDX_UPDATED;
 		} else if (opcode == BPF_EXIT) {
+			if (bpf_is_unwind_exit(insn) && env->has_throw) {
+				err = check_unwound_value(env, BPF_REG_0, "R0");
+				if (err)
+					return err;
+			}
 			return process_bpf_exit_full(env, do_print_state, false);
 		}
 		return check_cond_jmp_op(env, insn, &env->insn_idx);
@@ -21804,9 +21831,8 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 }
 
 /*
- * What @subprog returns when it is unwound, see unwind_frame(). No code of the program chooses that
- * value, so for the main program it is the one that refuses, drops or changes nothing. That is 0,
- * but:
+ * What the program returns when the verifier unwinds it, see unwind_frame(). No code of the program
+ * chooses that value, so it is the one that refuses, drops or changes nothing. That is 0, but:
  *
  *	tc					TC_ACT_SHOT, 0 is TC_ACT_OK
  *	lwt, flow dissector			BPF_DROP, 0 is BPF_OK
@@ -21814,20 +21840,19 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
  *	lsm, the hook returns an errno		-EPERM, 0 lets the operation go on
  *	the range is [1, 1]			1, hooks that cannot refuse
  *
- * Each is a value that check_return_code() lets the program return.
+ * Each is a value that check_return_code() lets the program return: no state is checked there with
+ * it, see unwind_frame().
  * Two values can be wrong in a way that is not known at load time: a cls_bpf classifier that is not
  * in direct-action mode takes 2 for a class, a stream parser of sk_skb takes 0 for a message that
  * is not complete.
  * An extension returns into the program that it extends, with the value of that program.
- * The exception callback returns in place of the main program.
+ * A subprog is left with the same value: its callers may pass it on, see bpf_site_has_value().
  */
-int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog)
+int bpf_cancelled_retval(struct bpf_verifier_env *env)
 {
 	struct bpf_prog *prog = env->prog;
 	struct bpf_retval_range range;
 
-	if (subprog && subprog != env->exception_callback_subprog)
-		return 0;
 	switch (resolve_prog_type(prog)) {
 	case BPF_PROG_TYPE_SCHED_CLS:
 	case BPF_PROG_TYPE_SCHED_ACT:
@@ -22160,6 +22185,8 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
  * release_frame_resources(), the value in place of the result, then unwind_exit, or exit in a frame
  * that the kernel called. What is left of @st goes where the frame returns to, through the
  * worklist like every other state. @st is taken.
+ * The value was checked where it was made, see check_unwound_value(): on the way it is joined and
+ * widened like any other number, and what comes out of a global subprog is not known.
  *
  * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
  * goes on, and a pass that keeps more apart may have no such state.
@@ -22192,6 +22219,9 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 			goto out;
 		if (!plan->conflict)
 			plan->conflict = frame_cannot_unwind(env, st);
+		if (!plan->conflict && bpf_site_has_value(env, kind) &&
+		    frame->regs[BPF_REG_0].type != SCALAR_VALUE)
+			plan->conflict = BPF_CONFLICT_NO_VALUE;
 		certain = site_is_certain(env, plan, insn_idx);
 		/* there is no other way out */
 		if (plan->conflict && bpf_pad_must_unwind(env, plan) && certain) {
@@ -22209,11 +22239,12 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	err = release_frame_resources(env, bpf_pad_plan(&env->insn_aux_data[insn_idx], kind));
 	if (err)
 		goto out;
-	bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0],
-				  bpf_cancelled_retval(env, frame->subprogno));
+	if (!bpf_site_has_value(env, kind)) {
+		bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], bpf_cancelled_retval(env));
+		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
+	}
 	if (bpf_ret_reg_pair(env, frame->subprogno))
 		__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
-	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
 	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
 
 	st->unwound = sub->bail_unwinds && !frame_is_top(st);
@@ -22232,7 +22263,9 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
-	if (!st->curframe && st->instance_id) {
+	if (frame_is_top(st)) {
+		err = PROCESS_BPF_EXIT;
+	} else if (!st->curframe && st->instance_id) {
 		/*
 		 * The states that leave the function are compared as if they were at one exit, so
 		 * leave the loops first. A recursion is not left, see loop_stack_pop().
@@ -22243,7 +22276,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 			leave_loops(frame, cnt);
 			bpf_equations_clean(env, st);
 		}
-		err = exit_func_on_its_own(env, env->subprog_info[frame->subprogno].exit_idx);
+		err = exit_func_on_its_own(env, sub->exit_idx);
 	} else {
 		err = process_bpf_exit_full(env, &print_state, false);
 	}
-- 
2.53.1-Meta

