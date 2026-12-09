Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857115;
	b=NK6gfUo1e93ZVi5f1Z6JZmoJD3+i8boUhrv9dahKXlXTuQ0Ivor4fYnSbEFFksM5V81c
	 8TP8B7a0mrGb2h3iONW53iTVM6p6+Y9SgkhsklqIYYKUgJePEdpwnl7SyvVsa1xujWcvC
	 F6oYvYe72CfIC8TO0NVdQ9rolSZBlXZk9FebVAPAlLf6K4huwegCemRd/VpDIGeFFuzXM
	 58GhEJayJeTZ09YD1RQ6EvXIm/6nTTNstGa7cNMwxliwA6W+DwtJLepkR0mVNFAC9/8VF
	 Ufsexv/FBXO75B/ye0+ZY8/anSmUr0gOkfOmuBW+z1pkvjewOztx/IFIAitRkidbgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8aaGbz6rtTWCWOP0mtSydCgSADVLJYIqKKMOrhOD2Zs=;
	b=Caocrchv6LMi43mpD/k/oRxEin5/qMuknVumiGajLXE5AGmump7T5TYO8WyVEyUmFIOF
	 wOSh760sZjk3wDagOUpIoq0P4nEoMJq4QhHYLXajJ2LTj6Xa3BNBSi0eiTu4Agw8pr9z+
	 kV+xTbK7p8L9OJFUHesfOWrDbRGK3y9wPPYwBDtbDmbJZqNXFwgQGQbAEyRPl8GjLQlyo
	 0t4+v6GP7Uw/Fs46fmM5JOD7qzfJgUYFMriJLDyvww0hTXvdRLtq9EUATKUlGXfhnx+pd
	 nERcSt63YiXcA9womTao50UM7b5T+f4BOFP3O8F1Rcs5Qj2ky9U9yZ7v4jQ6hsBcIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFazY8MR;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6212E606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6212E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFazY8MR
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so824653a91.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857115; x=1797461915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8aaGbz6rtTWCWOP0mtSydCgSADVLJYIqKKMOrhOD2Zs=;
        b=HFazY8MRtz6FMGf5uKFOIFi/yAy4YDz0yFnrSFlD6oBAq5piM+3/7pWLcBUXrEXsst
         QIKSawV8NTo7jZocwNT+Z0VJ/W79WrivWkYVu4TJHk72AMVFnVmhhLj/XBGFNYxy9emu
         3XLhe8pumqOAcCOLrVgwpseiGumGTHfoOyycey9ELIxxprVumAItErXFdBqyToyfxT/d
         5S4xtJ7ZIw2PzBjzlCSDBTY8abjUNVQHVJtumtTtQmWrYRkY2KIrBJq/2gJCBIp8Ey2E
         JXXq1eA5r56IkGrq6bOnVtDmytZjTZC9+3PeGHeUkb0nZVJbFGnNsNYn1fpV+5wfA/LW
         s2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857115; x=1797461915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8aaGbz6rtTWCWOP0mtSydCgSADVLJYIqKKMOrhOD2Zs=;
        b=dbpHfS5KRgRFyLIDwP1XxYDuElAIvS4GVob+bZQomadENf4KNxPQuPs2Y5Wzhi6feE
         8KFb+M0xyNk0KElzYyKita47aSljb1cjHgrVlhtQt+4qRgbINuuDnCkazWgboUhSVjuI
         UgYYynEbvZK5x1+0jO4jvepQ+Vmf6pd/akMc5cABMrOFUs8T+mCp2u9EDwGowexMZk4X
         yNO0eCW73MXKRNy1MjD6oDEHmQT7gi7gOZStFvScmWoqWGKxED2IMbt/qJhlZ47L/veD
         qEnvYW9TQDz3dCHcvQlZ4yFuMY/vkjUBZZ3IBuVBzfPICvpGETQwwRiRLumb0G/kAV0x
         PdBw==
X-Gm-Message-State: AB4q+uG1EJAPmsPmqPdPWYHRsjSyI7c2+UF6eW0/oua8p0FsFE8DQg8P
	OI0zCXrtEduCY9+KE5Bo5kquTAMeh3x6JXFBkr492yK3rhKHVouY8XPtd6e2ZQ==
