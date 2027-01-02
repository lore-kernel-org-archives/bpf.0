Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878055;
	b=l5KTYxTFFed6IuwOBRXoPMdkYMDxxuOhhdiwqHbpqdnsNkk5dMqypfwZTGnEQCOFatDi
	 eGq1n7LmFFKnxHb/YNqg7AZijEWpCar0Hn/nRnHoUnLHyALtqOqk/L56MC2LDdxg6Z/4g
	 +kPSKgxL8SQfR1LNXeZMtzHhYpqtxVhdtoZvnCP2DqgG+N+LIegD82o3sGIOcLo3R1pI2
	 vr2Rn6ErZwl+lQGayCHxV7M22UgvLUyhMdnw+B3TvAqDFpz6QKgvIgObLrg70gWCPXZUx
	 F9/mzU+r/aapcXUJIyhywMmY0zP5MDS92ctHo5/3oEyjASO17qQyfMURBiM3XYgcFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878055;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n6KL3q2m5RLOnK0jBYOi7Mcd88+OCHWoiY7E8DCck28=;
	b=DsCeHCMucI6nwhM0Z1bqgL34AlJZPEw9FHc9DQdoakU2jjEYsoZO31tT8aBtcxlaAguJ
	 IcaG93qhoYhOWs7Oq8FJhy1Gl0DW2BJ2DtUu8ExIhH+M3xhR4cpWXQ0uDE0tcmAqp9lMY
	 3Sz4mVCcUBPpnkg/yczrEU3rNxPybEoknI9M4I31wY3jbXevba7yicfwvx4/BVKpceX9J
	 mfrWkXoPuj8jQuracSaTbjBj3VYoiwVKkoBMjXf5M2lTHyKQFbI3Z/aGrTYoUMtRabUl1
	 jEC9JOR4D7NJvaBwQkZDnSRZSphB3DocnyFbfqpNR15lFkOe4P8NbIr1Y1IneWF7dCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGRZ1+bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA0F606A31F;
	Sat,  2 Jan 2027 08:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGRZ1+bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE0F1F000C4;
	Sat,  2 Jan 2027 08:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878055;
	bh=n6KL3q2m5RLOnK0jBYOi7Mcd88+OCHWoiY7E8DCck28=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gGRZ1+blpFAUBxxJsXzdxETq4kXvxMS+p/QZI+iQMibGbQcXLU2rh5T0amEz4itf0
	 KTPFMXaW2ontCG/uAHRITtfoJYKgybZnTo02X8r8ejaC9j5nXhZqvdCnj5jxHTeRdn
	 5YohFllECzu2W7UvKQ5MN0Tq6ZPno4Z/ZBueGXPmoBvHvTl30+FXGUGMn5OdFwKKnf
	 zuuGIhrm5yS5mkbTxQxfGfRFRCSqyHH5aYXJSKXEGCny+rGR/mIMj3wvKLEhBLQIxS
	 w1/UHazsyvosRRmfB6anPHXx0xYVWmMsszJkyxZmEGrJ0HrHfJwpe0w7vassUVHaf3
	 wYyxhFkiBpjWg==
Subject: Re: [PATCH net v10 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, brgl@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
 yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Sat, 02 Jan 2027 08:20:52 +0000
Message-ID: <179887805282.2435140.15116544979978690494@kernel.org>
In-Reply-To: <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com>
References: <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 2 (3) · Medium: 7 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Low] Comments in both safety config functions no longer match the
  code.

Unanswered issues:
- [Medium] The new status drain in stmmac_mac_link_down() can race with
  the safety IRQ handler.
- [Medium] net: stmmac: __stmmac_open() runs phylink_start() before
  enabling NAPI/DMA IRQ

Confirmed issues, not fixed yet:
- [Medium] Safety protection can stay off while the interface passes
  traffic.

Disputed issues:
- [High] The fix does not cover system resume.
- [High] The new disable in stmmac_mac_link_down() is skipped in the
  error-recovery path this patch is meant to fix.
- [Medium] If stmmac_request_irq() fails when __stmmac_open() is called
  from stmmac_change_mtu(), the PHY is now left powered up.
- [Medium] The new drain can silently discard a genuine safety fault
  during an ordinary link-down.
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in ECC
  disable mask
- [Medium] net: stmmac: XDP reload cycles safety IRQs and races with
  mac_link_up()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but attaching or
  detaching an XDP program on a running interface can still hit the same…
