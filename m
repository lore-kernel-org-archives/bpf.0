Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028448;
	b=KJdmHhuGtlYrD4o5xFhrA6SigNm+ZlMPKS4pZc6EHD2eLHuERePQRecBMUxgidBs4W2E
	 tWsl+rHHdp1/JxE9RvoSBHkaQQpWtHAbdg/Srw51m+8poLbau27fLoV4LLqJHQY1iqah9
	 ye5TbtTWl2TR8tT1XpqEccZihPwfR86GMXfDBa9IgQ82tXk5krWZC5GyJdcCrV8zqxAER
	 1sJ2Bb6SAZC+JRHQMLJwOYzHjU0b6lAl2vbwgRCp9tnI597QZLr0ARBskaMFrYDabjFUq
	 SqJ4W4k717adxJoFx3Hi9UoL/tVxuSuHM+hsMrY/vorC7nF2B5aTFuUlSHFYOnzZo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028448;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OUVsGI0+PjTUs4pJyg0d+O9sALihYfN0VK3lZA/HIXc=;
	b=RmwFXvXKVV3YuAMdo4U8j2lTqulDHXp+KyxQYREb5HkH+ox6XV+B4I6PY1vrpDJhczU0
	 atYwrzEH3g1WpsDIcuQqlqAus2VUneqeSlq74XwMYCZ1TwopOdCPmGORXZoerTNNtOUrg
	 m6r62nRwquWGpaM/WQamFIUh2PqGEOfrFsUDtI01OCpMNlqYlVsmCyAjq9MbuVTX8n/UW
	 3vcX1nMDyzHSguE0gjA24vp2g9NgwkduAyrVO9/gbZOYUqKqhOsrhcJGMAannAxE740MJ
	 bRDMZ7J1WrIX4BszfV5xwSLVdbiFcn0lZS/wKsyFdaJvKhTVhyFYfIuup27ZCQxOG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVtKWr3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AB2606A31F;
	Wed, 23 Dec 2026 12:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVtKWr3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CEA1F000D9;
	Wed, 23 Dec 2026 12:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028448;
	bh=OUVsGI0+PjTUs4pJyg0d+O9sALihYfN0VK3lZA/HIXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hVtKWr3L77UoULS4jFDIOvd0PvbnmO2D2dSgt7ObWtSPJZLCsBVNPwiRTUNY8a8ta
	 i4EuVq1qV/ohh+UfsbtJzINhEjcatrtdbZboqXR9Gu8dTREXFgTM14VtdTnfSj5y5P
	 74BamyarmIXrXdF9WHeICvYfQhO2bDLTbSutgxyFlKDOGkZYamKqLIqz3Q9+i4MCxy
	 JHaL5UuohmUYTauV1TsYmyJm4TSNGTR6mUfrdbI4+WStzAfBgafwFZuD3xPOvss9vi
	 Cz81WCZWIW/7EsyrLuAo+0dU/vkN8YohR3wxMBS5DHWNo/Dl2eCvG0vcgGuLgL2smZ
	 rUsBKBOL7VEAQ==
Subject: Re: [PATCH net v3 3/3] hv_netvsc: fall back to one queue when a sub
 channel fails to open
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, bpf@vger.kernel.org, gargaditya@linux.microsoft.com,
 mhklinux@outlook.com, mikelley@microsoft.com, sashal@kernel.org,
 sashiko-reviews@lists.linux.dev, ernis@linux.microsoft.com,
 stephen@networkplumber.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:20:46 +0000
Message-ID: <179802844633.179043.14887204899608365331@kernel.org>
In-Reply-To: <20261219201701.1672758-4-julius@bairaktaris.de>
References: <20261219201701.1672758-4-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new fallback in netvsc_attach() and netvsc_subchan_setup()
  runs on every non-zero return from rndis_set_subchannel().
- [Medium] In the new reopen branch of netvsc_subchan_setup(),
  __netvsc_detach() (netvsc_drv.c:1145) runs on a device that may be up.
