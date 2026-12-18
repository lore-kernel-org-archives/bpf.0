Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634670;
	b=cijbvqPA8sjW3sZP+bWt8FOcPc3QUzYYwJo9x373Ytfnsy59WP02MJWrHwZhHuc+cwOh
	 xHMf1oxvvzCEgEHTzUTy10kNuLbUpfCcaTisOzvNzT8FkFu2CqKXe9O6+60zhBmwPAEq3
	 TgE9U+AudPPE8x8+q9CXzABtzPIEHmWij/H8JPpvwtW8o8QL1KXTC8QHvLwoKgl1FB9XF
	 KPZfWjjMKHQ1eu3CYltIY0qVKHkYmJeu1PVO5OrmlZX4ERrk0Yt+FWKUrOLiTkrxtfkXX
	 zH+8yrG8OztW3j0HIlHJZsufbmBK+juPsYnPUC66UfFCSQAtYrlHQg9zaogLo6aJabw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=35Kx9LhA33YhvELB+73dajuRy616kUGud0YVBa6yjq4=;
	b=yEaYZx4eghBLXs5HkxnDtLxpbWIduwvSGMa7d6SwuAE5bv7gfajh5JmCoFq+YFztlujw
	 c2boZ48xBZDRZdVqb0EGfaX79ycrBqOu5IAqZBMB32ukcqDY2llyHFmYPLvFzxHePSMQ3
	 TtkRk264trflNgQ7aBuwD6TVshT0gjc5qd+1HXz70b84oa88CTMhTNvaK4gPVbfHldJaU
	 7UKc7+FQVea9WstC28IlUoFcdkEaE3ljEHDV6TM02FdYgNhm3ZNonPDVa/egYwiCXEJvv
	 KvAzs2/jD+8smE/6PY8yxzSAhgLh0XU8TysVNj1LtvRxMpebQiuzZZ8AlwguxaqVi9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODdXDCE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C2C606A68C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODdXDCE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABD81F000D9;
	Fri, 18 Dec 2026 22:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797634669;
	bh=35Kx9LhA33YhvELB+73dajuRy616kUGud0YVBa6yjq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODdXDCE6xu2vvkK6+8+siGG0dXiXLTwWuhdXn2cgEdT8mq6XY6W78HFT6X9A2L9zF
	 COptQR7MP5XZNlFFDgvUe+lENggIuiySdpFD9BbTvOEN5pW2rwfztLcUMlt+B1eNNU
	 ZwPOgc2L2cQ3kSuzfAGRpM5XQtrpZ7oDy1RPxteNR3C1oCrkmyoBVqBzVbxrgkyvez
	 e0sTiHotSFxrAnKs4D7EGdIrHKvRsb549Ro3GoVsS0kl0tr8n84q1AodFp+QDQ0Bcx
	 j/+sUrMcRPoCGjLIxWcHev63anwOMH33t3X3P/dWGHwmWuK/5O8mYoUs8YcJrFilO7
	 BW3bNWTjCilrw==
Message-ID: <sashiko-outbox-278747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to
 real_num_tx_queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jesper Dangaard Brouer" <hawk@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217225712.4006907-2-hawk@kernel.org>
References: <20261217225712.4006907-1-hawk@kernel.org>
 <20261217225712.4006907-2-hawk@kernel.org>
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
Date: Fri, 18 Dec 2026 22:57:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: sched: dev_watchdog() breaks TX hang detection on sfc
  EF10/Siena
- [Low] net: sched: unannotated data race on real_num_tx_queues in
  dev_watchdog()
--

commit 3e4a17bb914c74901e389b8668a5a52bf4276c2e
Author: Jesper Dangaard Brouer <hawk@kernel.org>

net: sched: limit dev_watchdog() scan to real_num_tx_queues

This commit changes dev_watchdog() to iterate up to dev->real_num_tx_queues
instead of dev->num_tx_queues when checking for stopped TX queues.

> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> index d2e0d20f3ba1c..2caff3468c387 100644
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -576,7 +576,7 @@ static void dev_watchdog(struct timer_list *t)
>  			unsigned long trans_start;
>  			unsigned long oldest_start =3D jiffies;
> =20
> -			for (i =3D 0; i < dev->num_tx_queues; i++) {
> +			for (i =3D 0; i < dev->real_num_tx_queues; i++) {
>  				struct netdev_queue *txq;
> =20
>  				txq =3D netdev_get_tx_queue(dev, i);

[Severity: Medium]
Should the sfc EF10 and Siena TX queue mapping fixes precede this change
so TX hang detection does not regress when efx_separate_tx_channels=3D1 is
set?

efx_set_channels() sets real_num_tx_queues to efx->n_tx_channels, while
efx_init_tx_queue_core_txq() and efx_siena_init_tx_queue_core_txq() map
core_txq using tx_queue->channel->channel without subtracting
efx->tx_channel_offset.

With efx_separate_tx_channels=3D1, every stopped queue sits at or above
real_num_tx_queues.  Limiting dev_watchdog() stops ndo_tx_timeout from
firing on those queues and leaves a stalled interface wedged until manual
recovery.

Subtracting efx->tx_channel_offset in those two sfc functions (as
ef100_tx_init() does) as a prerequisite patch would avoid regressing this
configuration.

[Severity: Low]
Does this loop introduce an unannotated data race on
dev->real_num_tx_queues?

dev_watchdog() holds only dev->tx_global_lock in timer softirq context,
while netif_set_real_num_tx_queues() writes dev->real_num_tx_queues with a
plain store under the netdev ops/RTNL lock (for example from
virtnet_set_channels() on a live device with ndo_tx_timeout).

CPU0 (timer softirq)              CPU1 (ethtool -L)
dev_watchdog()
  spin_lock(&dev->tx_global_lock)
  i < dev->real_num_tx_queues
                                  virtnet_set_channels()
                                    netif_set_real_num_tx_queues()
                                      dev->real_num_tx_queues =3D txq
                                      <-- data race
  smp_mb()
  i < dev->real_num_tx_queues     <-- reloaded mid-loop

Because smp_mb() inside the loop acts as a compiler barrier,
dev->real_num_tx_queues is also reloaded mid-loop after any stopped queue,
producing KCSAN data-race reports and an inconsistent scan bound during a
concurrent resize.

Snapshotting READ_ONCE(dev->real_num_tx_queues) before the loop, paired
with WRITE_ONCE() in netif_set_real_num_tx_queues(), would avoid the race
and keep the bound stable across the scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217225712.4006=
907-1-hawk@kernel.org?part=3D1
