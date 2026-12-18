Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608975;
	b=FcTiJr0COGvQbhURfYIO3oP9ktgNqxivwsFhTIfMA4WGqO/hH/MZbUPFMN3nHg0d/2L4
	 oejuBWImcQUx1P9nyHfgy9K+jzUf9L3j5KOQQJhQ3qfkpYKYeJ2pi67rTtpRuca4/xG61
	 G2pcXZSDbZ5cVLhfdDOC+FzsrbHnUnqUeAtneJAVDTiKFfPoY0BnA+6JHdZsYc/xVr0Wh
	 weqy7W47zcFss9eGPpY6tHpwl2VUWQtsJcPlXnTk8xnBLQWdZZxL3kt3GByzyS+qoX3Iv
	 bBZtHsJe5FAk9FQyANdtmH1Uwzk+W+PUnMMlDVVR+WtbiRoZyYkGNx1mrpyebLQjOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r2kflQiTJ/26+LjJGRVUFWc2Q6FM9A+OYeSnjCe07aI=;
	b=KN1TdfgIQ0PPJz8zncs4sRRfQMXI2B88oHs3i48Fw2OO0nUMWGaj7gQEuuusWySSJHOY
	 244n4OMsq/bkjEq0vhdAlkFISqP3iWHFiHxqztJX4ohBF4Yg5RC+gMgo5Kb+smlqQLH3g
	 hrRK8q/hwJa2wmiQ+fpbrcXfRzvPwBzyEHGRSZdKX1Ipy2haa8GOaL6izFz+IEWP8xauc
	 S+XaVwQDqjq7YsieN7D702M2I+1ttSfV791uy8e/OMxLjmQcGbdaerqfLl3nvpEKxFjGT
	 g5eRLPV0DC1pqFpmgRjADxhfPtcvBOpunkEAEtClNXETSLsX1pD045BrO4IbzkWocDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlRfKJ+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9944606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlRfKJ+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0841F000DB;
	Fri, 18 Dec 2026 15:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608975;
	bh=r2kflQiTJ/26+LjJGRVUFWc2Q6FM9A+OYeSnjCe07aI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PlRfKJ+9VWxycF7GlISBNEVV8sFHZ27SdPwVdo+8OQ4Ec77xciEjCyyx9XWyPyel0
	 fKtNbWozufgGycoJlGaGnTmXTFdH9r24bqAT+za/yzkcg2xamaSGJ8GH7BkRhMZNRL
	 gpk5d9aXYx1VS01B3bxQr9ulRzs34NLoFuCIvIF2ChgBJHN63YT5VVY8WTCtzs5Mth
	 te6A5/+ne1nrMqQK84j9I0I5QSxB3s/oYXGQyEbNc6Xvwee2QnY+ixY1NxE7mRkWPY
	 L3KC1/bfIj4NJ3JWSMea5DW2wR6iNjLPHK0BjYautubUo3v+/fmyI01jMUIR9Yp6wU
	 9D2DKmM8XTGfw==
Message-ID: <sashiko-outbox-278092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP
 or XSK settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217154909.2455384-2-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-2-antonio@mandelbit.com>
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
Date: Fri, 18 Dec 2026 15:49:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] igb: ABBA lock inversion between rpm_lock and RTNL via
  pci_disable_sriov()
- [High] igb: ABBA deadlock between pm_runtime_get_sync() in igb_xdp()
  and suspend
--

commit 0444d8eee32154c0166937a27ee935bbb582fccd
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device during igb_xdp(), adds adapter->rpm_lock to
serialize XDP/XSK setup with runtime resume ring rebuilds, and guards XDP
and XSK setup paths against rings left unconfigured or without resources
after a failed resume.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 131df3e09ba14..5aefc605a464a 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2941,16 +2975,32 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter =3D netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and a runtime
> +	 * resume rebuilds them holding rpm_lock. If resuming fails, the device
> +	 * stays detached, with rings that have no resources: igb_xdp_setup()
> +	 * and igb_xsk_pool_setup() check for that.
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	mutex_lock(&adapter->rpm_lock);

[Severity: High]
Can calling pm_runtime_get_sync() here deadlock with igb_runtime_suspend()
over rtnl_mutex?

igb_xdp() holds rtnl_mutex.  If an idle runtime suspend starts concurrently
on a link-down interface, igb_runtime_suspend() enters __igb_shutdown()
with RPM_SUSPENDING set and blocks on rtnl_lock(), while rpm_resume()
sleeps in TASK_UNINTERRUPTIBLE waiting for the suspend to finish:

CPU0                              CPU1
----                              ----
rtnl_lock()
                                  runtime_status =3D RPM_SUSPENDING
igb_xdp()
  pm_runtime_get_sync()
    rpm_resume()                  igb_runtime_suspend()
      /* waits for suspend */       __igb_shutdown()
                                      rtnl_lock()

 *** DEADLOCK ***

CPU0: ndo_bpf() -> igb_xdp() -> pm_runtime_get_sync() -> rpm_resume()
CPU1: igb_runtime_suspend() -> __igb_shutdown() -> rtnl_lock()

While __igb_shutdown() taking RTNL predates this patch for paths like
ethtool, XDP_SETUP_XSK_POOL (including deferred AF_XDP socket release via
xp_release_deferred()) and non-resetting XDP_SETUP_PROG calls never called
pm_runtime_get_sync() before.

This exposes those paths to a permanent ABBA deadlock on global rtnl_mutex,
wedging all network control-plane operations.

[ ... ]

> @@ -9618,9 +9662,17 @@ static int __igb_resume(struct device *dev, bool r=
pm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
> =20
> +	/* Don't let igb_xdp() see the rings being rebuilt. A runtime resume
> +	 * can't take RTNL, as RTNL holders resume the device synchronously:
> +	 * it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {
>  		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
> -		return -ENOMEM;
> +		err =3D -ENOMEM;
> +		goto unlock;
>  	}

[Severity: High]
Can holding adapter->rpm_lock across igb_init_interrupt_scheme() invert the
RTNL -> rpm_lock ordering when SR-IOV is enabled?

igb_xdp() takes adapter->rpm_lock under rtnl_mutex.  During a runtime
resume, if pci_enable_msix_range() fails in igb_set_interrupt_capability()
(deterministically on a resume retry after a prior __igb_open() failure
leaves pdev->msix_enabled set), the MSI fallback calls pci_disable_sriov().

With adapter->rpm_lock held, pci_disable_sriov() synchronously removes the
VFs, unbinding igbvf and calling unregister_netdev() -> rtnl_lock():

CPU0                              CPU1
----                              ----
lock(&rtnl_mutex)
                                  lock(&adapter->rpm_lock)
lock(&adapter->rpm_lock)
                                  lock(&rtnl_mutex)

 *** DEADLOCK ***

CPU0: igb_xdp() -> mutex_lock(&adapter->rpm_lock)
CPU1: __igb_resume() -> igb_init_interrupt_scheme() ->
      igb_set_interrupt_capability() -> pci_disable_sriov() -> ... ->
      igbvf_remove() -> unregister_netdev() -> rtnl_lock()

This triggers a lockdep circular locking warning and causes an ABBA
deadlock on global rtnl_mutex if a failed pm_runtime_get_sync() in
igb_xdp() blocks on adapter->rpm_lock while a concurrent runtime resume
retry hits the MSI-X fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154909.2455=
384-1-antonio@mandelbit.com?part=3D1