- [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
  when none open

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the hang the
  commit message describes for netvsc_close() is still reachable through…

--

hv_netvsc: fall back to one queue when a sub channel fails to open

This commit records in netvsc_sc_open() which sub channels opened. It
falls back to one queue unless all of them did. When at least one sub
channel opened, netvsc_attach() and the new netvsc_subchan_setup() set
the device up again with a single channel; otherwise they only drop to
one channel.

Link: https://github.com/microsoft/WSL/issues/41622

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index ab9f13d7b6211..e246f2f03a6b6 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1025,14 +1013,34 @@ static int netvsc_detach(struct net_device *ndev,
>  	return 0;
>  }
>  
> +static int netvsc_detach(struct net_device *ndev,
> +			 struct netvsc_device *nvdev)
> +{
> +	/* Don't try continuing to try and setup sub channels */
> +	cancel_work_sync(&nvdev->subchan_work);
> +
> +	/*
> +	 * cancel_work_sync() also returns false when the work was running and
> +	 * its requeue after a failed rtnl_trylock() was dropped. Setting up the
> +	 * sub channels leaves open_chn >= num_chn, so a lower open_chn means
> +	 * that never happened.
> +	 */
> +	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn)
> +		netvsc_drop_channels(nvdev, 1);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. The
commit message names netvsc_close() as a hang site, but the
open_chn < num_chn guard exists only in netvsc_detach(). Can
netvsc_close() still hang the same way?

After netvsc_probe() schedules subchan_work and drops RTNL,
nvdev->num_chn holds the requested count (> 1). By then
rndis_filter_device_add() has called netif_napi_add() for channels
1..num_chn-1. Those NAPIs have NAPI_STATE_SCHED set and are never
enabled.

netvsc_device_add() points every chan_table[i].channel at the primary
channel. So this skip in netvsc_wait_until_empty() never applies to
those slots:

	if (!chn)
		continue;

netvsc_subchan_work() only uses rtnl_trylock(). If userspace opens and
then closes the device before the work gets RTNL:

netvsc_close()
  netvsc_wait_until_empty()
    napi_synchronize(&nvdev->chan_table[1].napi)

Would this loop forever with RTNL held? That would also keep
subchan_work from ever taking RTNL.

> +
> +	return __netvsc_detach(ndev, nvdev);
> +}
> +

[ ... ]

