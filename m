Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157923;
	b=cYoYCX6QzK5nYrKIfZr1X7clxCEk2BwnfNkSnR+yBeRUmC14hoHVidNDZUgkhDF+uBmM
	 PJrfaMmlI7tmO6K7ZN/DkzPzSO+GmIPXInZyHKdmKa0c1iuS4tkHXlDUPl3Hg4d77dFJN
	 XAfQEnnl9XZQQuffxxehRlGsvvCW7NlOu7+fGVkRZ4qM6Go/sm009tjNA34ht9m0O4Z9c
	 piB+jLotCQHzkN9CIFls9vK4mMMgLaSyYoF1GaTrqklu9MzzWFDOezwnCSKMG/3vkYMHN
	 E95Hs9pnQssX3kixtwg1YngHRVboa9CoXy/y+9h7YkVVVxLYjd+CjaASVgB6h/BfAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157923;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=icLgO28k5QAOBqIB3f6lY1fEgp9ttRtpfS7lSbRq634=;
	b=FmIONzhPx0NinzZPqCoB0irN26IidEJlWlA0SvBitaSduLjBliDbs6TRvXThnkaze4K4
	 T8WFF7P4Fs6aCy2R8ZbDlKXFn4pil6rKq0iKfR7IX1NB722iNrM+f3RnXpzhxVmXNt+AO
	 Ab9w9O4fFp5hohfoKl2iJ9bzlDivpmhDg0Us0ggFxB+buvhE98UJQ3NsfP9JCVI1jNaBW
	 hI1foeFZtNs9uKMFBE+rlSZDmDG/bXZpGXk3RSjb25cWbCVU2uzrmn6lMo5brCFIkJgkt
	 4wBxMRf07mxn4a70oSp/HBZO3yj9ypn8/vnlhbuscBaohGv2qciU4I5P+bJSOhzdLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56FF606A329;
	Sun, 13 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Received: from simon-Latitude-5450.cni.e-technik.tu-dortmund.de ([129.217.186.60])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BDAUwpn017176
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 11:31:12 +0100 (CET)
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
Subject: [PATCH net-next v9 3/4] net: bql: provide support for dql coalescing for software interfaces
Date: Sun, 13 Dec 2026 11:30:50 +0100
Message-ID: <20261213103051.48342-4-simon.schippers@tu-dortmund.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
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

Make DQL completion coalescing usable by BQL.

netdev_tx_completed_queue_batched() is the counterpart of
netdev_tx_completed_queue() for queues that complete one packet at a time.

Drivers opt in by calling netif_set_bql_coalesce_usecs() before
register_netdevice(). It sets the window on all TX queues and the new
dev->bql_coal bit. Only then is byte_queue_limits/coal_usecs created,
through which the window can be changed per queue. On such devices
byte_queue_limits/limit is read-only, as a raised limit could keep a
held-back batch from waking a stopped queue.

Writing 0 to coal_usecs, or setting stall_thrs, also resets the step of
dql_completed_batched() to 1, so that this takes effect with the next
completion, not only after the next flush. An smp_mb() between the setting
and the reset pairs with one in __dql_completed_batched(), so that a
concurrent flush either sees the new setting or stores its step before the
reset.

Co-developed-by: Jesper Dangaard Brouer <hawk@kernel.org>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Co-developed-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
---
 .../ABI/testing/sysfs-class-net-queues        | 20 ++++
 .../networking/net_cachelines/net_device.rst  |  1 +
 include/linux/netdevice.h                     | 63 +++++++++++++
 net/core/net-sysfs.c                          | 93 ++++++++++++++++++-
 4 files changed, 175 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-net-queues b/Documentation/ABI/testing/sysfs-class-net-queues
index 84aa25e0d14d1..de0732fd9102f 100644
--- a/Documentation/ABI/testing/sysfs-class-net-queues
+++ b/Documentation/ABI/testing/sysfs-class-net-queues
@@ -78,6 +78,8 @@ Description:
 		Indicates the current limit of bytes allowed to be queued
 		on this network device transmit queue. This value is clamped
 		to be within the bounds defined by limit_max and limit_min.
+		Read-only if the driver supports completion coalescing, see
+		coal_usecs.
 
 What:		/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/limit_max
 Date:		November 2011
@@ -97,6 +99,24 @@ Description:
 		queued on this network device transmit queue. Default value is
 		0.
 
+What:		/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/coal_usecs
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	netdev@vger.kernel.org
+Description:
+		Completion coalescing window for this transmit queue, in
+		microseconds. While it is non-zero, completions reported to BQL
+		are accumulated and the queue limit is only recalculated once
+		the window has elapsed or the accumulated count exceeds limit.
+		This is meant for software interfaces without a hardware
+		completion interrupt, whose completion routine therefore runs
+		once per packet. Writing 0 disables coalescing and restores a
+		limit recalculation on every completion. Only present if the
+		driver supports completion coalescing, which also sets the
+		default window. Held-back completions still count in inflight.
+		While stall_thrs is set, every completion checks the window,
+		which reads the clock and makes completions slower.
+
 What:		/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/stall_thrs
 Date:		Jan 2024
 KernelVersion:	6.9
