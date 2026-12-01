Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100033;
	b=gUd/P+WK6qC5+oM9AhvZvc0Wj2LAfXqcOZQwzPaKY57fBOiEgdWLgnPkY42eO/Ji8hmP
	 fLVl9UDW2mRQ8x2C13FBnIT0Pm4UYSJiLTB0QDgJVyF5nlcDZJARrxIcakQEPAm+QwySy
	 HlgqJq8CYdMr8IXCGuHImOQOwOqvFbz3twEmvB2MNiMDFHajVCOAUgkrUsvRHawWYozm2
	 bKbN9bmOk9vHf819Rnj+DVv+LiL3af8D2TwWEJvlHV7Tlg9p+thrz1z3k4iYZXEO/v2ip
	 vlr+11yFCLEiegeEfVMuINiWTNWnTfV3LDn+n0dJl6sGkc0PvRNqAKj6r39rvdaDqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=E2S+gFdVXN44eg6Brw0p7YaDbyl+zeP7k/63sh9bpO0=;
	b=jjItoY7GQhUQaOOjrjSfqwANcCOpxqu09F1dsPdSu+yN/ecLWDbHZOAMOaWbiwDYmcwY
	 FDHpsGqMVVzYXQaKte6PQDZ/3WVodUjAGFbEuI8f2+5TLgupnBJHpcsqoK0ZnepSBwK18
	 AVjRlXLUYfTp5hP5n+zuuZRonZFykqHpEGgxaOSG5GT34EY6xxyf1KYcu2OLH9wa53EbO
	 rMEJx1FTHu1bRQQRs/7/aRZlzcUy9IeVL7xnSRUENh7OEDx/JEiKTMw0VIi5dVekg4UdF
	 rEFGOm03kbjy40mtBaubgtSiWt5S7Mg6F4D8jr/QCkAy1RsaLT6JRCVsjNOHsxPHF9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztgQ6JNw;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ADB606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ADB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztgQ6JNw
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso4924765a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100032; x=1796704832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2S+gFdVXN44eg6Brw0p7YaDbyl+zeP7k/63sh9bpO0=;
        b=ztgQ6JNw+E1BOgySk3zWgCu7BMCIDVCNHnnOp+9hNzzFbhjA6lHLnAn8LqmpAWFo49
         f8AEGFowNnkfpdkSgOaw9xr00L56HHzUYrfz+hO112Ld/uPSpH40NdgR16dJRu4pdYJ8
         NpxhEnlkQjznaBFKsy2IsWwFx9/swR507n+rgXlmNNd23vDtpam+jrr6BrFJOzaT8V0T
         MGuGTXirV+VJNN3sqDWbIm4VP0y9zaem4zOn6mSm21UiKiIjNtWNHPT5nciR6wJPfQH0
         ORn1SXYwL6QF+7OZ1tGu8LqA7auJd8my3RCt/4hMyBCMY274bHmyhtdiFF88aQvn3+te
         3bjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100032; x=1796704832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2S+gFdVXN44eg6Brw0p7YaDbyl+zeP7k/63sh9bpO0=;
        b=j4oxqXdKkO2On1fj3uH2Zs2sjiPB2SjzXGTJpAKKYFCvMAbUw0P0wjU3QnlPr98Q7P
         pOJbcHYVA8WTxJUFQuG4anKVktB6rk4zDb36oLRg1tr2HxlLyFG54SvKrIqJDJPGW8rp
         rIV3ZIBdlFp/tZ9q09updIqXxz446b7NqCQe4yFFQl45eXPw7fZKklByBrcSlxw6PZoL
         lZeqXeF4Cj8Fn5opvxRg9xQReerilNYi40ttpOcX/6HOQa5TDDnYVl7fG9nLZ6q2ejIM
         eIUM4G51yzAie/61AkCudmkxuW8FaKnM7ites34zajP78k/HZOwbCensaL4OzQWYytpi
         OjWA==
