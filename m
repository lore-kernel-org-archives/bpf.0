Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463680;
	b=HrsxwxN2rM6YXOTG3Jnum2lQtdf0Ny9FP9h9ClOLldHIoY0BknonTeUHLrWXwnbOF2L4
	 PoZfUZ7OrWSK/ksUqZUmGPr0YZnWudTN2y/ci97oRYkJ4c6hbGKcYYNjelcNkUxt8XBp6
	 1jMIFe0X0Xv8B+Kj2qdnE781DBzNT/7gaxkMcD5p4S3JAvWsqTLu7pbM5mYBqw5lw/aKl
	 k1kOhD6R8IYFZUmvZg7sX6l0+A9ncuuy7Gq+eK8x/jByn/yQ4H50MZncfBNsYM87srzaZ
	 Olc2ohNU3wQGaKKS+xDcSyDozF/LPmQ1/RpHP5bizPiqkyK6zGrr3bC2OBMAfkocstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J32OwXir5bk7H7NiDV0nG66WLyAETRGTzoKFjRhW8r4=;
	b=SlzSGv019NyhFP9/ADawWcQym1BBxq1C7eNP8O8v8/fLI8GzuUgPIWNZirLDQDB5Fi2y
	 yuYHmuUv0h/1sXPxrw+oY7ODZlMLUJ72LEFboAAkmcN6CPIecTRhjIEvAd3n1IUB91/OU
	 Ymhxnp4azNVbfoTLrl9M+6BP/yNU/nZ14a9cfBFs6ArSURse6C9Y243UoHG56Xa9xncxL
	 Rqof7zzgn0miDkhBOAfDLrRfFXz7/t3E4gMklIL+SNNogEzvAqc4ZixLnFqvgwqyOyH51
	 qxLEBl7DCwWjmfiqGyK3A2HYTDyC6Yg3fMe/DZzhXj2hTh7VfDvbr9Nhdhe10YDIuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/kCX6iw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37631606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 13:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/kCX6iw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B105E1F000D9;
	Mon, 28 Dec 2026 13:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463679;
	bh=J32OwXir5bk7H7NiDV0nG66WLyAETRGTzoKFjRhW8r4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M/kCX6iwCHpmoJTcGs0vRGF9s6x4z3T/DNpyWrkPpGo0H+1qRDHRsTl+y6rAti6Pg
	 JDObO6vovAbQlSO3wYI4Tp9Te/4lKdtUF4dJsQNB99Q7MbH0I5sQTxK9Vc5IXFkV1m
	 G6q6mDg1/AKlG5ngSgt0aUVSZqoCA8WtGvLV0+JE1npMbyotqVthaRegFneW+DmXjb
	 9lRUNn6zBd2P3coCmEMcbntAHeSBPAqC6GHzCcS5P9MNSP/xmBp5XI1xKHWKEG/R9A
	 nG5F8zCFGWfNoDahkebqsweNnQbEl1pOPM/gS7gOTbvAkGJ0MQx39zX/UyryjAU4Pw
	 1quaA6/f69Xdw==
Message-ID: <sashiko-outbox-290436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: devmap: fix wrong xdp_prog run on frames
 sharing a bulk queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261228125650.215117-1-jiayuan.chen@linux.dev>
References: <20261228125650.215117-1-jiayuan.chen@linux.dev>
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
Date: Mon, 28 Dec 2026 13:14:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: per-packet XDP_XMIT_FLUSH doorbell/VMEXIT amplification
  on prog switch
- [Low] bpf: stale comment in bq_enqueue() contradicts new bq->xdp_prog
  update
--

commit cdde0db0398ae4fcab36e1f72c6e52d39de41d83
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf: devmap: fix wrong xdp_prog run on frames sharing a bulk queue

This commit flushes the per-CPU devmap bulk queue in bq_enqueue() when
the incoming xdp_prog differs from the currently queued bq->xdp_prog,
then updates bq->xdp_prog before enqueuing the new frame.

> diff --git a/kernel/bpf/devmap.c b/kernel/bpf/devmap.c
> index 2037d23364bee..5bbc62b0f2066 100644
> --- a/kernel/bpf/devmap.c
> +++ b/kernel/bpf/devmap.c
> @@ -470,6 +470,12 @@ static void bq_enqueue(struct net_device *dev, struc=
t xdp_frame *xdpf,
>  	local_lock_nested_bh(&dev->xdp_bulkq->bq_lock);
>  	bq =3D this_cpu_ptr(dev->xdp_bulkq);
> =20
> +	if (bq->dev_rx && unlikely(bq->xdp_prog !=3D xdp_prog)) {
> +		/* Queued frames must run the prog they were enqueued with. */
> +		bq_xmit_all(bq, XDP_XMIT_FLUSH);

[Severity: Medium]
Can passing XDP_XMIT_FLUSH on every xdp_prog switch amplify TX doorbells
and VM exits on interleaved multi-prog traffic?

Previously, bq_enqueue() only called bq_xmit_all(bq, 0) at bulk size and
amortized XDP_XMIT_FLUSH to once per NAPI poll in __dev_flush().  When
interleaved traffic or dev_map_enqueue_multi() alternates progs on the
same egress netdev, every switch now triggers XDP_XMIT_FLUSH.

Egress drivers treat XDP_XMIT_FLUSH as the consumer wakeup (such as
virtqueue_notify() in virtnet_xdp_xmit() causing a VM exit, or
mlx5e_xmit_xdp_doorbell() in mlx5e_xdp_xmit() writing an MMIO doorbell),
amplifying these notifications up to once per packet.

Running dev_map_bpf_prog_run() on the pending slice of bq->q[] on a prog
switch and keeping surviving frames queued (tracking the slice start in
struct xdp_dev_bulk_queue) would preserve TX batching and NAPI-end
flushing without stranding frames.

> +		bq->xdp_prog =3D xdp_prog;
> +	}

[Severity: Low]
Does the comment right below in bq_enqueue() need updating now that
bq->xdp_prog is modified independently of bq->dev_rx and flush_list?

The existing comment still states:

kernel/bpf/devmap.c:bq_enqueue() {
	...
	 * Do the same with xdp_prog and flush_list since these fields
	 * are only ever modified together.
	...
}

Because this branch updates bq->xdp_prog while bq->dev_rx is already set
and bq->flush_node remains on flush_list, that invariant no longer holds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125650.2151=
17-1-jiayuan.chen@linux.dev?part=3D1
