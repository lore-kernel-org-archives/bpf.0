Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100220;
	b=4DC6Y972TBkW7J7g023w+qQHbl/XhsFjThHPhlxnUDTmkQC274YUh/yhC8kqCusay6U9
	 3eg3B4gc6WA3OTR/PZHA5Oyoy7aIte2BLOvFBlrmG3ZDLYDzs7XPiz6LBX0BnjnzMTE0M
	 QaVO4CQ2i0C+Mrj6vMhyVeBU8C2A/3brZmX7aff+elUviaRYuB28PqZPtoZecq4qC+Bfv
	 gYzBNTeq95E+71BfjcNdyuUeImJpq9aqXKVcQTjY8IslH+HUfqP0Llc6hAbD6FVLwUXWJ
	 LGhbS2YoLSSqQFUWXA1ct9quif7qfx3pJGuu4vdPWNVGSAU0fI/Dd9rO6ZBwmMvYx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=aimzqgpvR1cCTkhglNgD8/mwh5WIGxzNNgHZhwkLL7w=;
	b=UMNJx8m9nH+UDy4ocrRbOdVhCbr2jKrvJsDvez1cSqqJU460iMgZYwFyKvtq1zj9vw8L
	 ocJy6MhoB21M2GGxNf09TrGuY9lXPRfany5QeUXNtd/94GqetHETXlBlpRsOGdzqgXwxq
	 GafKWHkwu00x1vr1ct/PnidAX4P7fAAO+9C+BBmGyiKw689Uyjj12PdBtTjD43Px7zAKf
	 zprSOM3hl3MPgbh+gzuWBw4FH0NvaI8ZfsDg2MljJ/XuaUrjSzMiCo4Hp6yBYfUR29uVg
	 y84/zGPgAxL4CYOVjhUIZCbx0mFzYkEmfnNcW4lsK2SGN3LikPm7I2uMndRIeTtQeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0DDqyol;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FF4606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0DDqyol
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8539980fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100218; x=1796705018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aimzqgpvR1cCTkhglNgD8/mwh5WIGxzNNgHZhwkLL7w=;
        b=c0DDqyoljxIwawLHVMWtfNWXajRn1u5QltwiFeoRR39BSSJKHB90GiF4a8AUUx2r9s
         HF25+2C+ELWq+akgXEtBafyRgmR/JM/yWzNqi6QM2QkTfqh8Kb4oWXl4l9Qh6Epa0kZZ
         camQ+4QuwnRV+lK6xRJ0c34QMx2qNbUS0odN+bjEgOGr1nSWl1HulJYRhBANvmSHYLec
         1A1D/lS9lDKSP8mObrFvWu23rfaUawlA5wqY6LOZp77s7dzDUd90pjNuZATLEGw401zm
         x653smrxKJU9UF4uU09qk0wnEEwWZbAehgYh7Rb8RHnMSVpHkrFRrer0WgdXSAex0Au8
         9y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100218; x=1796705018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aimzqgpvR1cCTkhglNgD8/mwh5WIGxzNNgHZhwkLL7w=;
        b=NeQ+xUi9iPxTkwNJwTop8m/yn91c6kjAREuDdt+A3NOygua7T2Ng2qaIOOfiiuhbsr
         uoA21m+Mf0SXw0w300MfSsqJS9XJRVdC7nRMhFZPJy4lx4V4VPZ/FGl6Ky6rIgkLo3BY
         SiJ/IeMAhbalUc/jkdL2TLWH0lVRFFOB1q4dkezRFnMi7lhzSgbJLzQR3HjOch6idfhT
         rInDdDqqImH2LcgvG4/zKwYm8op35ZoCY0vOdTnczNj211y1OnllAMe7lxc9TCHTa4wz
         88BwDRZQRsJlZpACQt3KpUxZLiIxqv3FldH38TD52f/CYvFh3qJGQiC/i3ttlUbKU1tG
         zHOw==
X-Gm-Message-State: APuU4Z/CZIiOrgWDvseSbVLFyKMJao7U8h73UvpxbpKqesjHOdDpmBwS
	UszLrzhvdYA0XwfHntVC48bj3zvTWH7flc2iPbB3o9+6AZosUO1RD9IqtwKdyiZyYAU=
