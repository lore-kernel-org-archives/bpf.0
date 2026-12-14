Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244331;
	b=Kr5bxexYcp3uCeHJ6+T0pqdcsyVlhy8V99lGSXCpbQfNO697cxqwgs+kGgyTwTAmVwZ3
	 DQ/KydSUf2gv4x8X8SHDaDO6BX/gtyU9Uihnva01rOwz2J/wZQrMQ4nL1aXFIQt7YiAdY
	 /WDDBMbTLMOqHH0+eOEHvBuzVmMGoUCzf6vWdDfpREsxtW+01mVJfEroC4J25kWWtuH36
	 OYMDCj9S9yuDHMgqu3OGCovB4fTmm1SX8VJ00ipzWbT9yAPEbkkV/0cj+vhZ9RfL1tNPg
	 ef4unQZVzzBePuIofFiIQQLaxRoeQ1E4V1tDKexgZFoyCDNo6rY3GaPXYfqbyhsichg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DwzohKhBAxVscNHVHAi1/n8AuM351/eJNaVkHJH2gUM=;
	b=cFmCsmihQt8lr5mqFqNrLpLniKeSac/GCacUoD3WSq/YG1QTi76RBfzGkwG8zyI46+Hr
	 OTDVpaOsSc4N3YZhRPSd/fB7lW3vN38mK/K45OaNCrXd6EKQjTgaM7XxwYSz4nkNSfoBq
	 qhYTsVk9E2qiBPntEOAark5q4FuKCYNKhS/qOmHSZHzJOgXLm2Zg1bbnJkPygDQLkCH3X
	 j7HvGEyhIHrBSGsERKOINyuNxYRFb+Sw692UjNfNADepm4sukK/9OdXBgkY8d/blagpPC
	 TV67JQWuUnw8zJHf4/5vYslDHyG0AyIiduF4ZNb5ePP9F6l4rEq5qaJKcbDEIK9P4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhnk1jcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9042606A32C
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhnk1jcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E101F01566;
	Mon, 14 Dec 2026 10:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244331;
	bh=DwzohKhBAxVscNHVHAi1/n8AuM351/eJNaVkHJH2gUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nhnk1jcGbcQg+WUwPfhxo6MqC9shhQBhHstjyjDepjhHjivOI2Ci100h39WgyzTq4
	 r2wwYEtCCJrw042o84wbuHQS7fpwsDxCsuZEd7B3v6onZVxz4T16/cxHbbAtm6PIJf
	 4JdKbWr3WPjpFJ/GbEcb0rRxBe+CQqzoK2AsteiWu8Kky49r50oFWi+GoFx1gReTJS
	 GcGBgrOVObywtMb9LhbCxap6fNMSGJUC4/Xx0yjkNDAPIQF34mo/yN3be2kZ9i/QmM
	 VzUUQBEl21b0F9076f0wRkovR5wZZgpYOYYassrt7FdOBPAFwcZPFUd+/YvNdSb48P
	 0umKAUWBvnmUQ==
Message-ID: <sashiko-outbox-268310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 3/4] net: bql: provide support for dql
 coalescing for software interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213103051.48342-4-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
 <20261213103051.48342-4-simon.schippers@tu-dortmund.de>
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
Date: Mon, 14 Dec 2026 10:32:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: dql: data race and missing barrier on last_reap with
  stall_thrs
- [Medium] net: missing CAP_NET_ADMIN check in bql_set_coal_usecs()
- [Low] net: bql: unlocked bitfield read of dev->bql_coal in
  bql_set_limit()
--

commit 44f6fdd61ee0d313b0f57476dd573c837b4225fe
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

net: bql: provide support for dql coalescing for software interfaces

This commit exposes DQL completion coalescing to BQL via
netdev_tx_completed_queue_batched() and netif_set_bql_coalesce_usecs(),
adds the per-queue byte_queue_limits/coal_usecs sysfs attribute, and makes
byte_queue_limits/limit read-only on coalescing devices.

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

