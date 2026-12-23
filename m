Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994811;
	b=lUgcmhyzjbeOgZHQ3IxWGQLWwVUMbC0YmpiR7/KDuN7AVLCLw9RYNXf6Q+1fPWB/+B/D
	 51GxLJ3e9tjKwmEc15HEa4mNhupaKGv1PwKsomKyTRhywUkejPNyw1cbeR/E1jby8pDr9
	 zN1p5FoU04Lj3Z0pp1dX6+G/utXv/kxkXhhXdUAB1YxaHilkWmBoQUJFfIh43ECPWrbFS
	 c3HoBce2YEMdk+tgMfYrv7T9dD91joKl9tYeyD2y46Ft70vwRaEe6Y84P6spHZKmhu96W
	 kDIolfjoo/i+3o1nZKXPYPuyphWkBTXiH5GfpU4YPH3nViOH6PKymueNaQTKqZgocTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
	b=QrEOZ9vNFPCJLWFxXe4p1MNl1jfUEtEgWzFXl/nUS1xEHJKD69PbL3SCaxeUrQC3Rlgk
	 YloqyeQCM26vHvCuWlOTNrRFBoB3Aa6qip4fKyC0bLLfv0JHtJEU3Flk1y0D+8GEuy5fv
	 KB3BnN1y8WZ6PA14roxaJeNsfIeq7FSxeosQZZqgls3T+O9DZLV34TkKZ1zbaRTR1Q15u
	 QWLm+wqqOWVBIp5c1QimqWDYMhy8FkMqgjBSNIJVu9wOF7nzvk56yXvhCcu6wioK3uKlA
	 QeoyzQhJQCLU6y5gwtjtCV851Sg1fNBdhy5UPzegTZnsO0L5oV+BoN0tpDa1AC4elOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZZDzqli;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1EC606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZZDzqli
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso939130b3a.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994810; x=1798599610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
        b=cZZDzqliuIATACAWfm7hokxNZ0HhsPAZPa4seZaxHtzjlGsSBVMvNB/xrynfCU/TB8
         ruRPsQCs+H0ijABrqFHeFko+mIiUomzVPo8ao+ANsx3LGKUvSM9uvUgQ2qpTYyLodOiB
         RRATAqHUcoNFhh4XeIXD5x68kit/RRpg4hpR3jgwFmJjKQgSQ41qhdH4IKoxDUQpMN3L
         IjYh7DQIBKMB4WqxcJHjLddKZ7DesW5cUpxTwUEc5gCJlzrVfeyP+hg3+w15hfzKBNkX
         VzU31mQjCA/OfWfwheIrqn4OJfzm9WRLDDKp/vAN3bmKuUvNCwQ2wgxQmKNaj3WjGW33
         kBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994810; x=1798599610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
        b=r/LXOg9jzIfIZI1AIF9WctGWM+VJSCtnwCJtFAp+HifrqNfQNc+s30pRx86pxenp3V
         KHrasKUINkaAy1S6SaLG0d0dGoiVdMGh1wZ/3IvnEc2pwwoHB81Y6eRG68rnyxX3VY/q
         lACT5pnfOGYQNNkV4KvNXPMKsJV68VCF6bexHCLl6BUHneaATq6JBfWP4y3KcQCTP3US
         o95EH5ad91LMBJWkiLI0SwvyLvWbVTrebd+N4gVRrekiYC9iHrFlfLvDeWiMnH8k8Vu4
         Tn5bS5sTSJfSpytMMRWTsF/iJW/Q/HtBaSc1+q4Q1dP6zLN2qTnx0V4djmN8yZThQAxx
         uPGg==
X-Gm-Message-State: AB4q+uGCPWpqj0BDEB+ULd8Xm9U//CfAf4ekAX5hUtFxPZFkt4bNFW4C
	7eT7Vz0Qn1QZAb9QrLkpxgcyoAbMQkN25Z4s6C7l8QqSlHOwH/ECepd2z9bO0A==
