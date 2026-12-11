Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968260;
	b=0FOeJdHzBctarVavEG3PFSG4GkqoX8bzQTbn4w0uHD5jtnyo00e9XmDqJP4OV+urR8m3
	 r+nVCtWoBMpYBjuZJsYyEt5UaRMfU1a3aI2pcODQK/fXJuvhKiLz39AfjRhyoqzgqQw8D
	 9E2848Wt90UTwXtCWuNapuRbSg+lXKhl9TjLcWvU74MrW1bhe2J61+vNH1o0r1k34tPpg
	 Ba489vILV4P8Ji1swK9d3zD29+SmUhorh9RtxhQgxm1Y18cacTPhqAhJPtv/cqZpcj2Af
	 kUJYXbCFyyr2PyScbHIBygxmbFhmLb2xq0MI/OcLe5AoAxa+I4AFCH8Jo9dT72aRnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=0yvYzNdunFOYdPXzRiVq9eCvI0sl6L3xjBkYhhFKbto=;
	b=cOQxSdHOxak8rNOdkx5b6L/BK8fsBEpEWnpXFjBryWLmY/onYggKZWcPMlSHWhjUT0Zm
	 x+P6wODFuwCM20NwAEkmr+Bh7ofvBI/0fWQENqc/GibVjXUxercuSPpe3bpwuwxVM3F3y
	 +a/dynTXjBnLcar6K/CgvjOw2P33xb3Q2QqaAT23XW2Cq8Vo7HyHRd+BNT6RivCan9nnH
	 QJmD7fsxONcBkZmPdQ69PyHTdD0awqRXHKT4GwD/7EePHSLksQyLHijh7GjrQZWGai8JM
	 eNmzbt1mpGWHOjPOVkMipr/8rGPgrFkZnZx2TG9DJE9F/+iF/pok2SY1XAIW7Ofx6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay0jkC51;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FF9606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay0jkC51
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-8643cc4b31cso344352a34.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968259; x=1797573059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yvYzNdunFOYdPXzRiVq9eCvI0sl6L3xjBkYhhFKbto=;
        b=ay0jkC51t02bbHIasneZrMUQd6Ja32mgaq3DkDmLO28PNAmsXfJsdNAW9rRRrYD3wF
         XwTCB5czcIlQoyK5fRMg1F0rzPRwL+jr7Dv+0/TsC/GreN4CkTBWHIb2DnZ9tvp7zzH/
         9y95BBc+fgK3AkB5vG1JV63XHXlXZNS+xwavY3G3S6xvHOWaLUfJB3ZJXECePOq7B5Oc
         Bh72xi6JvzKM3YvL951STo4uKLEf+mA0j6JgvpAtEddyleWut5DmZeCv7Ak2miiz4e+E
         uVPdPJsKLdk0Y8T7uk4AChvZ0BgkPbL8VhbZJ34JGVzZ2LjGAg09q6jgp6gmZq3bKD/u
         FtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968259; x=1797573059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0yvYzNdunFOYdPXzRiVq9eCvI0sl6L3xjBkYhhFKbto=;
        b=sd20BMp3qEAlBXR4+5a6/M6SoZuUS2Uvkm4I5DzX0aPcrcF4k5PAfSXQNjZBhLC8z9
         2kJBQpbhKFC5VZR5U93s7XM5JKEQS2ODjI0T2o8BNediKTreQFEQxD/Jn1AWFU5go2W0
         7EeZcYU4VOBTcU//1fef6beK9ltl0C1ULBqVPFxYcc+sH/BbnOUh5pcaCKeEHc5nlVlS
         FR3P9qq2sTHJtJ8zpRJfwo/J4XxHGcNA/K150o3svLvn+F1QUAIgqsGhTPwPJ5+FeShM
         t26I9Xsz2G/1vZ8TfiHgUeu8ImQJlL3QQR3QfEOjacBQnYPKOQfBKwXjtECQSxiloIcW
         WQ7w==
X-Gm-Message-State: APuU4Z9iOoFIkPOb9dCvyqhqVDcOIAyGONuBaCYr7jZ+CyH9q/JMrUFS
	QdQzbfU9g9ZKMM2XAza8kkAAPSo0ZbzjxBuJrBOQ7tmkeIF7l760bA4ODZ3GxVIKdB8=
