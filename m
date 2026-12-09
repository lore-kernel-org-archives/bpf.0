Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843195;
	b=E/QBi7++NIj0GtXv37VtYJczzqoE/2pYCAGb/fpbKN6PlF9aoVThDczyTzGHlsndhpje
	 9S5hTIzqx9QY/qCNl73+fSz6sNz1Gi8vZpMw1yRYy/loDY8+psrJqomPN8ahtcWKE1O0+
	 NDYtgmzGsxCKY4eMxMbioez/11mNhLjSsBFMjyCKqdtAyU4xyGeGiO1GJJL0dmQ7jDc4B
	 9Kd9rOSbYJ2aFmRXut/7M6q9Sn41uifsqmAtFdjXo47QDNEIdAbTD4wqkpdMRkf40Jam9
	 gG+I1gNOe4cVg3YViwM0cUMP8O21dCCPya8QSGzNHVgRim6m1+13Nxk8yZBMQYHD5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N8FBIwjM/nH6mhN3HnV1HKCsJnOgyn1Q+hKwvoNdBjM=;
	b=yN0zu8G+oEMOcm1Zl5VSZ5R5rNWy2g1XNQVSaM6SBIfgRCHE1L4KbEmIWQA287GKYy/D
	 3sY1yjrFGaRc7EMBS7Z49dczYJMz6ozKk7iVpoUouKIF2HxXMFEZSU8tc0hxLxhRqHyaX
	 qhAAOmlVj59nPjD/fXq/AelREv4ErB4zq3f2uwc2tMFgu3VnMlZYmDvG8Bg3JBmxD/GLz
	 qgwiN+aVw6NAcvccJdJd8esUkgvSyspVD+nnfn997XX5g8mg3dEDsA1tOF8rzKCBt7pWB
	 zXa8BzNWXBq21eB3vN7Vkxwwo0AbYCyaCci91/f2PkEVck8fLkoZEMwWhY9q7kTVnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN71zDvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF56606A331
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN71zDvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177031F00936;
	Wed,  9 Dec 2026 19:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843195;
	bh=N8FBIwjM/nH6mhN3HnV1HKCsJnOgyn1Q+hKwvoNdBjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FN71zDvWHJ9PdrTtRaXPTOMkVQaryXq9ZMUHwKnw++P6WmDr0TwXXjcySR0NWvAKK
	 tN1Fi4N1ntoEylrhQ8nBBPnEwlcB1t9+IRsC0AXZsHFRlyskvG6zbUGISFYlds+q+G
	 RNAToNMr6MEqvCAtcBZNRtWogWRNOH1knShG7LBxXkInOI38aL5VD5DECF+JGE0Uv2
	 QRKAUAi8AWjQUIa8diB89kCzuSmJS8Zuxxeo9k/jlyglC3RJ92Xa6gEW1dofU+8DZ6
	 wIEmB3AIZvlBF8bQdmE+1Zl+RA6bYnoyzn0DdNi1k+OzQXC3/Iq0K/Y4DAgt1mY9Pu
	 bJxrXZeySUSrQ==
Message-ID: <sashiko-outbox-259425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
 <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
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
Date: Wed, 09 Dec 2026 19:06:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: dql: unlocked race on coal_step_shift in
  __dql_completed_batched()
- [Medium] veth: byte_queue_limits exposes packet counts instead of
  bytes
--

commit 221b8131d496feb20391dd357e821a6f85cfba71
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

veth: implement Byte Queue Limits (BQL) for latency reduction

