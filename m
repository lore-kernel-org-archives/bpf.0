Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503055;
	b=x85+jNXFZeQi0YHbiw8FU8GQm/sGSSW/U8Tw0OFEF2yvEcveLWaMkMZKHCh9cxzXrmoE
	 h01jAeDaquOVRN3J/bjO6sesWDkKhIzHiV1Uft0kgrAKEpK0M2tEkJmVA8rtxQeZ/Xm2g
	 INu5J4D1Xc3whlQuo4ArtdX2LLiKvwA8C9klL98syUhsW1KtTo6xOT3Pz8vx5428o/oG8
	 /8NGuFnG1ePhdWTCOy9CtXOhmm5np0tiokFAB/tjA5NaP7gds8fjtVrfiqANUohjqqm0Y
	 dmBa4RlrYU0Nkc6UK7LVTbeEPxYbak7kMRNA+scpmmqtobIRNoZyLfzBDSEAfUZaO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tV5C/hX+HXFSEhl/CfoAtDMS3Ni8PaO9AB3pO/2i1/k=;
	b=4BZS+MnVtkvYp19xxdai6Jq7E+KU1b8/TDF4ElB+YtqNVKuVY2HoFBhecNI42Z1sToeQ
	 IDolkszL2O3cfdMSxmulECUsd25R1VGsJ6C0+GYoUE0y0p/wfdJqkn7A3Qgs/1lpt+AaL
	 HbdbVaOwXjCTnPnHNJyPusbjU2Go4nQlFnHtU9upB7Yfyr3dV6lh4B5wW3Iaqgyt4v+Il
	 FNrgjkxieLp11jfofbNe42fRB54mC75mDzirrfNemXkonVv6ei6cERRon/GLA63MJmV6Y
	 EA8fbbY+csclEhyXaM05zM4tk9FIanaM7ORTST9oOPkUgKOECoxYiw3cFEfMCK5ANNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQPUXeKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9AF606A33D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQPUXeKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239191F00936;
	Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503055;
	bh=tV5C/hX+HXFSEhl/CfoAtDMS3Ni8PaO9AB3pO/2i1/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jQPUXeKcJhV5kSrla60movY13MUJoqmBy4fA94HgVj+dQHP+/vuUc1xWjb9Irbieu
	 VQZbTVE+z/GofrPqMcdP+c91434Xj8lhw/zcyXx9yjpc+MDdvn45LxonjM79teu2wB
	 mmJAXzu2IZyZtxhRvuyGRLdp5n0GJxyF29Jp/d9NQgsUFeSvai1zoNlzH1veX4+Pim
	 ezr9CBhS2/j6fFa2mEBwKIyHNZThmtE7ljRkijnOJuVCxeGbmE61rnIdwQ9BQ5eKsp
	 UMLIyC+PhNBWlBI1GlJfCsR/1ErLKhfBBFk8LQIj6FfpCh01JIiu2MWoTcjW2TmfD9
	 v89UzpcGYnOMg==
Message-ID: <sashiko-outbox-275040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP
 or XSK settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216102346.2580138-3-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-3-antonio@mandelbit.com>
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
Date: Thu, 17 Dec 2026 10:24:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] igb: RTNL deadlock and rpm_lock inversion via
  pci_disable_sriov() on resume
- [Medium] igb: igb_xdp_setup() skips frame size check when
  num_rx_queues is 0
- [Medium] igb: system resume holds global rtnl_lock() across
  igb_reset()
--

