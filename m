Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766615;
	b=v0w3Fu3JUmb7nQkzKRhm0e9G7CbYz+Yp2gNyW3AFbhaKuovnthGmJcneyTp8Wk74Ujwl
	 hmBDd5XRR1WwXtbrxZyIN5yPq7pCwwFSEoyIc6bDLDAj8TsW44CkKi6ldvppuyZHsIg23
	 rj3ZXP17nJxLlxBfJ+MWjiDWxAKgbltspfNUCDPeMhmgO99obNmNWI3qHaGe3SJbdC8Vd
	 Oz79L4E7fJNMuV4ran3/ShYDKqyRny8+8LAUyQLCF2d1Ue5X4w1FaSv+k8TuyPYqmaSHx
	 CLFGvRgN5CRbcgi2oOhzvlWB1leFq3U5tSAqkQ3yNra1xElFpF27VO/CavXiiDtuHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=55PcZYeTYP2jakEvzeHfSz3bb1IwE/MJKbFGNs9aAVI=;
	b=gyhQ5d6fsVr23eEBt/I97yQNN1B5UXo6xDWBOTc2oSYTiUPHqyGlBqNr5RvHtf2ukOk+
	 LCRSWYaYX0LE2+J3GtZkOqmAnZRp8P4kFboSLNOG9uDh+BaJ8yW5ALCHGM3Bjt9kuKd5q
	 DFSxE66QP1NAl8Q0R6NWsT/mpQnj+cz48MsvxGVAfa/Fr/4KA1FznTnHk0CZqdIgi1aeS
	 S+daxhecCikrLFwxfj2CDEDA+G5OGojQPED+PYZQQvRW2+xThWJarCL1Ajpvysiz/YiYp
	 EkNDY/6G07/SZ9heDRzf/Eo/a/tTI0YKzB8vftLajP+Z/PEsVBo5eRsiF9gB5rBYMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiHPCSSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F23606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiHPCSSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E86E1F00936;
	Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766615;
	bh=55PcZYeTYP2jakEvzeHfSz3bb1IwE/MJKbFGNs9aAVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZiHPCSSOKIJkKde4w6KBcoZJFh4u7FmfeVaybV2AR3AJhJxRPrWWOflMkA50VIHCh
	 CMDfliRGwA97pidPwd6HdBwVirWNksc6zvZDimuJ6ntS486f6YBxHL3WgR4775Palj
	 haRRswS7ZEe7KFMiXzfjgyLfsZ/kTQqzxrU1CudXklVLoNdB1evpoVjQmtRvzJ/RTW
	 2kk/gxYSvK6G5KGQVQW+umRF8fuUW+PhJBj1tuufr2vCp2DxfV7L0ISB4AO+RJTqnY
	 RDVfU771nzvi7NZ7RhYlx1EZRGvjZVEjexyJVTMP5ahrvIecaW6oyQiJ4ral4epRhB
	 S+Du4mjZgHApA==
Message-ID: <sashiko-outbox-257557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the
 interface down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-3-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-3-technoboy85@gmail.com>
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
Date: Tue, 08 Dec 2026 21:50:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] e1000e: double napi_disable() deadlock in
  e1000e_pm_runtime_suspend()
- [High] e1000e: race between e1000_reset_task() and
  e1000e_pm_runtime_suspend()
- [Medium] e1000e: double napi_disable() in e1000e_pm_freeze() on
  suspended device
- [Medium] e1000e: double napi_disable() deadlock via
  e1000_set_features()
--

commit 35f757dd9b3e5ea873ed0f141f614bc01e85609c
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: disable NAPI when bringing the interface down

This commit moves napi_disable() from e1000e_close() into e1000e_down()
and adds a matching napi_enable() to e1000e_up() so NAPI is disabled
whenever the interface is brought down.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 996bd6f5fa834..4badd502f3ce6 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, boo=
l reset)
> =20
>  	e1000_irq_disable(adapter);
> =20
> -	napi_synchronize(&adapter->napi);
> +	napi_disable(&adapter->napi);
> =20
>  	timer_delete_sync(&adapter->watchdog_timer);
>  	timer_delete_sync(&adapter->phy_info_timer);

