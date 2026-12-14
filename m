Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264916;
	b=JwUbVOiqOAHDDPBrAXVuNriyXH6+uA8z5/Ou/1+AN3smQTeL9y3DxmzDkvKNslxdzGE7
	 G5e7VEdU1yZ9gHrSEmTqF3hJ+H53WVG3z+xI/ZLTP8Wlw5LWOwAZdjVDxx7j5nPpbGz0k
	 2pwuBuzMj7YYSrY5wJfaU4QND3WQ5IuuWIvDQ7QmsFQnbR8Frqb8ALFkHl7cEpXqSNeHQ
	 X8S9SZWpMPtaM7VRM6oiKyY0ccgRtsNiINvq7YfUQsAFcANUDNgUqL/fBC1uyxQQq8kAN
	 W5LPeULK7yuKJ3M5ipXd0BsKGnFzgq++qUTaSLvIoryw1rdaC4mPIJ04X43fABBeTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264916;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9AplJFhwh8yvExqDsbdjFCF3+FHHiTDydjtEcWd0Ds0=;
	b=LTcBl/81RoFw289HqYqvD7F2uKMZRfQSTUXrC4ojtwOUGX2eHuRYKiNlrNDoOZ8/oBrY
	 uK5HfvtSXQTF3ODFTslxmO6mbETrSbkZIQEf0qJcXf38EFXpgOKIV1jLgNbYAFsKiyXEZ
	 ecXQqzrnTvkQ26YJ+iilDeYaJmuFfPVVEbzT3fltTVaD11Apm5KhzmbZPy1swcEli7IMG
	 tiOF387Y6qDQ1gXsbruSVw8K363PF5ZAFIyBP0lJHzBZLYflexS4cbKVgTaaA7Jd6Jorr
	 zm7/OgfB43fD5qFwHDZiuKww5LCk9KIqOdmogNGo1X0xPxGdWBj2se4J1QXG27BFe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNvybTrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86A2606A32C;
	Mon, 14 Dec 2026 16:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNvybTrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BF21F00936;
	Mon, 14 Dec 2026 16:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264916;
	bh=9AplJFhwh8yvExqDsbdjFCF3+FHHiTDydjtEcWd0Ds0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gNvybTrAX01Ju9kPxZMwoA/DV+DrGM+bp2vgSn8xC8O0fJkXetOmI55YLPrwzuU9C
	 UStqzh/IN8V5/ykE5MZROFJACnADkPDRG9TmM1aOvyrDcz/4FBKI6L4SU+zd8zThFd
	 uS4YUb2GX8F5vtdnacnJYx0KJks4xLRUdptmhR809Ln2dd71iwyu+7ImxPkG/qrl0X
	 i+HCjR3rvNDWo1Tw2VHeHOoTAi62r0HZbvMLClCWL+MFXgOrKsIWq4/ktKmzsPSRrD
	 8xThKcpCo+uYhIeYlA6Ye/ji+ohapsqvAJ2ZaOvjVDu8C8cuf6VFX9/XbVE8UlcTYl
	 /954Dt45OXnbA==
Subject:
 Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime suspending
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
Date: Mon, 14 Dec 2026 16:15:14 +0000
Message-ID: <179726491466.3136.1758559415457845252@kernel.org>
In-Reply-To: <20261210153450.1913294-2-antonio@mandelbit.com>
References: <20261210153450.1913294-2-antonio@mandelbit.com>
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

- [Low] igb: igb_rpm_retry_task() can wake an already runtime-suspended
  device

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but igc (the
  driver derived from igb) has the same runtime-suspend/RTNL ABBA…

--

igb: don't wait for RTNL when runtime suspending

