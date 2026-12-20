Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727642;
	b=hf2oAqpDC6wPKXc/r2w7plOvRchtSaXGhrV3CTSAq8I9OToZ96AtwX/MBfoxvKNpRFtF
	 obi0Do0vKmjgDN7esREfHUFjV5+OBxY5uYo4m1W7F4Ybi+4XEsHfxETyn0EJPMIFpb18V
	 TBdZFsdobvpkjouXV9EiirwCqXER5XUX9oMJIuzRjg0uHRV86g2J/oh5DoZxusygLzf3L
	 QoI9kTtTyZYD1F2ytCXsqP+d72u1kIA5tLd1Mr+6gAzLcJGKabEevFiqaVVGynZTbONk3
	 FdrYjP3lxQnlL/tWwWmXGxwhB3h9VSX3/sUq6WydHw/pOq3XXE/VVPIMDovKsbMeLsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727642;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pv1jigi4ENcZ5qGu9konGdFk63/Wyy7yKINqjXsV5do=;
	b=2pABiXSvwxjtgRj5AhHa/8mv4fNMK5f/ukNeg7w51NhlBEZvp4qtPT9Y4Y9h0TguBAvh
	 awa5CYRVBGc5H3itygYVXK7WUn6M4V5lpWCGNfa9eQDNRFyEGFCJN1NUpRc63u3Qt3lVu
	 U4gi1nXd3EBolT/sL3s3Bcr6T4YX0OjTzrAl7usIz8v8mRkT0BvjmUwjWmzanyhNTKk+0
	 dxs3tzhxCcvOeCt82gzmj6YJR44+P37T7sPa7P60bEF3vZ92uniJ+1ILm2ZiqZltipEWB
	 RCz1CCGHWcQNdnFX7ALa/O5OjkZwsv/ShSMB741fnY05Kt5F38mo05AOhqJ7Uroestg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ehw15JmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA49606A33C;
	Sun, 20 Dec 2026 00:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ehw15JmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D81E1F000DD;
	Sun, 20 Dec 2026 00:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727642;
	bh=pv1jigi4ENcZ5qGu9konGdFk63/Wyy7yKINqjXsV5do=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ehw15JmD8t5flFLWj+iRgROYSjuyYE6a6GlGpEUuJlH0yKEzSwLFmaIDNRJDmF0oa
	 dMF6J3GhwJZyMUKlmuCsQiZQGnaMj125nn8J0H2mdMKfxQenvZMB1VfnzD9epbco2l
	 8g0DYXmpJMH9m1Gpgq70x0KQjm/3rM3f6HK1DTPP/Ql94wmYpZ0IifT5aOLvcTPHz9
	 ZAvj43OvUufA+BSGpG6btHL+JAuoFv0fBtRCcVqGRodvU0G2aMEy53ftyH8JvyQRUW
	 vVlERkhnx/TgImwye3XSiGcY+5rJw7/SA3I8nkmcuSyk62WsgZOTuRMectyiyJ2j5T
	 DebsCiqO1sDNA==
Subject: Re: [PATCH net-next 1/2] veth: use the peer's NAPI for every skb
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 andrew+netdev@lunn.ch, horms@kernel.org, shuah@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, bryon@fryer.io, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, tianyi.gao@linux.dev
Date: Sun, 20 Dec 2026 00:47:20 +0000
Message-ID: <179772764062.3147.6839337922691821894@kernel.org>
In-Reply-To: <20261217224415.51884-2-tianyi@cloudflare.com>
References: <20261217224415.51884-2-tianyi@cloudflare.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch undoes the optimization from commit 47e550e0105b
  ("veth: refine napi usage") without saying what it costs or giving any…
- [Medium] The commit message presents the ptr_ring "qdisc backpressure"
  only as a benefit.
- [Medium] veth's rtnl_link_stats64 byte counters come from two places
  that differ by ETH_HLEN per packet.
- [Medium] veth: GSO skbs reach non-frags XDP programs during
  veth_xdp_set()
- [Medium] veth: peer NAPI path orphans TCP skbs via
  skb_prepare_for_gro()
