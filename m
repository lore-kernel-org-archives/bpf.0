Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779656;
	b=ux9+OP20edMpLg8aP9DGMlA0PxtBPxk06l9liqYd6aGmLMraKugvrN6PLM66AYkP/QBi
	 kkDWRVw6IX1jAYy+MqgJEFPRA4ihSB9nVerKQ/WrOXcskEz1bBdCniy6IRlF0Lo/mbnfL
	 R6mAQNvi1XMfqv5hEzu2T7VusvvkXFBxFn4fentpksZkcu56QbycBAvI2YXrtR4/FMhOu
	 AHuRw8peeKIl1LTbQ8E0rv+e4zQqP2RbgP0voMdrteIe6Wqi0HfNHQIRptMaQ5DvnQuEt
	 pRKlJq/7oMD7LTbIa1Iji8Xez/yDkcYz4luzq/kGF4z2+2yneEYr+rBHCHg+GZPZujQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779656;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=07ViOs/jYwrMrfITsi3cNiayNZcT88qVnuOvtLZ0am4=;
	b=LJg6bxSwAN0uQO5SqVFCPKHnxWOeokDWInV17vvBBpGoOqOCwzQOtm3prMiWoN/FB28o
	 qPgjfKeUgu4Fwykwvj2yKRQrCv7itBtbgMxoWWKFxOEj5wSDQBlxZZefKtCqWgw05fJTC
	 me6fNwrOg536VJ+BgZ8Qj6dYoE9tlczhVZ1NLxae0rboxDcfax81d6qOhTdKNDpK8RLuq
	 SejcBxOHQy95RizfU8VwCgI3shEUD2H4+gExr06cF4pyw6tpkY0vhlg4QHWniL3VbfyYs
	 MOyWDj8AX4qu7cHNhiLOAi1veKtqZZgCzRRHT4QIZ0p2Et0PPCRfDIo8a5eml+nu5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PcFazUV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952AC606A68B;
	Fri,  1 Jan 2027 05:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcFazUV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B86A1F000C4;
	Fri,  1 Jan 2027 05:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779656;
	bh=07ViOs/jYwrMrfITsi3cNiayNZcT88qVnuOvtLZ0am4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PcFazUV/VkpOMPNu3FVC1HWqbQOmUiB7+WVnXprMW7lFgunhCWY0TavXMoBGHEqGS
	 2VyrTt69Y9uCZB46fDHChIyibTIYG4GfIRxJDt5Qo6S8KCy4ig7V47N/IkaBID7OF6
	 xI3tAj3Tb1Pe3YRgNi581PAAx4MkQGyJDpXeV+odapzY5U2EUCbijPNvYyOcI81BoI
	 5IYpsEnBeriIieVWu/8KAip8pD/41AwHuB+Pgcx01bY40+tgI9b5yS7Le90GF4YDJR
	 9o0HRlBimr7lbDZZEgeFkmIkDEn387Veo2BduOuQOZGNs5wx+4nssfqGo4mktc31oK
	 +3ZrXAyQVVD7g==
Subject: Re: [PATCH net 03/11] net: enetc: advertise ndo_xdp_xmit() only with
 an XDP program attached
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:54 +0000
Message-ID: <179877965490.2435140.682709222118411781@kernel.org>
In-Reply-To: <20261229020022.2017011-4-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-4-wei.fang@oss.nxp.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 0 (2) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch assumes that an attached XDP program means the XDP TX
  rings are reserved, but hardware-offloaded MQPRIO can hand those rings…
- [High] The one-step timestamp worker enetc_tx_onestep_tstamp() can
  still transmit stack packets on an XDP TX ring after a program is…
- [Low] The commit message justifies the new synchronize_net() in
  enetc_setup_xdp_prog() with a precedent that does not exist.
- [Low] The commit message tells users who redirect to an ENETC port to
  attach an XDP program, even a trivial XDP_PASS one, to restore…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the XDP TX
  rings are still shared without a lock between XDP_TX and…
- [Medium] This problem wasn't introduced by this patch, but a failed XDP
  link detach leaks a program reference in ENETC.
- [Medium] This problem wasn't introduced by this patch, but on ENETC
  revision 1 a TX ring that fails to drain can be restarted with stale…
- [Low] This problem wasn't introduced by this patch, but the
  xdp_features selftest misreports drivers that advertise NDO_XMIT only…

--

net: enetc: advertise ndo_xdp_xmit() only with an XDP program attached

This commit advertises NETDEV_XDP_ACT_NDO_XMIT and NETDEV_XDP_ACT_NDO_XMIT_SG
on ENETC only while an XDP program is attached, so that enetc_xdp_xmit() does
not use TX rings that belong to the network stack. On program removal the
redirect target flags are cleared, followed by an RCU grace period, before the
XDP TX rings are handed back to the stack.