- [High] This problem wasn't introduced by this patch, but a failed
  reopen in stmmac_change_mtu() leaves the device in a broken state.
- [High] This problem wasn't introduced by this patch, but
  stmmac_reset_subtask() does not check that the interface is still…
- [Medium] This problem wasn't introduced by this patch, but if a
  platform describes the safety IRQ and the MAC IRQ as the same positive…
- [Medium] This problem wasn't introduced by this patch, but a reset
  request can be lost if a safety error arrives while…
- [Low] This problem wasn't introduced by this patch, but the dma_cap
  debugfs file describes DWMAC5 safety capabilities incorrectly.

--

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit keeps the stmmac FuSa checkers and their interrupts disabled
until the link is up, so that stale or repeated safety errors cannot storm
the safety IRQ while stmmac_open() is running. The checkers are disabled and
drained in stmmac_hw_setup() and stmmac_mac_link_down(), and enabled in
stmmac_mac_link_up(). phylink_start() is also moved after
stmmac_request_irq() in __stmmac_open().

> Each uncorrectable error goes through stmmac_global_err() ->
> stmmac_reset_subtask() -> dev_close()/dev_open(), which brings the link
> down again, so the IRQ keeps firing while stmmac_open() is still
> running.

[Severity: High]
This is a pre-existing issue, but can stmmac_reset_subtask() in
stmmac_main.c reopen an interface that has just been closed or unregistered?
It does not check netif_running() after taking the lock:

	rtnl_lock();
	netif_trans_update(priv->dev);
	while (test_and_set_bit(STMMAC_RESETING, &priv->state))
		usleep_range(1000, 2000);

	dev_close(priv->dev);
	dev_open(priv->dev, NULL);

If a safety error queues the service task while another task holds rtnl_lock
in dev_close(), the worker's own dev_close() does nothing. dev_open() then
brings the interface back up after the administrator closed it.

On driver removal, the lock holder can be unregister_netdev():

stmmac_dvr_remove()
  unregister_netdev()       <- worker is waiting on rtnl_lock
  phylink_destroy()         <- frees priv->phylink
  destroy_workqueue()       <- worker is only drained here

Can the worker's dev_open() reach stmmac_open() and use priv->phylink after
it has been freed? Would a netif_running() check after rtnl_lock() close
both cases?

[Severity: Medium]
This is also a pre-existing issue, but can a reset request be lost if a
safety error arrives while stmmac_service_task() is finishing an earlier
reset?

stmmac_service_task()
  stmmac_reset_subtask()
    clears STMMAC_RESET_REQUESTED
    dev_close() / dev_open()
                                 safety IRQ
                                   stmmac_global_err()
                                     netif_carrier_off()
                                     sets STMMAC_RESET_REQUESTED
                                     STMMAC_SERVICE_SCHED is still set,
                                     so queue_work() is skipped
  clear_bit(STMMAC_SERVICE_SCHED)

STMMAC_RESET_REQUESTED is not checked again after STMMAC_SERVICE_SCHED is
cleared. Does that leave the interface without carrier and without a reset
until another error, a phylink event or an administrative down/up?

> stmmac_xdp_set_prog() can also hit the same storm. When an XDP
> program is attached or detached on a running interface,
> stmmac_xdp_release() frees the safety IRQ with the safety sources still
> enabled, and stmmac_xdp_open() requests it again without masking or
> draining them first. This path predates this series and is not covered
> by this patch.

[Severity: High]
This is a pre-existing issue, as the changelog says, but could the XDP path
be covered as well? With the link up, attaching or detaching a program does
this:

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq()       <- checkers and interrupts still enabled
  stmmac_xdp_open()
    stmmac_request_irq()    <- nothing masked or drained

Neither function in stmmac_main.c calls stmmac_safety_feat_configuration().
They also bypass phylink, so stmmac_mac_link_down() does not disable the
checkers either.

Can status latched while no handler is registered fire as soon as the IRQ is
requested again?

Could stmmac_xdp_release() disable the sources before stmmac_free_irq(), and
stmmac_xdp_open() re-enable them after stmmac_request_irq() only if the link
is really up?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> index 1d1a36930ddff..ae2f4ffb0654c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,41 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,

[ ... ]

> +		value = readl(ioaddr + MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + DMA_ECC_INT_STATUS);

[Severity: Medium]
Can this drain race with the safety IRQ handler when
dwmac5_safety_feat_config() is called from stmmac_mac_link_down()? The
handler is still registered at that point, and the two paths share no lock.

