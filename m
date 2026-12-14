Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264919;
	b=Z2QY6ZFo7Jvwh2Bmietd+snQCu8ZK68lJ+3jLc1R+62KKsvgAaJndK+TRXl5B1teUXyG
	 iZfkZTTaU7gmpw40foCM5bwnYh9QP63n2hWmAKiUl+G662oV0LntQ/DcygldR4chxZlAf
	 JF1RMRbpqTHfO8vRRFkwL7zTbdZc+NjeOOrU5WvXkV6ANSNEJZAjLkNCnxcgEQHO0+hXM
	 NYRfYQXKuEPLGyweBR4Qz4jojEypau3h6YVmb174EH5pPS4ZFQ/cuwg2UtNy1TlmmRJom
	 urfWa7Sp5dVSxlcVLohVvr99lFgchh9kxnLA4wYIiWxpuX4Dbg+zAKhta0reOkud78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264919;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GYcAF8tJjl4Ti+PGF9kmmrkBktPLUNjnU4juxwS6OY8=;
	b=vQR9jEXdYZ1keCr3cG/XEI1aSOIZ5qqpI4qqIM3bbYpnkmr68vxyGzd4UK8jlGLbhu8m
	 XXcSILtQfzLDL5o6d3yLY7aBkIGqZ6y6VCkmjq0DjVwBm4MjhG0P05cvCHtY37jC1Pidt
	 PzVJ8OtDDpe90/RmgGE3+cBHiDnYPakYnf0k8N6PovYxXp2MZQvhpBNIt5BJa19/U55Xm
	 k/mhmZu5VNCtqtvuKo6Nm/qwK3Pt53TDMuTSGMXGkWpf6BXZEOCVOAgYpn5BAelXafLHA
	 7z1Y4RlrFVD8WrmyhS3SoFixejfDXMqk52ueyPF/mkf0QdxZbu35MxpZCQrN8gZNl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA7RN2EP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1441A606A33B;
	Mon, 14 Dec 2026 16:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bA7RN2EP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386DC1F01569;
	Mon, 14 Dec 2026 16:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264918;
	bh=GYcAF8tJjl4Ti+PGF9kmmrkBktPLUNjnU4juxwS6OY8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bA7RN2EP7ObZiiEyYUcklfyVxUnydg6j0iXPxPUzOA3gAALpUCvBfiZ4bU0memyA6
	 KlHLcoYEr5IF9Iptq3QThK28KMwk5qJL3Qx7l5KUH/7ibDmyUxb+Rfu1CfphZDsYhA
	 kr5ki7FT6lgEdYEmGSkoo9V/s/WIAn9ZgjdfAqkjz+6hMZQwFN4DZWNcHw7TD43ofG
	 iHrtndqN7uX60TKz5SBQr98ZykiptfOnowet/TsaJAKvazx9wjAMIxBy0Gtm4XB/Ke
	 5SywYl+fOVRVeD3c1F6F1EbMWmQn3678TiDcRxOKRY7ixQNiKLytgbVIPPGLl229lw
	 JYNNXhplEKhcQ==
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, sriram.yagnaraman@ericsson.com,
 kurt@linutronix.de, maciej.fijalkowski@intel.com, hkallweit1@gmail.com,
 joe@dama.to, rafael@kernel.org, sven.auhagen@voleatech.de,
 netdev@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 16:15:16 +0000
Message-ID: <179726491677.3136.10547350945920181271@kernel.org>
In-Reply-To: <20261210153450.1913294-3-antonio@mandelbit.com>
References: <20261210153450.1913294-3-antonio@mandelbit.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 1 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] In this commit's tree, when igb_xsk_pool_disable() sees
  num_rx_queues == 0 (runtime suspended), it skips ring teardown and…
- [High] In this commit's tree, igb_xsk_pool_disable() reads
  `adapter->rx_ring[qid]` (line 160) and then `adapter->num_rx_queues`…

Pre-existing issues:
- [High] This commit does not handle a failed resume.

--

igb: don't touch rings that don't exist when disabling an XSK pool

This commit makes igb_txrx_ring_disable() and igb_txrx_ring_enable() skip
the Tx ring when qid is not below num_tx_queues, which happens on 82576
with VFs enabled. It also makes igb_xsk_pool_disable() skip the ring
teardown when qid is not below num_rx_queues, for example while the device
is runtime suspended and the rings have been freed.

Link: https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mandelbit.com/

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index ce4a7b58cad2f..b6234e349ef20 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c

[ ... ]

> @@ -148,7 +158,13 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
>  		return -EINVAL;
>  
>  	rx_ring = adapter->rx_ring[qid];

[Severity: High]
Can this load of rx_ring race with a runtime resume?

rx_ring is read before the num_rx_queues check below. Neither read is done
under a lock that the resume path also takes. igb_xsk_tx_ring() also reads
num_tx_queues and tx_ring[qid] as two separate loads.

