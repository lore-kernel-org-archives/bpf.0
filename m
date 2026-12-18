Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633889;
	b=MyD9K8DxGQY0juxNJMCZNsyXUKWWAroDMl9GCrNV/ERXmZvdSQjqmoTt2Cc/31jf9yZ3
	 Xn1mOKav7jslcIO04RSZMSwQx9Hc9MDror/mL/hXJ6mROgAI6V//vWpg7GiwsHyUnyPXu
	 x6z9zMWo6llHqpt6y48PXhx15E1eBxKbLjx8Rhf2dFfnKV0xxkCQ8G05u3UWFpqp9v48S
	 BgUm9Q7VmRDbjFEtrI6mmUk9q9A8wGKgwrbj0B26Tcz7/yLDNOTdXXOyaWwB6hwmNJIp/
	 FIVzc6mpL6QjvuWPabYxLpzSXxDTWYwVe6fRGv1Abaihds5dNtVjzePjCVcdsK0lQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qBi2tHcn+EjJDR51kHrXFZLAi7Q1rlpiosoaarr0/yE=;
	b=XJcKOSGUg2QhUpKYSRRMUnzNfKhtAldVZzc3MdKoERvaQugz4nZ5rgu0dcUaePi/DpKa
	 OJn5CoTzpyUTnxV7MsO3qrp6Y7Q8qW4BCBczZcY9XgwLy3YR+HH+YhtRPEBWA4YTYHsiy
	 SxCImryxU+nF7XqXrKgM1y/6q/xOuq2HFE7dNYfooSaX7kdaTJWYOxzMyT4jvpzSYcIwB
	 +NUKi9eFcIL3s8jb7+xZ6NcYKVy1c3I9w/EFFlD9yW/WJWuiP68TpMm9c275EDK/9yiEC
	 g0thNxZPqZCA6vAECXueB8UPCQbaOUanntUE6YFVN0vybMKo/hu2kul8jUHOy7Xbsfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9nv0bby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34056606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9nv0bby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE221F000D9;
	Fri, 18 Dec 2026 22:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633888;
	bh=qBi2tHcn+EjJDR51kHrXFZLAi7Q1rlpiosoaarr0/yE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F9nv0bby9DxbFImWIXkaMMmZ8d0wdqajn/Hv4cWeTky9GdbXu0pQ7qJO7IcbNPYkh
	 okYqosDNJ1HbSampolsRGn/FrIgtPtHQ9KpDpDnPhQho3JAmwCS3YrAQO1ghPuBYwA
	 LEVNDK1G7njuXpJDudAPdokj2PTgF5eOZR3mmuPKVKUFGWqMtxCL9jJOStGq0p0bwX
	 302gft+nRRJ6lzoOF2zPWhHotfST89xG+LHKtk0euB+2vzir75QEjqP/g2SZhR16qN
	 M2deadP0EyCbvStF1WZbwWbw6X6QsX7OPdGv88RWtIJPlY5xwt0bARDhEqErOghnQY
	 R3AcExdiBvkeg==
Message-ID: <sashiko-outbox-278742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/2] veth: use the peer's NAPI for every skb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217224415.51884-2-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
 <20261217224415.51884-2-tianyi@cloudflare.com>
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
Date: Fri, 18 Dec 2026 22:44:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] veth: per-packet skb_unclone() overhead on cloned TCP TSO skbs
  in NAPI
- [High] veth: multi-CPU lock contention and 256-slot drops on default
  1-queue veth
- [Medium] veth: GSO skbs reach non-frags XDP programs during
  veth_xdp_set()
- [Medium] veth: peer NAPI path orphans TCP skbs via
  skb_prepare_for_gro()
--

commit 8e39e771553a7a9432e1d3384872c0cf0629b737
Author: Tianyi Gao <tianyi@cloudflare.com>

veth: use the peer's NAPI for every skb

