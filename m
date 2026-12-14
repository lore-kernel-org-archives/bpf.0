Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266535;
	b=WHFPz9tVl93v0lRo2YUA1eaO2gyWJd/Sp6vAxSFmX0ZbnX8HbS+/9hya9TnCHRE+bW3D
	 I2q+5mu3xIN4oPn5y9ZERyv1L1+ycHRQ+lnUwE7w4kNyehuibZM/7pitOVxV2RGVmQ7L5
	 5Nf8JAqZEX5Qov8PBgPSTFJDaRoV1fE1uqA/Ywvdl9fHj0peVnq5q+5kBvaDPDcckqBla
	 Yrkz1PzxbUjRXtmboY2xxrJR+OdjLBQ4clDudw29g1bmFMRThMvTrS2zC3z/e566k6yh7
	 u+rFB3pJdIRqfBWZ8emqM7JdZff7xaIsx2W2D+1/qREZF1D+6bnzcDpXNqRSpjRe1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266535;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wRadmt4zSKblx83tMCj/XcGSqWUG4ARHNqiL26mc1lo=;
	b=JSyV51C8BcC0hDsbtKrZQiU3Tr/LvQKqyUOhUfVP1qxB85GG9Bnu7PsmqnSc6SFeyVdj
	 a/gDmxzdD3fR5cwgRqRVS9L3Wn2Or1bFRMqzzKK3d1xpCa+wSkTRCGFGkfzDz+rYQD83R
	 R/g1ENaxDCHATDnPzSUfGiS3wgbbJ0hiucRxZbpa/8ecC1+5n6bmhNnopuywZzSlMtPR3
	 G9xfTafM+cD+dRcq1tkj/dEafdHsISv3PRUi3Va79MZ8fqcjHPX9+wpglAncZ22gtG7u6
	 S7o8wIyEiqdJd3ElYxPbi6S4lIM+bT+s/LCh85rtxzhWwL6JTZR1FRCdUSkxZX1OdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27358606A338;
	Mon, 14 Dec 2026 16:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27358606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Received: from simon-Latitude-5450.fritz.box ([129.217.186.90])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BEGfdT4027513
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:41:42 +0100 (CET)
From: Simon Schippers <simon.schippers@tu-dortmund.de>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, bpf@vger.kernel.org,
        Simon Schippers <simon.schippers@tu-dortmund.de>
Subject: [PATCH net-next v10 1/4] net: dql: add completion coalescing for software interfaces
Date: Mon, 14 Dec 2026 17:41:10 +0100
Message-ID: <20261214164113.34508-2-simon.schippers@tu-dortmund.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Software interfaces like veth or tun have no completion interrupt and
complete packets one at a time. DQL sizes the limit from how much completes
per dql_completed() call, so reporting every packet drives the limit down
to two packets. Add dql_completed_batched(), which batches completions and
passes them to dql_completed() periodically. dql_completed() is unchanged,
so hardware drivers are not affected. A queue uses one of the two, not
both.

Completions accumulate in coal_pending and are flushed once the per-queue
window coal_usecs (0 by default, which disables coalescing) has elapsed or
more than limit are pending. A held-back batch cannot stall the queue, as
a queue stopped by BQL has more than limit in flight, so its last
completion always flushes.

The inline part of dql_completed_batched() runs per object and only adds
to coal_pending while the batch stays within a step, a power of two
between limit/16 and limit/8 objects, and within limit. It touches
coal_step_shift, coal_pending and limit, all in the completion cache
line, and neither the clock nor jiffies. When the batch crosses a step,
the out-of-line __dql_completed_batched() reads the clock and flushes if
the window has elapsed, so the window is noticed up to one step late.
The step is recomputed after each flush, as the limit only changes
there. A coarser step was not measurably faster but raised the limit.