X-Gm-Gg: AZFdTZf3c4Ux+MK5CEwg3mMPeMyCpOZCqAVXKQ/5B75NC6acJoqIA9JlIk8VXstUtAD
	HugXza3opXc5fwaVakWzYlrgJmJlt6MWCfm5BbQq8iHvkXYS+ssrUntQkFaexosc0KwO5OAZiAR
	+JQNj18lbp1Efrr1dylxw+FmDPOwvGDbXKjeFSbAJCvwtj3Qb9zAfwRqWjIQRre8z55eeZwPWby
	0jfyzSaZkxlCUAtpawbL97osVPv/Nu64/3rp6PUOuZcAx10zZYVda5g0eu0Z8CLAhotKZIW05I+
	HLcrXan82BNyWcbNW+gGga7C+59E6kn5rsL7iuRyufZCaygNn3u62nZv7p8D4FgVRKEBSGvbvLK
	VUtxI4TAuWmwNx0fBEmiejokMPQS1Wsfik0iMevbH7ZxZRSbhuaOd4y+KeVzAKqSGhz+vmRZMSo
	yzjG+rasJ/gaeR4m0GE3uOoQjx6rniG8w6kK6WXJcFsawNMswkXir+7A7TQPeXcENz3/VC7xhN0
	hsAvF1J/MyMFm8PBsq0W0NIDLYHuVJOpvk3zQDzvEVcC5ttIiZvCe0Wq65Ab80PK5mClYDnqCA6
	uM+SHcyHLqofVPIv9WOomA9kkglBuvJqPKAqnNrxZLqXYju/1yUSPHOV1iv/m1aasVZkqd/E2LL
	hbZc5rdsywJefjSFL431Z61vvStLIFdxgrBwR1gqW1Um7n+94FGULozjbJJG+8NpQkrawbfSQDT
	03RjiVs1EjpgPSl0pqrjM/Vb15vM74mHy+D7wDQeeV
X-Received: by 2002:a05:6a00:1414:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8f274c6b27amr3419346b3a.16.1797994809713;
        Tue, 22 Dec 2026 19:00:09 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm9589419b3a.2.2026.12.22.19.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:09 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: rcu@vger.kernel.org,
	paulmck@kernel.org,
	jfern@kernel.org
Cc: bpf@vger.kernel.org,
	puranjay@kernel.org
Subject: [PATCH rcu] srcu: Don't take debugobjects locks before call_srcu() defers
Date: Wed, 23 Dec 2026 03:00:07 +0000
Message-ID: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

call_srcu() can be called from any context. BPF relies on that when it
calls call_rcu_tasks_trace() from NMI and from tracing progs. When irqs
are disabled call_srcu() adds the callback to an llist and leaves all
locking to irq_work.

The check for a duplicate callback runs before that deferral. With
CONFIG_DEBUG_OBJECTS_RCU_HEAD=y it takes the debugobjects bucket lock and
deadlocks when the interrupted code holds the same lock:

  inconsistent {INITIAL USE} -> {IN-NMI} usage.
  (&obj_hash[i].lock){-.-.}-{2:2}, at: debug_object_activate+0xd1/0x210
   <NMI>
   _raw_spin_lock_irqsave
   debug_object_activate
   __call_srcu
   bpf_call_rcu_tasks_trace

Move the check to srcu_do_enqueue() in Tree and Tiny SRCU, the way
call_rcu() does it. Checking in_nmi() is not enough, since a prog attached
to _raw_spin_unlock_irqrestore() also runs with the bucket lock held.

When neither call is deferred a duplicate is still rejected right away,
with the stack of the caller. Otherwise it may be reported only from
irq_work, after ->next was overwritten, so it can corrupt the callback
list. Freeing an rcu_head that still waits for irq_work is no longer
reported. call_rcu() has the same limitations.

Fixes: 7f7a6706353d ("srcu: Detect duplicate callback enqueue at registration")
Fixes: ea59d1c82228 ("srcutiny: Detect duplicate callback enqueue")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 kernel/rcu/srcutiny.c | 31 +++++++++++++++----------------
 kernel/rcu/srcutree.c | 32 ++++++++++++++++----------------
 2 files changed, 31 insertions(+), 32 deletions(-)