X-Gm-Gg: AZFdTZe7Gl0MPbAElr3IpsFZaka1MDDamWHm0gshY+ax1E64QPUS8ap1pJ6vtdSgeU1
	4H+YLEPe/6QAkn9TeZocYY0wkhCCoSa9DHrKbCIILN5FEdDZ2quxB0Ro89PxbzuMetnq8AQrPCv
	437/f/XqrdGMHCDAk3e6OEcZnAdVzzBWCrCVbGh1HdmdeXkFM5So8wRYRafuVIEt9ROBKiYdg5S
	xUBke8LM4bhKO0xdWFOT4mTB2vxBeWmyK6LbUVH/s6g/1mrwRyMc0wvDJS73GA8NKuOE5lNoDv3
	cwEg+49m/mvElX5btHcT2mpuyWIwr0EtgKBTj7NCuPRav4joadWoogT/KT5Xx/fdDaLlWrbqamp
	ELFaaV8xmPAy1MEkjTlAmPq2WFTexVFeEvGJzGXmU3mW0m0lC8wji/ZDJpREY0w3QyKn9j8jfUy
	gAxGAe+gNKkJnts+pyN+QJT4D5QvrQHa5cFXyMaMi0hhjR9CUXXFTBlqYzvUYN1RaqaZyEMUB0T
	rKOJxYv8YynElK1n5MYbFLNbS/qj6W48QMUXdNVbhVA3KujTwWfncuOp8gePF0QXia6ja4nRTxZ
	xXqEHEJjlS0cDiUFbI72t9CxIVtP863U691GUUd7vQPI2RVRdtUqlTEUpnHQIJbJacU5nhyZq3M
	aCEhkm+atyGdStwADO2MR3LdGJDr0/feVV/k=
X-Received: by 2002:a05:6820:1523:b0:71a:f5b7:e0ce with SMTP id 006d021491bc7-71c4cf1bd30mr1017387eaf.24.1796968258847;
        Thu, 10 Dec 2026 21:50:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507c5bfasm801096eaf.11.2026.12.10.21.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:57 -0800 (PST)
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
Subject: [PATCH bpf-next v1 09/12] bpf: Don't return a value that is thrown below the exception callback
Date: Fri, 11 Dec 2026 06:50:24 +0100
Message-ID: <c0854fc196a2037d9892d37d123a8a3b9eb1339f.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11262; h=from:subject:message-id; bh=YJ41On5tzHTswBqk8j6laPs6LEcHLQGqLEWlrvvS+uA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r21X4Ztv1m7/GW5PnrnXV3BJ9b4v/OsW7LwmeT/S8GuC WtrHjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEzEPIqRYRqP3bs/zN+eCByZMXeVlB Nv/lmjAI2ZLVMC1G4L/F7B/I6R4e79+ws4HfjMq/eKT9r2ymHCkWniAmwVX9KCf7g6zKn8zAkA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a value that is thrown while the exception callback runs becomes
the return value of the program, because the callback is not called a
second time. So the verifier checks every bpf_throw() and unwind_exit in
the callback, and in everything that the callback calls, against the return
range of the program. To know where to check, it also rejects a program in
which the callback reaches a subprog whose address is taken elsewhere:

  exception cb gets to always_throws(), whose address is taken elsewhere

The exception callback is one more execution of program code, which the
landing pad of the main program starts. It can be cancelled like any other
code, and nothing runs after it that could choose a value. Only the
callback itself can choose one. So the rule becomes:

 - When the exception callback calls bpf_throw() in its own frame, the
   program returns the cookie. The verifier checks the cookie like R0 at
   exit.
 - When the callback is cancelled in any other way, the program returns
   bpf_cancelled_retval(), the value of its type for a cancelled program.

	int cb(u64 cookie)		static int fails(void)
	{				{
		bpf_throw(7);			bpf_throw(7);
		return 0;			return 0;
	}				}

					int cb(u64 cookie)
					{
						return fails();
					}

With the callback on the left a tc program returns 7. With the one on the
right it returns TC_ACT_SHOT, as it already does when the callback runs out
of time, faults in arena or recurses too deep.

bpf_site_has_value() says whether a landing pad is entered with a value to
return. For the frame of the exception callback it is now true only at a
call of bpf_throw(). The other landing pads of that frame load
bpf_cancelled_retval(). check_unwound_value() checks the cookie only in
the frame of the callback. The verifier no longer has to know which
subprogs run under the callback, so the rejection above goes together with
the in_exception_cb mark.

One thing changes for programs that load today. A value that is thrown one
or more calls below the exception callback, or that a callee of the
callback leaves with unwind_exit, was returned and is now dropped. A
callback that wants the program to return a certain value has to return it
or throw it itself.

