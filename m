Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766617;
	b=YzOG1PcDuxYYbdDX900ye/V8WAj1hyvtvS6Q6K6JpVL9aTZARL4kwz72Y53kPUaXLHQu
	 SAOvh3DIXug70tk8JJ0eIVZlrjftdReFp0+S4QyyKNSTHqEDsMYaqiTnVmZYVBKNzljrL
	 x0gES13yXBM4UOfrPesEroFkq/ekkbTSxg7y6o6ncddrNJkgbEIzMY6XDud4sl7U52obf
	 iDdgJT9n2jMxsBqPrmAaeu8RvDrRSxkAg+cTH1iCgf30GCKZuxJzyBY2lOYW4jCh10MRG
	 ryf+ItJ2l7g6lLOgQzptYmjq7AKMxCbwrt9Fo2/VrG6RcLjo8dNr6JZYS4F/nMzJBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sXfHZizq2ed8hU6+jMRYaq8LYHG2NiQg/+PVc0H1XCs=;
	b=FWbKJOTa4jMmS/TaTCqctc/D8NcbqFwXMkWQI9lmL6BZwmV4MP+O6zBnW5nDKYkxMxpw
	 HmW4leMtxP/mW+4jg91Ee6fSPgmjjmg/VdxqFD+ranrXWHKpFopllMYowJwI3dytJmthi
	 ibmNZbJhdsk4TOapTYtEUDVx1yhtTXuMBWjHevzqILfP0vFoXmOeqJq3P2/vcMjb0IGzq
	 +cNBPjDhRpRuJUJNBV0f4K6WHyGAzfmg7wCaCfDzJey6i4brC/U1gHRv0k38Ztp6ipuxK
	 jM83RSjQbGbfIq9hGiWJ5yH0qwaRNY9zSBSXEmq1Lx+ktVFJphRnUiKENSR2uMQ/9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrzsnOAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18381606A336
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrzsnOAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E97C1F00936;
	Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766616;
	bh=sXfHZizq2ed8hU6+jMRYaq8LYHG2NiQg/+PVc0H1XCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrzsnOAJvKTYWZJSffaLdxQAMO2XHiOjlzrt4gq+W2QcKjGT4S0q87CuItOsxCn2d
	 7lwuyS+e63LUMQ0VDdTLl3iercMN6fYBRitQJY2+cfC9yrQRsqVK+vfohzb5Mgs1mV
	 yN0nvZFGVPgkJzMxG6Pj7CMM24YmtfS0xQCtupxeLVHms0+HrFmx6T6fNi8cI+prOH
	 mSviGKEqIFoNJzOrn7iA5NL9p9kGCa/wIaX160NYAgclgkruXChHLJMnHFqQggeaz1
	 CshMP2aXVcAFsk7Y60U4Zc47P0lKwDJ5PCAq/bc+8Q+8tvycPweHLBeyp7RtHIldUO
	 6k9eSInFa3FIQ==
Message-ID: <sashiko-outbox-257560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 5/6] e1000e: add XDP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-6-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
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
Date: Tue, 08 Dec 2026 21:50:16 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] e1000e: e1000_xdp_tx_buff() fails to enforce 17-byte minimum Tx
  packet size
- [High] e1000e: e1000e_poll() calls e1000_clean_rx_irq() and page_pool
  in netpoll
- [High] e1000e: Rx DMA buffer overflow with NETIF_F_RXALL at MTU <=3D
  1500 without XDP
- [High] e1000e: e1000_xdp_setup() deadlocks in napi_disable() on
  detached device
- [Medium] e1000e: non-frags XDP program receives multi-buffer frames
  with NETIF_F_RXALL
- [Medium] e1000e: e1000_xdp_setup() inverts __E1000_RESETTING and
  pm_runtime_get_sync()
- [Medium] e1000e: unconditional txq_trans_cond_update() in
  e1000_xdp_xmit_back()
- [Medium] e1000e: e1000_clean_rx_irq() leaves RXSTMPH latched on
  non-XDP_PASS frames
- [Medium] e1000e: e1000_xdp_tx_buff() lacks descriptor gap for
  e1000_flush_tx_ring()
- [Medium] e1000e: e1000_put_txbuf() hardcodes allow_direct=3Dfalse for
  XDP_TX recycling
--

commit 873b0682375cac5e53163f4aa0316b1d0cc65d48
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: add XDP support