X-Gm-Message-State: APuU4Z+SBOoJVVPdSAUP5BMKN62QzgcdY7s3AK6lJIKONtnEySQDYimq
	Mgwm5WLQnMxAH1ZUD87p5cGd+AFRchyDi0Ig0/hYQ8vJ1dBAx6actjblM5AnryRTL5o=
X-Gm-Gg: AZFdTZe4+s0g7sFQ5Et9FVuOkRH24FoIy4Ju3LJdulDMl8iqH15kSjmZla++bnPXzR8
	REO2FSr57yPGcZxjF9jSw+jgDm3R9ZrfNDCFWCYzIY2+3GMQP1+Ys+kUKoSbPTJTkvLmNmaEnKn
	UvhQ53EM1ZzcjNcMVGB/eH47/n/tKamCXgKQ9yaVZrk3CqgbAld8rUSAvyA5/c9kRG3jp4IbJfw
	ds4TM49b5J/RFQSifl1cu0xfy9bUTmd3Fr8P4RAQuFPA/qDsOCv0WojSOOdyzYjIarSOZ8rUlVP
	xfvu6rpzPpJ/IKXqJVjGam9jw3HkojiYV/jWfVk2YxznbbWdxqaqNxST1fWgcMuRyAX2iI4fKhB
	l5B9FvfCeyyMsvmysb/rIYpsjzJuTKtSA12rDnoArZj5+7YPy095zVxEUkWHV8ZE3obanxEyDZm
	c0WNvqJQ36g4TsWZTKtI3LdMMpJh2KdCLZE2znQOYUvLr/C2hWQzTqLjeTaMtMh9Is76Z0EH02b
	4VWzH9Ph5EjXP+qabZ05T7jtTgSSfh5VQj8wXemwPjXp5uNIbI1LCbFlPPfFwgHQq0zI9C0WCRJ
	IVpBhs8bGWTzW5ORhu5moiDcpvscysk2nbhbp2XbgwzcFLaeBaMhKd7MvFe5WUnPukoz2S19+x2
	5OneQ/G7tQink+fNEALDCAHHqKwZi2VYlfDQ9
X-Received: by 2002:a05:6820:603:b0:71b:1324:ce4 with SMTP id 006d021491bc7-71b3956e47cmr29306496eaf.34.1796100031750;
        Mon, 30 Nov 2026 20:40:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e4a6dsm25386334eaf.13.2026.11.30.20.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:30 -0800 (PST)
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
Subject: [PATCH bpf-next v1 12/73] bpf: Choose what a cancelled program returns by its type
Date: Tue,  1 Dec 2026 05:38:39 +0100
Message-ID: <892d48783257dae42f92693ec67984cb27535dca.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17261; h=from:subject:message-id; bh=nnFhx9ZMuWqJPiG1yZ2PmSyxWaZ7fdR2A5PyUT9IyMc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb07APYetSxtC5BSfLRdc8Pkv//JzezLPSV2ZvLBnuth6 e9ajHaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZgIUw4jwyOeD/WtkYxfehI3712ZJJ oTkP/TzveJRMO37/l+Vyf83cDw33VVWdXcSps1LybFzViybde8+V5LW9Ur5ugsWqireSn6PCsA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When the time of a program is up, a may_goto of the verifier ends the main
program with 'r0 = 0; exit'. The kernel has cancelled the program: it
ended the program before the program's own code returned, so no code of
the program chose the return value. For an LSM hook that returns an errno,
0 means "allowed": a program that denies on every path lets setpriority()
succeed when its loop runs too long. In the same way a tc program whose
every path drops lets the packet pass.

Add bpf_cancelled_retval(), which gives the value that a cancelled program
returns to the kernel: the one that refuses, drops or changes nothing. It
is always a value that check_return_code() accepts:

  program type                      0 means              returns
  tc, act, tcx, netkit              TC_ACT_OK: passes    TC_ACT_SHOT
  lwt_in, out, xmit, seg6local      BPF_OK: passes       BPF_DROP
  flow dissector                    BPF_OK: the keys     BPF_DROP
                                    are taken as is
  syscall                           all was done         -ECANCELED
  LSM hook that returns an errno    allowed              -EPERM
  hooks with the range [1, 1]       not valid            1
  xdp                               XDP_ABORTED: drops   XDP_ABORTED
  netfilter                         NF_DROP: drops       NF_DROP
  sk_skb, sk_msg, sk_reuseport,     SK_DROP: drops       SK_DROP
  sk_lookup
  socket filter, cgroup skb, sock,  drops or denies      0
  sock_addr, device, sysctl,
  sockopt
  every other type                                       0