When runtime suspending, __igb_shutdown() now uses rtnl_trylock() instead
of rtnl_lock(). If RTNL is already held, it returns -EBUSY and schedules
a work item that resumes and releases the device so a new suspend is
attempted. This avoids a deadlock between an RTNL holder waiting for an
in-progress suspend and the suspend waiting for RTNL.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba14..2fb9615d3bab3 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9500,7 +9503,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>  	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
>  	bool wake;
>  
> -	rtnl_lock();
> +	/* The PM core marks the device as suspending before a runtime
> +	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
> +	 * waits for the suspend to end: waiting for RTNL here would deadlock.
> +	 * Only try to take it: -EBUSY keeps the device active, and
> +	 * igb_rpm_retry_task() schedules a new suspend.
> +	 */
> +	if (!runtime) {
> +		rtnl_lock();
> +	} else if (!rtnl_trylock()) {
> +		schedule_work(&adapter->rpm_retry_task);
> +		return -EBUSY;
> +	}

[Severity: Low]
Can igb_rpm_retry_task() end up waking a device that has already been
runtime suspended again?

When rtnl_trylock() fails, __igb_shutdown() queues rpm_retry_task with
schedule_work() and returns -EBUSY, and rpm_suspend() puts the device
back to RPM_ACTIVE. If the RTNL holder is one of the paths that took a
runtime PM reference (ethtool, igb_open(), igb_close()), its
pm_runtime_put() runs igb_runtime_idle(). That arms a new suspend
via pm_schedule_suspend() 5 seconds later. The new suspend runs from
pm_wq, independently of the system workqueue the retry was queued on.

If the retry work is delayed past that point, the second suspend can
already be in RPM_SUSPENDING or RPM_SUSPENDED by the time
igb_rpm_retry_task() runs. pm_runtime_get_sync() then waits for the
suspend to complete and calls igb_runtime_resume() ->
__igb_resume(dev, true). That brings the PCI device back to D0,
reallocates the interrupt scheme and rings and resets the hardware,
only for pm_runtime_put() to schedule yet another suspend. The resume
also runs without RTNL, so it reopens the existing RTNL-less
__igb_resume() window for no reason.

The timing is unlikely, and the end result is only a spurious
wake/suspend cycle. Still, the retry seems to only need to kick the
idle check while the device is still active. Would something like
pm_runtime_barrier() followed by pm_request_idle() work here?
pm_request_idle() only queues an idle request when the device is
RPM_ACTIVE, so it would never resume an already suspended device.

[Severity: High]
This isn't a bug introduced by this patch, but does igc have the same
runtime suspend vs RTNL deadlock? Nothing in this series touches
drivers/net/ethernet/intel/igc/.

igc_runtime_suspend() calls __igc_shutdown(pdev, NULL, 1), which takes
RTNL unconditionally while the PM core has the device marked
RPM_SUSPENDING:

drivers/net/ethernet/intel/igc/igc_main.c:__igc_shutdown() {
    ...
	rtnl_lock();
	netif_device_detach(netdev);
    ...
}

Meanwhile, RTNL holders can resume the device synchronously. One example
is dev_ethtool()->__dev_ethtool():

	if (dev->dev.parent)
		pm_runtime_get_sync(dev->dev.parent);

Another is __igc_open() with resuming == false:

	if (!resuming)
		pm_runtime_get_sync(&pdev->dev);

__igc_close() does the same when suspending is false, and
ethnl_ops_begin() follows the same pattern for ethtool netlink.

Because the status is RPM_SUSPENDING, rpm_resume() waits for the suspend
to finish, and igc_runtime_suspend() waits for RTNL. Wouldn't both
threads hang with RTNL held, as in igb before this patch?

The suspend is scheduled via pm_schedule_suspend() from
igc_runtime_idle() and from the watchdog when the link is down and
runtime PM is enabled. Local users can issue the ethtool queries.

igc already has the matching resume-side handling, since __igc_resume()
only takes RTNL when !rpm. That suggests igc shares this history with igb.

Should igc get the same rtnl_trylock() handling? If not, could the commit
message say whether igc is affected?

>  	netif_device_detach(netdev);
>  
>  	if (netif_running(netdev))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