[Severity: High]
Can calling napi_disable() here deadlock when e1000e_pm_runtime_suspend()
runs on a detached device?

Unlike napi_synchronize(), a second napi_disable() without an intervening
napi_enable() spins forever in napi_disable_locked() while holding
netdev_lock().  When PCIe error recovery fails, e1000e_pm_freeze() detaches
the netdev and calls e1000e_down() while leaving IFF_UP set, and
pcie_do_recovery() then drops its runtime PM reference without thawing.

When runtime PM later suspends the device, e1000e_pm_runtime_suspend()
checks only netdev->flags & IFF_UP without checking netif_device_present()
or __E1000_DOWN, so it calls e1000e_down() again and hangs with
netdev_lock() held.  Any subsequent e1000e_close() calling
pm_runtime_get_sync() under rtnl_lock() then deadlocks the control plane.

Symmetrically, e1000e_pm_runtime_resume() also lacks a
netif_device_present() check, so pm_runtime_get_sync() in e1000e_close()
can call e1000e_up() on a detached device right before e1000e_close() skips
e1000e_down(), leaving NAPI enabled after the rings are freed.

[Severity: High]
Does moving napi_disable() into e1000e_down() introduce a deadlock when
e1000_reset_task() races with e1000e_pm_runtime_suspend()?

On link loss with queued Tx descriptors, e1000_watchdog_task() schedules
both pm_schedule_suspend() and reset_task.  e1000_reset_task() takes no
runtime PM reference and checks __E1000_DOWN before setting
__E1000_RESETTING, while e1000e_pm_runtime_suspend() takes no rtnl_lock():

CPU0 (e1000_reset_task)           CPU1 (pm_wq)
rtnl_lock()
test_bit(__E1000_DOWN) =3D=3D 0
e1000e_dump()
                                  e1000e_pm_runtime_suspend()
                                    e1000e_down()
                                      napi_disable()
e1000e_reinit_locked()
  e1000e_down()
    napi_disable()  <-- spins forever

e1000_reset_task() then hangs in napi_disable_locked() holding rtnl_lock()
and netdev_lock(), wedging the networking control plane.  If runtime
suspend instead fails and rolls back via e1000e_pm_runtime_resume() during
e1000e_reinit_locked(), the second napi_enable() hits BUG_ON().

[Severity: Medium]
Can e1000_io_error_detected() double-disable NAPI if a PCI error hits a
runtime-suspended interface?

e1000e_pm_runtime_suspend() calls e1000e_down() without detaching the
netdev, so netif_device_present() and netif_running() both remain true
while NAPI is already disabled.

Unlike PCIe AER, PowerPC EEH invokes error_detected() without first
runtime-resuming the device.  e1000e_pm_freeze() then sees a present,
running netdev without checking __E1000_DOWN and calls e1000e_down() a
second time, hanging in napi_disable_locked() under rtnl_lock().

[Severity: Medium]
Can e1000_set_features() also trigger a double napi_disable() deadlock on a
runtime-suspended interface?

On PCH2+ devices, requesting NETIF_F_RXFCS while MTU > ETH_DATA_LEN leaves
it set in dev->wanted_features but masked out of dev->features by
e1000_fix_features().  Lowering MTU back to <=3D ETH_DATA_LEN does not call
netdev_update_features(), leaving that feature change pending.

If the interface then runtime-suspends (calling e1000e_down() while
netif_running() stays true), enabling IPv4 forwarding calls
netif_disable_lro() -> netdev_update_features() -> e1000_set_features()
without taking a runtime PM reference.

Because e1000_set_features() checks only netif_running(netdev) before
calling e1000e_reinit_locked(), it invokes e1000e_down() a second time and
loops forever in napi_disable_locked() while holding rtnl_lock() and
netdev_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D2