- [Low] The commit message says "A flow can move between the two paths
  and be reordered", which is a correctness bug, but it gives no trigger…

--

veth: use the peer's NAPI for every skb

This commit removes veth_skb_is_eligible_for_gro(). veth_xmit() now sends
every skb through the peer's NAPI whenever the peer RX queue has one.
Before this change, with TSO on the sender, TCP and forwarded skbs went to
the per-CPU backlog through __netif_rx().

> A flow can move between the two paths and be reordered.

[Severity: Low]
Could the commit message say when this happens? With a fixed
configuration, the removed veth_skb_is_eligible_for_gro() chooses the same
path for most flows:

  TCP data (tcp_wfree) and pure ACKs (__sock_wfree): backlog
  forwarded skbs (NULL destructor): backlog
  local UDP (sock_wfree): NAPI

A flow seems to switch paths only in narrower cases:

  - TSO toggled on the sender
  - GRO_FRAGLIST/GRO_UDP_FWD toggled on the receiver
  - an XDP attach that changes the peer's TSO
  - one flow with mixed destructors, for example a TCP Fast Open SYN-ACK
    owned via skb_set_owner_w()/sock_wfree, followed by data owned by
    tcp_wfree

If the reordering is a real bug, should this carry a Fixes: tag for
47e550e0105b ("veth: refine napi usage") and target net? If not, could the
claim be qualified so it's clear whether this is a fix or a net-next
behaviour change?

Paths can still switch after this patch when rq->napi itself changes (GRO
on/off, XDP attach/detach).

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 601019ea1e824..549047275e161 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -345,25 +345,6 @@ static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
>  		__netif_rx(skb);
>  }
>  
> -/* return true if the specified skb has chances of GRO aggregation
> - * Don't strive for accuracy, but try to avoid GRO overhead in the most
> - * common scenarios.
> - * When XDP is enabled, all traffic is considered eligible, as the xmit
> - * device has TSO off.
> - * When TSO is enabled on the xmit device, we are likely interested only
> - * in UDP aggregation, explicitly check for that if the skb is suspected
> - * - the sock_wfree destructor is used by UDP, ICMP and XDP sockets -
> - * to belong to locally generated UDP traffic.
> - */
> -static bool veth_skb_is_eligible_for_gro(const struct net_device *dev,
> -					 const struct net_device *rcv,
> -					 const struct sk_buff *skb)
> -{
> -	return !(dev->features & NETIF_F_ALL_TSO) ||
> -		(skb->destructor == sock_wfree &&
> -		 rcv->features & (NETIF_F_GRO_FRAGLIST | NETIF_F_GRO_UDP_FWD));
> -}
> -