This commit adds XDP support (XDP_PASS, XDP_DROP, XDP_ABORTED, XDP_TX,
and XDP_REDIRECT, including multi-buffer frames) to e1000e.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 155dc8d323489..9926cd84ce21f 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -664,6 +664,211 @@ static bool e1000_rx_populate_skb(struct sk_buff *s=
kb,

[ ... ]

> +static bool e1000_xdp_tx_buff(struct e1000_ring *tx_ring,
> +			      const struct xdp_buff *xdp)
> +{
> +	struct device *dev =3D &tx_ring->adapter->pdev->dev;
> +	const struct skb_shared_info *sinfo =3D NULL;
> +	u32 i, first, last, nr_frags =3D 0, bytes =3D 0;
> +	struct e1000_buffer *buffer_info;
> +
> +	if (unlikely(xdp_buff_has_frags(xdp))) {
> +		sinfo =3D xdp_get_shared_info_from_buff(xdp);
> +		nr_frags =3D sinfo->nr_frags;
> +	}
> +
> +	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
> +		return false;

[Severity: Medium]
Does this descriptor check leave enough room for e1000_flush_tx_ring() on
i219 and newer PCH adapters?

e1000_desc_unused() subtracts 1, so checking < nr_frags + 1 lets XDP_TX
fill the ring to zero unused descriptors, leaving only a single sentinel
slot before next_to_clean (unlike e1000_xmit_frame(), which keeps a +2
descriptor gap).  If the ring stalls and e1000e_down() or e1000e_reset()
runs e1000_flush_tx_ring(), appending the dummy flush descriptor advances
TDT(0) onto TDH(0), so hardware sees an empty ring and ignores the flush.

> +	first =3D tx_ring->next_to_use;
> +	i =3D first;
> +
> +	for (u32 f =3D 0; f <=3D nr_frags; f++) {
> +		netmem_ref netmem;
> +		dma_addr_t dma;
> +		u32 off, len;
> +
> +		if (!f) {
> +			netmem =3D virt_to_netmem(xdp->data);
> +			off =3D offset_in_page(xdp->data);
> +			len =3D xdp->data_end - xdp->data;
> +		} else {
> +			const skb_frag_t *frag =3D &sinfo->frags[f - 1];
> +
> +			netmem =3D skb_frag_netmem(frag);
> +			off =3D skb_frag_off(frag);
> +			len =3D skb_frag_size(frag);
> +		}

[Severity: High]
Can e1000_xdp_tx_buff() submit frames shorter than the 17-byte hardware
minimum?

e1000_configure_tx() sets E1000_TCTL_PSP, which requires at least 17 bytes
before hardware padding and CRC insertion (enforced by skb_put_padto(skb,
17) in e1000_xmit_frame()).  An XDP program can shrink a frame down to
ETH_HLEN (14 bytes) with bpf_xdp_adjust_tail() or bpf_xdp_adjust_head()
before returning XDP_TX, risking malformed transmissions or a Tx unit
hang.

[ ... ]

> +static bool e1000_xdp_xmit_back(struct e1000_adapter *adapter,
> +				const struct xdp_buff *xdp)
> +{
> +	struct netdev_queue *nq =3D netdev_get_tx_queue(adapter->netdev, 0);
> +	bool ret;
> +
> +	/* The Tx ring is shared with the regular transmit path */
> +	__netif_tx_lock(nq, smp_processor_id());
> +	txq_trans_cond_update(nq);
> +	ret =3D e1000_xdp_tx_buff(adapter->tx_ring, xdp);
> +	__netif_tx_unlock(nq);
> +
> +	return ret;
> +}

[Severity: Medium]
Can calling txq_trans_cond_update(nq) unconditionally mask a hardware Tx
hang?

On a Tx hang, e1000_print_hw_hang() stops the queue and relies on
dev_watchdog() to trigger e1000_tx_timeout() and schedule reset_task.
Because txq_trans_cond_update(nq) runs even when e1000_xdp_tx_buff()
returns false on a full ring, incoming XDP_TX traffic keeps refreshing
nq->trans_start and prevents the interface from recovering.  Calling
txq_trans_cond_update(nq) only when ret is true avoids this.

[ ... ]

> @@ -710,10 +918,23 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx=
_ring, int budget)
> =20
>  		/* errors are only valid for DD + EOP descriptors */
>  		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
> +			u32 act =3D LIBETH_XDP_PASS;
> +
>  			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> -				     !(netdev->features & NETIF_F_RXALL)))
> +				     !(netdev->features & NETIF_F_RXALL))) {
>  				libeth_xdp_return_buff_slow(xdp);
> -			else
> +				act =3D LIBETH_XDP_DROP;
> +			} else if (xdp_prog) {
> +				len =3D xdp_get_buff_len(&xdp->base);
> +				act =3D e1000_run_xdp(adapter, xdp, xdp_prog);
> +				if (act !=3D LIBETH_XDP_PASS) {
> +					rs.packets++;
> +					rs.bytes +=3D len;
> +					xdp_act |=3D act;
> +				}
> +			}
> +
> +			if (act =3D=3D LIBETH_XDP_PASS)
>  				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
>  						    &rs, rx_desc, NULL,
>  						    e1000_rx_populate_skb);

