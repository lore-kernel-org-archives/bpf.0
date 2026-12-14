Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264924;
	b=nxBxDSG3J6iZ8pBDUTH1p5QbSyjD/5xitQkEsMD60FtNzD9OPOh7KXTZxUKMsZKQdgcQ
	 RLipVO7hMg1OJI8jLqNUZZuflFTGuX4oY77iaZi5nud0zOo70AsyZFid2wt7fWZrQfIkJ
	 qkWrUfjONbjJbQKZKrzMNBjTavRmm4y2I/6Xr7CJZPohDYs2CafkApxY6xGP0aBNTMIZK
	 ZylcHm1FXPM0FhFyHQjf3jQakqGRSTXJmX+FLmShkEwtBN5i/p7L2htFcMsvspSWt1ptN
	 N54XbWx6/3W7KsayClWX6VOKU08oE68ZSMfrV5IwvkOkIVy2ZXb4aqbgposRB2o/Cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264924;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CjEPjQ5D2AAN/qYzklYq0h1Z3ynxC7V6RRhRGF+HJyg=;
	b=A2R1yRpzinxla6L8Wj/PxC3b/ilA5nREgyxvrAwQyFljMeF/7MijtAfQQMZubX3U64gK
	 kJM2+a/MYC/wW2aju2FWM0pD+HG+TSGUWrUPjz4Om3XRl62ZJ9luXb6P+Zj6p1/J9f2uG
	 l/Ypx3MN1oyIS9ervU7xiVB312c2Pva//PM4WJxqbwCQdCded+4cnlOUYqLf7jfFWP7Mo
	 V2FxvvxgzDLrGYiUv62RmVRsf9+a15ULhW5ItpbdKHMdgst1fBfnWnYJQogmNfQDZX8/M
	 Rrk5rOab35a3A43VYrPcJu1vNdP0KqmebC2t1AkRu91lfgCNO4uKVDMBcMGZVSnIBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IjSaC/5o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D778A606A68D;
	Mon, 14 Dec 2026 16:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjSaC/5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0381F01568;
	Mon, 14 Dec 2026 16:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264924;
	bh=CjEPjQ5D2AAN/qYzklYq0h1Z3ynxC7V6RRhRGF+HJyg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IjSaC/5om80VYNwexmJKMM7FgSMXD39/v3HcnA5VjgEn4mLc0KU8nC6lDl++y5uOy
	 UYqZnpg+ojta7IpfNVx35SriOntcQd3Qz18Ihm6HyceNFQ7lGHapf4cpSWwPV9pjwU
	 k7qd7xMCa4SVWs3XMHDrlGC0ltSIUojl7pnUDUkRF5XYTWh8kJDzNsd2keaoU2zkyU
	 fNJOPwt9TXcRq1Gh1/i4RCSUBQdRMGIOimOO3zW5i+mpxV2pVq0/jNaiIBdfRkkjXr
	 cSaFHJ5xwpHfy78Qlm4ObbnG4iXlpwDbAyJopWRINgnv/O21xeUdShFP4G21YhZEbd
	 A+DZNdyBpF8Wg==
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP or
 XSK settings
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
Date: Mon, 14 Dec 2026 16:15:22 +0000
Message-ID: <179726492279.3136.16286847411072227958@kernel.org>
In-Reply-To: <20261210153450.1913294-6-antonio@mandelbit.com>
References: <20261210153450.1913294-6-antonio@mandelbit.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes the pre-patch runtime-suspended XDP
  case only as having "opened it twice".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  igb_xdp_setup() ignores the return value of igb_open(dev) after a…
- [High] This problem wasn't introduced by this patch, but it is the same
  double-open and napi_disable()-hang class the patch fixes for failed…

--

igb: resume the device before changing XDP or XSK settings

This patch holds a runtime PM reference for the duration of igb_xdp(), so
XDP and XSK changes no longer race with __igb_resume() rebuilding the
rings. After a failed resume, the XSK paths skip rings without resources,
and igb_xdp_setup() only updates the software state. Rings without
resources are also checked against the largest Rx buffer they can get
when a program is added or the MTU is changed.

> Changing the XDP
> program of a runtime suspended device also opened it twice.

[ ... ]

> suspended; the latter no longer warns in __netif_napi_del_locked()
> because of the double open.

[Severity: Low]
Does "opened it twice" describe the whole pre-patch impact? This patch is
Cc: stable, and the actual consequences look worse than that.

Before this patch, on a runtime suspended device, igb_close() in
igb_xdp_setup() returns 0 without closing anything, because
netif_device_present() is false. Then:

igb_open()
  __igb_open(netdev, false, true)
    pm_runtime_get_sync()
      __igb_resume(dev, true)
        __igb_open(netdev, true, ...)  <- first full open
    igb_setup_all_tx_resources()       <- overwrites ring->desc, leaks it
    igb_setup_all_rx_resources()
    igb_request_irq()                  <- IRQs are already held

With MSI-X, the first request fails with -EBUSY. The fallback then calls
igb_clear_interrupt_scheme(), which deletes enabled NAPIs (this is the
__netif_napi_del_locked() warning seen in testing). It also frees
q_vectors whose MSI-X IRQ actions are still registered.

