Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111134;
	b=d2tmWoPAlvAcKx6LYOjddNQKSEd3JINgdSE0sSTwHyOdM7GpmQlK/mdCBpMFgPCr1AHQ
	 pAd7iGC++Cl6JAPCSV2RYiMfvM9JJD1a1hfOokGhy98N7aJiik4MFAkUvBP20UNeuZ27M
	 hVhRHDiXflrEZsCy2Z5YHbXYd9ArSdB0qVqSAJG1K+YnefpnFG0GNbIYFnydt0xhrDX7Z
	 EbeIFBPMTKvWWc/m/44npTanIWbX24yGq9xM04qvol+Peo9zIVbYb8b2vzenFo+S7z5ao
	 ylre6O+lKT3Lu3lsQKWkd/0sZmOKgYiQgRkXXngfQwSM84/3M/i6fBA1eF54Io4QJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111134;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CxiBnRyQBHjkrA3Kxr6oJRPBwg5vy9GcY9zVhjY0LDA=;
	b=Y7spiqEIiN66fG2eQzgbuW0PKwH2PX9zxqDayo70tO1AWW//x7Xln0A+wTNTklDRaSlE
	 LvE3X36VFGUUBuXMcIHLkLKAVB3uno7ban6NL/0/RBZCjgP4yPjIBfii+TA7+wfEUeC37
	 yF8/Ug6EOG62H1q8r32MlwlukUuV1O/h0KKwQBvG0YCQr2gAQq5wdNMAOj81DJ6hke8yr
	 nibgOQAZv4TUFA8zrW8usKBSwwmzDfrMJMBhjtUChxNtDcgqo/qDZ+cHC4oyOMZkSpaCZ
	 7M5k3UmpKsGAdmd5SoJ8rvHqJ8c0Z3WCaPk61ZI2yOzCaKiTGxpTIttwWCQeylqG9Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXd4UHsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2B3606A33F;
	Sat, 12 Dec 2026 21:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXd4UHsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49BBB1F01566;
	Sat, 12 Dec 2026 21:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111134;
	bh=CxiBnRyQBHjkrA3Kxr6oJRPBwg5vy9GcY9zVhjY0LDA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AXd4UHsM7on1b+ctS2ePm8FDVTHqbJ3VGGXW+ABZoDat7BHyAtchre9i4zQVn1YXz
	 6GfWgmflfQPNwMvP+x8vDkO6riQoaF1knBjKSTeRZ6aYBZ1rb4dIkqUbiWtHzEnkvt
	 yPfHAvYpRvOrs1erxOwVAMV3pTRXg9zMRCphFJ32rA/Pmkf3cBPUEzeFj/fXr8aOxL
	 6qiWVPc0F3Y8maA8NDD4yKnJQxI3Y0XVv1qsoa1R1fCXCXehlmERRHt92XQp6dMg0/
	 3OVq4kC4SeWHpOEddV7JxCLVkcFnR4Fb4N4cLlqRntjYa3g5oVKJhr04OrgFTjUatG
	 K4UYKmz8GSiSA==
Subject: Re: [PATCH net-next v8 3/4] net: bql: provide support for dql
 coalescing for software interfaces
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Date: Sat, 12 Dec 2026 21:32:12 +0000
Message-ID: <179711113285.3136.8492633669184314943@kernel.org>
In-Reply-To: <20261208190531.72492-4-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-4-simon.schippers@tu-dortmund.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On bql_coal devices, byte_queue_limits/limit is made read-only
  only through the file mode.
- [Low] The kernel-doc of netif_set_bql_coalesce_usecs() says calling it
  'lets userspace change the window per queue through…
- [Low] The coal_step_shift resets in the sysfs stores are not serialised
  against the completion path, so a concurrent flush in…

--

net: bql: provide support for dql coalescing for software interfaces

This adds netdev_tx_completed_queue_batched() and
netif_set_bql_coalesce_usecs() so that software interfaces can use DQL
completion coalescing. A device that opts in gets a dev->bql_coal bit, a
per-queue byte_queue_limits/coal_usecs sysfs attribute and a read-only
byte_queue_limits/limit.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index d59ed08e89891..c75654519e623 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h