X-Gm-Gg: AZFdTZeaPqvb2D6KkSXfO4z5izc4Kuy5jCJ6o/7LujJz33bFax+VcD9inGYwq4rijs2
	X7uCS/cK0Ll2mA7ZPpCMVryoF131956nAcIOQ0YQJoxFHqod+K9JmhdtduI0InncWKt4kh2kXw2
	l7pMx9kxbN4x/8YvyuK80qJSOM8jOLNLYe/EQXNOaGkXg6JlOaaNYhwVZeVWeSFpaTkaRjMvy2C
	85boUZ0ApmsjX42A8TXQQ9OptZhfyVm7EHDwJ8jwqdMREwqz2ZtDLZPniKgHc4SF+2uJSgOi7yz
	XnQm016YBHJ8jgZKqjEdvzZmKdbwsI0p9oIzZQvzQbEKvsWnQwvFLx8tvNFsUXVZYQn2yKw6S3O
	+yvRhIZ+5iqrpTouf1apFbN/63tbTvb+R9Ml6xcTN6ywo+fH4JlRhHzKsU9fpRQhEpnin7IWavI
	6BaaWqow4zEBtA2Lk3Sg9tEJqgL9Gx75q1ISJsre8ujjYDHtIkJ7Kxuq5tgMczB1X4YbOxZfD5O
	9s+glXFrMzYPrsgNacK29UKC/34alI2+Fy/00FksLdWZ+b7BXDqRZpKt1oKMYscptctjEaIByBg
	V3AzcFf6lXuslifFeg3np1qF7H9NmlqviwQEJC3ng8P5ooU6HJQtU/N1hkx8msYypWfcyKidHFB
	LHEyDOdu+/+MYKuSAeCiv+vzkQWaodP51EQe28dKrBOKFk82woq+IMQPtHg+KE5RdWhYmbyhBHg
	==
X-Received: by 2002:a17:90b:1a91:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b86f50acadmr4133411a91.50.1796857114474;
        Wed, 09 Dec 2026 14:58:34 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f99b243sm330698a91.4.2026.12.09.14.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:34 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 4/5] bpf: Call struct_ops programs without trampolines
Date: Wed,  9 Dec 2026 22:58:06 +0000
Message-ID: <20261209225807.3515667-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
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

A call of a struct_ops program through a trampoline costs two to ten times as
much as a call of a C function. That is a lot for a subsystem that calls
programs for each packet. The first user will be bpf_nic.

The cost of one call of an empty function in ns, with statistics disabled,
on PREEMPT_RCU, when the caller holds RCU or has BH disabled:

                                              Zen 5   Neoverse V2

  before:  ops->poll() -> trampoline -> prog   10.0          10.9
  after:   enter, ops->poll() -> prog, exit     6.9           3.7
  after:   enter, static_call() -> prog, exit   1.6           3.8 *

  for comparison: ops->poll() -> C function     4.3           1.1

  * on arm64 a static call is an indirect call

The programs of a struct_ops with the direct_call flag are C functions of
the right type. So point the members at the programs. A call of a member is
an indirect call, and a subsystem can also make it a static call:

  static_call_update(foo_poll, ops->poll);

A trampoline takes RCU, disables migration, sets current->bpf_ctx and
collects statistics. Callers often run in softirq and have done the first
two already. Let them do the rest inline:

  start = bpf_struct_ops_enter(&run_ctx);
  ret = ops->poll(foo, &poll);
  bpf_struct_ops_exit(ops->poll, start, &run_ctx);

With a static call the first argument of exit is static_call_query(foo_poll).
If statistics are enabled, exit finds the program by that address.

Debug kernels warn if a caller does not hold RCU or can migrate. There is
another pair for sleepable programs, which does all of it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf.h         |  4 ++++
 include/linux/filter.h      | 31 ++++++++++++++++++++++++++++++
 kernel/bpf/bpf_struct_ops.c |  6 ++++++
 kernel/bpf/trampoline.c     | 38 ++++++++++++++++++++++++++++++++++---
 4 files changed, 76 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 3e32821e80f5..f475e4fe0aca 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2371,6 +2371,10 @@ struct btf_member;
  *                          struct_ops map always waits for both.
  * @direct_call: Set to true if the members are called without trampolines. The
  *		 programs are C functions with the arguments of the members.
