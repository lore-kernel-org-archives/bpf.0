Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424053;
	b=ePlZTnOjYZ1zJa0tZy/5eJw0ACMwOj8MkzeqdUSwmt5pY4kgqynBM9t4gbTtca6GCSfr
	 FQYAMDvczNf9j2zR2dGo44ur07+9eUn2n6p1FNULjAkKwnX6cCrHeupVLJEOK1hWVXFUU
	 bStv/zSJ2s7ly2NUph8MjJrwTYEzpJqYZpUjO3wpQFS46ZjZL0xCkVZLyurhZTtOH9Q2c
	 O4WMWdQTNthFyAxMXmuxmLqi9cTuYT/dXMn/4/AU/EKpxuWGljkZlk1PKaQ/fuKf+lt7S
	 Tx2vV/5y98nc8iY+vt4ncD3/10frn92ASopo4NdwGXuL4YAmCkaiy66tJXchpXuCr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424053;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UGfdkysyyU3mbA2RdXtwN1hR633cIPXs0CtkBL38hk=;
	b=SHVJ55Xg2z/TFS2d35LmO8/WDWOVoQjMA0JCD+zODyaEoZlneqACMoDEbnmZZoUAUSCj
	 twmxP95u6EV2mCfvaIcSeAViHCDQwxBdXbQCLCFWUwJhIdK+Ugw8ftuRomcyT6UgYPUdg
	 ASPO8N4ypwtTYCURDPpH2rSISatDOgnPUvgFp0Fs99Qr7eyhDp4vHc3x9gnK0fvK4m21Y
	 eur7DL3K371vMB9bWmypG7lW+L1N/AgGQ5ETEYriGvvwrcsfg1a/BTYFRiQXr9CnG0bcS
	 7iNAn5qamfnpIubHuUjXh0wmVLeUsBOBZQ2oDlntawp4CnUjGaqyAdaYIPfQ3NDlsJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="he/5dFZg";
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3292606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3292606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=he/5dFZg
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yS/8X5nq7YoVBwEneL2zbVnVE0WXMlyPzeGhxVJc4Tw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796424050; v=1; x=1797028850;
 b=he/5dFZgfWoJ6YLT72dQrlGeuPTP3aBWInCZ2E3xSzajAdBjr6QhLTHwEEUInxkFEqvntPX1
 jfUfB/D5eBL/PNm66tz/GvUoy29uKP+nsbecy3dFXA0Tejm3u8yk3/MBguf6+6hkUNKZ5SSlaVP
 pGhIhBpg3rKHlAIyZ74d2WOM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 237bbfc479ac3414;
	Fri, 04 Dec 2026 22:40:33 +0000
X-Mizu-Trace-ID: 237bbfc479ac3414
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	David Vernet <void@manifault.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>
Subject: [PATCH 2/2] percpu_ref: defer the release function when the last put is in NMI
Date: Fri,  4 Dec 2026 14:40:16 -0800
Message-ID: <20261204224016.325944-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204224016.325944-1-shakeel.butt@linux.dev>
References: <20261204224016.325944-1-shakeel.butt@linux.dev>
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

The last put can happen in NMI, but release functions are not NMI safe.
css_release() calls queue_work(). obj_cgroup_release() takes a spinlock
and frees memory. If the NMI interrupted a holder of one of those locks
on the same CPU, it deadlocks.

This can happen on any architecture, for example:

- A BPF tracing program in NMI drops the last reference to a removed
  cgroup with bpf_cgroup_release().
- free_pages_nolock() or kfree_nolock() in NMI drops the last reference
  to the objcg of an offline memcg.
- refill_stock() in NMI evicts a memcg stock slot that holds the last
  reference to an offline memcg. drain_all_stock() can leave such slots
  behind. This one doesn't happen on PREEMPT_RT, where the stocks are
  not used in NMI.

When the count drops to zero in NMI, add the ref to a per-CPU list and
call its release function from irq_work. The count is zero, so nobody
can take a new reference in the meantime. Puts outside NMI don't
change, and the new check only runs when the count reaches zero.

The list node shares memory with ->rcu, so struct percpu_ref_data does
not grow. This is safe because ->rcu is only used while switching to
atomic mode, and the switch holds a reference while it uses ->rcu.