dwmac5_safety_feat_irq_status() reads the summary registers first and the
detailed status registers later:

	mtl = readl(ioaddr + MTL_SAFETY_INT_STATUS);
	dma = readl(ioaddr + DMA_SAFETY_INT_STATUS);

If the drain clears MTL_ECC_INT_STATUS between those reads and the handler's
read of the detailed register, the handler logs and counts nothing. It still
does ret |= !corr based on the saved summary, so stmmac_global_err() is
called for an uncorrectable error.

Would that result in an adapter reset with no logged cause? The drain in
dwxgmac3_safety_feat_config() has the same structure.

> +
> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {

[Severity: Low]
This isn't a bug introduced by this patch, but does the dma_cap debugfs file
describe dwmac5 safety capabilities correctly?

dwmac5_safety_feat_config() treats asp 0x1 as ECC only.
stmmac_dma_cap_show() in stmmac_main.c uses the XGMAC table for every core:

	seq_printf(seq, "\tSafety Features: %s\n",
		   dwxgmac_safety_feature_desc[priv->dma_cap.asp]);

A dwmac5 device reporting asp 1 is then shown as "All Safety Features with
ECC and Parity Ports on External Application Interface".

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 7f94b92125c35..e1243bb0556b7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -899,12 +942,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,

[ ... ]

> -	/* 6. Enable Data Path Parity Protection */
> +	/* 8. Enable Data Path Parity Protection */
>  	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
>  	/* already enabled by default, explicit enable it again */
>  	value &= ~XGMAC_DPP_DISABLE;

[Severity: Low]
This isn't a runtime bug, but is the "already enabled by default" comment in
dwxgmac3_safety_feat_config() still accurate? The driver now sets
XGMAC_DPP_DISABLE before this enable path is reached, so clearing the bit
here is required.

The step comments in dwmac5_safety_feat_config() in dwmac5.c could also be
updated. The new steps 1 and 2 are followed by the old steps 1, 2, 3, 5
and 4.

The new dwmac5 comment "2. Disable FSM parity/timeout and DPP" also leaves
out the drain of MAC_DPP_FSM_INT_STATUS, which the matching XGMAC comment
mentions.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 725479c0fdc67..77468002d6e05 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
>  	stmmac_mac_set(priv, priv->ioaddr, false);
> +
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: High]
Is this disable reached in the error recovery path described in the
changelog? On an uncorrectable error with the link up, the IRQ handler clears
the carrier first:

stmmac_safety_feat_interrupt()
  stmmac_global_err()
    netif_carrier_off()

The reset then closes the device:

stmmac_reset_subtask()
  dev_close()
    __stmmac_release()
      phylink_stop()
        phylink_resolve()

phylink takes its current link state from the carrier:

drivers/net/phy/phylink.c:phylink_link_is_up() {
	return pl->netdev ? netif_carrier_ok(pl->netdev) : pl->old_link_state;
}

phylink_resolve() only acts on a change:

	if (link_state.link != cur_link_state) {

Both values are false here, so it looks like stmmac_mac_link_down() is never
called. __stmmac_release() has no other disable before stmmac_free_irq().

Can the safety IRQ keep firing between the PHY being stopped and
stmmac_free_irq()? Would an explicit
stmmac_safety_feat_configuration(priv, false) in __stmmac_release(), before
phylink_stop(), close this gap?

[Severity: Medium]
Can this call also discard a genuine fault during an ordinary link-down?

With the all-zero cfg, dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() read each ECC, parity and FSM status register
and write it back without decoding, logging or counting it:

	value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
	writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);

If an uncorrectable error latches while the link is up, and
stmmac_mac_link_down() runs before the IRQ handler does, the handler finds
nothing pending. Is it intended that the error is not reported and
stmmac_global_err() is not called in that case?

> +
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
>  
> @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  				   phy_modes(interface), speed, ERR_PTR(ret));
>  	}
>  
> +	stmmac_safety_feat_configuration(priv, true);
> +

[Severity: Medium]
Can this enable run while no safety IRQ handler is registered, if the
link comes up during an XDP program change?

stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
under rtnl_lock, but it does not stop phylink. phylink_resolve() runs
from a workqueue and does not take rtnl_lock, so nothing serializes the
two:

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq()
                              phylink_resolve()
                                stmmac_mac_link_up()
                                  stmmac_safety_feat_configuration()
                                  <- checkers and interrupts enabled
  stmmac_xdp_open()
    stmmac_request_irq()      <- latched status can fire here