Three things stay as they are:

 - unwind_exit in the frame of the callback itself is a return. R0 is
   checked like at exit, and the program returns it.
 - A subprog cannot call the exception callback.
 - The landing pads of the callback do not tell a struct_ops that the
   program was cancelled. The landing pad of the main program has told it.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  3 +++
 include/linux/bpf_verifier.h   |  9 +++++++-
 kernel/bpf/pads.c              |  3 +++
 kernel/bpf/verifier.c          | 40 +++++++++-------------------------
 4 files changed, 24 insertions(+), 31 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index dbe61497acc1..5269becab69d 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -953,6 +953,9 @@ such as ``TC_ACT_SHOT`` for tc or ``-EPERM`` for an LSM hook that returns an
 errno. It is 0 in the listings here. After ``bpf_throw()`` it is the argument
 of ``bpf_throw()``. If the program has an exception callback, the pad of the
 main function calls it with the value and returns what the callback returns.
+The callback can be cancelled too. The program then returns the argument of a
+``bpf_throw()`` that the callback calls in its own frame, and the value for
+the program type in every other case.
 
 The pad of a function that the program called ends in ``cancel_exit``. That
 insn returns to the ``cancel_goto`` after the call, which jumps to the landing
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 3871696c701c..03c1f012797e 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1575,7 +1575,6 @@ struct bpf_subprog_info {
 	bool is_cb: 1;
 	bool is_async_cb: 1;
 	bool is_exception_cb: 1;
-	bool in_exception_cb: 1; /* it is the exception callback, or the callback can reach it */
 	/* bpf_loop() or bpf_for_each_map_elem() call it in a loop */
 	bool is_loop_cb: 1;
 	/* another helper or a kfunc calls it */
@@ -2516,10 +2515,18 @@ static inline bool bpf_pad_passes_on(const struct bpf_verifier_env *env, int sub
  * return? Only in a program with bpf_throw(): at the call of bpf_throw(), and after a call whose
  * callee did not return. A pad that continues the program's own unwinding has none, see
  * bpf_pad_passes_on().
+ *
+ * The frame of the exception callback has one only at a call of bpf_throw() of its own: the
+ * callback chose that value, and the program returns it. No second callback takes a value, so in
+ * every other case the pads of this frame drop it. When a function that the callback calls throws
+ * or leaves with unwind_exit, or when the kernel cancels the callback, the program returns
+ * bpf_cancelled_retval().
  */
 static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, int subprog,
 				      enum bpf_site_kind kind)
 {
+	if (env->subprog_info[subprog].is_exception_cb)
+		return kind == BPF_SITE_THROW;
 	if (bpf_pad_rethrows(env, subprog, kind))
 		return false;
 	return env->has_throw && (bpf_site_is_call(kind) || kind == BPF_SITE_THROW);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 1646a2e79378..59759bb75b8f 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -103,6 +103,9 @@
  * cancellation: bpf_cancelled_retval(), which goes by the program type, or the argument of
  * bpf_throw(). In a program with bpf_throw() the pad after a call passes on the R0 that it is
  * entered with, and keeps it over its calls in a hidden word, the value word.
+ * The exception callback is not called a second time. The program returns what the callback throws
+ * itself, and bpf_cancelled_retval() when the callback is cancelled in any other way, see
+ * bpf_site_has_value().
  *
  * A program has its own insns for unwinding, in C++ or Rust: unwind_exit returns to the unwind_goto
  * after the call, where the program has a landing pad of its own. cancel_exit never returns to an
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cbaae1a444c0..3f76d6719de8 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5847,7 +5847,6 @@ enum {
 	CG_ARENA_SP	= BIT(5), /* subprogs that get to r12 */
 	CG_CB		= BIT(6),
 	CG_GLOBAL	= BIT(7),
-	CG_IN_EXC_CB	= BIT(8), /* the exception callback and what it gets to */
 };
 
 #define for_each_marked_subprog(cg, s, mark) \
@@ -5888,14 +5887,12 @@ static int build_call_graph(struct bpf_verifier_env *env, struct bpf_call_graph
 	bpf_call_graph_mark_callees(cg, CG_LIVE);
 	for_each_marked_subprog(cg, s, CG_LIVE)
 		cg->marks[s] |= (si[s].is_cb ? CG_CB | CG_IN_CB : 0) |
-				(si[s].is_exception_cb ? CG_IN_EXC_CB : 0) |
 				(si[s].is_async_cb ? CG_IN_ASYNC_CB : 0) |
 				(bpf_call_graph_recursive(cg, s) ? CG_IN_RECURSION : 0) |
 				(si[s].has_tail_call ? CG_TAIL_CALL : 0) |
 				(si[s].uses_arena_sp ? CG_ARENA_SP : 0) |
 				(bpf_subprog_is_global(env, s) ? CG_GLOBAL : 0);
-	bpf_call_graph_mark_callees(cg, CG_IN_CB | CG_IN_ASYNC_CB | CG_IN_RECURSION |
-					CG_IN_EXC_CB);
+	bpf_call_graph_mark_callees(cg, CG_IN_CB | CG_IN_ASYNC_CB | CG_IN_RECURSION);
 	bpf_call_graph_mark_callers(cg, CG_TAIL_CALL, 0);
 	return 0;
 }
@@ -5929,10 +5926,7 @@ static int find_call_insn(struct bpf_verifier_env *env, int caller, int callee)
 
 /*
  * Only the landing pads of the main program call the exception callback: reject a call of it in the
- * program. A value that is thrown in the callback, or in a function that it reaches, is what the
- * program returns, and check_unwound_value() checks it only in the functions that were marked
- * in_exception_cb before the main pass. So reject a function that the callback reaches only
- * through an address that the main pass found.
+ * program.
  */
 static int check_exception_cb(struct bpf_verifier_env *env, struct bpf_call_graph *cg)
 {
@@ -5947,13 +5941,6 @@ static int check_exception_cb(struct bpf_verifier_env *env, struct bpf_call_grap
 			find_call_insn(env, s, cb));
 		return -EINVAL;
 	}
-	for_each_marked_subprog(cg, s, CG_IN_EXC_CB) {
-		if (env->subprog_info[s].in_exception_cb)
-			continue;
-		verbose(env, "exception cb gets to %s(), whose address is taken elsewhere\n",
-			bpf_subprog_name(env, s));
-		return -EINVAL;
-	}
 	return 0;
 }
 
@@ -6354,7 +6341,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	int cnt = env->subprog_cnt, i, j, s, err;
 	struct bpf_call_graph cg;
 	/* CALLED: the program can call the subprog, with a call insn or through its address */
-	enum { CALLED = 1, IN_EXC_CB = 2 };
+	enum { CALLED = 1 };
 
 	/* callx calls node 'cnt', which calls each subprog whose address is taken */
 	err = bpf_call_graph_init(&cg, cnt + 1);
@@ -6407,15 +6394,6 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 
 	bpf_call_graph_sort(&cg, 0);
 
-	/* what the exception callback can reach, see check_unwound_value(), check_exception_cb() */
-	j = env->exception_callback_subprog;
-	if (j) {
-		cg.marks[j] |= IN_EXC_CB;
-		bpf_call_graph_mark_callees(&cg, IN_EXC_CB);
-	}
-	for (s = 1; s < cnt; s++)
-		si[s].in_exception_cb = cg.marks[s] & IN_EXC_CB;
-
 	/*
 	 * A function that the program calls can leave with unwind_exit or cancel_exit, if the JIT
 	 * supports them and the loader has CAP_PERFMON. A function that only the kernel calls, like
@@ -21372,16 +21350,18 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
 /*
  * The program starts to unwind with the value in R@regno. In a program with bpf_throw() the landing
  * pads pass it on and the main program returns it, so check it like R0 at the exit of the main
- * program. Two cases are skipped: an async callback, whose return value nobody reads, and a
- * program with an exception callback, which gets the value. The callback is not called a second
- * time, so a value that is thrown in the callback or in a function that it reaches is checked.
+ * program. An async callback is skipped: nobody reads its return value.
+ *
+ * In a program with an exception callback the callback gets the value, so any value will do.
+ * The callback is not called a second time. What it throws itself, with bpf_throw() in its own
+ * frame, is what the program returns, and is checked. A value that comes from below the callback
+ * is dropped, see bpf_site_has_value().
  */
 static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name)
 {
 	if (env->cur_state->frame[0]->in_async_callback_fn)
 		return 0;
-	if (env->exception_callback_subprog &&
-	    !env->subprog_info[cur_func(env)->subprogno].in_exception_cb)
+	if (env->exception_callback_subprog && !cur_func(env)->in_exception_callback_fn)
 		return 0;
 	return check_return_code(env, regno, reg_name);
 }
-- 
2.53.1-Meta