This commit removes veth_skb_is_eligible_for_gro() from veth_xmit() so that
every skb is queued to the peer's NAPI whenever rq->napi is set.

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 601019ea1e824..549047275e161 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -388,10 +369,8 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, st=
ruct net_device *dev)
> =20
>  		/* The napi pointer is available when an XDP program is
>  		 * attached or when GRO is enabled
> -		 * Don't bother with napi/GRO if the skb can't be aggregated
>  		 */
> -		use_napi =3D rcu_access_pointer(rq->napi) &&
> -			   veth_skb_is_eligible_for_gro(dev, rcv, skb);
> +		use_napi =3D rcu_access_pointer(rq->napi);
>  	}
> =20
>  	skb_tx_timestamp(skb);

[Severity: High]
Does routing locally generated TCP TSO skbs through the peer NAPI introduce
a per-packet skb_unclone() regression in veth_xdp_rcv()?

__tcp_transmit_skb() clones every TCP data skb while keeping the original on
the retransmit queue, so skb_unclone(skb, GFP_ATOMIC) in veth_xdp_rcv()
always calls pskb_expand_head() before napi_gro_receive().  That pays a slab
allocation, linear copy, and fragment refcount updates on every packet.

Because __tcp_transmit_skb() sets TCPHDR_PSH on TSO packets,
tcp_gro_receive() flushes them immediately without aggregating, so local TCP
over a GRO-enabled veth pays this per-packet cost for zero GRO benefit.

[Severity: High]
Does this regress multi-CPU scaling and cause burst tail-drops on default
single-queue veth pairs when peer GRO is enabled?

veth_init_queues() defaults to one RX queue and veth_setup() sets
IFF_NO_QUEUE.  Previously, TCP and forwarded skbs went locklessly to per-CPU
backlogs via __netif_rx(), whereas now all transmitting CPUs contend on
rq[0].xdp_ring.producer_lock in veth_xdp_rx() and serialize on one NAPI.

Because the ring holds only 256 packets and qdisc_txq_has_no_queue(txq) is
true by default, veth_xmit() immediately drops skbs on NETDEV_TX_BUSY
instead of applying qdisc backpressure.

[Severity: Medium]
Can live attachment of a single-buffer XDP program in veth_xdp_set() now
receive multi-frag GSO skbs?

veth_xdp_set() publishes rq->xdp_prog via veth_enable_xdp() before clearing
NETIF_F_GSO_SOFTWARE on the peer and without draining rq->xdp_ring.  With
veth_skb_is_eligible_for_gro() removed, 64KB GSO skbs are already queued on
rq->xdp_ring whenever peer GRO is enabled:

CPU0                            CPU1
veth_xmit()
  veth_xdp_rx() (64KB GSO skb)
                                veth_xdp_set()
                                  veth_enable_xdp()
                                    rcu_assign_pointer(rq->xdp_prog, ...)
veth_poll()
  veth_xdp_rcv_skb()
    veth_convert_skb_to_xdp_buff()
      skb_pp_cow_data()
      xdp_buff_set_frags_flag()
    bpf_prog_run_xdp()          <-- multi-frag xdp_buff to non-frags prog
                                  peer->hw_features &=3D ~NETIF_F_GSO_SOFTW=
ARE
                                  netdev_update_features(peer)

veth_convert_skb_to_xdp_buff() splits oversized skbs into frags without
checking xdp_prog->aux->xdp_has_frags, violating the single-buffer XDP
contract and exposing non-frags programs to uninspected tail fragments.
Disabling peer GSO and draining rq->xdp_ring before publishing rq->xdp_prog
would close this window.

[Severity: Medium]
Does routing TCP skbs through veth_xdp_rcv_skb() prematurely orphan them and
break TSQ, XPS, and sch_fq pacing on L2-forwarded container traffic?

veth_xdp_rcv_skb() unconditionally calls skb_prepare_for_gro(), which runs
skb_orphan() whenever skb->destructor !=3D sock_wfree.  Because locally
generated TCP skbs use tcp_wfree (or __sock_wfree for pure ACKs), this
clears skb->sk before the packet reaches a host bridge, OVS, or TC redirect.

Those forwarding paths previously preserved skb->sk into host NIC egress, so
orphaning in veth_xdp_rcv_skb() releases sk_wmem_alloc early (breaking TSQ
backpressure), disables XPS queue caching in netdev_pick_tx(), and drops
per-socket pacing in sch_fq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217224415.5188=
4-1-tianyi@cloudflare.com?part=3D1
