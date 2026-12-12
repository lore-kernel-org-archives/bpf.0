Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797055854;
	b=aIONnWhEu62ton+EuNP4bGnxbG8Dpbx0rMIknOSOspPWfG2DIQrg9tSwP+4pWBq96hGv
	 HZ/x+Gfjy0mFsFJA05dWtvkSR+G9By8aGi7KvAOGhsGXSLkPsgFHttv3N7W9nVm+t53qV
	 i7OR+8xelHznxjxPEphu+VBtHKSIFsguvkrm/rO6opYMSFv8aRH2rwXqWX/8tJ7+SLDzm
	 6be/ElBhqvRRzOB7zTxljjz8UvgYdtRkDUmKGbEPxed1XyxTKtB+jWfuqjXBTtEUSodd9
	 tvJZZLdBErlPUybznm/kUfmoya/TLFJVlWE3lPd4hS0B+GjrJh+mzhYSvkmeIhreiHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Zf5RF+yODsiwP77YlOW74Ng3hE/FbYfuBv2AzU5yAoA=;
	b=NEYlPrgOZ8iOsSloIlH7skyLcnSDuy0usdLVZZm376/ARTwDnLFknnLMxUopqjQmcVyH
	 h+9aCx3xe9NeapBIqFNsmCN1D/SvcV5SSXsDXcdvE00pB8DJCwMWKt1zdPJmwDkosaWPU
	 WBWUFzfSyOilT2Dlgdkw0BzTPZIfYPCFAIcXXKI4sIyFkXpMu96k7TkcZiIwq3yOvIPab
	 gWElSu8NutGjf0fVWzpiZXxyVfr02kCx+C8GNkkrlMZo7rVVwNC5yn7oDN7v1OBt1Of2Z
	 WxpWXjBuXa/5DpMOtWiPrSAYTZysAO5/OprCGv0Qk1N39YiwvyW1OlLOfPuulFMJqMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdT59J8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA212606A32E;
	Sat, 12 Dec 2026 06:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdT59J8+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797055853;
	b=1hEjzGeq46ba+4GrU6oxC313BsG6tzjzsD7d0Yj3XBfD0InD4byLZ5D6gsd+nBdDuEWV
	 hHi0u+iioheWrbcSamiZntN2JJYIyV8+XJSoXuNojDNNbL/KC2EMPrSBRq7ovYCaqlnYI
	 01CXEu/j5LtJecFVNZqSRu781Fd8sF0i4ebYQGjMU4Bfl1ya7xIOcT1A7V4sQ6nJhzOWv
	 G/uN1Z2kWKfTHIoG/LEKjn6HoN1/FkuQ7+DEphtjUqdXkqA4kXo5L36RYfYWJ1g50GioR
	 nFPX7MiyV44oIbBrK/FCchT9kK0arw9UCvGI+ksvlJ0ueSwRjTwdMhq/oV0RQc5fzzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797055853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zf5RF+yODsiwP77YlOW74Ng3hE/FbYfuBv2AzU5yAoA=;
	b=QtYNkoDQAnfNLihXFUBwZ5NhBtfGsKNxLuKQY1Cr4cDG6bY77l4QEK4HGBB6AYZAKYJU
	 /WNuuYNcHoTCkFNDJumpJLIXtDXBAH7Wz6wLkcus3WlWFncTCx17TaCCmldCMfD9hEXM1
	 4eNaMmI13NwBLZ0dLu1N7EKSut1qNup5GOfbgP/9oJXJnZx59k+3WEu2ncbEyKSqKzQyY
	 OSAHIdKtRCAa56nrnGdYVxGIB2blU0nq3D/skMrCI+TzaVAAQ1bWlhckpq7fcbYgaV3jR
	 NuWaNtWG1QlVIQaMpDaG/+9pxdTyWaSOaKVghGE0AC/duF+CsgstJC9ynReCguVyOGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 449741F01564;
	Sat, 12 Dec 2026 06:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055853;
	bh=Zf5RF+yODsiwP77YlOW74Ng3hE/FbYfuBv2AzU5yAoA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UdT59J8+cmDhvscwld1arZ6aSFxcj1RmQDWkT/Hp6Onl15fsPujfS4kwZdh3UN1br
	 QeosL5J/VwnnE/jEN93/WDn7haWMgT0Uc1tktTe6PGWxmdfpJmoT1p9/9ClYVb9Nwt
	 CPwbaN011aHjNkQIrTmza42YQIkMUif5F+Ga2KNEflW4Zu82m094xzb22hjJjW/wda
	 DSRqydwCRG27R8RO/6NoGToKauYTD6Ujqn57h3dth10gIOx4fuYhcElWXnm7QrMfmP
	 qsyEst0Y/Rvlgo4icZixXGiNHFUMuEbZBRg/grr6sCZU1Hgkqt+u4rF12bUFUDZUBO
	 Nx9WnBciFKbCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA52652CB0;
	Sat, 12 Dec 2026 06:10:52 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 05:56:18 +0000