The changelog describes the XDP problem as predating this series, and
that is true when the link is already up. This case is different: the
link can be down with the checkers disabled when the XDP change starts,
and the new call in stmmac_mac_link_up() then arms them in the middle of
it. stmmac_xdp_open() does not mask or drain anything before requesting
the IRQ, so this can lead to the same storm.

Disabling the safety features in stmmac_xdp_release() would not be
enough on its own, because a later link-up can enable them again before
stmmac_request_irq(). How do you want to close this? Could phylink be
stopped across the XDP release and open, or could the enable be skipped
until the safety IRQ handler is registered?

[Severity: Medium]
Can the safety features stay disabled on a working link now that
stmmac_mac_link_up() is the only place that enables them?

stmmac_xdp_open() in stmmac_main.c forces the carrier on without checking the
link state:

	stmmac_enable_all_queues(priv);
	netif_carrier_on(dev);

Consider this sequence:

  - the interface is up with no link, so the checkers are disabled
  - an XDP program is attached or detached, and stmmac_xdp_open() calls
    netif_carrier_on()
  - the cable is connected

phylink_resolve() then sees link_state.link equal to the carrier state and
skips mac_link_up(). ECC, data path parity and FSM checking would stay off
until the next real link-down/link-up cycle.

Before this patch, stmmac_hw_setup() enabled them regardless of link state.

>  	stmmac_mac_set(priv, priv->ioaddr, true);

[ ... ]

> @@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			goto clk_unblock;
>  	}
>  
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: Medium]
Is BIT(5) of XGMAC_MTL_ECC_CONTROL left out of this mask on purpose? The
new macros in dwxgmac2.h go from TSOED at BIT(4) to HDMAED at BIT(6),
and nothing here disables a checker for the DMA descriptor cache.

The driver does know about descriptor cache ECC. XGMAC_DCEIE sits right
after XGMAC_TCEIE in XGMAC_DMA_ECC_INT_ENABLE, and dwxgmac3_dma_errors[]
lists DCES, DAMS and DUES right after the TSO entries. That ordering
suggests BIT(5) could be the descriptor cache checker disable, but no
in-tree definition confirms it.

If it is, the checker stays enabled after this write, since these bits
are active-high disables. Clearing XGMAC_DMA_ECC_INT_ENABLE only masks
correctable errors, so an uncorrectable or address mismatch error in the
descriptor cache could still assert the safety IRQ before
stmmac_request_irq() or while the link is down. That is the storm this
patch is meant to prevent.

A correctable error latched while the link is down would also be left
pending when safety_feat_cfg is NULL. The enable path does not drain the
status in that case, so it could fire as soon as XGMAC_DCEIE is set.

Can you check what the databook says about BIT(5), including for XGMAC3
configurations with descriptor cache ECC? If it is a checker disable,
should it be defined and added here? If it is reserved, a short comment
in dwxgmac2.h explaining the gap would help.

[Severity: High]
Does this cover system resume? stmmac_suspend() neither frees nor disables
the safety IRQ, so stmmac_resume() calls stmmac_hw_setup() with the handler
still registered:

stmmac_resume()
  stmmac_hw_setup()
    stmmac_init_dma_engine()        <- DMA soft reset
    stmmac_core_init()
    stmmac_mtl_configuration()
    stmmac_rxp_config()
    stmmac_safety_feat_configuration(priv, false)

If power loss in suspend or the soft reset returns the checkers to their
enabled defaults, can the safety IRQ storm before this call is reached?
Whether that happens depends on the platform, and register loss was not
confirmed for a specific SoC.

If stmmac_init_dma_engine() or stmmac_rxp_config() fails, goto clk_unblock
also skips this disable while the handler stays registered.

Could the safety IRQ line be masked across suspend and resume until the
sources have been disabled and drained?

[ ... ]