[Severity: Medium]
Does skipping e1000_rx_populate_skb() on non-XDP_PASS frames leave the
hardware Rx timestamp register latched?

e1000e hardware only timestamps one Rx packet at a time until RXSTMPH is
read.  When hardware Rx timestamping is active (for example with
HWTSTAMP_FILTER_ALL), any timestamped frame dropped, transmitted, or
redirected by XDP leaves RXSTMPH latched until e1000_watchdog_task()
clears it 2 to 4 seconds later, starving timestamps for XDP_PASS frames as
well.

[ ... ]

> @@ -763,6 +987,13 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ri=
ng,
>  			dev_consume_skb_any(buffer_info->skb);
>  		buffer_info->skb =3D NULL;
>  	}
> +	if (buffer_info->type =3D=3D E1000_TX_BUF_XDP_TX) {
> +		netmem_ref netmem =3D buffer_info->netmem;
> +
> +		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
> +		buffer_info->netmem =3D 0;
> +		buffer_info->type =3D E1000_TX_BUF_SKB;
> +	}
>  	buffer_info->time_stamp =3D 0;
>  }

[Severity: Medium]
Should e1000_put_txbuf() allow direct page_pool recycling when called from
e1000_clean_tx_irq()?

e1000e_poll() runs e1000_clean_tx_irq() and e1000_clean_rx_irq() in the
single NAPI context that owns rx_ring->pp, and already skips non-SKB
entries when budget =3D=3D 0.  Hardcoding allow_direct =3D false falls back=
 to
page_pool_napi_local(), which returns false under threaded NAPI,
SO_BUSY_POLL, and CONFIG_PREEMPT_RT, forcing every completed XDP_TX
descriptor onto pool->ring.producer_lock instead of the lockless
pool->alloc.cache.  Passing an allow_direct flag (true from
e1000_clean_tx_irq(), false from e1000_clean_tx_ring()) avoids this.

[ ... ]

> @@ -1000,6 +1238,7 @@ static int e1000_rx_fq_create(struct e1000_ring *rx=
_ring)
>  		.count		=3D rx_ring->count,
>  		.type		=3D LIBETH_FQE_SHORT,
>  		.truesize	=3D PAGE_SIZE,
> +		.xdp		=3D !!READ_ONCE(adapter->xdp_prog),
>  		.nid		=3D NUMA_NO_NODE,
>  	};
>  	u32 len;

[Severity: High]
Can e1000_rx_fq_create() overflow the Rx DMA buffer when NETIF_F_RXALL is
enabled at MTU <=3D 1500 without an XDP program?

With fq.xdp false and netdev->mtu <=3D ETH_DATA_LEN, e1000_rx_fq_create()
sets fq.buf_len to 1536, so libeth_rx_page_pool_params() computes
fq.truesize =3D 2048 and packs two buffers per 4 KB page with
LIBETH_SKB_HEADROOM at the start of each half.  Because e1000_setup_rctl()
always programs 2 KB descriptors (E1000_RCTL_SZ_2048) and sets
E1000_RCTL_SBP for NETIF_F_RXALL, an oversized frame (> 1662 bytes) can
DMA up to 2048 bytes into a slot, overwriting skb_shared_info and spilling
64-66 bytes into the next buffer or past the end of the page.  Using
E1000_RX_BUFFER_LEN when NETIF_F_RXALL is set prevents this.

[ ... ]

> @@ -1986,7 +2225,7 @@ static int e1000e_poll(struct napi_struct *napi, in=
t budget)
> =20
>  	adapter =3D netdev_priv(poll_dev);
> =20
> -	tx_cleaned =3D e1000_clean_tx_irq(adapter->tx_ring);
> +	tx_cleaned =3D e1000_clean_tx_irq(adapter->tx_ring, budget);
> =20
>  	work_done =3D e1000_clean_rx_irq(adapter->rx_ring, budget);