Subject: [PATCH 6.18.y 2/2] bpf: Fix objects stuck in free_by_rcu_ttrace
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-bpfmac-618-v1-2-d9ed5ce01370@certik.com>
References: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
In-Reply-To: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054977; l=5252;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=bB0auhP7/PIJeew4lBE9QEGjdoURjGxlzCvMqC9U6Kw=;
 b=ubRmCkxt2tfOVyGfDN637A366u9zI8z+CC5qM+b0zKYGIAA4U5i0QnOaLklpwHJTzEMobOGiV
 pBoLZjcKwLaBPen2XpcxzCTxBtg6CZLijSQK9CdpivnxZp7fFvXsfcG
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Alexei Starovoitov <ast@kernel.org>

commit fbd97dd1d3ce32d32fb7be86acc3fdb7c04fa043 upstream.

do_call_rcu_ttrace() returns early when call_rcu_ttrace_in_progress is set
and leaves the objects in free_by_rcu_ttrace. __free_rcu() frees
waiting_for_gp_ttrace only and clears the flag. Hence the objects that
free_bulk() or __free_by_rcu() added while RCU tasks trace GP was in flight
stay in free_by_rcu_ttrace until free_bulk() or alloc_bulk() is called for
the same bpf_mem_cache again, which may never happen. The number of such
objects is not bounded.

Turn call_rcu_ttrace_in_progress into three states:
0 - idle
1 - __free_rcu() is queued
2 - __free_rcu() is queued and free_by_rcu_ttrace got more objects since

do_call_rcu_ttrace() sets 2. __free_rcu() does cmpxchg(1 -> 0) and starts
the next GP when it fails. It cannot clear the flag first and check
free_by_rcu_ttrace later, since bpf_mem_alloc_destroy() frees bpf_mem_cache
without waiting for RCU callbacks when the flag is zero.

Now __free_rcu() queues itself, so the one that didn't see 'draining' may
do call_rcu_tasks_trace() after rcu_barrier_tasks_trace() in
free_mem_alloc(). Queue it under rcu_read_lock() and do synchronize_rcu()
before the barriers. Calling rcu_barrier_tasks_trace() twice works too, but
creating and destroying hash maps in a loop on many cpus slows down to one
free_mem_alloc() per GP and kworkers pile up.