[ ... ]

> @@ -4067,6 +4102,33 @@ static inline void netdev_tx_reset_queue(struct netdev_queue *q)
>  #endif
>  }
>  
> +/**
> + * netif_set_bql_coalesce_usecs - set the BQL completion coalescing window
> + * @dev: network device
> + * @usecs: window in microseconds, 0 disables coalescing
> + *
> + * Enable DQL completion coalescing on all TX queues of @dev, which must then
> + * report completions with netdev_tx_completed_queue_batched(). This also lets
> + * userspace change the window per queue through byte_queue_limits/coal_usecs,
> + * and makes byte_queue_limits/limit read-only. Must be called before
> + * register_netdevice(), as both sysfs attributes are set up at registration.
> + * @usecs must not exceed DQL_COAL_MAX_USECS, larger values are clamped.
> + */
> +static inline void netif_set_bql_coalesce_usecs(struct net_device *dev,
> +						unsigned int usecs)
> +{
> +#ifdef CONFIG_BQL
> +	unsigned int i;
> +
> +	if (WARN_ON_ONCE(usecs > DQL_COAL_MAX_USECS))
> +		usecs = DQL_COAL_MAX_USECS;
> +
> +	dev->bql_coal = 1;

[Severity: Low]
Should the kernel-doc above say that dev->bql is also needed?

The byte_queue_limits group, coal_usecs included, is only created when
netdev_uses_bql() returns true:

net/core/net-sysfs.c:netdev_uses_bql() {
	if (dev->bql)
		return true;

	if (dev->lltx || (dev->priv_flags & IFF_NO_QUEUE))
		return false;
    ...
}

net/core/net-sysfs.c:netdev_queue_add_kobject() {
    ...
	if (netdev_uses_bql(dev)) {
		error = sysfs_create_group(kobj, &dql_group);
    ...
}

Software interfaces are usually lltx or IFF_NO_QUEUE. For them, this
helper alone does not create coal_usecs or make limit read-only.

The ABI entry for coal_usecs ("Only present if the driver supports
completion coalescing") does not mention this either.

veth ("veth: implement Byte Queue Limits (BQL) for latency reduction") sets
dev->bql = true in veth_setup(), so nothing in the tree breaks today.

A future lltx or IFF_NO_QUEUE driver that follows this kernel-doc would
get coalescing turned on with no sysfs knob to tune or disable it.

> +	for (i = 0; i < dev->num_tx_queues; i++)
> +		WRITE_ONCE(netdev_get_tx_queue(dev, i)->dql.coal_usecs, usecs);
> +#endif
> +}

[ ... ]

> diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
> index 33561b46b592c..7f8df4b864f56 100644
> --- a/net/core/net-sysfs.c
> +++ b/net/core/net-sysfs.c
> @@ -1633,6 +1633,12 @@ static ssize_t bql_set_stall_thrs(struct kobject *kobj, struct attribute *attr,
>  	smp_wmb();
>  	dql->stall_thrs = value;
>  
> +	/* Let every completion keep last_reap current from now on, see
> +	 * dql_completed_batched()
> +	 */
> +	if (value)
> +		WRITE_ONCE(dql->coal_step_shift, 0);

[Severity: Low]
Can a concurrent flush in __dql_completed_batched() overwrite this reset?

Nothing serialises this store against the completion path, which does:

lib/dynamic_queue_limits.c:__dql_completed_batched() {
    ...
	if (usecs && !READ_ONCE(dql->stall_thrs))
		WRITE_ONCE(dql->coal_step_shift, fls(dql->limit >> 4));
	else
		WRITE_ONCE(dql->coal_step_shift, 0);
    ...
}

This interleaving looks possible:

CPU1 (TX completion)              CPU2 (bql_set_stall_thrs)
__dql_completed_batched()
  reads stall_thrs == 0
                                  dql->stall_thrs = value;
                                  WRITE_ONCE(dql->coal_step_shift, 0);
  WRITE_ONCE(dql->coal_step_shift,
             fls(dql->limit >> 4));

Reordering alone can cause the same result. There is no barrier between
the stall_thrs and coal_step_shift stores here, and no pairing barrier on
the read side.

When stall_thrs is set and the shift is non-zero, the hold path skips the
per-jiffy last_reap refresh:

	if (!READ_ONCE(dql->coal_step_shift) && dql->last_reap != now_j) {

Suppose the next flush comes at least stall_thrs jiffies later. Would
dql_check_stall() then see a stale last_reap, count a false stall in
stall_cnt and stall_max, and emit trace_dql_stall_detected?

bql_set_coal_usecs() has a similar window. A completion that read the old
non-zero coal_usecs on entry to __dql_completed_batched() can restore a
non-zero shift after the store has written coal_step_shift = 0. Coalescing
then continues until the next step crossing.

The next flush corrects both cases, but that does not match the commit
message:

    Writing 0 to coal_usecs, or setting stall_thrs, also resets the step of
    dql_completed_batched() to 1, so that this takes effect right away and
    not only after the next flush.

>  	return len;
>  }

[ ... ]

> @@ -1711,12 +1749,32 @@ static struct attribute *dql_attrs[] __ro_after_init = {
>  	&bql_stall_thrs_attribute.attr,
>  	&bql_stall_cnt_attribute.attr,
>  	&bql_stall_max_attribute.attr,
> +	&bql_coal_usecs_attribute.attr,
>  	NULL
>  };
>  
> +static umode_t dql_attr_is_visible(struct kobject *kobj,
> +				   struct attribute *attr, int n)
> +{
> +	struct netdev_queue *queue = to_netdev_queue(kobj);
> +
> +	if (attr == &bql_coal_usecs_attribute.attr && !queue->dev->bql_coal)
> +		return 0;
> +
> +	/* The starvation flush in dql_completed_batched() relies on ->limit
> +	 * only being changed by DQL itself, or a held-back batch can keep the
> +	 * queue stopped.
> +	 */
> +	if (attr == &bql_limit_attribute.attr && queue->dev->bql_coal)
> +		return 0444;

[Severity: Medium]
Is the file mode enough to keep limit read-only?

The store handler generated by BQL_ATTR(limit, limit) is still
registered, and bql_set_limit()->bql_set() never checks
queue->dev->bql_coal.

sysfs_add_file_mode_ns() picks sysfs_file_kfops_rw from the ktype's
sysfs_ops whatever the mode is. kernfs_fop_open() rejects write opens
only while the inode lacks S_IWUGO.

The file owner or a CAP_FOWNER holder can make the file writable again:

chmod u+w .../byte_queue_limits/limit
  kernfs_iop_setattr()->setattr_prepare()

echo N > .../byte_queue_limits/limit
  netdev_queue_attr_store()->bql_set_limit()->bql_set()
    *pvalue = value;

After a netns move the owner is the netns owner uid, so a user namespace
root can also do this.

If limit is raised while BQL has the queue stopped, adj_limit does not
change and the queue stays stopped. Every later completion is then held:

lib/dynamic_queue_limits.c:__dql_completed_batched() {
    ...
	if (now - dql->coal_last_flush < usecs && pending <= dql->limit)
		goto hold;
    ...
}

The inline fast path in dql_completed_batched() has the same
pending <= dql->limit check.

Once the ring drains, no completion arrives to force a flush, and
__QUEUE_STATE_STACK_XOFF is never cleared. veth does not call
netdev_tx_reset_queue() here. Writing limit or coal_usecs again does not
trigger a flush either.

Doesn't this leave the TX queue stopped for good? The commit message says
this case is prevented:

    On such devices byte_queue_limits/limit is read-only, as a raised limit
    could keep a held-back batch from waking a stopped queue.

Could the store path reject writes when dev->bql_coal is set?

> +
> +	return attr->mode;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208190531.72492-1-simon.schippers%40tu-dortmund.de