diff --git a/kernel/rcu/srcutiny.c b/kernel/rcu/srcutiny.c
index 4c1e8d8595b3..3ae2b6b51620 100644
--- a/kernel/rcu/srcutiny.c
+++ b/kernel/rcu/srcutiny.c
@@ -243,8 +243,23 @@ static void srcu_leak_callback(struct rcu_head *rhp) { }
 static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
 			    rcu_callback_t func)
 {
+	static DEFINE_RATELIMIT_STATE(rcu_srcutiny_dup_rs,
+				      DEFAULT_RATELIMIT_INTERVAL,
+				      DEFAULT_RATELIMIT_BURST);
 	unsigned long flags;
 
+	/* Takes debugobjects locks, so must come after the deferral. */
+	if (debug_rcu_head_queue(rhp)) {
+		if (__ratelimit(&rcu_srcutiny_dup_rs)) {
+			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
+			       __func__, rhp, rhp->func);
+			mem_dump_obj(rhp);
+			dump_stack();
+		}
+		WRITE_ONCE(rhp->func, srcu_leak_callback);
+		return;
+	}
+
 	rhp->func = func;
 	rhp->next = NULL;
 	preempt_disable();  // Needed for PREEMPT_LAZY
@@ -295,10 +310,6 @@ void srcu_defer_drain(struct irq_work *iw)
 }
 EXPORT_SYMBOL_GPL(srcu_defer_drain);
 
-static DEFINE_RATELIMIT_STATE(rcu_srcutiny_dup_rs,
-			      DEFAULT_RATELIMIT_INTERVAL,
-			      DEFAULT_RATELIMIT_BURST);
-
 void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	       rcu_callback_t func)
 {
@@ -309,17 +320,6 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	if (WARN_ON_ONCE(!func))
 		return;
 
-	if (debug_rcu_head_queue(rhp)) {
-		if (__ratelimit(&rcu_srcutiny_dup_rs)) {
-			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
-			       __func__, rhp, rhp->func);
-			mem_dump_obj(rhp);
-			dump_stack();
-		}
-		WRITE_ONCE(rhp->func, srcu_leak_callback);
-		return;
-	}
-
 	/* Record the caller: the irq_work's stack says nothing about it. */
 	kasan_record_aux_stack(rhp);
 
@@ -328,7 +328,6 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 		if (READ_ONCE(srcu_defer_draining) && !in_nmi()) {
 			WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
 				  "call_srcu() re-entered during callback drain; leaking callback\n");
-			debug_rcu_head_unqueue(rhp);
 			return;
 		}
 		rhp->func = func;
diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 778d8507dc80..9b5fe5d34409 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1513,6 +1513,22 @@ static unsigned long srcu_gp_start_if_needed(struct srcu_struct *ssp,
 static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
 			    rcu_callback_t func, bool do_norm)
 {
+	static DEFINE_RATELIMIT_STATE(rcu_srcu_dup_rs,
+				      DEFAULT_RATELIMIT_INTERVAL,
+				      DEFAULT_RATELIMIT_BURST);
+
+	/* Takes debugobjects locks, so must come after the deferral. */
+	if (debug_rcu_head_queue(rhp)) {
+		if (__ratelimit(&rcu_srcu_dup_rs)) {
+			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
+			       __func__, rhp, rhp->func);
+			mem_dump_obj(rhp);
+			dump_stack();
+		}
+		WRITE_ONCE(rhp->func, srcu_leak_callback);
+		return;
+	}
+
 	rhp->func = func;
 	(void)srcu_gp_start_if_needed(ssp, rhp, do_norm);
 }
@@ -1522,10 +1538,6 @@ static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
  * disabled, so defer when interrupts are already off rather than enqueue into
  * an operation that may be in flight on this CPU.
  */
-static DEFINE_RATELIMIT_STATE(rcu_srcu_dup_rs,
-			      DEFAULT_RATELIMIT_INTERVAL,
-			      DEFAULT_RATELIMIT_BURST);
-
 static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 			rcu_callback_t func, bool do_norm)
 {
@@ -1539,17 +1551,6 @@ static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	if (WARN_ON_ONCE(!func))
 		return;
 
-	if (debug_rcu_head_queue(rhp)) {
-		if (__ratelimit(&rcu_srcu_dup_rs)) {
-			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
-			       __func__, rhp, rhp->func);
-			mem_dump_obj(rhp);
-			dump_stack();
-		}
-		WRITE_ONCE(rhp->func, srcu_leak_callback);
-		return;
-	}
-
 	/* Record the caller: the irq_work's stack says nothing about it. */
 	kasan_record_aux_stack(rhp);
 
@@ -1565,7 +1566,6 @@ static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 		if (READ_ONCE(sndp->draining) && !in_nmi()) {
 			WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
 				  "call_srcu() re-entered during callback drain; leaking callback\n");
-			debug_rcu_head_unqueue(rhp);
 			return;
 		}
 		sdp = this_cpu_ptr(ssp->sda);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