> On program removal, the redirect target flags are cleared before
> enetc_reconfigure() hands the XDP TX rings back to the stack, followed
> by an RCU grace period. If the interface is running, enetc_stop()
> provides it.

[ ... ]

> removed and the interface reopened, which would let it transmit on a TX
> ring now owned by the stack. So wait for a grace period after clearing
> the redirect target flags in that case too, like virtio_net does.

[Severity: Low]
This isn't a bug in the code, but is the virtio_net reference accurate?

virtnet_xdp_set() in drivers/net/virtio_net.c appears to use the opposite
order. It clears rq->xdp_prog, waits for a grace period, and only later clears
the redirect target flags, with no grace period after that:

	if (!prog) {
		for (i = 0; i < vi->max_queue_pairs; i++) {
			rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
			...
		}
		synchronize_net();
	}
	...
	} else {
		xdp_features_clear_redirect_target(dev);
		vi->xdp_enabled = false;
	}

Could the "like virtio_net does" part be dropped or corrected?

[ ... ]

> This changes behaviour for users who redirect to an ENETC port without
> an XDP program attached to it: they now need to attach one (even a
> trivial XDP_PASS program) in order to reserve the XDP TX rings. This is
> the same requirement as for other drivers with dedicated XDP TX rings.

[Severity: Low]
Should this paragraph also mention that attaching a program is not always
possible?