With MSI or INTx, the fallback to shared INTx can succeed. napi_enable()
then runs on NAPIs that are already enabled and hits the BUG_ON() in
napi_enable_locked().

igb_xdp_setup() also discards the return value of igb_open().

Could the commit message mention the leaked rings, the IRQ and q_vector
state, and the possible BUG? The code change looks fine for this case.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 6800aea1a9beb..2907a78b97c9b 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2896,15 +2906,29 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  	bool running = netif_running(dev);
>  	bool need_reset;
>  
> -	/* verify igb ring attributes are sufficient for XDP */
> -	for (i = 0; i < adapter->num_rx_queues; i++) {
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running = false;

[Severity: High]
This isn't a bug introduced by this patch, but what happens when the
igb_open() at the end of igb_xdp_setup() fails?

drivers/net/ethernet/intel/igb/igb_main.c:igb_xdp_setup() {
    ...
	if (running)
		igb_open(dev);

	return 0;
}

When a program is added to or removed from a running interface,
igb_close() fully closes the device: NAPIs are disabled and the IRQs and
rings are freed.

__igb_open() can then fail with -ENOMEM from igb_setup_all_tx_resources()
or igb_setup_all_rx_resources(), or with an igb_request_irq() error. All
of its error exits come before the napi_enable() loop. igb_xdp_setup()
still returns 0.

That leaves the netdev running and present, with no ring resources and
every NAPI still disabled. The new check above only covers a detached
device, so it doesn't catch this state.

A later "ip link set dev down", another XDP change that needs a reset, or
an automatic runtime suspend from igb_runtime_idle() all reach:

__igb_close()
  igb_down()
    napi_disable(&adapter->q_vector[i]->napi);

NAPI_STATE_SCHED is still set from the earlier igb_down(). Can
napi_disable_locked() then loop in usleep_range() forever with RTNL held?

This goes back to 9cbc948b5a20 ("igb: add XDP support").

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index b6234e349ef20..e70f8184debe6 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
> @@ -120,6 +120,10 @@ static int igb_xsk_pool_enable(struct igb_adapter *adapter,
>  	    qid >= netdev->real_num_tx_queues)
>  		return -EINVAL;
>  
> +	/* After a failed resume the rings have no resources */
> +	if (netif_running(netdev) && !adapter->rx_ring[qid]->desc)
> +		return -ENODEV;
> +

[ ... ]

> @@ -160,11 +164,11 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
>  	rx_ring = adapter->rx_ring[qid];
>  	/* The stack can know more queues than the device has, e.g. while
>  	 * runtime suspended, which frees the rings: skip the rings it
> -	 * doesn't have.
> +	 * doesn't have, or that have no resources after a failed resume.
>  	 */
>  	if_running = netif_running(adapter->netdev) &&
>  		     igb_xdp_is_enabled(adapter) &&
> -		     qid < adapter->num_rx_queues;
> +		     qid < adapter->num_rx_queues && rx_ring->desc;
>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);

[Severity: High]
This is a pre-existing issue, but the commit message says PCI error
recovery isn't changed, and the desc-based checks can't tell that state
apart from a live device. Can the same napi_disable() hang still happen
during recovery?

igb_io_error_detected() detaches the device. For NEED_RESET it then calls
igb_down(), which disables all NAPIs but keeps the descriptor rings:

drivers/net/ethernet/intel/igb/igb_main.c:igb_io_error_detected() {
    ...
	netif_device_detach(netdev);

	if (state == pci_channel_io_perm_failure)
		return PCI_ERS_RESULT_DISCONNECT;

	rtnl_lock();
	if (netif_running(netdev))
		igb_down(adapter);
	rtnl_unlock();
    ...
}

rx_ring->desc stays non-NULL until igb_free_rx_resources(). Suppose a
zero-copy AF_XDP socket is closed or set up before igb_io_resume() runs.
igb_xsk_pool_disable() sees if_running as true, and igb_xsk_pool_enable()
passes the new desc check. Both reach:

igb_txrx_ring_disable()
  napi_disable(&rx_ring->q_vector->napi);

on a NAPI that igb_down() has already disabled. Would this spin forever
with RTNL held, which would also block the rtnl_lock() in
igb_io_resume()?

The XDP program path has a similar gap. In igb_xdp_setup(),
rx_ring[0]->desc is non-NULL in both the NEED_RESET and the perm_failure
states, so running stays true. igb_close() does nothing because the
device isn't present, and igb_open() then opens the device a second time.

That leaks the existing rings and requests IRQs that are still held. The
outcomes are the same as in the runtime suspend case: q_vectors freed
under registered MSI-X actions, or the napi_enable() BUG_ON().

If that second open clears __IGB_DOWN, igb_io_resume() takes this path
and never calls netif_device_attach():

	if (netif_running(netdev)) {
		if (!test_bit(__IGB_DOWN, &adapter->state)) {
			dev_dbg(&pdev->dev, "Resuming from non-fatal error, do nothing.\n");
			rtnl_unlock();
			return;
		}

Does the device then stay detached for good?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