> @@ -4301,14 +4316,14 @@ static int __stmmac_open(struct net_device *dev,
>  
>  	stmmac_init_coalesce(priv);
>  
> -	phylink_start(priv->phylink);
> -
> -	stmmac_vlan_restore(priv);
> -
>  	ret = stmmac_request_irq(dev);
>  	if (ret)
>  		goto irq_error;

[Severity: Medium]
Can this ordering lose RX interrupts on older cores? The MAC interrupt
handler is now live across phylink_start() and stmmac_vlan_restore(),
while NAPI and the DMA interrupts are still disabled:

__stmmac_open()
  stmmac_hw_setup()             <- MAC and DMA started, DMA IRQs off
  stmmac_request_irq()          <- stmmac_interrupt() is live
  phylink_start()               <- can sleep, may unmask the PCS IRQ
  stmmac_vlan_restore()
  stmmac_enable_all_queues()    <- NAPI enabled
  stmmac_enable_all_dma_irq()

Before this patch, only stmmac_enable_all_queues() and
netif_tx_start_all_queues() ran in that window.

Frames can already land in the RX ring at this point. In single-IRQ
mode, a PCS, LPI or shared interrupt on dev->irq makes
stmmac_interrupt() process the DMA status as well. With
DMA_INTR_ENA_RIE clear, dwmac_dma_interrupt() in dwmac_lib.c does not
report handle_rx, but it still acknowledges the RX status:

	writel((intr_status & 0x1ffff), ioaddr + DMA_STATUS);

loongson_dwmac_dma_interrupt() does the same.
sun8i_dwmac_dma_interrupt() clears EMAC_INT_STA, and
napi_schedule_prep() then fails because NAPI is still disabled.

Once that status is gone, stmmac_enable_all_dma_irq() does not raise an
interrupt for frames already in the ring. RX processing is delayed until
another frame arrives. If the ring filled up in the meantime, can RX
stall for good?

Could stmmac_vlan_restore() run before stmmac_request_irq(), and
phylink_start() after stmmac_enable_all_dma_irq()? The link still could
not come up before the safety handler is registered, and it would match
stmmac_resume(), which calls phylink_resume() last.

[Severity: Medium]
This is a pre-existing issue, but what handles safety status if a platform
describes the safety IRQ and the MAC IRQ as the same positive number?

stmmac_request_irq_single() skips the dedicated handler when they are equal:

	if (priv->sfty_irq > 0 && priv->sfty_irq != dev->irq) {

stmmac_interrupt() skips the safety check for any positive sfty_irq:

	if (priv->sfty_irq <= 0 && stmmac_safety_feat_interrupt(priv))

In that configuration it looks like nothing would acknowledge the safety
status. No in-tree device tree describes the lines this way.

>  
> +	phylink_start(priv->phylink);
> +
> +	stmmac_vlan_restore(priv);
> +
>  	stmmac_enable_all_queues(priv);
>  	netif_tx_start_all_queues(priv->dev);
>  	stmmac_enable_all_dma_irq(priv);
> @@ -4316,8 +4331,6 @@ static int __stmmac_open(struct net_device *dev,
>  	return 0;
>  
>  irq_error:
> -	phylink_stop(priv->phylink);
> -

[Severity: Medium]
Does removing this phylink_stop() leave the PHY powered up when
stmmac_request_irq() fails during an MTU change?

stmmac_change_mtu()
  __stmmac_release()
    phylink_stop()              <- suspends the PHY
  __stmmac_open()
    phylink_prepare_resume()    <- resumes the PHY
    stmmac_request_irq()        <- fails

The phylink_stop() on the irq_error path used to halt and suspend the PHY
again. Nothing in __stmmac_open() undoes phylink_prepare_resume() now, and
stmmac_change_mtu() returns without disconnecting the PHY.

The stmmac_open() caller is not affected, since its error path calls
phylink_disconnect_phy().

>  	stmmac_stop_all_dma(priv);

[Severity: High]
This is a pre-existing issue, but does a failed __stmmac_open() from
stmmac_change_mtu() leave priv->dma_conf pointing at freed rings?

__stmmac_open() copies the configuration before any step that can fail:

	memcpy(&priv->dma_conf, dma_conf, sizeof(*dma_conf));

On error, stmmac_change_mtu() frees the rings through its own copy and
returns with the interface still IFF_UP:

	free_dma_desc_resources(priv, dma_conf);
	kfree(dma_conf);

The pointers in priv->dma_conf are not cleared. Can
stmmac_rings_status_show() then dereference freed descriptor memory, given
that it only checks IFF_UP and non-NULL ring pointers?

A later close also looks like it would hang:

__stmmac_release()
  stmmac_disable_all_queues()
    napi_disable()

NAPI was already disabled by the earlier __stmmac_release() and was not
re-enabled by the failed open. Would this second napi_disable() wait forever
with rtnl_lock held?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0%40oss.qualcomm.com
