Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109427;
	b=su6aovamn0FSDV5qMSEXhCeLMFqR67FQD2n5Nvp/HLizdcDuXDQRKeN3tdVWRdhchVGs
	 I2GqvTGiWFF2T1p13oU8WtHDjO9z/gtrfKsxovwEGaMw0ns5MuOaCz4aZLZ5eeH+bJyh4
	 WKd+HcAgQkOrY+PUvrg7pzdRnpQLXT40ZzjdUzSMMYvRApbNVSBXLKg9M6khisg3EnS6A
	 k7CjvAPOeT6wq3+X3Rd+ADIrDjHrsh2Y+7Y8Dw5aoTwq1aKOrFE2dkJCx9UyuwPrYGuoT
	 gtbfDahlZjFPJHZdlPN+EswbbhOYqsRagEH+YXAZFxs6nBsghi8cEBxn662/fbIGACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Z/NI8A/rwON/0UGvNQNHyxQrtaaMYqsr3vfEx6HqZOs=;
	b=MaFfxEUbynWMVOjpOxy1U/482sxJqznBKpL1o6mVXWfART7VRos4ZcqV5GPvotYB4/9s
	 j2kR3NutENfRViqeYPZyQL80eXQdbA182lJRg5nhopHNv5n/VsLFMlICW0vquxLll6elw
	 fPW2N1XrPDyDZ1opP6myEnvPX9iGMf3rx1VmRWHLvPRab1kVFe3a/YOvuGM80npQRrpKi
	 u+7MKZ9yEo+YDZCiMv7JUhgf1cXLilHumnVQPDOsL6Up7m0TqLIctEX/6/X+I0X1ShoIJ
	 izSLSup6rWKTtjrelcPyhgNxQDXs0tZ4WlnvbMksz7x2PV0twcl//+/Qjs71SsZ6Pvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X04sPA6v;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F05606A333
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F05606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X04sPA6v
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so11263194eec.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796109423; x=1796714223; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/NI8A/rwON/0UGvNQNHyxQrtaaMYqsr3vfEx6HqZOs=;
        b=X04sPA6v3A01M8TGUdR2CvcuhIlrdp9Hc9TjVAwdXmILvg9bMNf21gvPyA65Xm5ZIf
         KhI1JdxsgrrLmdONJya8kmqj5DDZe4dAoEIHkxm148E0P5R1v4fzitsdyTJQeSIpP1OU
         wxa88upyOZQpYFPPeTO1t5OAB+VzGsmz4eDf0nNatCA9np+RzSIBlxz9OjSrSQA+MrW5
         pmyDC+69xYRflL/2qbT6FJfvHdTZ4wIChZ1PM9HESsJzLFL635ed7AFyAxDhyhfbFEPG
         p3M0TAavvSmodCraGj3VE65pM9BIjc+ClN5KnrsYVg5PaYfkoafLdJGH7x0O8SkszAoC
         g7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109423; x=1796714223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/NI8A/rwON/0UGvNQNHyxQrtaaMYqsr3vfEx6HqZOs=;
        b=Ob6GldOuYuQlPPqbmKNYxsl1W1OAFuNuS1Rt13lgJqJyHMBwMU/Xtt23V61bM/42Mb
         8KuwOOrhJUIi0/L5MEYQa45Q5U1hE98hdzjR8ayKoRkw0X5IOlKrnTCU5lCPOvl4tX9J
         EdDcahQPddhtKRy51wFgsEMBdUdFB55NpOzEvyiIL1xefxEQ7O7JRJRqqjDPyeL3RxoO
         DC+1kiZ1xoqfD9Hjt6OtEYvmL6mNsgEiTAAPxzlalRXWwM/nD+wM5izx9rG4HaVXd1wu
         RTdXf3O5cGMJNXEygHLREc/7fjpWToqOsZ7XQY6mMUy+gjglY+RUU6X8I+uMrSK6vHoP
         PCFw==
