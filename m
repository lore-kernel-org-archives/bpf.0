Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352954;
	b=KqgLEUF5HFvvHIrHJs1DH6ROemFap85WrAUvGqN6z8UclAnGuVZMDeOAnQUOtNvda65I
	 S4SphX+gPx0rCwto4x4tueLxgNRemwNn+QB6NdAbZhfUqkO5+BvIG0idwapEgEmA22cMB
	 1yz2GXoUPTEAtfV8oGQC9lalXr26b4y6M3J9Mxk/1ngpnwVSUpGUkbdAvC/hwjETKPPRH
	 GjIHoV7kjee/ld16Lkqjq60qiLJh7SafChh9nSFHkE7b6wy0sSkevlVeRjOuG63QbeN0J
	 qsuX6eupyo9fAST9NczUklsaO8RK7W6UV59irJAC0H2WnQBgtKZiU00zScikWUkkS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DB+uwxIiei2qXd+jtW4H0XYnIMOIFcVUlPccamqgfBs=;
	b=Uc6YWvrQFjP+UwwqqdxnqJvTgdfMEuISzvcWT+NuQX17dnVuvkUG6yYHnrpNv42k9+cp
	 LTIPMSBfetCSr4+j1Ve4bPefR9+MWzildcLVpOdqeiOwst8DMpNG+leiNfKQ3pRL6vOZb
	 A739jJ6F33mkrgAWuOIm+YFtP959NfUXcWhbGlWXnzL2bNtlg/MEt+bUa6qNPBGxOF0eH
	 TfMoQSjBIvmiyDY344hOI/VE5FXeKXCZDaZJL/5M/r8qLPaI3aoW2ffTB83DCbmTzoysJ
	 gQho/cgAEmWdz+UT2SETw8iAqgdxzZ3PMulgCQXzgdoh828A8eTwhskvwOleTaw0gFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQSb2vB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D3B606A32C
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQSb2vB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7681F01564;
	Tue, 15 Dec 2026 16:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352954;
	bh=DB+uwxIiei2qXd+jtW4H0XYnIMOIFcVUlPccamqgfBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFQSb2vBotbqX0AYzKpSny+gepFZVcZvsgFYodGi39ndBis7vLSQF9OfJ5En3jbUr
	 zTgcyg/W2kmHccT2f4zd6RMM0/fCEIjGHcLUiG9Kqe5MgpUCS3xl6sqPqCZXtOdH04
	 cuu83PaXGqnVB4KO4dIArqOSrfmrP/a/FlPUKEmrDrws2H/tAEJt3MgaiwQcRX1aXz
	 HKOdufXtuNpt9YaZoYtiaXGKzoC5KnygLQJtQDZ2ESJnyrmLjFvA9DTiEJVhB2zSkO
	 uwxGh5srRrFXa1JjqHsKpVRqgaEBls5slrSq8dJs/G+AYYRM5N1G5O4tcf2mvv72MG
	 kyGHjPAXtIFgQ==
Message-ID: <sashiko-outbox-271091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 3/4] net: bql: provide support for dql
 coalescing for software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261214164113.34508-4-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
 <20261214164113.34508-4-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:42:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: bql: unlocked bitfield read of dev->bql_coal in
  bql_set_limit()
- [Low] net: bql: data race on dql->last_reap and stall_thrs in
  bql_set_stall_thrs()
--

commit 2805a311d07c9ed927cd4562bcd40c2c4b05869a
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: bql: provide support for dql coalescing for software interfaces

This commit adds BQL support for DQL completion coalescing via
netdev_tx_completed_queue_batched() and netif_set_bql_coalesce_usecs().
It exposes the per-queue byte_queue_limits/coal_usecs sysfs attribute,
makes byte_queue_limits/limit read-only on coalescing devices, and resets
coal_step_shift when coal_usecs is cleared or stall_thrs is set.

> diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
> index 5a64f83aac7b2..8d107be0920ee 100644
> --- a/net/core/net-sysfs.c
> +++ b/net/core/net-sysfs.c
> @@ -1639,7 +1639,18 @@ static ssize_t bql_set_stall_thrs(struct kobject *=
kobj, struct attribute *attr,
>  		dql->last_reap =3D jiffies;
>  	/* Force last_reap to be live */
>  	smp_wmb();
> -	dql->stall_thrs =3D value;
> +	WRITE_ONCE(dql->stall_thrs, value);
> +
> +	/* Let every completion keep last_reap current from now on, see
> +	 * dql_completed_batched()
> +	 */
> +	if (value) {
> +		/* Pairs with the smp_mb() in __dql_completed_batched(), so
> +		 * that it does not undo the reset
> +		 */
> +		smp_mb();
> +		WRITE_ONCE(dql->coal_step_shift, 0);
> +	}
> =20
>  	return len;
>  }

[Severity: Low]
Can the unmarked store to dql->last_reap here race with
__dql_completed_batched()?

When coal_step_shift is 0 (for example after dql_reset() or when
dql->limit < 16), __dql_completed_batched() reads
READ_ONCE(dql->last_reap) before checking dql->stall_thrs:

CPU0                                CPU1
__dql_completed_batched()           bql_set_stall_thrs()
  if (!READ_ONCE(dql->coal_step_shift))
    READ_ONCE(dql->last_reap)         dql->last_reap =3D jiffies;
                                        <-- data race

Because netdev_queue_attr_store() invokes bql_set_stall_thrs() without a
lock, enabling stall_thrs via sysfs triggers a KCSAN data race on
dql->last_reap.  Concurrent sysfs writes to stall_thrs also race on the
unmarked read of dql->stall_thrs right above this hunk, and on the plain
dql->last_reap =3D now_j write in __dql_completed_batched().

Using READ_ONCE(dql->stall_thrs) and WRITE_ONCE(dql->last_reap, ...) in
bql_set_stall_thrs() and __dql_completed_batched() would avoid these
races.

[ ... ]

> @@ -1706,10 +1717,68 @@ static struct netdev_queue_attribute bql_ ## NAME=
 ## _attribute __ro_after_init
>  	=3D __ATTR(NAME, 0644,				\
>  		 bql_show_ ## NAME, bql_set_ ## NAME)
> =20
> -BQL_ATTR(limit, limit);
> +static ssize_t bql_show_limit(struct kobject *kobj, struct attribute *at=
tr,
> +			      struct netdev_queue *queue, char *buf)
> +{
> +	return bql_show(buf, queue->dql.limit);
> +}
> +
> +static ssize_t bql_set_limit(struct kobject *kobj, struct attribute *att=
r,
> +			     struct netdev_queue *queue, const char *buf,
> +			     size_t len)
> +{
> +	/* Read-only with coalescing, see dql_attr_is_visible(). The mode
> +	 * alone does not enforce this, as it can be changed with chmod.
> +	 */
> +	if (queue->dev->bql_coal)
> +		return -EOPNOTSUPP;
> +
> +	return bql_set(buf, len, &queue->dql.limit);
> +}

[Severity: Low]
Can this unlocked read of queue->dev->bql_coal race with RTNL updates to
sibling bitfields in struct net_device?

In struct net_device, bql_coal:1 is packed into the same unsigned long
bitfield storage unit as xdp_from_upper:1 and netns_immutable:1.  Even
though bql_coal does not change after register_netdevice(), sibling bits
in that word are updated under rtnl_lock() via non-atomic
read-modify-write operations:

CPU0                                CPU1
netdev_queue_attr_store()           netif_xdp_propagate() [rtnl_lock]
  bql_set_limit()
    if (queue->dev->bql_coal)         dev->xdp_from_upper =3D !!bpf->prog;
                                        <-- data race

Because netdev_queue_attr_store() calls bql_set_limit() without holding
rtnl_lock(), writing to byte_queue_limits/limit concurrently with an RTNL
update to xdp_from_upper is a data race on the shared bitfield word and
triggers KCSAN reports.

Moving bql_coal to a standalone bool or using a separate read-only limit
attribute with a NULL store callback when coalescing is enabled would
avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164113.3450=
8-1-simon.schippers@tu-dortmund.de?part=3D3