A user that can drop its last reference in NMI must wait for the
release function before it frees, reinitializes or resurrects the ref.
The kernel-doc now says so. css and objcg refs already work this way.

Backport note: this adds a call to irq_work_queue(). SLUB selects
IRQ_WORK since commit af92793e52c3 ("slab: Introduce kmalloc_nolock()
and kfree_nolock()."). Older kernels can be built without IRQ_WORK, so
backports may need to enable it.

Fixes: fda01efc6160 ("bpf: Enable cgroups to be used as kptrs")
Fixes: e8d78dbd0199 ("mm, bpf: Use memcg in try_alloc_pages().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/percpu-refcount.h | 36 +++++++++++++++++---
 lib/percpu-refcount.c           | 59 ++++++++++++++++++++++++++++++---
 2 files changed, 87 insertions(+), 8 deletions(-)

diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index c331f4b5b5c5..cf2938fa8216 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -51,6 +51,7 @@
 #define _LINUX_PERCPU_REFCOUNT_H
 
 #include <linux/atomic.h>
+#include <linux/llist.h>
 #include <linux/percpu.h>
 #include <linux/preempt.h>
 #include <linux/rcupdate.h>
@@ -112,7 +113,16 @@ struct percpu_ref_data {
 	percpu_ref_func_t	*confirm_switch;
 	bool			force_atomic:1;
 	bool			allow_reinit:1;
-	struct rcu_head		rcu;
+	union {
+		/* used while switching to atomic mode */
+		struct rcu_head		rcu;
+		/*
+		 * Queues the release when the last put is in NMI.  The count
+		 * can't reach zero while ->rcu is in use, because a switch
+		 * holds a reference until its RCU callback is done with it.
+		 */
+		struct llist_node	nmi_release_node;
+	};
 	struct percpu_ref	*ref;
 };
 
@@ -145,6 +155,7 @@ void percpu_ref_kill_and_confirm(struct percpu_ref *ref,
 void percpu_ref_resurrect(struct percpu_ref *ref);
 void percpu_ref_reinit(struct percpu_ref *ref);
 bool percpu_ref_is_zero(struct percpu_ref *ref);
+void __percpu_ref_release_nmi(struct percpu_ref *ref);
 
 /**
  * percpu_ref_kill - drop the initial ref
@@ -368,13 +379,29 @@ static inline bool percpu_ref_tryget_live(struct percpu_ref *ref)
 	return ret;
 }
 
+/*
+ * Internal helper.  Call the release function of @ref, whose count just
+ * dropped to zero.  Release functions are not written to run in NMI, so in
+ * NMI the call is deferred to irq_work.
+ */
+static inline void __percpu_ref_release(struct percpu_ref *ref)
+{
+	if (unlikely(in_nmi()))
+		__percpu_ref_release_nmi(ref);
+	else
+		ref->data->release(ref);
+}
+
 /**
  * percpu_ref_put_many - decrement a percpu refcount
  * @ref: percpu_ref to put
  * @nr: number of references to put
  *
  * Decrement the refcount, and if 0, call the release function (which was passed
- * to percpu_ref_init())
+ * to percpu_ref_init()).  If the count drops to 0 in NMI, the release function
+ * runs later from irq_work.  A user that can drop the last reference in NMI
+ * must wait for its release function before it frees, reinitializes or
+ * resurrects @ref.
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
@@ -387,7 +414,7 @@ static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
 	if (__ref_is_percpu(ref, &percpu_count))
 		__percpu_ref_sub(ref, percpu_count, nr);
 	else if (unlikely(atomic_long_sub_and_test(nr, &ref->data->count)))
-		ref->data->release(ref);
+		__percpu_ref_release(ref);
 
 	rcu_read_unlock();
 }
@@ -397,7 +424,8 @@ static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
  * @ref: percpu_ref to put
  *
  * Decrement the refcount, and if 0, call the release function (which was passed
- * to percpu_ref_init())
+ * to percpu_ref_init()).  If the count drops to 0 in NMI, the release function
+ * runs later from irq_work, see percpu_ref_put_many().
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 5def04e3a2c3..b12cc1568d29 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -3,6 +3,7 @@
 
 #include <linux/cache.h>
 #include <linux/hash.h>
+#include <linux/irq_work.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
@@ -91,7 +92,8 @@ static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
  * to 0.  See the definitions of PERCPU_REF_INIT_* flags for flag behaviors.
  *
  * Note that @release must not sleep - it may potentially be called from RCU
- * callback context by percpu_ref_kill().
+ * callback context by percpu_ref_kill(), or from irq_work if the last
+ * reference is dropped in NMI.
  */
 int percpu_ref_init(struct percpu_ref *ref, percpu_ref_func_t *release,
 		    unsigned int flags, gfp_t gfp)
@@ -445,7 +447,9 @@ EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);
  * percpu_ref_is_zero - test whether a percpu refcount reached zero
  * @ref: percpu_ref to test
  *
- * Returns %true if @ref reached zero.
+ * Returns %true if @ref reached zero.  If the last reference was dropped in NMI,
+ * this can return %true before the release function has run, see
+ * percpu_ref_put_many().
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
@@ -476,7 +480,9 @@ EXPORT_SYMBOL_GPL(percpu_ref_is_zero);
  *
  * Re-initialize @ref so that it's in the same state as when it finished
  * percpu_ref_init() ignoring %PERCPU_REF_INIT_DEAD.  @ref must have been
- * initialized successfully and reached 0 but not exited.
+ * initialized successfully and reached 0 but not exited.  If the last
+ * reference can be dropped in NMI, the release function must also have run,
+ * see percpu_ref_put_many().
  *
  * Note that percpu_ref_tryget[_live]() are safe to perform on @ref while
  * this function is in progress.
@@ -498,7 +504,8 @@ EXPORT_SYMBOL_GPL(percpu_ref_reinit);
  *
  * If @ref->release() frees @ref then the caller is responsible for
  * guaranteeing that @ref->release() does not get called while this
- * function is in progress.
+ * function is in progress.  That includes a release that
+ * percpu_ref_put_many() deferred from NMI.
  *
  * Note that percpu_ref_tryget[_live]() are safe to perform on @ref while
  * this function is in progress.
@@ -521,3 +528,47 @@ void percpu_ref_resurrect(struct percpu_ref *ref)
 	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_resurrect);
+
+/*
+ * Release functions take locks, free memory and queue work, none of which is
+ * safe in NMI.  When the last reference is dropped in NMI, the ref is queued
+ * here and its release function is called from irq_work on the same CPU.
+ */
+struct percpu_ref_nmi_release {
+	struct llist_head	refs;
+	struct irq_work		work;
+};
+
+static void percpu_ref_nmi_release_fn(struct irq_work *work);
+
+static DEFINE_PER_CPU(struct percpu_ref_nmi_release, percpu_ref_nmi_release) = {
+	.refs	= LLIST_HEAD_INIT(refs),
+	.work	= IRQ_WORK_INIT(percpu_ref_nmi_release_fn),
+};
+
+static void percpu_ref_nmi_release_fn(struct irq_work *work)
+{
+	struct percpu_ref_nmi_release *nmi_release =
+		container_of(work, struct percpu_ref_nmi_release, work);
+	struct percpu_ref_data *data, *next;
+	struct llist_node *pos;
+
+	pos = llist_del_all(&nmi_release->refs);
+	/* _safe because the release function may free @data */
+	llist_for_each_entry_safe(data, next, pos, nmi_release_node)
+		data->release(data->ref);
+}
+
+/*
+ * Called by percpu_ref_put_many() when the count of @ref drops to zero in
+ * NMI.  Don't use outside percpu-refcount proper.
+ */
+void __percpu_ref_release_nmi(struct percpu_ref *ref)
+{
+	struct percpu_ref_nmi_release *nmi_release =
+		this_cpu_ptr(&percpu_ref_nmi_release);
+
+	llist_add(&ref->data->nmi_release_node, &nmi_release->refs);
+	irq_work_queue(&nmi_release->work);
+}
+EXPORT_SYMBOL_GPL(__percpu_ref_release_nmi);
-- 
2.53.1-Meta

