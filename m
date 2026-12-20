Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764572;
	b=KKf7vypbfexx/XB4jqMS1Mx04eV+9Yx0iTe/063YxedqnBklecOl023IEXMcTgUTfZxg
	 WtZ/iO8o0IfuOas9KibFlVyIO4vgUC8H+7WOsf3qjfu4gbg9HFpYP5VE9SlN6CQQB1J1F
	 00UxQsAENN6NLqQRNitHx5MQurSFtRP1LOSA6yemINhnXwoXuB4vcpUfr/i/skBj5nCTd
	 LR3YMeJDTKC1AM2vsz7nBLP6y0/jgN9l7fCvm4fKwaMYApYIlZgZefbjDN+XumqQVt5sh
	 ZU9ujYzZdN+kWXwYgP7TxwtlpDV5Ub/xk2bySjEG5XlqrDdoeKakPAbZT7bItKoT+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764572;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9vYXmxAs7RS07UNPmdK527cubbBuhkGCkmPcytSlTZM=;
	b=31dhm+XJwSBuCiTrNj7nx6L5AvpYhv5lBqct6tk3ZTJ0qI/iMRtXDjjioE+TaerfXKFz
	 ho9x0xfXykIkCSBwV0R67KocsxI3yasmLzFybOhPmW2+Fp8qC4fbeB16THyloHYoWmKu5
	 Ug4x1DD6/iMkdpa91V/9RnOCurYM2/x+DYU8WY7OBgYtKbZRsT8kbpvvPINv4aQvUG/ur
	 PxHpG4M9bNtljz3JSbIgTZ/0YDOuwQ/jdVN4D/RtvyaRy2N76/wVSnTvBFZaLI8dvaPZY
	 9fz+yUGkoGApwvihvKQOq+QDNaWTzEft1UFBajgpDME5A3fXvyLBd4OAjH87QblrYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1B8wIx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13E6606A31A;
	Sun, 20 Dec 2026 11:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1B8wIx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605F11F000D9;
	Sun, 20 Dec 2026 11:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764571;
	bh=9vYXmxAs7RS07UNPmdK527cubbBuhkGCkmPcytSlTZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a1B8wIx9GGxB3el640uhVu+yNoe4Mg/t4I6rdYp8akoDkghXk6UhJF052Z5Zk+W3X
	 5DFbw/WFfoCEVpUNWr1CXK9dsOWIMiM1lqpgmn/3Z9Nqv4nVnQkZUeBCdvVE1nNxBD
	 C1wGTQdI5l+EX0T2W9K+SgZT7JqOxJvQ9VnuR3lAdE7rXRyhfItaeMuQq4eQjrCYGL
	 VVzZHTTcXDQrjMnbaDcymN9e5GR3Fu1Rfnt0po+N75y4oi9DKUUqzAAx4FW8s6d54x
	 LnVIYsh+iZ9bf0ucvMwYV9uk3bNvskTt1GRTHNqvpPjyNAnTSM4k8nydIvW5dNb6YS
	 naTGOkBIHF47A==
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP or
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
Date: Sun, 20 Dec 2026 11:02:49 +0000
Message-ID: <179776456990.3147.15288317823745213595@kernel.org>
In-Reply-To: <20261216102346.2580138-3-antonio@mandelbit.com>
References: <20261216102346.2580138-3-antonio@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] igb: RTNL deadlock and rpm_lock inversion via
  pci_disable_sriov() on resume
- [Medium] igb_xdp_setup() still skips the XDP frame-size check when the
  device has no rings at all.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the new
  detached-device checks still misread the PCI error recovery state,…

--

igb: resume the device before changing XDP or XSK settings