[Severity: Medium]
This undoes the optimization from commit 47e550e0105b ("veth: refine napi
usage"). Its message says:

    when enabling GRO, locally generated TCP traffic experiences some
    measurable overhead, as it traverses the GRO engine without any
    chance of aggregation

Is that overhead still a concern? With GRO enabled on the peer or an XDP
program attached, and TSO on the sender, TCP and forwarded skbs take this
path again:

veth_xmit()->veth_forward_skb()->veth_xdp_rx()->ptr_ring
  ->veth_poll()->veth_xdp_rcv()->napi_gro_receive()

veth_init_queues() also sets one RX queue by default:

    err = netif_set_real_num_rx_queues(dev, 1);

Before, this traffic was handled in each sending CPU's backlog via
__netif_rx(). Now it all goes through rq[0]'s single ptr_ring and one NAPI
instance.

With several senders, does receive processing that used to run in
parallel on several CPUs now run on just one?

The commit message lists the benefits but does not mention the GRO cost
coming back or the lost per-CPU parallelism. Are there throughput or CPU
numbers showing that the reasoning in 47e550e0105b no longer applies?

>  static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
>  {
>  	struct veth_priv *rcv_priv, *priv = netdev_priv(dev);
> @@ -388,10 +369,8 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
>  
>  		/* The napi pointer is available when an XDP program is
>  		 * attached or when GRO is enabled
> -		 * Don't bother with napi/GRO if the skb can't be aggregated
>  		 */
> -		use_napi = rcu_access_pointer(rq->napi) &&
> -			   veth_skb_is_eligible_for_gro(dev, rcv, skb);
> +		use_napi = rcu_access_pointer(rq->napi);

[Severity: Medium]
Does routing TCP skbs through the peer's NAPI orphan them earlier than
before?

veth_xdp_rcv_skb() starts with:

	skb_prepare_for_gro(skb);

skb_prepare_for_gro() calls skb_orphan() on every skb whose destructor
is not sock_wfree. __tcp_transmit_skb() sets tcp_wfree, or
__sock_wfree for pure ACKs. So every locally generated TCP skb now has
tcp_wfree() run and skb->sk cleared as soon as the peer's NAPI polls
it.

Before this patch, on a peer with GRO enabled and no XDP program, and
with TSO on the sender, veth_skb_is_eligible_for_gro() sent these skbs
to __netif_rx(). __dev_forward_skb() goes through skb_scrub_packet(),
which keeps skb->sk and the destructor. The socket was therefore still
attached when the skb reached __netif_receive_skb_core() on the peer.

With an XDP program attached, the sender has TSO off, so these skbs
were already orphaned there. The change only affects the GRO-only
case.

Routed traffic is not affected, since ip_rcv_core() and ip6_rcv_core()
orphan the skb anyway. Common container setups, though, forward from
the host-side veth without going through L3 receive:

  - bridge without br_netfilter: br_handle_frame() -> br_forward()
    -> br_dev_queue_push_xmit() -> dev_queue_xmit()
  - Open vSwitch: netdev_frame_hook() -> ovs_vport_send()
  - tc ingress act_mirred redirect to the uplink
  - tc ingress BPF bpf_redirect() through __bpf_tx_skb()

On those paths skb->sk used to reach the physical NIC. Without it:

  - tcp_wfree() drops sk_wmem_alloc before the skb is queued on the
    uplink. TSQ then no longer bounds how much the socket has sitting
    in the uplink qdisc.
  - netdev_pick_tx() can no longer use the queue cached in the socket
    via sk_tx_queue_get().
  - sch_fq on the uplink can no longer classify by socket or pace
    with skb->sk->sk_pacing_rate in fq_dequeue().

GRO is off on veth by default (veth_newlink() calls
veth_disable_gro()). However, GRO-enabled peers are exactly where this
patch changes behaviour.

Was this considered? If it's acceptable, could the commit message say
so? If not, how should TCP skbs keep their socket reference on the
NAPI path?

[Severity: Medium]
Can this hand GSO skbs to an XDP program that was loaded without
BPF_F_XDP_HAS_FRAGS?

Before this patch, with TSO on the sender,
veth_skb_is_eligible_for_gro() returned false for TCP (tcp_wfree) and
forwarded (NULL destructor) skbs, so those GSO skbs of up to 64KB never
entered rq->xdp_ring. That also covered the window in veth_xdp_set()
between publishing the program and turning off the peer's GSO:

  veth_xdp_set()
    veth_enable_xdp(dev)         /* rq->xdp_prog, rq->napi set */
    peer->hw_features &= ~NETIF_F_GSO_SOFTWARE;
    ...
    netdev_update_features(peer) /* peer TSO cleared here */

The max_mtu check only bounds peer->mtu and does nothing about GSO
skbs. With use_napi now taken from rq->napi alone, the peer keeps
putting TSO skbs into the ring until netdev_update_features(peer) has
run. If GRO was already enabled on dev, rq->napi existed before the
attach, and the ring can also hold TSO skbs queued before there was a
program. Nothing drains them before rq->xdp_prog becomes visible.

veth_poll() then gets to:

  veth_xdp_rcv()->veth_xdp_rcv_skb()->veth_convert_skb_to_xdp_buff()
    ->skb_pp_cow_data()

skb_pp_cow_data() splits anything larger than a page-pool page minus
XDP_PACKET_HEADROOM into a linear head plus frags. After that,
veth_convert_skb_to_xdp_buff() calls xdp_buff_set_frags_flag()
without checking xdp_prog->aux->xdp_has_frags.
skb_cow_data_for_xdp() in net/core/skbuff.c does make that check.

veth_xdp_rcv_skb() runs the program with only roughly the first 3.5KB
between xdp->data and xdp->data_end. The rest of the payload is in
frags that a program without BPF_F_XDP_HAS_FRAGS was never written to
handle, including when it calls bpf_xdp_adjust_tail().

The window is short. While it is open, a single-buffer XDP program
that is being attached sees only part of the TCP and forwarded GSO
packets coming from the peer.

Should veth_xdp_set() turn off the peer's GSO before rq->xdp_prog is
published? Or should veth_xdp_rcv_skb() drop or linearize multi-frag
skbs when the program lacks xdp_has_frags? Or is there something that
keeps these skbs off the ring that I'm missing?

[Severity: Medium]
The commit message says these skbs "also bypass the qdisc backpressure of
the ptr_ring". However, veth_setup() sets IFF_NO_QUEUE:

    dev->priv_flags |= IFF_NO_QUEUE;

So by default there is no qdisc to push back on. In that setup, what
happens to TCP and forwarded traffic when the ring fills?

veth_xdp_rx() uses a VETH_RING_SIZE (256) ptr_ring. Every producer mapped
to the rq shares it, and one NAPI consumer drains it. When
__ptr_ring_produce() fails, veth_xdp_rx() returns NETDEV_TX_BUSY, and
veth_xmit() does:

	case NETDEV_TX_BUSY:
		...
		if (qdisc_txq_has_no_queue(txq)) {
			dev_kfree_skb_any(skb);
			goto drop;
		}

Under noqueue, the VETH_RING_FULL case also skips the early stop:

	case VETH_RING_FULL:
		txq = netdev_get_tx_queue(dev, rxq);
		if (!qdisc_txq_has_no_queue(txq))
			netif_tx_stop_queue(txq);

Before this patch, these skbs went to the per-CPU backlog through
__netif_rx(). That queue is bounded per CPU by netdev_max_backlog (default
1000).

Commit dc82a33297fc2c ("veth: apply qdisc backpressure on full ptr_ring to
reduce TX drops") reports that ring-full drops are "significantly more
frequent" with threaded NAPI. This patch is aimed at that configuration.

In the default noqueue configuration, would this increase drops (and
tx_dropped) for TCP and forwarded traffic? Should the commit message
mention this?

[Severity: Medium]
Does this change the rx_bytes/tx_bytes reported for TCP and forwarded
traffic on peers with GRO enabled?

On the non-NAPI path, veth_xmit() counts the full frame:

	int length = skb->len;
	...
	case NET_RX_SUCCESS: /* same as NETDEV_TX_OK */
		if (!use_napi)
			dev_sw_netstats_tx_add(dev, 1, length);

On the NAPI path, veth_xdp_rcv() counts skb->len:

			stats->xdp_bytes += skb->len;

By then, the 14-byte MAC header has already been pulled in this chain:

veth_forward_skb()->__dev_forward_skb()->__dev_forward_skb2()
  ->eth_type_trans_careful()

veth_get_stats64() then reports xdp_bytes as rx_bytes, and also as the
peer's tx_bytes:

	tot->rx_bytes += rx.xdp_bytes;
	...
		tot->tx_bytes += rx.xdp_bytes;

include/uapi/linux/if_link.h says these counters should count the length
of Ethernet frames excluding the FCS. The NAPI path therefore comes up
ETH_HLEN short for each skb.

Before this patch, on a GRO-enabled (non-XDP) veth with TSO on the sender,
only sock_wfree UDP/ICMP traffic was counted on the short side. Now every
skb on such a peer is.

Would ip -s link byte counts for TCP and forwarded traffic then drop by
ETH_HLEN per packet? The ETH_HLEN gap in veth_xdp_rcv() already existed
for XDP and UDP GRO traffic. This patch extends it to traffic that was
counted correctly before.

>  	}
>  
>  	skb_tx_timestamp(skb);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217224415.51884-1-tianyi%40cloudflare.com