X-Gm-Gg: AZFdTZcHR7O6V7H4N6VNSxizUz+qTNG52O/hVP8QvfkspecZpjlDFESBAtAz7OkAGG2
	dR0TwRIae+HmSSqiYoiOWSP9yq8jr56NFXKlI399M8i5jdQOxZJYxnzvkc2IovU+Kb8RCqRxGEv
	bW+qs/LyhyH00QRtjEWtpPAx6IhsV5fSuCocHfXNvQ5SB5Fx8KmD6pVHEDL4npfbJVthtNQOzjP
	JdwOekooTWx63Mo2hrRa/AMM9zs0WtLaxAWk2jtEP84gAt3TNZj7iAeW828z4wHlkiZCyd1Jb7i
	vB/V7Pgnvz7jcKMbZMW65xz6wZmbWxIXCZN2WyOak+eTgeW5ZphAXSrYUV14H7sUB/MIDsq95xK
	lqRs8j2pz94IrzUHc6eYEH2erKs6YUfWnxsFRruHnzcFhk41U/EhCO6setOOCGqc592+kIdnjBv
	Nn4sn+9CRWJXSd2pu+lNFq57y5nY0AMSXqMdnVTpU597Tu2clzSjwvY0hOTK+ovhsnP0vHyLF/m
	tHnTdNeiOwrKB6+wFYnbS2ax4B0QNASETpVLN9Jap84O4A5/dRoWonkmPSPfpDzich9wDBdfwyl
	0149ZoJS2s+VwsHiEpYNP7411BYmBJXxez3TGBfc6SqQpokpK5GTqsFfaKR5y1xi5ssAJeW3r27
	FWvIxWHHSTlxxApC+lIv4MO2hYqyRMVhPLR4=
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id 006d021491bc7-71b39404b4dmr27498963eaf.14.1796100218475;
        Mon, 30 Nov 2026 20:43:38 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f3964sm24983954a34.14.2026.11.30.20.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:37 -0800 (PST)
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
Subject: [PATCH bpf-next v1 69/73] bpf: Tell struct_ops when a program was cancelled
Date: Tue,  1 Dec 2026 05:39:36 +0100
Message-ID: <180df8546fd4e33593235d9d7b327b34ed251768.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12730; h=from:subject:message-id; bh=oNLb0sqE4jSGXqra0T9H2GCfC2TpPEyriS/ISbE/iao=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4nsk2j1HMWH7vqTD1UGv13qlLdWf0G4Wuh/kd+TLP+l Pj/dUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIk8v8rIcLd40dbgpV1LhLM6j4cG7x ZeeGjyraucG3g3lIcp7759NoGR4f6k+3uOnuOewWZUu39uvV1JcduMI4nWe58faH8xr2PCenYA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the kernel code that calls a struct_ops program cannot tell a
program that was cancelled from one that ran to its end. A cancelled
struct_ops program returns 0, and what 0 means is up to the struct_ops.
For ops.select_cpu() of sched_ext it is a CPU. The work of the program is
also left half done. When ops.enqueue() of sched_ext faults in arena
before it queues its task, the task is in no queue, and sched_ext keeps
calling the scheduler until its watchdog finds a task that has not run.

Add a callback, ->cancelled(), to struct bpf_struct_ops. In a program of a
struct_ops that sets it, the landing pad that returns to the kernel calls
it after all frames have released what they held:

  pad: r1 = r6
       call bpf_task_release
  +    r1 = prog->aux
  +    call bpf_prog_report_cancelled    <- calls st_ops->unwound(prog)
       r0 = 0
       exit

Only landing pads that end with exit get the call. They belong to the
functions that only the kernel calls: the main program, and an async
callback for which the verifier finds no caller in the program. Every
other landing pad ends with cancel_exit, and the cancellation continues in
the caller.

Three cases need care:

- An async callback that may have a caller in the program has landing
  pads that end with cancel_exit. When the kernel called such a callback
  and cancels it, the struct_ops is not told yet.
- The landing pads of the exception callback make no call. The landing
  pad of the main program that calls it has called ->cancelled() before.
- The call is also made where the program's own unwinding ends the
  program, at a call without unwind_goto to which an unwind_exit comes
  back. An unwinding that the program catches is not reported.

->cancelled() runs in the context of the kernel code that called the
program, with the locks that this code holds, and it can be reentered. It
must not sleep or take a lock that is held around a call of a program.

An async callback can run when no struct_ops map holds the module of the
struct_ops any more. So a struct_ops program now holds a reference on that
module, and drops it after the grace period that waits for the program to
stop running. A module therefore cannot be unloaded while a program of one
of its struct_ops is loaded, also when no struct_ops map exists.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h          | 13 +++++++++++++
 include/linux/bpf_verifier.h |  7 ++++---
 include/linux/filter.h       |  1 +
 kernel/bpf/core.c            | 12 ++++++++++++
 kernel/bpf/pads.c            | 34 +++++++++++++++++++++++++++++++++-
 kernel/bpf/syscall.c         |  7 ++++++-
 kernel/bpf/verifier.c        |  8 ++++++++
 7 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a8e9d12dbe80..269ad54faf5b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2297,6 +2297,18 @@ struct btf_member;
  *	      reason, if this callback is not defined, the check is skipped as
  *	      the struct_ops map will have final verification performed in
  *	      @reg.