diff --git a/Documentation/networking/net_cachelines/net_device.rst b/Documentation/networking/net_cachelines/net_device.rst
index f11a78d95e326..73c5f72c79936 100644
--- a/Documentation/networking/net_cachelines/net_device.rst
+++ b/Documentation/networking/net_cachelines/net_device.rst
@@ -171,6 +171,7 @@ unsigned_long:1                     netns_immutable
 unsigned_long:1                     fcoe_mtu
 unsigned_long:1                     xdp_from_upper
 unsigned_long:1                     bql                                                                 netdev_uses_bql(net-sysfs.c)
+unsigned_long:1                     bql_coal                                                            dql_attr_is_visible(net-sysfs.c)
 struct list_head                    net_notifier_list
 struct macsec_ops*                  macsec_ops
 struct udp_tunnel_nic_info*         udp_tunnel_nic_info
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 0121e389dee39..90f3ed13bade8 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2121,6 +2121,8 @@ enum netdev_reg_state {
  *	@fcoe_mtu:	device supports maximum FCoE MTU, 2158 bytes
  *	@bql:		expose BQL sysfs although the device is IFF_NO_QUEUE or
  *			lltx, must be set before register_netdevice()
+ *	@bql_coal:	BQL completions are coalesced on all TX queues, see
+ *			netif_set_bql_coalesce_usecs()
  *
  *	@net_notifier_list:	List of per-net netdev notifier block
  *				that follow this device when it is moved
@@ -2549,6 +2551,7 @@ struct net_device {
 	 */
 	unsigned long		xdp_from_upper:1;
 	unsigned long		bql:1;
+	unsigned long		bql_coal:1;
 
 	struct list_head	net_notifier_list;
 
@@ -4083,6 +4086,38 @@ static inline void netdev_completed_queue(struct net_device *dev,
 	netdev_tx_completed_queue(netdev_get_tx_queue(dev, 0), pkts, bytes);
 }
 
+/**
+ *	netdev_tx_completed_queue_batched - report TX completions per packet
+ *	@dev_queue: network device queue
+ *	@pkts: number of packets (currently ignored)
+ *	@bytes: number of bytes dequeued from the device queue
+ *
+ *	Variant of netdev_tx_completed_queue() for software interfaces that
+ *	complete one packet at a time, which may call it per packet as DQL
+ *	batches the completions. The device must enable this with
+ *	netif_set_bql_coalesce_usecs() and then use it instead of
+ *	netdev_tx_completed_queue(). No barrier is needed after consuming a
+ *	packet, as DQL issues one before it applies a batch.
+ */
+static inline void
+netdev_tx_completed_queue_batched(struct netdev_queue *dev_queue,
+				  unsigned int pkts, unsigned int bytes)
+{
+#ifdef CONFIG_BQL
+	if (!dql_completed_batched(&dev_queue->dql, bytes))
+		return;
+
+	/* Same as in netdev_tx_completed_queue() */
+	smp_mb();
+
+	if (unlikely(dql_avail(&dev_queue->dql) < 0))
+		return;
+
+	if (test_and_clear_bit(__QUEUE_STATE_STACK_XOFF, &dev_queue->state))
+		netif_schedule_queue(dev_queue);
+#endif
+}
+
 static inline void netdev_tx_reset_queue(struct netdev_queue *q)
 {
 #ifdef CONFIG_BQL
@@ -4091,6 +4126,34 @@ static inline void netdev_tx_reset_queue(struct netdev_queue *q)
 #endif
 }
 
+/**
+ * netif_set_bql_coalesce_usecs - set the BQL completion coalescing window
+ * @dev: network device
+ * @usecs: window in microseconds, 0 disables coalescing
+ *
+ * Enable DQL completion coalescing on all TX queues of @dev, which must then
+ * report completions with netdev_tx_completed_queue_batched(). This also lets
+ * userspace change the window per queue through byte_queue_limits/coal_usecs,
+ * and makes byte_queue_limits/limit read-only. Must be called before
+ * register_netdevice(), as both sysfs attributes are set up at registration.
+ * IFF_NO_QUEUE and lltx devices also need dev->bql for both attributes.
+ * @usecs must not exceed DQL_COAL_MAX_USECS, larger values are clamped.
+ */
+static inline void netif_set_bql_coalesce_usecs(struct net_device *dev,
+						unsigned int usecs)
+{
+#ifdef CONFIG_BQL
+	unsigned int i;
+
+	if (WARN_ON_ONCE(usecs > DQL_COAL_MAX_USECS))
+		usecs = DQL_COAL_MAX_USECS;
+
+	dev->bql_coal = 1;
+	for (i = 0; i < dev->num_tx_queues; i++)
+		WRITE_ONCE(netdev_get_tx_queue(dev, i)->dql.coal_usecs, usecs);
+#endif
+}
+
 /**
  * netdev_tx_reset_subqueue - reset the BQL stats and state of a netdev queue
  * @dev: network device
diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 5a64f83aac7b2..8d107be0920ee 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -1639,7 +1639,18 @@ static ssize_t bql_set_stall_thrs(struct kobject *kobj, struct attribute *attr,
 		dql->last_reap = jiffies;
 	/* Force last_reap to be live */
 	smp_wmb();
-	dql->stall_thrs = value;
+	WRITE_ONCE(dql->stall_thrs, value);
+
+	/* Let every completion keep last_reap current from now on, see
+	 * dql_completed_batched()
+	 */
+	if (value) {
+		/* Pairs with the smp_mb() in __dql_completed_batched(), so
+		 * that it does not undo the reset
+		 */
+		smp_mb();
+		WRITE_ONCE(dql->coal_step_shift, 0);
+	}
 
 	return len;
 }
@@ -1706,10 +1717,68 @@ static struct netdev_queue_attribute bql_ ## NAME ## _attribute __ro_after_init
 	= __ATTR(NAME, 0644,				\
 		 bql_show_ ## NAME, bql_set_ ## NAME)
 
-BQL_ATTR(limit, limit);
+static ssize_t bql_show_limit(struct kobject *kobj, struct attribute *attr,
+			      struct netdev_queue *queue, char *buf)
+{
+	return bql_show(buf, queue->dql.limit);
+}
+
+static ssize_t bql_set_limit(struct kobject *kobj, struct attribute *attr,
+			     struct netdev_queue *queue, const char *buf,
+			     size_t len)
+{
+	/* Read-only with coalescing, see dql_attr_is_visible(). The mode
+	 * alone does not enforce this, as it can be changed with chmod.
+	 */
+	if (queue->dev->bql_coal)
+		return -EOPNOTSUPP;
+
+	return bql_set(buf, len, &queue->dql.limit);
+}
+
+static struct netdev_queue_attribute bql_limit_attribute __ro_after_init =
+	__ATTR(limit, 0644, bql_show_limit, bql_set_limit);
+
 BQL_ATTR(limit_max, max_limit);
 BQL_ATTR(limit_min, min_limit);
 
+static ssize_t bql_show_coal_usecs(struct kobject *kobj, struct attribute *attr,
+				   struct netdev_queue *queue, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", READ_ONCE(queue->dql.coal_usecs));
+}
+
+static ssize_t bql_set_coal_usecs(struct kobject *kobj, struct attribute *attr,
+				  struct netdev_queue *queue, const char *buf,
+				  size_t len)
+{
+	unsigned int value;
+	int err;
+
+	err = kstrtouint(buf, 10, &value);
+	if (err < 0)
+		return err;
+
+	if (value > DQL_COAL_MAX_USECS)
+		return -EINVAL;
+
+	WRITE_ONCE(queue->dql.coal_usecs, value);
+
+	/* Pass every completion on from now on, see dql_completed_batched() */
+	if (!value) {
+		/* Pairs with the smp_mb() in __dql_completed_batched(), so
+		 * that it does not undo the reset
+		 */
+		smp_mb();
+		WRITE_ONCE(queue->dql.coal_step_shift, 0);
+	}
+
+	return len;
+}
+
+static struct netdev_queue_attribute bql_coal_usecs_attribute __ro_after_init =
+	__ATTR(coal_usecs, 0644, bql_show_coal_usecs, bql_set_coal_usecs);
+
 static struct attribute *dql_attrs[] __ro_after_init = {
 	&bql_limit_attribute.attr,
 	&bql_limit_max_attribute.attr,
@@ -1719,12 +1788,32 @@ static struct attribute *dql_attrs[] __ro_after_init = {
 	&bql_stall_thrs_attribute.attr,
 	&bql_stall_cnt_attribute.attr,
 	&bql_stall_max_attribute.attr,
+	&bql_coal_usecs_attribute.attr,
 	NULL
 };
 
+static umode_t dql_attr_is_visible(struct kobject *kobj,
+				   struct attribute *attr, int n)
+{
+	struct netdev_queue *queue = to_netdev_queue(kobj);
+
+	if (attr == &bql_coal_usecs_attribute.attr && !queue->dev->bql_coal)
+		return 0;
+
+	/* The starvation flush in dql_completed_batched() relies on ->limit
+	 * only being changed by DQL itself, or a held-back batch can keep the
+	 * queue stopped.
+	 */
+	if (attr == &bql_limit_attribute.attr && queue->dev->bql_coal)
+		return 0444;
+
+	return attr->mode;
+}
+
 static const struct attribute_group dql_group = {
 	.name  = "byte_queue_limits",
 	.attrs  = dql_attrs,
+	.is_visible = dql_attr_is_visible,
 };
 #else
 /* Fake declaration, all the code using it should be dead */
-- 
2.43.0