[Severity: High]
Can e1000e_poll() still invoke page_pool allocation from netpoll when
budget =3D=3D 0?

Even though the Rx loop does not execute when budget =3D=3D 0,
e1000_clean_rx_irq() still calls e1000_alloc_rx_buffers() whenever any Rx
descriptors are unused (for instance after a prior allocation failure),
which reaches page_pool_register_dma_index().  Because netpoll_send_skb()
polls NAPI with hardirqs disabled and potentially outside softirq, that
calls xa_alloc_bh() with IRQs off, triggering WARN_ON_ONCE(irqs_disabled())
or deadlocking on pool->dma_mapped.xa_lock.  Returning 0 right after
e1000_clean_tx_irq() when !budget avoids this.

[ ... ]

> @@ -6575,6 +6821,60 @@ static int e1000_set_features(struct net_device *n=
etdev,

[ ... ]

> +static int e1000_xdp_setup(struct net_device *netdev, struct netdev_bpf =
*bpf)
> +{
> +	struct e1000_adapter *adapter =3D netdev_priv(netdev);
> +	struct bpf_prog *prog =3D bpf->prog, *old_prog;
> +	bool running =3D netif_running(netdev);
> +	bool need_reset;

[Severity: High]
Can e1000_xdp_setup() deadlock in napi_disable() when the device is
detached?

After a PCI error, e1000e_pm_freeze() detaches the device, brings it down
with e1000e_down(adapter, false) (which calls napi_disable()), frees IRQs,
and releases rtnl_lock() while netif_running(netdev) remains true.
Attaching or detaching an XDP program without checking
netif_device_present(netdev) calls e1000e_down(adapter, true) ->
napi_disable() a second time, spinning forever in napi_disable_locked()
under rtnl_lock().

> +	/* with jumbo frames enabled, a frame can span multiple buffers */
> +	if (prog && !prog->aux->xdp_has_frags && netdev->mtu > ETH_DATA_LEN) {
> +		NL_SET_ERR_MSG_MOD(bpf->extack,
> +				   "MTU too large for an XDP program without frags support");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Can a non-frags XDP program receive multi-buffer frames when NETIF_F_RXALL
is enabled at MTU <=3D 1500?

e1000_setup_rctl() sets E1000_RCTL_SBP with 2 KB descriptors when
NETIF_F_RXALL is enabled, so hardware can store oversized frames (> 2048
bytes) across multiple descriptors even with MTU <=3D 1500.  Because
e1000_clean_rx_irq() does not drop frame errors under NETIF_F_RXALL and
e1000_set_features() allows toggling NETIF_F_RXALL on with an XDP program
attached, those fragmented frames reach a non-frags XDP program that
expects a linear packet.

> +	/* the Rx buffers need to be reallocated with the XDP headroom */
> +	need_reset =3D !!prog !=3D !!adapter->xdp_prog;
> +
> +	if (need_reset && running) {
> +		while (test_and_set_bit(__E1000_RESETTING, &adapter->state))
> +			usleep_range(1000, 1100);
> +		pm_runtime_get_sync(netdev->dev.parent);
> +		e1000e_down(adapter, true);
> +	}

[Severity: Medium]
Does setting __E1000_RESETTING before pm_runtime_get_sync() invert the
wait order with e1000e_pm_runtime_suspend()?

e1000e_pm_runtime_suspend() can run without rtnl_lock() while IFF_UP (when
there is no link) and waits for __E1000_RESETTING to clear while
pm_runtime_get_sync() waits for RPM_SUSPENDING to finish:

CPU0                                CPU1
e1000_xdp_setup()                   e1000e_pm_runtime_suspend()
  set __E1000_RESETTING               /* status =3D=3D RPM_SUSPENDING */
  pm_runtime_get_sync()               while (test_bit(__E1000_RESETTING))
    rpm_resume()                        usleep_range(...)  /* times out */
      /* waits on RPM_SUSPENDING */   WARN_ON(__E1000_RESETTING)
                                      e1000e_down(adapter, false)

After ~250ms, runtime suspend times out with a WARN_ON() splat and downs
the interface while __E1000_RESETTING is held.  Because
pm_runtime_get_sync()'s return value is also ignored, a subsequent runtime
resume failure leaves e1000_xdp_setup() calling e1000e_down(adapter, true)
on an already-downed device and deadlocking in napi_disable().  Calling
pm_runtime_get_sync() (and checking its return value) before setting
__E1000_RESETTING, and pm_runtime_put_sync() after clearing it, avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D5