X-Forwarded-Encrypted: i=1; AL+hErGeZdNJf7hrkk2FqoMObC83IhBrGrd/ODotjf+knLwJERSw9uqNqLJVhFm6wUSQ+J5gfc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QxKWgLhm3VAYNZhbD/XCMFmFrvP7Og/l6wbaX/R5VkkzGRGCs
	uIWAAG/kPwixQrUJ0N9Cj2ItgqFSVr3YeBdhBZAnQ6fe5XVrt2+7OUWECA1POv8BonlGwFpt2hS
	fzEd6jrCOhQ==
X-Received: from dycnb22.prod.google.com ([2002:a05:7301:b16:b0:386:af9c:96b6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f68e:b0:369:f291:49da
 with SMTP id 5a478bee46e88-38571814b1dmr35332612eec.40.1796109422718; Mon, 30
 Nov 2026 23:17:02 -0800 (PST)
Date: Mon, 30 Nov 2026 23:16:52 -0800
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201071653.827828-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201071653.827828-2-irogers@google.com>
Subject: [PATCH v1 1/2] perf/bpf: Fix BPF program inheritance races, cookie,
 and leak in perf_event_alloc()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix four issues in how perf_event_alloc() inherits parent_event->prog
and how non-tracing BPF handlers are installed and released:

1. Tracing events (tracepoints, kprobes, uprobes) attach BPF programs to
   the shared tp_event->prog_array rather than invoking event->prog via
   bpf_overflow_handler(). Commit f11f10bfa1ca ("perf/bpf: Call BPF
   handler directly, not through overflow machinery") replaced the
   overflow_handler == bpf_overflow_handler check in perf_event_alloc()
   with an unconditional parent_event->prog check, causing inherited
   tracing children to copy parent_event->prog without attaching to
   tp_event->prog_array. When such a child exits, _free_event() calls
   perf_event_free_bpf_prog() -> perf_event_detach_bpf_prog(), removing
   the parent's BPF program from the shared tp_event->prog_array and
   disabling BPF execution for the still-live parent event. Skip
   inheritance when perf_event_is_tracing(parent_event) is true.

2. For non-tracing events, perf_event_alloc() reads parent_event->prog
   and calls bpf_prog_inc() locklessly, which races with concurrent
   bpf_perf_link_release() -> perf_event_free_bpf_handler() clearing
   event->prog and dropping its last reference, leading to a potential
   NULL dereference or use-after-free. Protect the lockless read and
   bpf_prog_inc_not_zero() with both rcu_tasks_trace and rcu read-side
   critical sections, paired with smp_store_release() in
   perf_event_set_bpf_handler() and xchg() (plus synchronize_rcu() when
   bpf_prog_runs_sleepable() is true) in perf_event_free_bpf_handler().

3. Copy parent_event->bpf_cookie alongside parent_event->prog using
   smp_load_acquire() / READ_ONCE() paired with WRITE_ONCE() /
   smp_store_release() in perf_event_set_bpf_handler(), so inherited
   child events preserve the configured BPF cookie for
   bpf_get_attach_cookie_pe().

4. If any fallible initialization step in perf_event_alloc() fails after
   acquiring the inherited BPF program reference, __free(__free_event)
   does not call perf_event_free_bpf_prog(), leaking the bpf_prog
   reference. Move perf_event_free_bpf_prog() from _free_event() into
   __free_event() (before event->destroy()), matching
   security_perf_event_free().

Fixes: aa6a5f3cb2b2 ("perf, bpf: add perf events core support for BPF_PROG_TYPE_PERF_EVENT programs")
Fixes: 82e6b1eee6a8 ("bpf: Allow to specify user-provided bpf_cookie for BPF perf links")
Fixes: f11f10bfa1ca ("perf/bpf: Call BPF handler directly, not through overflow machinery")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 kernel/events/core.c | 64 +++++++++++++++++++++++++++++++++-----------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..369595d95b97 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -30,6 +30,7 @@
 #include <linux/hardirq.h>
 #include <linux/hugetlb.h>
 #include <linux/rculist.h>
+#include <linux/rcupdate_trace.h>
 #include <linux/uaccess.h>
 #include <linux/syscalls.h>
 #include <linux/anon_inodes.h>
@@ -5790,6 +5791,7 @@ static void __free_event(struct perf_event *event)
 {
 	struct pmu *pmu = event->pmu;
 
+	perf_event_free_bpf_prog(event);
 	security_perf_event_free(event);
 
 	if (event->attach_state & PERF_ATTACH_CALLCHAIN)
@@ -5868,7 +5870,6 @@ static void _free_event(struct perf_event *event)
 		mutex_unlock(&event->mmap_mutex);
 	}
 
-	perf_event_free_bpf_prog(event);
 	perf_free_addr_filters(event);
 
 	__free_event(event);
@@ -10858,7 +10859,7 @@ static inline int perf_event_set_bpf_handler(struct perf_event *event,
 		/* hw breakpoint or kernel counter */
 		return -EINVAL;
 
-	if (event->prog)
+	if (READ_ONCE(event->prog))
 		return -EEXIST;
 
 	if (prog->type != BPF_PROG_TYPE_PERF_EVENT)
@@ -10881,19 +10882,21 @@ static inline int perf_event_set_bpf_handler(struct perf_event *event,
 		return -EPROTO;
 	}
 
-	event->prog = prog;
-	event->bpf_cookie = bpf_cookie;
+	WRITE_ONCE(event->bpf_cookie, bpf_cookie);
+	/* Pairs with smp_load_acquire() in perf_event_inherit_bpf_prog() */
+	smp_store_release(&event->prog, prog);
 	return 0;
 }
 
 static inline void perf_event_free_bpf_handler(struct perf_event *event)
 {
-	struct bpf_prog *prog = event->prog;
+	struct bpf_prog *prog = xchg(&event->prog, NULL);
 
 	if (!prog)
 		return;
 
-	event->prog = NULL;
+	if (bpf_prog_runs_sleepable(prog))
+		synchronize_rcu();
 	bpf_prog_put(prog);
 }
 #else
@@ -11938,7 +11941,7 @@ int perf_event_set_bpf_prog(struct perf_event *event,
 
 void perf_event_free_bpf_prog(struct perf_event *event)
 {
-	if (!event->prog)
+	if (!READ_ONCE(event->prog))
 		return;
 
 	if (!perf_event_is_tracing(event)) {
@@ -13517,6 +13520,44 @@ static void account_event(struct perf_event *event)
 	account_pmu_sb_event(event);
 }
 
+#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_EVENT_TRACING)
+static void perf_event_inherit_bpf_prog(struct perf_event *event,
+					struct perf_event *parent_event)
+{
+	struct bpf_prog *prog;
+	u64 bpf_cookie;
+
+	/*
+	 * Only non-tracing events invoke event->prog directly. Tracing events
+	 * attach to the shared tp_event->prog_array, so copying
+	 * parent_event->prog without attaching would cause child teardown to
+	 * detach the parent's program.
+	 */
+	if (perf_event_is_tracing(parent_event))
+		return;
+
+	guard(rcu_tasks_trace)();
+	guard(rcu)();
+	/* Pairs with smp_store_release() in perf_event_set_bpf_handler() */
+	prog = smp_load_acquire(&parent_event->prog);
+	if (!prog)
+		return;
+
+	bpf_cookie = READ_ONCE(parent_event->bpf_cookie);
+	prog = bpf_prog_inc_not_zero(prog);
+	if (IS_ERR(prog))
+		return;
+
+	event->bpf_cookie = bpf_cookie;
+	event->prog = prog;
+}
+#else
+static inline void perf_event_inherit_bpf_prog(struct perf_event *event,
+					       struct perf_event *parent_event)
+{
+}
+#endif
+
 /*
  * Allocate and initialize an event structure
  */
@@ -13611,14 +13652,7 @@ perf_event_alloc(struct perf_event_attr *attr, int cpu,
 	if (!overflow_handler && parent_event) {
 		overflow_handler = parent_event->overflow_handler;
 		context = parent_event->overflow_handler_context;
-#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_EVENT_TRACING)
-		if (parent_event->prog) {
-			struct bpf_prog *prog = parent_event->prog;
-
-			bpf_prog_inc(prog);
-			event->prog = prog;
-		}
-#endif
+		perf_event_inherit_bpf_prog(event, parent_event);
 	}
 
 	if (overflow_handler) {
-- 
2.56.1.839.g22a8290db9-goog