This commit makes igb_xdp() resume the device for the duration of the
call. It also adds a new rpm_lock mutex that serializes igb_xdp() with
the ring rebuild done by a runtime resume, and makes a system resume
take RTNL before rebuilding the rings. XDP and XSK setup now handle the
failed-resume state, and the frame size checks fall back to the largest
possible Rx buffer for rings that have no resources.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index c8123f07eea47..d11bb83ff70ab 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2895,15 +2905,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  	bool running = netif_running(dev);
>  	bool need_reset;
>  
> -	/* verify igb ring attributes are sufficient for XDP */
> -	for (i = 0; i < adapter->num_rx_queues; i++) {
> +	ASSERT_RTNL();
> +	lockdep_assert_held(&adapter->rpm_lock);
> +
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running = false;
> +
> +	/* verify igb ring attributes are sufficient for XDP when adding or
> +	 * replacing a program. Rings without resources, e.g. allocated by a
> +	 * resume while the device is down, aren't configured yet: they get
> +	 * large buffers if needed then.
> +	 */
> +	for (i = 0; prog && i < adapter->num_rx_queues; i++) {

[Severity: Medium]
When the device has no rings at all, does this loop skip the frame size
check completely?

If igb_init_interrupt_scheme() fails during resume, the error path in
igb_alloc_q_vectors() sets adapter->num_rx_queues to 0. __igb_resume()
then returns with the device detached while netif_running() is still
true.

The check above treats !adapter->num_rx_queues as a failed resume and
only updates the software state. This loop then runs zero times, so the
program is installed whatever dev->mtu is (for example 9000).

Rings without resources fall back to igb_rx_max_bufsz(), but nothing
bounds the case where there are no rings. igb_change_mtu() has the same
gap, although that path is blocked while the device is detached.

A later resume can succeed, for example on a system suspend/resume. In
that case __igb_open() sets rx_ring->xdp_prog from adapter->xdp_prog,
and igb_set_rx_buffer_len() picks a buffer of at most 3072 bytes. RLPML
still allows mtu + IGB_ETH_PKT_HDR_PAD, so large frames span several
descriptors.

In igb_clean_rx_irq(), skb stays NULL after a DROP/TX/REDIRECT verdict.
The next non-EOP buffer is then run through igb_run_xdp() as if it were
a new packet. On XDP_PASS it is built into its own skb and delivered to
the stack, with its headers taken from the sender's payload.

Should frame_size also be compared against igb_rx_max_bufsz(adapter)
when num_rx_queues is 0?

>  		struct igb_ring *ring = adapter->rx_ring[i];
> +		unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
> +						  igb_rx_max_bufsz(adapter);

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index aa00c36fe63f6..a4c0287753edc 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c

[ ... ]

> @@ -148,7 +152,12 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
>  		return -EINVAL;
>  
>  	rx_ring = adapter->rx_ring[qid];
> -	if_running = netif_running(adapter->netdev) && igb_xdp_is_enabled(adapter);
> +	/* After a failed resume the rings don't exist, or have no resources:
> +	 * skip them
> +	 */
> +	if_running = netif_running(adapter->netdev) &&
> +		     igb_xdp_is_enabled(adapter) &&
> +		     qid < adapter->num_rx_queues && rx_ring->desc;
>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Still,
can the rx_ring->desc check misread the PCI error recovery state? The
commit message says that state isn't changed.

For a non-permanent failure, igb_io_error_detected() does:

    netif_device_detach(netdev);
    ...
    if (netif_running(netdev))
        igb_down(adapter);
    ...
    pci_disable_device(pdev);

igb_down() disables every q_vector NAPI but keeps the descriptor rings.
This state lasts until igb_io_resume(). If igb_io_slot_reset() fails, it
lasts until the device is removed.

In that window, if_running here is true because rx_ring->desc is still
set. Closing a zero-copy AF_XDP socket then goes through:

igb_xdp()
  igb_xsk_pool_setup()
    igb_xsk_pool_disable()
      igb_txrx_ring_disable()
        napi_disable()

The NAPI it reaches was already disabled by igb_down(). Won't
napi_disable_locked() then spin forever while RTNL and rpm_lock are
held?

The detached-device check in igb_xdp_setup() has the same problem,
because it only looks at rx_ring[0]->desc:

	if (running && !netif_device_present(dev) &&
	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
		running = false;

So running stays true. igb_close() does nothing on a detached device.
igb_open() then allocates new rings over the existing ones, programs the
ring registers of the frozen function, and requests the IRQs again.

The patch fixes this napi_disable() hang and double open for the resume
case. Should these checks also cover a detached device whose NAPIs were
disabled by igb_down()?

[ ... ]

> @@ -9633,9 +9679,19 @@ static int __igb_resume(struct device *dev, bool rpm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
>  
> +	/* Don't let RTNL holders that use the rings (e.g. XDP and XSK changes)
> +	 * see them being rebuilt. A runtime resume can't take RTNL, as RTNL
> +	 * holders resume the device synchronously: it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +	else
> +		rtnl_lock();
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {
>  		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
> -		return -ENOMEM;
> +		err = -ENOMEM;
> +		goto unlock;
>  	}
>  
>  	igb_reset(adapter);

[Severity: High]
Can this deadlock when igb_init_interrupt_scheme() falls back from
MSI-X while SR-IOV VFs are enabled?

Neither __igb_shutdown() nor the suspend paths disable SR-IOV, so
adapter->vf_data is still set when __igb_resume() runs. If
pci_enable_msix_range() fails in igb_set_interrupt_capability(), the
msi_only path tears down the VFs synchronously:

__igb_resume()
  igb_init_interrupt_scheme()
    igb_set_interrupt_capability()
      pci_disable_sriov()
        sriov_disable()
          sriov_del_vfs()
            pci_iov_remove_virtfn()
              pci_stop_and_remove_bus_device()
                igbvf_remove()
                  unregister_netdev()
                    rtnl_lock()

Before this patch, a system resume took RTNL only after
igb_init_interrupt_scheme() and igb_reset(). It now holds RTNL across
that call. With a VF bound to igbvf in the host, unregister_netdev()
then waits on the RTNL that __igb_resume() already holds. The resume
never completes, and every RTNL user on the system hangs with it.

A runtime resume takes rpm_lock here instead, and the same chain then
takes RTNL under it. That is rpm_lock then RTNL, the reverse of the
order documented in igb.h and used by igb_xdp(). Lockdep will flag
that. The commit message also says a failed resume can be retried
without RTNL while igb_xdp() runs. In that case igb_xdp() holds RTNL
and waits for rpm_lock, while the retry holds rpm_lock and waits for
RTNL.

The MSI-X failure may not need a platform allocation failure either.
If I read the retry path right, an earlier resume whose __igb_open()
failed leaves MSI-X enabled on the PF. A retried
igb_init_interrupt_scheme() then gets -EINVAL from
pci_enable_msix_range() and takes the msi_only path.

The ring rebuild itself needs to stay serialized, so moving
igb_init_interrupt_scheme() out of the locked section doesn't look
right. Would it be better to fail the resume instead of disabling
SR-IOV from this path, or to defer the SR-IOV teardown until after
the locks are dropped? Which do you prefer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