+ *		 Each call of a member is between bpf_struct_ops_enter() and
+ *		 bpf_struct_ops_exit(), or between the functions for sleepable
+ *		 programs. The latter are not enough for programs that are not
+ *		 sleepable, so @check_member has to refuse these.
  */
 struct bpf_struct_ops {
 	const struct bpf_verifier_ops *verifier_ops;
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 6e5f70a33373..c70b9f540080 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -918,6 +918,37 @@ struct sk_filter {
 
 DECLARE_STATIC_KEY_FALSE(bpf_stats_enabled_key);
 
+void bpf_struct_ops_update_stats(const void *func, u64 start);
+u64 bpf_struct_ops_enter_sleepable(struct bpf_run_ctx *run_ctx);
+void bpf_struct_ops_exit_sleepable(const void *func, u64 start, struct bpf_run_ctx *run_ctx);
+
+/*
+ * What the kernel does around a call of a program when bpf_struct_ops::direct_call is set:
+ *
+ *	start = bpf_struct_ops_enter(&run_ctx);
+ *	ret = ops->member(args);
+ *	bpf_struct_ops_exit(ops->member, start, &run_ctx);
+ *
+ * The caller is in an RCU read-side critical section, or has BH or interrupts disabled, and
+ * can't migrate. Nothing but the call belongs in between: setsockopt() doesn't lock the
+ * socket there.
+ */
+static __always_inline u64 bpf_struct_ops_enter(struct bpf_run_ctx *run_ctx)
+{
+	RCU_LOCKDEP_WARN(!bpf_rcu_lock_held(), "BPF program is called without RCU protection");
+	cant_migrate();
+	bpf_set_run_ctx(run_ctx);
+	return static_branch_unlikely(&bpf_stats_enabled_key) ? sched_clock() : 0;
+}
+
+static __always_inline void bpf_struct_ops_exit(const void *func, u64 start,
+						struct bpf_run_ctx *run_ctx)
+{
+	bpf_reset_run_ctx(run_ctx->saved_run_ctx);
+	if (static_branch_unlikely(&bpf_stats_enabled_key))
+		bpf_struct_ops_update_stats(func, start);
+}
+
 extern struct mutex nf_conn_btf_access_lock;
 extern int (*nfct_btf_struct_access)(struct bpf_verifier_log *log,
 				     const struct bpf_reg_state *reg,
diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index 6ac596c156c2..fa97cadb1d0a 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -1086,6 +1086,12 @@ static long __bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 		else
 			bpf_prog_assoc_struct_ops(prog, &st_map->map);
 
+		if (st_ops->direct_call) {
+			*(void **)(kdata + moff) = prog->bpf_func;
+			*(unsigned long *)(udata + moff) = prog->aux->id;
+			continue;
+		}
+
 		ksym = kzalloc_obj(*ksym, GFP_USER);
 		if (!ksym) {
 			err = -ENOMEM;
diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index 619297eae8c1..ad78686ba721 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -1350,7 +1350,7 @@ static u64 notrace __bpf_prog_enter_recur(struct bpf_prog *prog, struct bpf_tram
 	return bpf_prog_start_time();
 }
 
-static void notrace __update_prog_stats(struct bpf_prog *prog, u64 start)
+static void notrace __update_prog_stats(struct bpf_prog *prog, u64 start, u64 end)
 {
 	struct bpf_prog_stats *stats;
 	unsigned long flags;
@@ -1363,7 +1363,7 @@ static void notrace __update_prog_stats(struct bpf_prog *prog, u64 start)
 	if (start <= NO_START_TIME)
 		return;
 
-	duration = sched_clock() - start;
+	duration = end - start;
 	stats = this_cpu_ptr(prog->stats);
 	flags = u64_stats_update_begin_irqsave(&stats->syncp);
 	u64_stats_inc(&stats->cnt);
@@ -1375,7 +1375,7 @@ static __always_inline void notrace update_prog_stats(struct bpf_prog *prog,
 						      u64 start)
 {
 	if (static_branch_unlikely(&bpf_stats_enabled_key))
-		__update_prog_stats(prog, start);
+		__update_prog_stats(prog, start, sched_clock());
 }
 
 static void notrace __bpf_prog_exit_recur(struct bpf_prog *prog, u64 start,
@@ -1479,6 +1479,38 @@ static void notrace __bpf_prog_exit(struct bpf_prog *prog, u64 start,
 	rcu_read_unlock_migrate();
 }
 
+void bpf_struct_ops_update_stats(const void *func, u64 start)
+{
+	u64 end = sched_clock();
+	struct bpf_prog *prog;
+
+	guard(rcu)();
+	/* With FineIBT the first byte also belongs to aux->ksym_prefix */
+	prog = bpf_prog_ksym_find((unsigned long)func + 1);
+	if (prog)
+		__update_prog_stats(READ_ONCE(prog->aux->entry) ?: prog->aux->main_prog_aux->prog,
+				    start, end);
+}
+EXPORT_SYMBOL_GPL(bpf_struct_ops_update_stats);
+
+/* The same without a trampoline, see bpf_struct_ops_enter() */
+u64 bpf_struct_ops_enter_sleepable(struct bpf_run_ctx *run_ctx)
+{
+	rcu_read_lock_trace();
+	migrate_disable();
+	might_fault();
+	return bpf_struct_ops_enter(run_ctx);
+}
+EXPORT_SYMBOL_GPL(bpf_struct_ops_enter_sleepable);
+
+void bpf_struct_ops_exit_sleepable(const void *func, u64 start, struct bpf_run_ctx *run_ctx)
+{
+	bpf_struct_ops_exit(func, start, run_ctx);
+	migrate_enable();
+	rcu_read_unlock_trace();
+}
+EXPORT_SYMBOL_GPL(bpf_struct_ops_exit_sleepable);
+
 void notrace __bpf_tramp_enter(struct bpf_tramp_image *tr)
 {
 	percpu_ref_get(&tr->pcref);