Without a window the step is 1, so every completion is flushed. With
stall detection it is 1 as well, and held-back completions update
last_reap once per jiffy, so a batch held over an idle period does not
count as a stall. After a gap long enough to count as a stall, the
completion is flushed instead, so the stall is still detected. With a
larger step, last_reap would go stale between steps, and a slow trickle
after a burst, with the limit still high, would count as a stall at every
step. So stall detection makes completions slower, as each one reads the
clock.

A flush only stores the step when it changes. After storing a non-zero
step, it reads coal_usecs and stall_thrs again behind an smp_mb(), so that
a reset of the step from sysfs is not undone. Held-back completions only
move last_reap forward, and only while stall_thrs is set, so that they do
not undo the last_reap that enabling stall detection sets.

dql_completed() reads num_queued, which consuming the objects does not
order. __dql_completed_batched() therefore issues an smp_rmb() before a
flush, pairing with the producer's write barrier after dql_queued(), so
callers need no barrier per object.

Timestamps are local_clock() in units of 1024 ns, which avoids a division
and makes the window ~2.4% longer than configured. The 32-bit value wraps
every ~73 minutes, which unsigned subtraction handles. Cross-CPU clock
drift can at worst flush a batch early.

The new fields take the place of stall_max and stall_cnt in the
completion cache line. Both move to the enqueue cache line, which has a
hole after stall_thrs and 8 free bytes at the end, and are only written
when a stall is detected. A flush reads stall_thrs from that line, where
dql_completed() reads num_queued anyway. sizeof(struct dql) is
unchanged.

Co-developed-by: Jesper Dangaard Brouer <hawk@kernel.org>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Co-developed-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
---
 include/linux/dynamic_queue_limits.h |  49 +++++++++++-
 lib/dynamic_queue_limits.c           | 108 +++++++++++++++++++++++++++
 2 files changed, 154 insertions(+), 3 deletions(-)

diff --git a/include/linux/dynamic_queue_limits.h b/include/linux/dynamic_queue_limits.h
index 808b1a5102e7c..54daf9e6b88cb 100644
--- a/include/linux/dynamic_queue_limits.h
+++ b/include/linux/dynamic_queue_limits.h
@@ -25,6 +25,8 @@
  *      on the object limit and how many objects are already enqueued
  *    dql_completed - called at completion time to indicate how many objects
  *      were retired from the queue
+ *    dql_completed_batched - used instead of dql_completed by queues that
+ *      retire objects one at a time, batches them for dql_completed
  *
  * The dql implementation does not implement any locking for the dql data
  * structures, the higher layer should provide this.  dql_queued should
@@ -39,6 +41,7 @@
 #ifdef __KERNEL__
 
 #include <linux/bitops.h>
+#include <linux/types.h>
 #include <asm/bug.h>
 
 #define DQL_HIST_LEN		4