[Severity: Medium]
Can enabling stall_thrs race with __dql_completed_batched() on
dql->last_reap and cause false TX stall reports?

Unlike dql_check_stall(), the hold path in __dql_completed_batched() runs
whenever coal_step_shift is 0 (such as after dql_reset() or when
dql->limit < 16) and writes dql->last_reap even when stall_thrs is 0:

lib/dynamic_queue_limits.c:__dql_completed_batched() {
    ...
	now_j =3D jiffies;
	if (!READ_ONCE(dql->coal_step_shift) && dql->last_reap !=3D now_j) {
		unsigned short stall_thrs =3D READ_ONCE(dql->stall_thrs);

		if (unlikely(stall_thrs) &&
		    time_after_eq(now_j, dql->last_reap + stall_thrs)) {
			dql->coal_last_flush =3D now;
			goto flush;
		}
		dql->last_reap =3D now_j;
	}
    ...
}

CPU0 (__dql_completed_batched)        CPU1 (bql_set_stall_thrs)
now_j =3D jiffies  /* T1 */
stall_thrs =3D READ_ONCE(...)  /* 0 */
                                      dql->last_reap =3D jiffies  /* T2 */
                                      smp_wmb()
                                      WRITE_ONCE(dql->stall_thrs, S)
dql->last_reap =3D T1  <-- data race, rolls back last_reap

If a packet queued at T2 is reaped after S/2 with T1 <=3D T2 - S/2,
dql_check_stall() will falsely count a TX stall and corrupt stall_cnt and
stall_max.

Also, __dql_completed_batched() reads dql->last_reap before
READ_ONCE(dql->stall_thrs) without READ_ONCE() or an smp_rmb() pairing with
the smp_wmb() in bql_set_stall_thrs(), so it can pair the newly enabled
stall_thrs with a stale pre-enable last_reap and trigger a spurious flush.

Checking READ_ONCE(dql->stall_thrs) first, ordering the last_reap read with
smp_rmb() and READ_ONCE(), and updating last_reap only when stall_thrs is
non-zero would avoid both issues.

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
Does this unlocked read of queue->dev->bql_coal cause a data race on
struct net_device?

bql_coal is placed in the same unsigned long bitfield word as flags mutated
under rtnl_lock() after registration, such as dev->xdp_from_upper in
netif_xdp_propagate() and netdev_upper_dev_unlink().  Because
bql_set_limit() is called from netdev_queue_attr_store() without
rtnl_lock(), writing byte_queue_limits/limit on any BQL-enabled device
concurrently with such an RTNL update races on that shared word.

Moving bql_coal out of the RTNL-mutated bitfield word (for example to a
separate bool read with READ_ONCE()) would avoid the race.

[ ... ]

> +static ssize_t bql_set_coal_usecs(struct kobject *kobj, struct attribute=
 *attr,
> +				  struct netdev_queue *queue, const char *buf,
> +				  size_t len)
> +{
> +	unsigned int value;
> +	int err;
> +
> +	err =3D kstrtouint(buf, 10, &value);
> +	if (err < 0)
> +		return err;
> +
> +	if (value > DQL_COAL_MAX_USECS)
> +		return -EINVAL;
> +
> +	WRITE_ONCE(queue->dql.coal_usecs, value);

[Severity: Medium]
Should bql_set_coal_usecs() check CAP_NET_ADMIN?

netdev_queue_attr_store() performs no capability check, and
netdev_queue_get_ownership() sets the attribute owner to UID 0 of the
network namespace's user namespace.  A UID 0 process that has dropped
CAP_NET_ADMIN can still write coal_usecs to disable coalescing or set a
65535 us window, degrading TX throughput or latency.

Sibling TX queue store handlers such as xps_rxqs_store() enforce
ns_capable(net->user_ns, CAP_NET_ADMIN).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213103051.4834=
2-1-simon.schippers@tu-dortmund.de?part=3D3