+ * @cancelled: A callback that is invoked when an invocation of a program of
+ *	       this struct_ops, an op or an async callback of one, was unwound
+ *	       up to the kernel, before the invocation returns. No path of the
+ *	       program chose what it returns then: it is 0, NULL for a pointer,
+ *	       or what bpf_throw() was passed. A struct_ops that cannot take
+ *	       this for the result of an op reacts here. The callback runs in
+ *	       the context of the program, which for an op is that of its caller
+ *	       with the locks that it holds, and it can be reentered. It must
+ *	       not sleep and must not take a lock that is held around a call of
+ *	       an op: it notes the event and defers the rest. A program of the
+ *	       struct_ops holds a reference on @owner for as long as it lives,
+ *	       so the callback is there whenever one runs.
  * @cfi_stubs: Pointer to a structure of stub functions for CFI. These stubs
  *	       provide the correct Control Flow Integrity hashes for the
  *	       trampolines generated by BPF struct_ops.
@@ -2333,6 +2345,7 @@ struct bpf_struct_ops {
 	void (*unreg)(void *kdata, struct bpf_link *link);
 	int (*update)(void *kdata, void *old_kdata, struct bpf_link *link);
 	int (*validate)(void *kdata);
+	void (*cancelled)(const struct bpf_prog *prog);
 	void *cfi_stubs;
 	struct module *owner;
 	const char *name;
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f71f116f74f3..112354168ce7 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -561,14 +561,15 @@ enum bpf_stuck_by {
 
 /*
  * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
- * the call. The 5 are two insns that save the value, two that load the value, and 'r2 = 0'.
- * emit_pad() adds the insn that leaves the frame, or the call of the exception callback.
+ * the call. The 8 are two insns that save the value, three that tell the struct_ops, two that
+ * load the value, and 'r2 = 0'. emit_pad() adds the insn that leaves the frame, or the call of
+ * the exception callback.
  */
 #define BPF_PAD_MAX_SECTIONS	8
 #define BPF_PAD_MAX_ENTS	8
 #define BPF_PAD_MAX_ARGS	2
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
-				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 5)
+				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 8)
 #define BPF_PAD_MAX_CANDS	6
 /* The most save words of a function, see 'save_off' of struct bpf_subprog_info */
 #define BPF_PAD_MAX_SAVES	BPF_PAD_MAX_ENTS
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 74e61ef02285..16ab07f41aae 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1505,6 +1505,7 @@ void bpf_timed_may_goto_check_time(const struct bpf_prog *prog);
 void bpf_timed_may_goto_save(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved);
 void bpf_timed_may_goto_restore(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved);
 u64 bpf_prog_report_recursion(void);
+u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux);
 bool bpf_helper_changes_pkt_data(enum bpf_func_id func_id);
 
 static inline bool bpf_dump_raw_ok(const struct cred *cred)
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 288963919afd..588800956bea 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4138,6 +4138,18 @@ u64 bpf_prog_report_recursion(void)
 	return 0;
 }
 
+/*
+ * Called by the landing pad that ends an invocation, when the frames have released what they held.
+ * What the value of an unwound op means is up to the struct_ops. This is the context of the
+ * program, with the locks of the caller of the op: see what ->cancelled() may do.
+ * Only programs of a struct_ops that has the callback call it, see bpf_pad_insns().
+ */
+u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux)
+{
+	aux->st_ops->cancelled(aux->prog);
+	return 0;
+}
+
 u64 bpf_check_timed_may_goto(struct bpf_timed_may_goto *p)
 {
 	u64 time = ktime_get_mono_fast_ns();
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 8c77525f4967..df0c8b211048 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2593,6 +2593,31 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	return n;
 }
 