Fixes: 8d5a8011b35d ("bpf: Batch call_rcu callbacks instead of SLAB_TYPESAFE_BY_RCU.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260930095920.601738-3-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Applies to 6.18.y with context differences only.

Tested on v6.18.67 under QEMU/KVM; see the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/bpf/memalloc.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/memalloc.c b/kernel/bpf/memalloc.c
index 2ae1cad68f8d2..1a34dbd2517fa 100644
--- a/kernel/bpf/memalloc.c
+++ b/kernel/bpf/memalloc.c
@@ -118,6 +118,11 @@ struct bpf_mem_cache {
 	struct llist_head free_by_rcu_ttrace;
 	struct llist_head waiting_for_gp_ttrace;
 	struct rcu_head rcu_ttrace;
+	/*
+	 * 0 - idle
+	 * 1 - __free_rcu() is queued
+	 * 2 - __free_rcu() is queued and free_by_rcu_ttrace got more objects since
+	 */
 	atomic_t call_rcu_ttrace_in_progress;
 	raw_spinlock_t lock;
 };
@@ -276,6 +281,8 @@ static int free_all(struct bpf_mem_cache *c, struct llist_node *llnode, bool per
 	return cnt;
 }
 
+static void __do_call_rcu_ttrace(struct bpf_mem_cache *c);
+
 static void __free_rcu(struct rcu_head *head)
 {
 	struct bpf_mem_cache *c = container_of(head, struct bpf_mem_cache, rcu_ttrace);
@@ -285,7 +292,19 @@ static void __free_rcu(struct rcu_head *head)
 		llnode = llist_del_all(&c->waiting_for_gp_ttrace);
 
 	free_all(c, llnode, !!c->percpu_size);
-	atomic_set(&c->call_rcu_ttrace_in_progress, 0);
+
+	/*
+	 * do_call_rcu_ttrace() that ran while GP was in flight left its objects
+	 * in free_by_rcu_ttrace. This cache may never free or alloc in bulk
+	 * again, so start the next GP from here.
+	 * 'c' can be freed as soon as call_rcu_ttrace_in_progress is zero.
+	 */
+	if (atomic_cmpxchg(&c->call_rcu_ttrace_in_progress, 1, 0) == 1)
+		return;
+
+	/* Pairs with synchronize_rcu() in free_mem_alloc() */
+	guard(rcu)();
+	__do_call_rcu_ttrace(c);
 }
 
 static void __free_rcu_tasks_trace(struct rcu_head *head)
@@ -313,6 +332,12 @@ static void __do_call_rcu_ttrace(struct bpf_mem_cache *c)
 {
 	struct llist_node *llnode, *t;
 
+	/*
+	 * Must be done before llist_del_all(). Objects that it misses were
+	 * added by do_call_rcu_ttrace() that will set 2 after this store.
+	 */
+	atomic_set(&c->call_rcu_ttrace_in_progress, 1);
+
 	WARN_ON_ONCE(!llist_empty(&c->waiting_for_gp_ttrace));
 	llist_for_each_safe(llnode, t, llist_del_all(&c->free_by_rcu_ttrace))
 		llist_add(llnode, &c->waiting_for_gp_ttrace);
@@ -334,7 +359,7 @@ static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
 {
 	struct llist_node *llnode;
 
-	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 1)) {
+	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 2)) {
 		if (unlikely(READ_ONCE(c->draining))) {
 			scoped_guard(raw_spinlock_irqsave, &c->lock)
 				llnode = llist_del_all(&c->free_by_rcu_ttrace);
@@ -718,7 +743,12 @@ static void free_mem_alloc(struct bpf_mem_alloc *ma)
 	 * so if call_rcu(head, __free_rcu) is skipped due to
 	 * rcu_trace_implies_rcu_gp(), it will be OK to skip rcu_barrier() by
 	 * using rcu_trace_implies_rcu_gp() as well.
+	 *
+	 * __free_rcu() queues itself again unless it sees 'draining'. After
+	 * synchronize_rcu() it either did that already or will not do it, so
+	 * rcu_barrier_tasks_trace() cannot miss it.
 	 */
+	synchronize_rcu();
 	rcu_barrier(); /* wait for __free_by_rcu */
 	rcu_barrier_tasks_trace(); /* wait for __free_rcu */
 	if (!rcu_trace_implies_rcu_gp())

-- 
2.43.0


