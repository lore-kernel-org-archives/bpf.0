Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791359;
	b=MsK3rOt+4k7vXIrXoy3wH+Y9hPxoKVd5sBDDMyXwexCRQp9Hs1T1XQuZ7AUkKHaqIWGd
	 ff3w67+f2Qhnyostv/CxAJaUXzd/sIlSeHWRcBGqWebj+GikOLifHEVNkytauxmfsFj15
	 8Qme1FXPJiXusA4Rg/5bR0l9STXCmZHx6UFR1rGkTsdEYH20tCWdxFMFEs0L64tXzkmKJ
	 8uBWFbIN/PoylMzksfLBDrN70XKt7eaF2bTTQSAC8xe5I4+6/ybRNmqUJOBG2wd5sYMpJ
	 WsODj+blONIdIC2Trk+/CpMfmoNyemD8iNO2hxBuhlEhssSZ3iyyV1Yv8hRlFlU0Jvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SAP2EoZ2iRSCHVWUHYHHt4Mbpl+OOosRMgnA+A1KT8A=;
	b=Ae55/NjWAxfkPogK3tZBTfV7049TCztEuBJi067OsUEELaF8XSmDZEQQuzcULHEQzNnD
	 a9GPWl+ESPqgooO8c/sD758hMnNblPn5rPuOsaoI2WefI0yCpgI/+A4sjonW2l3UWMg1b
	 w1SGUZXCGaaVJdpcQHjPVz3juWiAcTHCcHx4Dtq3t9GSVniSuHcNrrgAIvJ/slYZ2PqUN
	 VSXfUuLmFS9yygrvBtdqFSeMNsAp9HkskXXvEOqQPuYndojlk2vVRbTNOfWdCDwvk/SG9
	 GyMN+1mx8l2I059emmXdqmq1GFC7gjotwPIMfz9L2BDc7EPmYCcWoylVYKj4ORBjhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBZiDAZY;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F495606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F495606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBZiDAZY
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2efe591a1f6so2029325ad.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791358; x=1797396158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SAP2EoZ2iRSCHVWUHYHHt4Mbpl+OOosRMgnA+A1KT8A=;
        b=IBZiDAZYuWJLwdIVlLqfphvTwyOwL3NcBpuAc/I0ZP49fQh5wqCBKUy6ndTMWnnESH
         0maZ4Kok0vIuSef6XKLDv97BFI20rRUOX8r92DkzTlHryYIJh/xbQxnIyJKql0c5qVMl
         7jM/zWog7VqhfKBgj5E2JGjWbW+96AH5Krzr9HRxHRJd6+0o1X9CE7zCHA9L6D5fotdX
         25nzlJfX9lnhCpqVl2wseB4Q3tMwp+9UYBcU64ZXyuZmbBvHwhgM8RzrIZSKUpvUx6y0
         Jyiv+4ujNOBp8eKXOwnUkmaOlxBVzl/PD2tAgIhfJiyExzE9CBMjB2HdHilo3rYSUr6M
         L/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791358; x=1797396158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SAP2EoZ2iRSCHVWUHYHHt4Mbpl+OOosRMgnA+A1KT8A=;
        b=HnivlNKW4P/nKdmvOY2YZHovQiHj74byMFx0TQclg0brEeY22mkLKZ/3zr+Ohnd1rN
         Ajsx4qPp53Dwav79NRUgBtih3SxL5zWThB3FPEMe9sZw4ivnsZLIvGMHUspU/Hxk2JSr
         CTeCYJI9EGsSAy+TkCBnLpPAPCA4NnETvP5rWKTGQxQHcrnOsTBdKTHTwno4jPvfu3yH
         w5dbNGVFNQSn4CIcC6sh0xsaDkUWqOevjQL7R+1cvyPB5y1FBv+ISfc2U5KRhqcBlX+t
         g2hcKgRyx8zyoiD3uzvAanmObbk40VxukVimNFKBJ6DOBUgvwXm5TqPTLWiXNsBlGIih
         DXfg==
X-Gm-Message-State: AB4q+uFXxcg4acgTLHcpUUWD4MCaxMYg2IoCJ5Da4ZYpugWx8WzE9mwA
	5L3HIrBKX4GzuXKPo64qGxrZ2rCcbI/KShxihgzEigflupn2vNtVRRyVTKiBsw==
X-Gm-Gg: AZFdTZe4y0gZQLOpafo7P/V888zxFtamixeCmpllGzj9RMVqBY5C9502EphsOfXX1mS
	9xuehFoRNE7xsOpf6aYgntR603wIv/Hi5HpPD8C0gEvry52pvvEDlaJJ1doH4vBieCQCf0UGmzl
	sWatjGzoRrRI+PzG8O4L0xlZGkVH0fmMLBO1cudzPrfdg4Pxb7riuaDpi97Sn+Q2rqqdtX++QRr
	JdufBHtRD0Lab7OMbtMLWuOx5efEoQ1gPfgdqzjqEOkXC2NFwfFfgJlPNA2ZAGIyDwvybEwddjS
	JCuH+bY0XFWPCtchuermpZuFGuy8JcdTT64i9lBsH9kjhHh/vIlysx74bGTQuCol71LvOZriZA6
	7sO0N1HLwWgORz5jFCO4KX2eiog/z/npIopyjCju0vZO5p3MLCSvxLieD9AgC1+9rJv9QfiamRM
	bBwngGgmMn5RpqgZu89xqpJ2z2mLioUDNOWp7FO9yE76uySCF4D04ssHurRKgB4LWp0G3KyQ68v
	gdNnckWOf8kr8H0Ra+VzYSO99Glryxcth3X7XK28cfM9B5hP5N/hlnlpPxWnJvtCHz3HhjHFSSt
	m6QKw9wykGp7Zh114yzFgYnzOM5STdlTkoORmaql9H4Jlk8Y1SuouNBwGN7LfEUapW34EQeOE64
	W9BaIq2BQIg0lZcljm5p3XhKKjXD3eJ0VzUpPhRti6VAGChC++EOHFsYKLC3BZAoUNC3Af77OZg
	==
X-Received: by 2002:a17:902:e542:b0:2f1:9d4e:15f5 with SMTP id d9443c01a7336-2f42c58663emr16499185ad.42.1796791358161;
        Tue, 08 Dec 2026 20:42:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm6963825ad.22.2026.12.08.20.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:37 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 4/5] bpf: Call struct_ops programs without trampolines
Date: Wed,  9 Dec 2026 04:42:11 +0000
Message-ID: <20261209044212.1251242-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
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
index 20aea13ebbc2..7cb38336ef00 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2369,6 +2369,10 @@ struct btf_member;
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
index 48cf3471c27b..ad5da045c965 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -908,6 +908,37 @@ struct sk_filter {
 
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