enetc_setup_xdp_prog() in enetc.c returns -EBUSY when an offloaded mqprio or
taprio configuration leaves fewer than num_possible_cpus() TX rings free:

	if (priv->min_num_stack_tx_queues + num_xdp_tx_queues >
	    priv->num_tx_rings) {

For example, with 8 TX rings and 2 CPUs, an 8-queue mqprio or taprio makes
even an XDP_PASS attach fail.

On such a port, redirecting to ENETC is no longer available at all until the
qdisc configuration is reduced. Could the changelog state that limit?

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index c6b654ca2ff4c..b9e083ac4b840 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> @@ -3428,12 +3429,33 @@ static int enetc_setup_xdp_prog(struct net_device *ndev, struct bpf_prog *prog,

[ ... ]

>  	/* The buffer layout is changing, so we need to drain the old
>  	 * RX buffers and seed new ones.
>  	 */
> -	return enetc_reconfigure(priv, extended, enetc_reconfigure_xdp_cb, prog);
> +	err = enetc_reconfigure(priv, extended, enetc_reconfigure_xdp_cb, prog);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can a failed
XDP link detach leak the driver's bpf_prog reference here?

On a running interface, enetc_reconfigure() in enetc.c can fail to allocate
the replacement rings and return before the callback runs:

	tx_res = enetc_alloc_tx_resources(priv);
	if (IS_ERR(tx_res)) {
		err = PTR_ERR(tx_res);
		goto out;
	}

In that case enetc_reconfigure_xdp_cb() never reaches bpf_prog_put(old_prog),
and priv->xdp_prog stays set.

dev_xdp_detach_link() in net/core/dev.c only warns about the error and still
clears the core's attachment state:

	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
	dev_xdp_set_link(dev, mode, NULL);

The program then keeps running after its link is released.

At device removal, dev_xdp_uninstall() skips the mode because dev_xdp_prog()
returns NULL. Is the reference then lost, unless another program change
succeeds first?

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but what happens
on ENETC revision 1 if a TX ring is still busy when enetc_reconfigure() stops
the interface?

enetc_wait_txbdr() in enetc.c only logs a timeout:

	if (delay >= timeout)
		netdev_warn(tx_ring->ndev, "timeout for tx ring #%d clear\n",
			    idx);

enetc_reconfigure() then frees the pending frames and installs a new
descriptor ring without checking whether the drain succeeded.

enetc_setup_txbdr() programs the new base address, but on revision 1 it keeps
unequal hardware indices:

	tx_ring->next_to_use = enetc_txbdr_rd(hw, idx, ENETC_TBPIR);
	tx_ring->next_to_clean = enetc_txbdr_rd(hw, idx, ENETC_TBCIR);

	if (tx_ring->next_to_use != tx_ring->next_to_clean &&
	    !is_enetc_rev1(si)) {

The code doesn't show how the hardware behaves in this state. If it resumes
from those indices when the ring is re-enabled, could it process entries in
the new ring that software never filled in?

> +
> +	/* Advertise ndo_xdp_xmit() support only while XDP TX rings are
> +	 * reserved, i.e. while an XDP program is attached.
> +	 */
> +	if (priv->xdp_prog)
> +		xdp_features_set_redirect_target(ndev, true);

[Severity: High]
Is priv->xdp_prog enough to know that the XDP TX rings stay reserved?

With CONFIG_FSL_ENETC_QOS disabled, it looks like an offloaded mqprio can hand
them back to the stack while the redirect target flags remain set.

In that configuration enetc.h stubs out the capability query:

	#define enetc_qos_query_caps(ndev, type_data) -EOPNOTSUPP

qdisc_offload_query_caps() in net/sched/sch_api.c ignores the return value, so
caps->validate_queue_counts stays false. mqprio_parse_opt() in
net/sched/sch_mqprio.c then skips the check against real_num_tx_queues for
hardware offload, because it passes:

	!qopt->hw || caps->validate_queue_counts,

enetc_setup_tc_mqprio() in enetc.c applies the requested total without looking
at priv->xdp_prog or enetc_num_stack_tx_queues():

	err = netif_set_real_num_tx_queues(ndev, num_stack_tx_queues);

For example, with 8 TX rings and 2 CPUs, attaching a program reduces
real_num_tx_queues to 6. An 8-queue offloaded mqprio then raises it back to 8.

Can enetc_start_xmit() and enetc_xdp_xmit() then use rings 6 and 7
concurrently, corrupting next_to_use and tx_swbd[] as described in the commit
message?

[Severity: High]
Can the one-step timestamp worker still transmit stack packets on an XDP TX
ring after this point? The worker code predates this patch, but it seems to
leave open the race the commit message describes as closed.

When a one-step Sync packet is already in flight, enetc_start_xmit() in
enetc.c parks the next one with its original queue_mapping:

	skb_queue_tail(&priv->tx_skbs, skb);
	return NETDEV_TX_OK;

enetc_clean_tx_ring() schedules the worker when the previous Sync completes,
and enetc_tx_onestep_tstamp() then transmits directly:

	skb = skb_dequeue(&priv->tx_skbs);
	if (skb)
		enetc_start_xmit(skb, priv->ndev);

Neither enetc_stop() nor enetc_reconfigure() cancels this work or purges
priv->tx_skbs. If a program is attached while the work is pending, this
sequence looks possible:

enetc_setup_xdp_prog()
  enetc_reconfigure()
    enetc_stop()
    enetc_reconfigure_xdp_cb()     reserves the XDP TX rings
    enetc_start()
  xdp_features_set_redirect_target()

CPU1                               CPU2
enetc_tx_onestep_tstamp()          enetc_xdp_xmit()
  enetc_start_xmit()                 priv->xdp_tx_ring[smp_processor_id()]
    priv->tx_ring[skb->queue_mapping]

The worker holds netif_tx_lock_bh(), but enetc_xdp_xmit() takes no TX queue
lock. Could both then produce on the same ring?

The worker doesn't check ENETC_TX_DOWN either. Can it also write to rings that
enetc_reconfigure() or enetc_close() is draining or has already released?

Would it make sense to cancel the work and purge priv->tx_skbs in the stop
path?

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but are the XDP TX
rings still shared without a lock between XDP_TX and ndo_xdp_xmit() while a
program is attached?

In enetc.c, enetc_clean_rx_ring_xdp() selects the ring by RX ring index:

	tx_ring = priv->xdp_tx_ring[rx_ring->index];

while enetc_xdp_xmit() selects it by current CPU:

	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

The RX ring to CPU association is only a hint set in enetc_setup_irqs():

	irq_set_affinity_hint(irq, get_cpu_mask(i % num_online_cpus()));

Userspace can override that hint, and threaded NAPI doesn't follow it.

If CPU 1 polls RX ring 0 and the program returns XDP_TX while CPU 0 flushes
redirected frames to the same port, can both call enetc_xdp_tx() on
xdp_tx_ring[0] and corrupt next_to_use, tx_swbd[] and the descriptors?

> +
> +	return err;
>  }

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
> index b032b586f07b4..c58c420e9d34d 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
> @@ -264,9 +264,11 @@ void enetc_pf_netdev_setup(struct enetc_si *si, struct net_device *ndev,
>  	if (!is_enetc_rev1(si))
>  		goto end;
>  
> +	/* NETDEV_XDP_ACT_NDO_XMIT is set only while an XDP program is
> +	 * attached, see enetc_setup_xdp_prog().
> +	 */
>  	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
> -			     NETDEV_XDP_ACT_NDO_XMIT | NETDEV_XDP_ACT_RX_SG |
> -			     NETDEV_XDP_ACT_NDO_XMIT_SG;
> +			     NETDEV_XDP_ACT_RX_SG;

[Severity: Low]
This is a pre-existing issue in the selftest, not introduced by this patch,
but will tools/testing/selftests/bpf/xdp_features.c now misreport ENETC, as it
already does for other drivers that set this flag on attach?

tester_run() reads the advertised features before it starts the test:

	err = send_and_recv_msg(sockfd, CMD_GET_XDP_CAP, &advertised_feature,
				sizeof(advertised_feature));
	...
	err = send_and_recv_msg(sockfd, CMD_START, NULL, 0);

while dut_run() calls dut_attach_xdp_prog() only when it handles CMD_START.

With an ENETC port as the device under test and no program attached
beforehand, can the XDP_NDO_XMIT test print DETECTED together with
NOT ADVERTISED even though the driver behaves correctly?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