The hooks with the range [1, 1] are cgroup/recvmsg4, getsockname4 and
their like, and lsm_cgroup on a void hook. The main program returns the
value, and so does the exception callback. An extension returns the value
of the program type that it extends. A subprog and an async callback keep
'r0 = 0'.

What changes for programs that load today:

- A program on an LSM hook fails one operation when its time is up, a tc
  or lwt program drops one packet, and a syscall program returns
  -ECANCELED.
- At a hook with the range [1, 1], in the exception callback and in the
  main program of an extension, may_goto left the loop until now. Now it
  ends the program.
- An extension whose main program has unwind_exit no longer loads. It
  could unwind into the program that it extends, which was verified
  without it.

Three values can be wrong in a way that is not known at load time: a
cls_bpf classifier that is not in direct-action mode takes 2 for a class,
a stream parser of sk_skb takes 0 for a message that is not complete, and
a socket filter that selects a socket of a reuseport group takes 0 for the
first socket. A struct_ops program returns 0, which its caller may take
for success. A later patch lets a struct_ops choose the value.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  |  4 +-
 include/linux/filter.h                        |  5 +-
 kernel/bpf/fixups.c                           |  2 +-
 kernel/bpf/verifier.c                         | 95 +++++++++++++------
 .../selftests/bpf/prog_tests/unwind_attach.c  |  6 +-
 .../selftests/bpf/progs/verifier_barrier.c    |  2 +-
 .../selftests/bpf/progs/verifier_budget.c     |  7 +-
 tools/testing/selftests/bpf/verifier/calls.c  |  1 +
 8 files changed, 82 insertions(+), 40 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 2d214bc24db1..bc5c9b13fc64 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -610,8 +610,6 @@ struct bpf_verifier_state {
 	);
 	u32 curframe;
 	bool in_sleepable;
-	/* a global function or an extension, and what it calls: exit of frame 0 is not the end */
-	bool callers_unknown;
 	/* The callee left with unwind_exit. Next insn is unwind_goto. */
 	bool unwound;
 	/*
@@ -619,6 +617,7 @@ struct bpf_verifier_state {
 	 * and their packet pointers are not in the state, see bpf_flow_return().
 	 */
 	bool changed_pkt_data;
+	u8 unused;	/* the join_key has no holes */
 	);
 	/* Not zero in a function that is verified on its own, see bpf_flow_call() */
 	u32 instance_id;
@@ -2226,6 +2225,7 @@ static inline int bpf_head_guard_target(const struct bpf_verifier_env *env, int
 	return aux->guard_at_header ? aux->guard_to : -1;
 }
 bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
+int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog);
 
 /* The first field that ends behind 'off'. The fields are sorted and do not overlap. */
 static inline u32 btf_record_first_field(const struct btf_record *rec, s64 off)
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 4aad10c3c8e9..5e30a4e70660 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -306,8 +306,7 @@ static inline bool bpf_is_unwind_exit(const struct bpf_insn *insn)
 }
 
 /*
- * The caller of the main prog doesn't tell unwind_exit from exit. An extension
- * is different: its caller is the caller of the subprog that it replaced.
+ * The caller of the main prog doesn't tell unwind_exit from exit.
  * An exception callback returns from the frame of the main prog. After freplace
  * or a tail call it returns to a prog that wasn't verified with the callback.
  */