__igb_resume(dev, rpm=true) runs without RTNL.
igb_set_interrupt_capability() publishes num_rx_queues and num_tx_queues
before igb_alloc_q_vectors() fills rx_ring[] and tx_ring[]. After that,
__igb_open() allocates the ring resources and enables NAPI.

The pool disable path holds only RTNL and takes no runtime PM reference:

xp_release_deferred()
  rtnl_lock()
  xp_clear_dev()
    ndo_bpf()
      igb_xdp()
        igb_xsk_pool_setup()
          igb_xsk_pool_disable()

An async runtime resume, for example on a PME after link-up, could
interleave with this path. The gate could then pass while the local
rx_ring is still NULL, which oopses in
igb_realloc_rx_buffer_info(rx_ring, false).

The gate could also pass while the rings have no desc or enabled NAPI yet.
In that case napi_disable() and napi_enable() would run at the same time
as __igb_open().

The commit message says this patch fixes the case of "a NULL Rx ring too
if the socket is closed while the device is runtime suspended". Can that
case still happen through this race in this tree?

Later patches in the series appear to close this race. "igb: resume the
device before changing XDP or XSK settings" wraps igb_xdp() in
pm_runtime_get_sync()/pm_runtime_put(). "igb: don't wait for RTNL when
runtime suspending" makes runtime suspend use rtnl_trylock() and return
-EBUSY while RTNL is held.

> -	if_running = netif_running(adapter->netdev) && igb_xdp_is_enabled(adapter);
> +	/* The stack can know more queues than the device has, e.g. while
> +	 * runtime suspended, which frees the rings: skip the rings it
> +	 * doesn't have.
> +	 */
> +	if_running = netif_running(adapter->netdev) &&
> +		     igb_xdp_is_enabled(adapter) &&
> +		     qid < adapter->num_rx_queues;

[Severity: High]
This isn't a bug introduced by this patch, but does this gate cover a
runtime resume that fails?

__igb_resume() rebuilds the interrupt scheme and then calls
__igb_open(netdev, true). That open can fail in
igb_setup_all_tx_resources(), igb_setup_all_rx_resources() or
igb_request_irq().

On that error path, desc and buffer_info are freed and napi_enable() is
never reached. rx_ring[], num_rx_queues and num_tx_queues stay set, and
netif_running() stays true.

If a zero-copy socket on that queue is then closed, this check passes and
we get:

igb_xsk_pool_disable()
  igb_txrx_ring_disable()
    napi_disable(&rx_ring->q_vector->napi);

That NAPI was never enabled. Wouldn't this call wait forever with RTNL
held?

Even if it returned, the following would all touch the freed resources:

  igb_clean_tx_ring() and igb_clean_rx_ring()
  igb_configure_tx_ring(), via a memset of a NULL tx_buffer_info
  igb_configure_rx_ring(), via IGB_RX_DESC(ring, 0) with a NULL desc

The num_tx_queues bound in igb_xsk_tx_ring() has the same gap, and
igb_xsk_pool_enable() has a similar one.

This looks to be fixed later in the series by "igb: resume the device
before changing XDP or XSK settings". That patch adds a rx_ring->desc
check to this gate. It also makes igb_xsk_pool_enable() return -ENODEV
when !adapter->rx_ring[qid]->desc.

>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);
>  

[Severity: Critical]
While the device is runtime suspended, num_rx_queues is 0. This path then
skips the ring teardown and goes straight to xsk_pool_dma_unmap(). Can a
concurrent runtime resume pick up the pool while it is being unmapped?

xsk_pool_dma_unmap() kvfree()s pool->dma_pages and only then sets
pool->dev to NULL. The pool stays registered at the qid until
xp_clear_dev() calls xsk_clear_pool_at_qid(), after ndo_bpf returns.

Meanwhile this path runs without RTNL:

__igb_resume(rpm=true)
  __igb_open()
    igb_configure_rx_ring()
      igb_xsk_pool()
        xsk_get_pool_from_qid()

drivers/net/ethernet/intel/igb/igb_xsk.c:igb_xsk_pool() {
    ...
	return (pool && pool->dev) ? pool : NULL;
}

It can still find the pool with pool->dev set. It would then:

  set ring->xsk_pool
  register MEM_TYPE_XSK_BUFF_POOL
  post buffers from the pool

The pool's DMA mappings are being torn down at that point, and the pool
is freed right after. Wouldn't the ring and NAPI then point at a released
pool, with the device doing DMA into pages that are being unmapped?

This window seems to exist only in the intermediate tree. Two later
patches in the series close it:

  "igb: resume the device before changing XDP or XSK settings" makes
  igb_xdp() hold a runtime PM reference across igb_xsk_pool_setup().

  "igb: don't wait for RTNL when runtime suspending" means runtime
  suspend can't complete while xp_clear_dev() holds RTNL.

Since this patch is tagged for stable, could it pick up a regression if
it is backported without those later patches?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