@@ -53,6 +56,10 @@ struct dql {
 	/* Stall threshold (in jiffies), defined by user */
 	unsigned short	stall_thrs;
 
+	/* Reported to user, written only when a stall is detected */
+	unsigned short	stall_max;		/* Longest stall detected */
+	unsigned long	stall_cnt;		/* Number of stalls */
+
 	unsigned long	history_head;		/* top 58 bits of jiffies */
 	/* stall entries, a bit per entry */
 	unsigned long	history[DQL_HIST_LEN];
@@ -74,16 +81,22 @@ struct dql {
 	unsigned int	min_limit;		/* Minimum limit */
 	unsigned int	slack_hold_time;	/* Time to measure slack */
 
-	/* Longest stall detected, reported to user */
-	unsigned short	stall_max;
+	/* Completion coalescing, see dql_completed_batched() */
+	unsigned int	coal_pending;		/* Held-back completions */
+	unsigned short	coal_step_shift;	/* log2 of window check step */
+	unsigned short	coal_usecs;		/* Window in us, 0: off */
+	unsigned int	coal_last_flush;	/* Last flush, in ~us */
+
 	unsigned long	last_reap;		/* Last reap (in jiffies) */
-	unsigned long	stall_cnt;		/* Number of stalls */
 };
 
 /* Set some static maximums */
 #define DQL_MAX_OBJECT (UINT_MAX / 16)
 #define DQL_MAX_LIMIT ((UINT_MAX / 2) - DQL_MAX_OBJECT)
 
+/* Maximum coalescing window, bounded by the width of ->coal_usecs */
+#define DQL_COAL_MAX_USECS		USHRT_MAX
+
 /* Populate the bitmap to be processed later in dql_check_stall() */
 static inline void dql_queue_stall(struct dql *dql)
 {
@@ -152,6 +165,36 @@ static inline int dql_avail(const struct dql *dql)
 /* Record number of completed objects and recalculate the limit. */
 void dql_completed(struct dql *dql, unsigned int count);
 
+bool __dql_completed_batched(struct dql *dql, unsigned int pending);
+
+/*
+ * Record number of completed objects on a queue that completes objects one at
+ * a time, such as a software queue without a completion interrupt. The objects
+ * are collected and passed to dql_completed() together once ->coal_usecs has
+ * elapsed or more than ->limit are pending, so that the limit is not sized from
+ * a single object.
+ *
+ * Returns true if dql_completed() was called.
+ */
+static inline bool dql_completed_batched(struct dql *dql, unsigned int count)
+{
+	unsigned int shift = READ_ONCE(dql->coal_step_shift);
+	unsigned int old = dql->coal_pending;
+	unsigned int pending = old + count;
+
+	/* Read the clock in __dql_completed_batched() only once per step of
+	 * limit/16 to limit/8 objects, to save cycles. More than ->limit
+	 * pending always goes there and flushes, as the queue may be stopped.
+	 */
+	if (likely((old >> shift) == (pending >> shift) &&
+		   pending <= dql->limit)) {
+		dql->coal_pending = pending;
+		return false;
+	}
+
+	return __dql_completed_batched(dql, pending);
+}
+
 /* Reset dql state */
 void dql_reset(struct dql *dql);
 
diff --git a/lib/dynamic_queue_limits.c b/lib/dynamic_queue_limits.c
index acef6a35ba3dd..91ab6cf77cdd8 100644
--- a/lib/dynamic_queue_limits.c
+++ b/lib/dynamic_queue_limits.c
@@ -10,6 +10,7 @@
 #include <linux/dynamic_queue_limits.h>
 #include <linux/compiler.h>
 #include <linux/export.h>
+#include <linux/sched/clock.h>
 #include <trace/events/napi.h>
 
 #define POSDIFF(A, B) ((int)((A) - (B)) > 0 ? (A) - (B) : 0)
@@ -187,6 +188,110 @@ void dql_completed(struct dql *dql, unsigned int count)
 }
 EXPORT_SYMBOL(dql_completed);
 
+/* local_clock() is in ns.  Shifting by 10 (dividing by 1024) instead of
+ * dividing by NSEC_PER_USEC (1000) is close enough for a coalescing window and
+ * avoids a division, at the cost of a window ~2.4% longer than configured.
+ */
+#define DQL_COAL_NS_TO_USECS_SHIFT	10
+
+/* Slow path of dql_completed_batched(), for a batch of @pending objects that
+ * crossed a step of limit/16 to limit/8 objects or holds more than ->limit
+ * objects
+ */
+bool __dql_completed_batched(struct dql *dql, unsigned int pending)
+{
+	unsigned int usecs = READ_ONCE(dql->coal_usecs);
+	unsigned long now_j, last_reap;
+	unsigned short stall_thrs;
+	unsigned int now, shift;
+
+	if (!usecs)
+		goto flush;
+
+	/* Always flush more than ->limit, as the queue may be stopped */
+	now = local_clock() >> DQL_COAL_NS_TO_USECS_SHIFT;
+	if (now - dql->coal_last_flush < usecs && pending <= dql->limit)
+		goto hold;
+
+	dql->coal_last_flush = now;
+flush:
+	dql->coal_pending = 0;
+
+	/* dql_completed() reads ->num_queued, which is not reached through the
+	 * completed objects. Pairs with the write barrier with which the
+	 * producer publishes an object after dql_queued().
+	 */
+	smp_rmb();
+	dql_completed(dql, pending);
+
+	/* Check the window once per step of limit/16 to limit/8 objects,
+	 * which is often enough relative to the limit. Without a window the
+	 * step is 1, so that every object is flushed. With stall detection it
+	 * is 1 as well, so that every object takes this slow path and keeps
+	 * ->last_reap current. Each then reads the clock, so stall detection
+	 * makes completions slower. Setting stall_thrs, or coal_usecs to 0,
+	 * in sysfs also sets the shift to 0.
+	 */
+	if (!usecs || READ_ONCE(dql->stall_thrs))
+		shift = 0;
+	else
+		shift = fls(dql->limit >> 4);
+
+	/* An unchanged shift needs no store, and only storing a non-zero one
+	 * can undo a reset from sysfs.
+	 */
+	if (shift == READ_ONCE(dql->coal_step_shift))
+		return true;
+	WRITE_ONCE(dql->coal_step_shift, shift);
+	if (!shift)
+		return true;
+
+	/* sysfs may have changed a setting and reset the shift since the
+	 * settings were read, so read them again. Pairs with the smp_mb() in
+	 * the sysfs setters: either their reset comes after the store above,
+	 * or the new setting is seen here.
+	 */
+	smp_mb();
+	if (!READ_ONCE(dql->coal_usecs) || READ_ONCE(dql->stall_thrs))
+		WRITE_ONCE(dql->coal_step_shift, 0);
+
+	return true;
+
+hold:
+	/* With stall detection, which sets the shift to 0, keep last_reap
+	 * current for dql_check_stall(), once per jiffy. After a gap that
+	 * counts as a stall, flush instead so that it is detected. Without
+	 * stall detection, leave last_reap to bql_set_stall_thrs(), which
+	 * sets it when it enables stall detection.
+	 */
+	if (!READ_ONCE(dql->coal_step_shift)) {
+		now_j = jiffies;
+		stall_thrs = READ_ONCE(dql->last_reap) != now_j ?
+			     READ_ONCE(dql->stall_thrs) : 0;
+		if (unlikely(stall_thrs)) {
+			/* Read last_reap again after stall_thrs. Pairs with the
+			 * smp_wmb() in bql_set_stall_thrs().
+			 */
+			smp_rmb();
+			last_reap = READ_ONCE(dql->last_reap);
+			if (time_after_eq(now_j, last_reap + stall_thrs)) {
+				dql->coal_last_flush = now;
+				goto flush;
+			}
+			/* Enabling stall detection after jiffies was read
+			 * sets a later last_reap
+			 */
+			if (time_after(now_j, last_reap))
+				dql->last_reap = now_j;
+		}
+	}
+
+	dql->coal_pending = pending;
+
+	return false;
+}
+EXPORT_SYMBOL(__dql_completed_batched);
+
 void dql_reset(struct dql *dql)
 {
 	/* Reset all dynamic values */
@@ -200,6 +305,8 @@ void dql_reset(struct dql *dql)
 	dql->prev_ovlimit = 0;
 	dql->lowest_slack = UINT_MAX;
 	dql->slack_start_time = jiffies;
+	dql->coal_pending = 0;
+	dql->coal_step_shift = 0;
 
 	dql->last_reap = jiffies;
 	dql->history_head = jiffies / BITS_PER_LONG;
@@ -213,6 +320,7 @@ void dql_init(struct dql *dql, unsigned int hold_time)
 	dql->min_limit = 0;
 	dql->slack_hold_time = hold_time;
 	dql->stall_thrs = 0;
+	dql->coal_usecs = 0;
 	dql_reset(dql);
 }
 EXPORT_SYMBOL(dql_init);
-- 
2.43.0

