Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003314;
	b=A021/fks0ufFplmkxBO/ZyuCLEkYVM6rLSTlTO8CXaoT1Whz026k1UBq7TZeCJMjpiDG
	 yO6bFhoG17/zDpLzadImTX+TI7v3STD1aIyTrV1zAVsksG7mMJ+kvMSygFZYa12hlwsLZ
	 7VStUIKrfkaq02qFb5UJe0iPj/qYNmxj+6iQnVkH0Of0+6/SsxRHdY9ZYYZw946aspH7P
	 6U9wN3/8Uo2XXeShU6Xn2tPg+hSQh7YpGsKC6t+RGQ2ovTV3FE0MZGD5uCke1mabJXRxM
	 V5OEOo66AZF/Yx73xIIJRpxCcVJCkfxqP9efzASx0c/JFhh0hbMDT/D2x7L5Po83YnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fs/Lm5Dz14S0Wp6HP1aPPcKpUwyXpeaQPu3193Z2Qhw=;
	b=OkWGuEKUwxKf33yUZnkYdAdX61U3DXsL8Jv7LUugGmcsR9SF1mHLsgjDbVoRBantWalY
	 jZgAD8JzifhPi0SYixulLgbWUMeUJwFPyBzBRkrLMA8iCFISobbF9d3gbOTDp3Y/brWMJ
	 HasRtDtrA6RTKnp42gG63Ra4ILWiT0x7aa5JxM+vPzA/PEN/Xwx8fIk3RFDt9V0/ik1at
	 7XwOkCEKIeZIfj77qURyOZ89Ryui0XwTejC29q80ozDHcN6vnZtPUN+l6VmztopxeDc5P
	 /HS0iG4Ob74wrIjoEhEs0e3jTKTvCRAtC3pzkVTTs5XfaaxyfeoVAW41gpZ+hhHJHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxTlFJfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A05D606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxTlFJfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5B51F01565;
	Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003313;
	bh=fs/Lm5Dz14S0Wp6HP1aPPcKpUwyXpeaQPu3193Z2Qhw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxTlFJfcN00tKjW3XlJZTvjX7KgnXMQWNvYB9XFQ0n83Ulls3ixYJGcvP3ab0bpVw
	 aA8bPRIo+iEiDnSW8kE5LPt/9XGhDIbhXx2K8w7rw/GyStJac4ANKlVX+W8DsIiF0v
	 iIvvJj2qiYy2mtMUEGCZy/gpZJ5m8sbxtAnwU7+CV+ZSxXtX7Rq+/RDX4/zFvMtl1E
	 TYSaRP7MCKeaUwxu3uCtrszT3YhK9Mt8oZva8QkuQJORXeTFpfK/eo/3wzKYy7jOaf
	 rhKiWlJU41+4n4h4mjd0uRhsHIv/JyBi+RTROj8xM7Bwmpr2m0iEpnqpDu1MJkHmH+
	 e+Q7pquOGaCKg==
Message-ID: <sashiko-outbox-263836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP
 or XSK settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-6-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-6-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 15:35:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: unchecked pm_runtime_get_sync() in igb_xdp() races with
  runtime resume
--

commit 6775289fe60ea8433c638fbb2a6296dcf3491d36
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device with pm_runtime_get_sync() for the duration
of igb_xdp(), and adds checks in igb_xdp_setup(), igb_change_mtu(), and
igb_xsk_pool_setup() to handle rings without resources after a failed
resume or while the interface is down.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 6800aea1a9beb..2907a78b97c9b 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
[ ... ]
> @@ -2943,16 +2967,30 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter =3D netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and resuming
> +	 * rebuilds them without RTNL. If resuming fails, the device stays
> +	 * detached, with rings that have no resources: igb_xdp_setup() and
> +	 * igb_xsk_pool_setup() check for that.
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> =20
>  	switch (xdp->command) {
>  	case XDP_SETUP_PROG:
> -		return igb_xdp_setup(dev, xdp);
> +		err =3D igb_xdp_setup(dev, xdp);
> +		break;
>  	case XDP_SETUP_XSK_POOL:
> -		return igb_xsk_pool_setup(adapter, xdp->xsk.pool,
> -					  xdp->xsk.queue_id);
> +		err =3D igb_xsk_pool_setup(adapter, xdp->xsk.pool,
> +					 xdp->xsk.queue_id);
> +		break;
>  	default:
> -		return -EINVAL;
> +		err =3D -EINVAL;
>  	}
> +
> +	pm_runtime_put(&adapter->pdev->dev);
> +
> +	return err;
>  }

[Severity: Medium]
Can ignoring the return value of pm_runtime_get_sync() still let
igb_xdp_setup() and igb_xsk_pool_setup() race with a concurrent
__igb_resume()?

On any resume callback error, rpm_resume() resets runtime_status back to
RPM_SUSPENDED without setting dev->power.runtime_error, and wakes waiters:

drivers/base/power/runtime.c:rpm_resume() {
    ...
	retval =3D rpm_callback(callback, dev);
	if (retval) {
		__update_runtime_status(dev, RPM_SUSPENDED);
		pm_runtime_cancel_pending(dev);
		dev_pm_enable_wake_irq_check(dev, false);
	}
    ...
}

Because the usage_count held by pm_runtime_get_sync() only blocks suspend
and not another resume, a non-RTNL caller such as writing "on" to sysfs
power/control (via pm_runtime_forbid()) can immediately re-enter
__igb_resume() while igb_xdp() proceeds under RTNL:

CPU0 (RTNL held)                  CPU1 (no RTNL)
igb_xdp()
  pm_runtime_get_sync() fails
    status -> RPM_SUSPENDED
                                  pm_runtime_forbid() -> __igb_resume()
                                    igb_init_interrupt_scheme()
                                      igb_set_interrupt_capability()
                                        num_rx_queues =3D rss_queues
  igb_xdp_setup()
    adapter->rx_ring[0]->desc  <-- NULL pointer dereference
                                      igb_alloc_q_vectors()
                                        adapter->rx_ring[i] =3D ...

The same race can dereference a NULL rx_ring in igb_xsk_pool_enable() and
igb_xsk_pool_disable(), or let igb_xsk_pool_disable() call
xsk_pool_dma_unmap() while a retrying __igb_resume() -> __igb_open()
configures the ring with that pool.

Checking the return value of pm_runtime_get_sync() to bail out on enable or
attach, and serializing failed-resume cleanup against __igb_resume() with a
driver-private lock ordered below RTNL and runtime PM, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D5