@@ -315,7 +314,7 @@ static inline bool bpf_prog_can_unwind(const struct bpf_prog *prog)
 {
 	if (prog->aux->exception_cb)
 		return false;
-	return bpf_is_subprog(prog) || prog->type == BPF_PROG_TYPE_EXT;
+	return bpf_is_subprog(prog);
 }
 
 static inline bool insn_is_zext(const struct bpf_insn *insn)
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index f3faa7c300ec..54dcfb3faa42 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -577,7 +577,7 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 
 	if (!env->bypass_spec_v1)
 		buf[n++] = BPF_ST_NOSPEC();
-	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, 0);
+	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, s));
 	if (bpf_ret_reg_pair(env, s))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	buf[n] = BPF_EXIT_INSN();
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 36024c4df4af..72670bf3c129 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3408,6 +3408,11 @@ static int check_unwind_insns(struct bpf_verifier_env *env)
 		verbose(env, "JIT does not support unwinding\n");
 		return -ENOTSUPP;
 	}
+	/* An extension must not unwind into the program that it extends. */
+	if (env->prog->type == BPF_PROG_TYPE_EXT && env->subprog_info[0].can_unwind) {
+		verbose(env, "unwind_exit in the main program of an extension\n");
+		return -EINVAL;
+	}
 	env->prog->jit_required = 1;
 	env->prog->aux->can_unwind = env->subprog_info[0].can_unwind;
 	return 0;
@@ -11722,7 +11727,6 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 	entry.speculative = state->speculative;
 	entry.in_sleepable = state->in_sleepable;
 	entry.suspect_loops = state->suspect_loops;
-	entry.callers_unknown = state->callers_unknown;
 	init_func_state(env, callee, BPF_MAIN_FUNC, 0, subprog);
 	/* the frame that says so is not there when the function is verified */
 	callee->in_rcu_callback_fn = in_rcu_callback(env);
@@ -12843,8 +12847,7 @@ static bool returns_to_kernel(const struct bpf_verifier_state *state)
 {
 	const struct bpf_func_state *frame = state->frame[0];
 
-	return !frame->in_async_callback_fn &&
-	       (!state->callers_unknown || frame->in_exception_callback_fn);
+	return !frame->subprogno || frame->in_exception_callback_fn;
 }
 
 static int check_reference_leak(struct bpf_verifier_env *env, bool exception_exit)
@@ -21508,14 +21511,60 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 	return enter_callback(env, false, NULL);
 }
 
-/* Can the main program return 0? */
-static bool zero_is_valid_retval(struct bpf_verifier_env *env)
+/*
+ * What @subprog returns when it is unwound, see push_unwind_exit(). No code of the program chooses
+ * that value, so for the main program it is the one that refuses, drops or changes nothing. That
+ * is 0, but:
+ *
+ *	tc					TC_ACT_SHOT, 0 is TC_ACT_OK
+ *	lwt, flow dissector			BPF_DROP, 0 is BPF_OK
+ *	syscall					-ECANCELED, 0 tells user space that all was done
+ *	lsm, the hook returns an errno		-EPERM, 0 lets the operation go on
+ *	the range is [1, 1]			1, hooks that cannot refuse
+ *
+ * Each is a value that check_return_code() lets the program return.
+ * Two values can be wrong in a way that is not known at load time: a cls_bpf classifier that is not
+ * in direct-action mode takes 2 for a class, a stream parser of sk_skb takes 0 for a message that
+ * is not complete.
+ * An extension returns into the program that it extends, with the value of that program.
+ * The exception callback returns in place of the main program.
+ */
+int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog)
 {
+	struct bpf_prog *prog = env->prog;
 	struct bpf_retval_range range;
 
-	if (program_returns_void(env) || !return_retval_range(env, &range))
-		return true;
-	return range.minval <= 0 && range.maxval >= 0;
+	if (subprog && subprog != env->exception_callback_subprog)
+		return 0;
+	switch (resolve_prog_type(prog)) {
+	case BPF_PROG_TYPE_SCHED_CLS:
+	case BPF_PROG_TYPE_SCHED_ACT:
+		return TC_ACT_SHOT;
+	case BPF_PROG_TYPE_LWT_IN:
+	case BPF_PROG_TYPE_LWT_OUT:
+	case BPF_PROG_TYPE_LWT_XMIT:
+	case BPF_PROG_TYPE_LWT_SEG6LOCAL:
+	case BPF_PROG_TYPE_FLOW_DISSECTOR:
+		return BPF_DROP;
+	case BPF_PROG_TYPE_SYSCALL:
+		return -ECANCELED;
+	case BPF_PROG_TYPE_XDP:
+		return XDP_ABORTED;
+	case BPF_PROG_TYPE_NETFILTER:
+		return NF_DROP;
+	case BPF_PROG_TYPE_SK_SKB:
+	case BPF_PROG_TYPE_SK_MSG:
+	case BPF_PROG_TYPE_SK_REUSEPORT:
+	case BPF_PROG_TYPE_SK_LOOKUP:
+		return SK_DROP;
+	default:
+		break;
+	}
+	if (get_func_retval_range(prog, &range) && range.minval < 0)
+		return -EPERM;
+	if (!program_returns_void(env) && return_retval_range(env, &range) && range.minval > 0)
+		return range.minval;
+	return 0;
 }
 
 /*
@@ -21541,7 +21590,6 @@ static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 	const struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
-	bool top;
 
 	/* unwind_frame() needs an insn at which the state leaves the function. */
 	if (sub->exit_idx == U32_MAX)