commit ea6a1732307047ca830fa25da76f8fab39e0115b
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device during igb_xdp(), adds adapter->rpm_lock to
serialize igb_xdp() with runtime resume ring rebuilds, and moves rtnl_lock()
before igb_init_interrupt_scheme() in system resume.  It also handles failed
resumes where rings lack resources and checks unconfigured rings against
igb_rx_max_bufsz().

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index c8123f07eea47..d11bb83ff70ab 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2895,15 +2905,32 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  	bool running =3D netif_running(dev);
>  	bool need_reset;
> =20
> -	/* verify igb ring attributes are sufficient for XDP */
> -	for (i =3D 0; i < adapter->num_rx_queues; i++) {
> +	ASSERT_RTNL();
> +	lockdep_assert_held(&adapter->rpm_lock);
> +
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running =3D false;
> +
> +	/* verify igb ring attributes are sufficient for XDP when adding or
> +	 * replacing a program. Rings without resources, e.g. allocated by a
> +	 * resume while the device is down, aren't configured yet: they get
> +	 * large buffers if needed then.
> +	 */
> +	for (i =3D 0; prog && i < adapter->num_rx_queues; i++) {
>  		struct igb_ring *ring =3D adapter->rx_ring[i];
> +		unsigned int bufsz =3D ring->desc ? igb_rx_bufsz(ring) :
> +						  igb_rx_max_bufsz(adapter);
> =20
> -		if (frame_size > igb_rx_bufsz(ring)) {
> +		if (frame_size > bufsz) {
>  			NL_SET_ERR_MSG_MOD(bpf->extack,
>  					   "The RX buffer size is too small for the frame size");
>  			netdev_warn(dev, "XDP RX buffer size %d is too small for the frame si=
ze %d\n",
> -				    igb_rx_bufsz(ring), frame_size);
> +				    bufsz, frame_size);
>  			return -EINVAL;
>  		}
>  	}

[Severity: Medium]
Can igb_xdp_setup() skip the frame size check when adapter->num_rx_queues
is zero?

After a runtime resume fails before igb_init_interrupt_scheme() succeeds,
adapter->num_rx_queues stays zero.  The check just above anticipates that
state, but the loop executes zero iterations and never compares frame_size
against igb_rx_max_bufsz(adapter).

If an XDP program is attached while the device has a jumbo MTU in that
state, a later successful resume or open brings the interface up with XDP
enabled on a jumbo MTU.  Because igb_setup_srrctl() caps hardware Rx
buffers at 2048 or 3072 bytes, jumbo frames will span multiple descriptors
while igb only supports single-buffer XDP, breaking XDP filtering.

Checking frame_size against igb_rx_max_bufsz(adapter) when prog is set and
num_rx_queues is zero would close this gap.

[ ... ]

> @@ -9632,9 +9678,19 @@ static int __igb_resume(struct device *dev, bool r=
pm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
> =20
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
> +		err =3D -ENOMEM;
> +		goto unlock;
>  	}

[Severity: High]
Does holding rtnl_lock() or adapter->rpm_lock across
igb_init_interrupt_scheme() deadlock when MSI-X allocation fails with
SR-IOV enabled?

When pci_enable_msix_range() fails in igb_set_interrupt_capability() and
adapter->vf_data is set, the fallback calls pci_disable_sriov().  That
removes each VF synchronously via pci_stop_and_remove_bus_device(), which
calls igbvf_remove() -> unregister_netdev() -> rtnl_lock().

On system resume, __igb_resume() already holds rtnl_lock(), so this
self-deadlocks on rtnl_mutex.  On runtime resume, it holds rpm_lock and
acquires rtnl_lock(), inverting the RTNL -> rpm_lock order used by
igb_xdp():

CPU0                              CPU1
----                              ----
lock(rtnl_mutex)
                                  lock(&adapter->rpm_lock)
lock(&adapter->rpm_lock)
                                  lock(rtnl_mutex)

 *** DEADLOCK ***

CPU0: igb_xdp()
CPU1: __igb_resume() -> igb_init_interrupt_scheme() ->
      igb_set_interrupt_capability() -> pci_disable_sriov() ->
      ... -> igbvf_remove() -> unregister_netdev()

> =20
>  	igb_reset(adapter);

[Severity: Medium]
Should system resume avoid holding the global rtnl_lock() across
igb_reset()?

PCI devices run system resume asynchronously, so moving rtnl_lock() before
igb_reset() serializes multi-port igb cards and other NICs on the global
lock.  igb_reset() sleeps for 10 to 400+ ms per port (for example,
usleep_range() in igb_reset_hw_82575() and msleep(300) in
igb_setup_copper_link_82575()), turning parallel resets into sequential
waits on multi-port hosts.

Runtime resume still runs igb_reset() without rtnl_lock(), and
ixgbe_resume() runs ixgbe_reset() before acquiring rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102346.2580=
138-1-antonio@mandelbit.com?part=3D2