> @@ -1042,13 +1050,27 @@ static int netvsc_attach(struct net_device *ndev,
>  	if (nvdev->num_chn > 1) {
>  		ret = rndis_set_subchannel(ndev, nvdev, dev_info);
>  
> -		/* if unavailable, just proceed with one queue */
> +		/* If unavailable, proceed with one queue */
>  		if (ret) {
> +			reopen = netvsc_subchan_opened(nvdev);
>  			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn = 1;
> +			if (reopen) {
> +				rndis_filter_device_remove(hdev, nvdev);

[Severity: Medium]
What happens to the sub channels the host offered when none of them
opened?

When rndis_set_subchannel() returns -EIO after wait_event() with
opened == 0, NVSP_SUBCHANNEL_ALLOCATE has already succeeded with
num_subchn >= 1. The host has offered those sub channels.
vmbus_process_offer() bound a target_cpu for each one and linked it on
primary_channel->sc_list. vmbus_add_channel_work() then left it in
CHANNEL_OPEN_STATE after vmbus_open() failed in netvsc_sc_open().

With reopen == false, netvsc_attach() and netvsc_subchan_setup() only
call netvsc_drop_channels(nvdev, 1) and keep the primary channel open.
As the commit message says, sub channels only go away when
vmbus_close() closes the primary. So these offers stay on sc_list for
as long as the device stays attached.

Offlining a CPU that one of them targets then fails:

hv_synic_cleanup()
  hv_pick_new_cpu(sc)            /* sc->target_cpu == cpu */
    vmbus_channel_set_cpu()
      /* sc->state != CHANNEL_OPENED_STATE */
      return -EIO

CPU hot-unplug is refused until the NIC is detached some other way.
This is the same fragmented-memory case the patch is fixing. On a
2-vCPU guest num_subchn is 1, so a single failed ring buffer
allocation is enough to get here.

The leftover offers predate this patch. However, the new branch that
only drops to one channel when none opened is now where this state is
chosen. The post-wait_event() -EIO path always has at least one
offered sub channel, because opened == num_chn - 1 holds trivially
when num_subchn is 0.

Should the reopen decision be keyed on whether the host offered any
sub channels, rather than on whether one opened? Or is there a way to
hand the unopened offers back to the host without closing the
primary channel?

[Severity: High]
Is the opened snapshot reliable on every error return from
rndis_set_subchannel()?

The opened flags are final, and the new loop that disables opened
NAPIs runs, only after wait_event(). But rndis_set_subchannel() can
also return earlier, after NVSP_SUBCHANNEL_ALLOCATE has been sent:

drivers/net/hyperv/rndis_filter.c:rndis_set_subchannel() {
    ...
	wait_for_completion(&nvdev->channel_init_wait);
	if (init_packet->msg.v5_msg.subchn_comp.status != NVSP_STAT_SUCCESS) {
		netdev_err(ndev, "sub channel request failed\n");
		return -EIO;
	}
    ...
	if (num_subchn > nvdev->num_chn - 1) {
		netdev_err(ndev, "invalid number of allocated sub channel\n");
		return -EINVAL;
	}
    ...
}

On those exits the sc_create callback is still registered, and num_chn
still holds the requested count. netvsc_sc_open() runs from the vmbus
sub channel workqueue without RTNL. It can pass its READ_ONCE(num_chn)
check and be anywhere between napi_enable() and setting opened:

CPU1 (netvsc_sc_open)          CPU2 (netvsc_attach, RTNL held)
napi_enable(&nvchan->napi)
vmbus_open(...)
                               rndis_set_subchannel() returns -EINVAL
                               reopen = netvsc_subchan_opened(nvdev)
                                 /* false */
                               netvsc_drop_channels(nvdev, 1)
                                 __netif_napi_del(<enabled napi>)
nvchan->opened = true

With reopen == false, can __netif_napi_del() hit the
WARN_ON(!test_bit(NAPI_STATE_SCHED, ...)) in __netif_napi_del_locked()?

The sub channel would then stay VMBus-open with netvsc_channel_cb and
an enabled NAPI, while num_chn is 1. netvsc_device_remove() only
disables NAPIs for i < num_chn before vmbus_close() frees the sub
channel rings. Could that NAPI then poll freed rings and the freed
netvsc_device that embeds it?

With reopen == true, rndis_filter_device_remove() runs right away. The
NAPIs of the opened sub channels were never disabled, because the
disable loop exists only on the post-wait_event() -EIO path. Doesn't
that tear down the rings under enabled NAPIs in the same way?

netvsc_subchan_setup() has the same snapshot followed by
netvsc_drop_channels().

The early exits and their race with netvsc_sc_open() predate this
patch. The new reopen decision, though, assumes the opened flags are
final, and that only holds after wait_event(). The kernel-doc of
netvsc_subchan_opened() makes the same assumption.

Reaching this needs a host that answers NVSP_SUBCHANNEL_ALLOCATE with a
failure status or too many sub channels. That is the untrusted-host
case the -EINVAL check is there for.

[ ... ]

> @@ -1087,6 +1109,50 @@ static int netvsc_attach(struct net_device *ndev,
>  	return ret;
>  }
>  

[ ... ]

> +void netvsc_subchan_setup(struct net_device *ndev, struct netvsc_device *nvdev)
> +{

[ ... ]

> +	/* fallback to only primary channel */
> +	reopen = netvsc_subchan_opened(nvdev);
> +	netvsc_drop_channels(nvdev, 1);
> +	if (reopen) {
> +		dev_info->num_chn = 1;
> +		ret = __netvsc_detach(ndev, nvdev);
> +		if (!ret)
> +			ret = netvsc_attach(ndev, dev_info);
> +		if (ret)
> +			netdev_err(ndev, "unable to set up one channel: %d\n",
> +				   ret);

[Severity: Medium]
What state is the device left in if __netvsc_detach() fails here?

On a running device, __netvsc_detach() does:

	netvsc_tx_disable(nvdev, ndev);

	ret = rndis_filter_close(nvdev);
	if (ret) {
		...
		return ret;
	}

	ret = netvsc_wait_until_empty(nvdev);
	if (ret) {
		...
		return ret;
	}

If rndis_filter_close() fails, or netvsc_wait_until_empty() times out
after RETRY_MAX retries, it returns before netif_device_detach() and
rndis_filter_device_remove(). netvsc_subchan_setup() then only logs
"unable to set up one channel".

The interface stays up with carrier on, but tx_disable is set, so
netvsc_send_tx_complete() won't wake the queues. The host RNDIS filter
may already be cleared as well. The opened sub channels stay
VMBus-open.

This runs from a work item, so no caller gets the error back. TX and
the filter stay that way until someone toggles the link by hand.

The commit message covers a failed re-add in netvsc_attach(), but not a
failure in __netvsc_detach(). Is this outcome intended?

> +	}
> +out:
> +	netvsc_devinfo_put(dev_info);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219201701.1672758-1-julius%40bairaktaris.de
