Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003313;
	b=qupMTHuL4LMOzSmhGazz6juOZJAgIoI9PEEhd26vMc+Tn7mKtGUUbcTshI1n0QOApQXI
	 ocZes4HjgMVDphWiKBFLWD23vpWtDwnEcaA6T7WoSjQF6ksbjLYN0IJieh0PE4j6d9kmc
	 7BlxP0meEkG1NS0TXizLGt7VurAsh4ONPi1l+Lm1NyQigLCZDbmEwSA5CkiVEWum4ZIRy
	 kTvVmcL/7hLj2U5XzKfreGOL3LvVB0woADqwJvIQ1Lg/Ximo7k/m6/+L2tbpfLJmTZ2Ai
	 scNtmZ3GeyjjZ+ETVlfOkCl46opkkjg+wX2sL8lG0P1yILokCvH/3KXcrihTdiPrXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rUcsZYOZsuhIuQ1hZxylx6Vsf3GJq17Mn4iN0lS2RxU=;
	b=C5UmTXzQGDGxovOHFYr1TEMwUhiNFLNf9hzIs9VMtrU77GMqYs6ZPlHtvzkJu1HQCChB
	 pIveOQ8EOGy6fB4Lu83uoRoIYGFN/9atTbJudbppXKMriF14gOnhtJaHokeJCViFeByGs
	 1qdcQwmkqYuOKNGFLCyVxnbUjr1uzzXEpQ9cW/HtJOKeJY9JinKIWC2WdHdTLKwfWITde
	 XeAlS7KF6WP5k8Jd+qe4vGoWyOQFFpoLKIosnsL/37iaItVc42eXOuTZWhNH4vb6NIMcL
	 zGYcvm5urIq7ElA2OwX7mHzy2tV50sHebMw2U/ejhFMJ3XnHLzAYGOwZdcRdDtSRvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqvMXaYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0DA606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqvMXaYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275A91F01565;
	Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003313;
	bh=rUcsZYOZsuhIuQ1hZxylx6Vsf3GJq17Mn4iN0lS2RxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WqvMXaYzVdq5IM1rYpaJT+pjv6zexn3BK728GO/mtWFGdncYsxIly2wyynPPAhmIk
	 2dlbANq7moSHdkZy/H2jR9/59lDsTfSLnmZKPnTI2PZBx2t5ErWQs+MlPfpR7of2ob
	 Xxjt5qGaDO0iRAvPchyrWT6Ib8tf3WxB3Imp5bNzyFOlUAUoQgIpNLm/SgIbaqH12f
	 dMtZNMY1CIgkRkdX1aXWH+gecyCvDte7vraOZtIPoj+Ym4ijBX6qHDj6F2PsXKpjLs
	 RroNkm7doRTjUTqtXUpHu5LHbnKAWyPG5uOidErxixzal+vJeJlTRPT4LvTzAX11ti
	 +VYHKQaiMbL3g==
Message-ID: <sashiko-outbox-263835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 4/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-5-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-5-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 15:35:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: igb_set_real_num_queues() reaches into internal
  pool->umem->zc
--

commit 6aa958b46cba7e611130ecfdef399f4bb1faa4cc
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: keep the stack's Rx queues that still have an XSK pool

This commit keeps netdev->real_num_rx_queues high enough to cover any Rx
queue with an active zero-copy XSK pool when igb reduces its queue counts
on resume or VF enable, so the pool can still be disabled.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 739926cf4847d..6800aea1a9beb 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4128,6 +4128,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
> =20
> +/* ethtool refuses to remove a queue that still has an XSK pool. igb can=
't
> + * refuse when it lowers its queue counts by itself, so keep the stack's=
 Rx
> + * queue instead, or a zero-copy pool couldn't be disabled anymore: lowe=
r the
> + * count once it's gone, at the next open.
> + */
> +static int igb_set_real_num_queues(struct igb_adapter *adapter)
> +{
> +	struct net_device *netdev =3D adapter->netdev;
> +	unsigned int rxq =3D adapter->num_rx_queues;
> +	struct xsk_buff_pool *pool;
> +	unsigned int i;
> +
> +	for (i =3D netdev->real_num_rx_queues; i > rxq; i--) {
> +		pool =3D xsk_get_pool_from_qid(netdev, i - 1);
> +		if (pool && pool->umem->zc) {

[Severity: Low]
Should this check pool->dev instead of pool->umem->zc?

struct xdp_umem is an AF_XDP internal structure, and reaching into
pool->umem->zc couples igb to internal core fields.  igb_xsk_pool()
already checks pool && pool->dev to identify an active zero-copy pool,
which is set and cleared under rtnl_lock() just like
igb_set_real_num_queues().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D4