+/*
+ * The kernel called @subprog, and its pads end the invocation with exit: the main program, whose
+ * unwind_exit is exit to the JITs as well, see bpf_prog_can_unwind(), and an async callback that
+ * cannot leave unwound, see unwind_exit_insn(). They tell a struct_ops that wants to know, see
+ * bpf_prog_report_cancelled().
+ * An async callback that can leave unwound has callers in the program, or is expected to. It has
+ * one pad for all its frames, which ends in cancel_exit, or in unwind_exit for what the program
+ * unwinds, and cannot tell who called. Such a pad tells nobody.
+ * A pad that ends the invocation tells whatever its site is: also the pad of a call without
+ * unwind_goto to which unwind_exit of a callee came back, which is an unwind of the program's own.
+ * That tells about more than the kernel has stopped, and it misses nothing that the kernel has: such
+ * a pad of the main program calls the exception callback, which the kernel can unwind in turn, and
+ * the pads of that callback tell nobody.
+ * The exception callback is called by a pad of the main program, which has told already.
+ */
+static bool pad_reports(const struct bpf_verifier_env *env, int subprog)
+{
+	const struct bpf_struct_ops *st_ops = env->prog->aux->st_ops;
+	const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+
+	if (!st_ops || !st_ops->cancelled || sub->is_exception_cb)
+		return false;
+	return !subprog || (sub->is_async_cb && !sub->bail_unwinds);
+}
+
 /*
  * Does the pad of a site of @kind in @subprog pass R2 on with R0, see bpf_pad_passes_on()? Only in
  * a subprog that returns two registers. Its other pads leave with 0 in R2.
@@ -2608,7 +2633,8 @@ static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_
 {
 	return (bpf_site_has_value(env, subprog, plan->kind) ||
 		bpf_pad_passes_on(env, subprog, plan->kind)) &&
-	       (plan->nr_ents || plan->sections[BPF_PAD_RCU] || plan->sections[BPF_PAD_PREEMPT]);
+	       (plan->nr_ents || plan->sections[BPF_PAD_RCU] || plan->sections[BPF_PAD_PREEMPT] ||
+		pad_reports(env, subprog));
 }
 
 
@@ -2620,6 +2646,7 @@ static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_
 int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
+	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)env->prog->aux) };
 	int value_off = env->subprog_info[subprog].value_off;
 	int src = bpf_site_value_reg(plan->kind), dst = BPF_REG_0;
 	bool passes_on = bpf_pad_passes_on(env, subprog, plan->kind);
@@ -2645,6 +2672,11 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_enters(plan, class); i++)
 			buf[n++] = enter_call(class);
+	if (pad_reports(env, subprog)) {
+		buf[n++] = ld_aux[0];
+		buf[n++] = ld_aux[1];
+		buf[n++] = BPF_EMIT_KERNEL_CALL(bpf_prog_report_cancelled);
+	}
 	if (bpf_site_is_cancelled(plan->kind) && env->has_throw) {
 		/* the value of the first cancellation, which the entry of the cleanup pad stored */
 		buf[n++] = BPF_LDX_MEM(BPF_DW, dst, BPF_REG_FP, value_off);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 70112c2c1e40..15738dc042a3 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2463,6 +2463,9 @@ static void __bpf_prog_put_rcu(struct rcu_head *rcu)
 {
 	struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
 
+	/* A prog that ran until now may have called ->cancelled(), which is code of the module */
+	if (aux->prog->type == BPF_PROG_TYPE_STRUCT_OPS)
+		module_put(aux->mod);
 	btf_put(aux->btf);
 	kvfree(aux->jited_linfo);
 	kvfree(aux->linfo);
@@ -2490,7 +2493,9 @@ static void __bpf_prog_put_rcu_tasks(struct rcu_head *rcu)
 
 static void __bpf_prog_put_noref(struct bpf_prog *prog, bool deferred)
 {
-	module_put(prog->aux->mod);
+	/* A struct_ops prog keeps its module over the grace period, see __bpf_prog_put_rcu() */
+	if (prog->type != BPF_PROG_TYPE_STRUCT_OPS)
+		module_put(prog->aux->mod);
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	kfree(prog->aux->ctx_arg_info);
 	if (prog->aux->attach_btf)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d154a7891d07..4506ff1fbcbf 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -25643,6 +25643,14 @@ static int check_struct_ops_btf_id(struct bpf_verifier_env *env)
 
 	prog->aux->st_ops = st_ops;
 	prog->aux->attach_st_ops_member_off = member_off;
+	/*
+	 * The program holds the module of its struct_ops for as long as it lives: an async callback
+	 * of the program can run when no struct_ops map holds the module any more.
+	 */
+	if (env->attach_btf_mod) {
+		__module_get(env->attach_btf_mod);
+		prog->aux->mod = env->attach_btf_mod;
+	}
 
 	prog->aux->attach_func_proto = func_proto;
 	prog->aux->attach_func_name = mname;
-- 
2.53.1-Meta