This commit adds Byte Queue Limits (BQL) support to veth, charging one
unit per packet in veth_xdp_rx() and completing via batched DQL coalescing
in veth_xdp_rcv() and veth_napi_del_range().

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 911da9893e82d..393ab37c864d8 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -315,15 +347,28 @@ static void __veth_xdp_flush(struct veth_rq *rq)
>  	}
>  }
> =20
> -static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
> +static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb, bool do_=
bql,
> +		       struct netdev_queue *txq)
>  {
>  	struct ptr_ring *ring =3D &rq->xdp_ring;
>  	int ret =3D NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
> =20
>  	spin_lock(&ring->producer_lock);
> -	if (__ptr_ring_produce(ring, skb))
> -		ret =3D NETDEV_TX_BUSY; /* signal qdisc layer */
> -	else if (__ptr_ring_check_produce(ring) =3D=3D -ENOSPC)
> +	if (__ptr_ring_check_produce(ring)) {
> +		spin_unlock(&ring->producer_lock);
> +		return NETDEV_TX_BUSY; /* signal qdisc layer */
> +	}
> +
> +	if (do_bql)
> +		netdev_tx_sent_queue(txq, 1); /* one unit per packet */

[Severity: Medium]
Does charging 1 unit per packet here break the byte-unit contract of
byte_queue_limits and qdisc bulk dequeue?

With dev->bql =3D true in veth_setup(), veth exposes
/sys/class/net/<iface>/queues/tx-<queue>/byte_queue_limits/, which
Documentation/ABI/testing/sysfs-class-net-queues defines in bytes without
any unit indicator.

Userspace tooling setting byte limits such as limit_min or limit_max will
silently configure packet limits far above the 256-entry ptr_ring,
defeating BQL latency control, and monitoring tools will misreport packet
counts as bytes.

Inside the kernel, try_bulk_dequeue_skb() in net/sched/sch_generic.c also
treats qdisc_avail_bulklimit(txq) as bytes and subtracts skb->len from it,
mixing packet headroom with frame byte lengths on TCQ_F_ONETXQUEUE qdiscs.

[ ... ]

> @@ -967,9 +1016,13 @@ static int veth_xdp_rcv(struct veth_rq *rq, int bud=
get,
>  			}
>  		} else {
>  			/* ndo_start_xmit */
> -			struct sk_buff *skb =3D ptr;
> +			struct sk_buff *skb =3D veth_ptr_to_skb(ptr);
> +			bool bql_charged =3D veth_ptr_is_bql(ptr);
> =20
>  			stats->xdp_bytes +=3D skb->len;
> +			if (peer_txq && bql_charged)
> +				netdev_tx_completed_queue_batched(peer_txq, 1, 1);

[Severity: Medium]
Can __dql_completed_batched() race with sysfs writes to coal_usecs or
stall_thrs and clobber dql->coal_step_shift back to a non-zero value?

As the first in-tree caller of netdev_tx_completed_queue_batched() and
netif_set_bql_coalesce_usecs(), veth exposes an unlocked race between
__dql_completed_batched() in lib/dynamic_queue_limits.c and
bql_set_coal_usecs() / bql_set_stall_thrs() in net/core/net-sysfs.c:

CPU0                                  CPU1
veth_xdp_rcv()
  netdev_tx_completed_queue_batched()
    __dql_completed_batched()
      usecs =3D READ_ONCE(coal_usecs)
      ...
                                      bql_set_coal_usecs(..., 0)
                                        WRITE_ONCE(coal_usecs, 0)
                                        WRITE_ONCE(coal_step_shift, 0)
      dql_completed()
      if (usecs && !stall_thrs)
        WRITE_ONCE(coal_step_shift,
                   fls(...))          <-- clobbers 0

Because CPU0 reuses its local usecs read before dql_completed(), it
overwrites coal_step_shift after coalescing was disabled.  Up to
(1 << coal_step_shift) - 1 subsequent completions then stay held in
dql->coal_pending and byte_queue_limits/inflight until a step boundary.

The same race occurs if bql_set_stall_thrs() sets stall_thrs > 0 and
clears coal_step_shift between READ_ONCE(dql->stall_thrs) and
WRITE_ONCE(dql->coal_step_shift, ...), leaving dql->last_reap stale under
low-rate traffic and causing false TX stall reports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208190531.7249=
2-1-simon.schippers@tu-dortmund.de?part=3D4