@@ -21550,14 +21598,13 @@ static bool state_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 	    st->active_rcu_locks != frame->entry_rcu_locks ||
 	    st->active_preempt_locks != frame->entry_preempt_locks)
 		return false;
-	if (frame->in_callback_fn || frame->in_exception_callback_fn)
+	if (frame->in_callback_fn)
 		return false;
 	/* the kernel called it: either exit ends it */
-	top = !st->curframe && !st->callers_unknown &&
-	      (!frame->subprogno || frame->in_async_callback_fn);
-	if (top && !frame->subprogno && !zero_is_valid_retval(env))
-		return false;
-	return top || sub->bail_unwinds || or_exit;
+	if (!st->curframe && (!frame->subprogno || frame->in_async_callback_fn ||
+			      frame->in_exception_callback_fn))
+		return true;
+	return sub->bail_unwinds || or_exit;
 }
 
 /* May_goto at the head of a loop skips the body. Does it go to code that reads what is not set? */
@@ -21576,6 +21623,7 @@ static bool guard_reads_unset_reg(struct bpf_verifier_env *env,
 /*
  * The current frame leaves with 0 in place of the result: with unwind_exit if the subprog
  * can do that, with exit otherwise. The insns are added when the main pass is over.
+ * What the kernel called leaves with bpf_cancelled_retval().
  */
 static int push_unwind_exit(struct bpf_verifier_env *env)
 {
@@ -21590,7 +21638,8 @@ static int push_unwind_exit(struct bpf_verifier_env *env)
 		return PTR_ERR(branch);
 	branch->unwound = sub->bail_unwinds;
 	regs = branch->frame[branch->curframe]->regs;
-	__mark_reg_const_zero(&regs[BPF_REG_0]);
+	bpf_mark_reg_known_scalar(&regs[BPF_REG_0],
+				  bpf_cancelled_retval(env, cur_func(env)->subprogno));
 	if (bpf_ret_reg_pair(env, cur_func(env)->subprogno))
 		__mark_reg_const_zero(&regs[BPF_REG_2]);
 	bpf_equations_forget_xreg(env, branch, bpf_xreg(branch->curframe, BPF_REG_0));
@@ -23406,8 +23455,6 @@ static int do_check_common(struct bpf_verifier_env *env, int subprog,
 	state->curframe = 0;
 	state->speculative = false;
 	state->in_sleepable = context == BPF_FUNC_CTX_SLEEPABLE;
-	/* nobody knows what the callers of a global function or of an extension hold */
-	state->callers_unknown = subprog || env->prog->type == BPF_PROG_TYPE_EXT;
 	env->no_rcu_read_lock = context == BPF_FUNC_CTX_NO_RCU_LOCK;
 	state->frame[0] = kzalloc_obj(struct bpf_func_state, BPF_VERIFIER_GFP);
 	if (!state->frame[0]) {
@@ -24689,10 +24736,8 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 				prog_extension ? "Extension" : "Tracing");
 			return -EINVAL;
 		}
-		/* unwind_exit of the main prog is exit, unless it's an extension */
-		tgt_can_unwind = (subprog || tgt_prog->type == BPF_PROG_TYPE_EXT) &&
-				 (aux->func ? aux->func[subprog]->aux->can_unwind
-					    : aux->can_unwind);
+		/* unwind_exit of the main prog is exit */
+		tgt_can_unwind = subprog && aux->func && aux->func[subprog]->aux->can_unwind;
 		/* unwind_exit would return to the trampoline that called the target */
 		if (tgt_can_unwind && !prog_extension &&
 		    prog->expected_attach_type != BPF_TRACE_FENTRY) {
@@ -24767,12 +24812,6 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 					"Extension program may sleep, while original does not\n");
 				return -EINVAL;
 			}
-			/* There is no unwind_goto after the calls of the original */
-			if (prog->aux->can_unwind && !tgt_can_unwind) {
-				bpf_log(log,
-					"Extension program can unwind, while original does not\n");
-				return -EINVAL;
-			}
 		}
 		if (!tgt_prog->jited) {
 			bpf_log(log, "Can attach to only JITed progs\n");
diff --git a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
index 37e03b3e0ee8..674c5272cf75 100644
--- a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
@@ -103,12 +103,10 @@ void test_unwind_attach(void)
 	/* unwind_exit would return to the trampoline */
 	attach(tgt_fd, "global_unwinds", "fexit_unwind",
 	       "Only fentry can attach to global_unwinds", 0);
-	/* An extension leaves either way, like what it replaced */
 	attach(tgt_fd, "global_unwinds", "freplace_returns", NULL, 9);
-	attach(tgt_fd, "global_unwinds", "freplace_unwinds", NULL, 13);
-	/* There is no unwind_goto after the call */
+	/* Nothing unwinds from an extension into the prog that it extends */
 	attach(plain_fd, "global_never_unwinds", "freplace_unwinds",
-	       "Extension program can unwind, while original does not", 0);
+	       "unwind_exit in the main program of an extension", 0);
 	ASSERT_EQ(run(tgt_fd), 15, "retval");
 
 	/*
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index bc12cc17f0f2..2cf55613406d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -136,7 +136,7 @@ __success SPECULATES __success_unpriv
 __xlated_unpriv("r0 = 1")
 __xlated_unpriv("exit")
 __xlated_unpriv("nospec")
-__xlated_unpriv("r0 = 0")
+__xlated_unpriv("r0 = 2")
 __xlated_unpriv("exit")
 #endif
 __naked void unwind_exit(void)
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 1bef19db503b..4f38518de92a 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -121,10 +121,15 @@ __naked void loop_in_main_rcu(void)
 
 /* 0 is not what this prog may return */
 SEC("cgroup/recvmsg4")
-__description("budget: a loop in the main prog that cannot return 0 is left")
+__description("budget: a loop in the main prog that can only return 1 ends it with 1")
 __arch_x86_64
 __arch_arm64
 __success
+__xlated("...")
+__xlated("r0 = 1")
+__xlated("exit")
+__xlated("r0 = 1")
+__xlated("exit")
 __naked void loop_in_main_retval(void)
 {
 	asm volatile (
diff --git a/tools/testing/selftests/bpf/verifier/calls.c b/tools/testing/selftests/bpf/verifier/calls.c
index 6f621c69ff00..d1bf9922a306 100644
--- a/tools/testing/selftests/bpf/verifier/calls.c
+++ b/tools/testing/selftests/bpf/verifier/calls.c
@@ -599,6 +599,7 @@
 	},
 	.prog_type = BPF_PROG_TYPE_SCHED_CLS,
 	.result = ACCEPT,
+	.retval = 2, /* TC_ACT_SHOT */
 },
 {
 	"calls: using r0 returned by callee",
-- 
2.53.1-Meta

