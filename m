Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028446;
	b=RtZz13O4Be3pI0iRnH/Ah/rGNM+GVCUtAr+ejo60OcU0Nvx83Wjzol/UYEoxB7UNPMAD
	 8zKQc88CxLVqV0/qV8eobN2wnyUbtXEyg3n2iwJZlvm7Tr4dtofmJBjOXnA7S0AZ8RbKF
	 Kxk1E1uyLJcY0tDrx9L62KlpJrVK4EnKejnGwEJm85gDxXh4BqdreJU7QwfHX/WceDzRO
	 hT2CYcHgOoWsrOo7OrifzDyno8tKVOIYknKI5e68ckT6q1e7e+PdTZQUOWRfRGWwCuw9y
	 7B5eESxuqvH2a8Q9yROw7KUXovomTvTCtbVRUywNVGoPmGCmntRbSpmM84WbmABAtzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028446;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qrUZ3Je87x32GCuX5PsXO7zFMQ5ug4g15V4oyIGPv8U=;
	b=JaUzHB5ff11C6RmnCS36zjdZOYZP6Y0jSbZ3qWJPxaPHEavCEQkEqPGc+NQcgDj0ne8y
	 LDbaeiV4F9p9Oh+juFs4sOTsmQtEIJdCelDga2cDlS+vT7LZlDzdg+0T7WoKpzz4KTHJG
	 zsdHoBlINCw7AXI4Gh/6fzneIdASy7//2w5mhZG4Q0rrboRSKJxdL5DfgaldOvsH8ID6/
	 dgDMSzvbe1uj14a6/eJJYvHlcddGRqk2f9wPXoUYchimNDlY+8ZJQu+e8TOrX4tyWfp1U
	 SA37L8znQxgBHEDpGHArVdtLkV2TFaUbIeZ1yQx1QEWsc+dxnPbJxLy6jVwDub+qEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuMmuzJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E697606A333;
	Wed, 23 Dec 2026 12:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuMmuzJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28C31F000D9;
	Wed, 23 Dec 2026 12:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028446;
	bh=qrUZ3Je87x32GCuX5PsXO7zFMQ5ug4g15V4oyIGPv8U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SuMmuzJ7e3RY6om4GUt3nMaA1JHQNAixTZQXIvXXs4tIWrmB5l8RWabpWlP68JlK/
	 eKX7TY0MGxqbA/F7WGS87rZqiNo9+swd1Z7T2tP3ex7WzoBbNpbdLgEnGjC1Cs0XE+
	 St0NE4rnkLImwY6tvYpWsRx5FQJZZxDP86AcJYifpxca8jYRBlr4YdXtK9uXQLS8Vp
	 81PojPTusqBAf3Cbr5OkMY0LneEpT8+Xic+5qhYtrzivNhNM9yTqMm9Z5C/G9jQktV
	 DhEAtJcWrH2YFEQB543lwGggQ/+025fn3g1yQkbuOQJp9JUl/JXC6NOx6qmM5IUJYt
	 dkO1I3VOxWGyQ==
Subject: Re: [PATCH net v3 1/3] hv_netvsc: delete the NAPIs of the channels a
 lower count drops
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
Date: Wed, 23 Dec 2026 12:20:44 +0000
Message-ID: <179802844435.179043.724087211789140505@kernel.org>
In-Reply-To: <20261219201701.1672758-2-julius@bairaktaris.de>
References: <20261219201701.1672758-2-julius@bairaktaris.de>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A user-configured RSS indirection table can still name queues
  that do not exist after num_chn is lowered.
- [Medium] netvsc_drop_channels() lowers num_chn with WRITE_ONCE() and
  then calls __netif_napi_del() and synchronize_net().

Pre-existing issues:
- [High] This was not introduced by this patch, but it sits in
  rndis_filter_device_add(), which the patch edits: the recv-completion-…

--

hv_netvsc: delete the NAPIs of the channels a lower count drops

This patch adds netvsc_drop_channels(). It lowers num_chn, deletes the
NAPIs of the dropped channels and puts their XDP program references, and
it is now used wherever num_chn is lowered. netvsc_detach() now drops to
one channel when open_chn is below num_chn, and the RSS indirection table
is filled in rndis_set_subchannel() once the count is final.

Closes: https://lore.kernel.org/netdev/93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com/

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..2e247c505d73b 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,40 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
>  	return 0;
>  }
>  
> +/**
> + * netvsc_drop_channels - lower the channel count of a netvsc device
> + * @nvdev: the netvsc device
> + * @num_chn: the new channel count, at most @nvdev->num_chn
> + *
> + * Deletes the NAPIs of the dropped channels, which must not be enabled, and
> + * puts their XDP program references.
> + *
> + * Context: RTNL held.
> + */
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
> +{
> +	u32 i, old_num_chn = nvdev->num_chn;
> +	struct bpf_prog *prog;
> +
> +	if (num_chn >= old_num_chn)
> +		return;
> +
> +	/* netvsc_sc_open() checks the channel index against it */
> +	WRITE_ONCE(nvdev->num_chn, num_chn);
> +
> +	for (i = num_chn; i < old_num_chn; i++) {
> +		prog = rtnl_dereference(nvdev->chan_table[i].bpf_prog);
> +		if (prog) {
> +			RCU_INIT_POINTER(nvdev->chan_table[i].bpf_prog, NULL);
> +			bpf_prog_put(prog);
> +		}
> +
> +		__netif_napi_del(&nvdev->chan_table[i].napi);
> +	}
> +
> +	synchronize_net();
> +}

[Severity: Medium]
Does anything here exclude a netvsc_sc_open() that is still running, or
has already finished, on one of the channels being dropped?

netvsc_sc_open() is the sc_creation_callback. vmbus_add_channel_work()
calls it without RTNL and outside any RCU read-side section, and it can
sleep. It checks num_chn once and then enables the NAPI:

    if (!nvscdev || chn_index >= READ_ONCE(nvscdev->num_chn))
        return;
    ...
    napi_enable(&nvchan->napi);
    netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
                         &nvchan->napi);
    ...
    ret = vmbus_open(new_sc, ...);

synchronize_net() does not wait for that code. Nothing enforces the
"must not be enabled" rule from the kerneldoc either.

The host picks sub_channel_index, and it decides when to send offers
relative to the NVSP_MSG5 completion. Say it offers index j and then
completes with one of these:

  - num_subchannels < j
  - a failure status
  - a count above the request (the -EINVAL branch)

NAPI j may then already be enabled, or about to be. Next,
rndis_set_subchannel() or the fallbacks in netvsc_subchan_work() and
netvsc_attach() call __netif_napi_del() on an enabled NAPI. That hits the
WARN_ON(!test_bit(NAPI_STATE_SCHED, ...)) in __netif_napi_del_locked(). If
the offer is still in flight, napi_enable() runs on a NAPI that has
already been deleted.

Later, netvsc_device_remove() only disables NAPIs below the lowered count:

    for (i = 0; i < net_device->num_chn; i++) {
        ...
            napi_disable(&net_device->chan_table[i].napi);

So NAPI j is never disabled, and its queue's napi pointer is never
cleared. After vmbus_close() of the primary and free_netvsc_device_rcu(),
a still-scheduled NAPI or the netdev queue napi back-pointer could point
into the freed netvsc_device. Is that reachable?

The stray offer also increments open_chn, which can then go past the
lowered num_chn. wait_event(open_chn == num_chn) would then block forever
under RTNL. That part predates this patch.

The problem is still there at the end of the series. The later patch
"fall back to one queue when a sub channel fails to open" disables the
opened NAPIs only on its new partial-open -EIO path. The status-failure
-EIO and -EINVAL returns still leave opened sub-channel NAPIs enabled,
and netvsc_drop_channels(nvdev, 1) then deletes them.

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index 9622513275069..dc0ec780b068c 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -1318,12 +1320,12 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	}
>  
>  	/* Check that number of allocated sub channel is within the expected range */
> -	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
> +	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
> +	if (num_subchn > nvdev->num_chn - 1) {
>  		netdev_err(ndev, "invalid number of allocated sub channel\n");
>  		return -EINVAL;
>  	}
> -	nvdev->num_chn = 1 +
> -		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
> +	netvsc_drop_channels(nvdev, 1 + num_subchn);
>  
>  	/* wait for all sub channels to open */
>  	wait_event(nvdev->subchan_open,
> @@ -1332,6 +1334,12 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
>  		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
>  
> +	if (!netif_is_rxfh_configured(ndev)) {
> +		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
> +			ndev_ctx->rx_table[i] =
> +				ethtool_rxfh_indir_default(i, nvdev->num_chn);
> +	}
> +

[Severity: Medium]
After num_chn is lowered, can a user-configured indirection table still
point at queues that do not exist?

The refill only runs when !netif_is_rxfh_configured(ndev).
netvsc_probe() registers the netdev and schedules subchan_work, and
netvsc_subchan_work() only uses rtnl_trylock(). So ethtool -X can run
first, while nvdev->num_chn is still the requested count.
netvsc_set_rxfh() checks entries against that count:

    if (rxfh->indir[i] >= ndev->num_chn)
        return -EINVAL;

It then sends the table to the host through rndis_filter_set_rss_param().

Suppose subchan_work then runs and the host grants fewer sub channels.
netvsc_drop_channels(nvdev, 1 + num_subchn) lowers num_chn and the refill
is skipped. rndis_filter_set_rss_param() then sends the host the table
again, with entries >= num_chn.

If setup fails instead, the fallback in netvsc_subchan_work() does:

    netvsc_drop_channels(nvdev, 1);
    nvdev->max_chn = 1;

This does not touch rx_table or reprogram RSS. The host keeps a table
that points at sub channels that were never allocated.

The ethtool core normally refuses to lower the channel count below the
largest configured indirection entry, but this host-driven lowering skips
that check. Should ethtool_rxfh_indir_lost() be called here when num_chn
drops below a configured entry?

As it stands, get_rxfh can report queue indices >= num_chn, and later
ethtool -L checks run against the stale table. The commit message says
the table "keeps entries for queues that do not exist", but this case is
not covered.

It is also still open after the later patch in the series, "fall back to
one queue when a sub channel fails to open". That patch's no-reopen
fallback does not touch rx_table either.

>  	/* ignore failures from setting rss parameters, still have channels */
>  	if (dev_info)
>  		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
> @@ -1570,12 +1578,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
>  	/* We will use the given number of channels if available. */
>  	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
>  
> -	if (!netif_is_rxfh_configured(net)) {
> -		for (i = 0; i < ndc->rx_table_sz; i++)
> -			ndc->rx_table[i] = ethtool_rxfh_indir_default(
> -						i, net_device->num_chn);
> -	}
> -
>  	atomic_set(&net_device->open_chn, 1);
>  	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
>  

[Severity: High]
This isn't a bug introduced by this patch, but since the patch touches
rndis_filter_device_add(): does the recv completion ring error path free
the per-channel rings twice?

rndis_filter_device_add() {
    ...
	for (i = 1; i < net_device->num_chn; i++) {
		ret = netvsc_alloc_recv_comp_ring(net_device, i);
		if (ret) {
			while (--i != 0)
				vfree(net_device->chan_table[i].mrc.slots);
			goto out;
		}
	}
    ...
}

The pointers are not cleared, and out: returns the still-live net_device
with num_chn = 1. When that device is torn down later,
__free_netvsc_device() does:

	for (i = 0; i < VRSS_CHANNEL_MAX; i++) {
		...
		vfree(nvdev->chan_table[i].mrc.slots);
	}

so chan_table[1..i-1].mrc.slots are vfree()d a second time. If the vmap
area has been reused by then, this frees another user's allocation.
Otherwise it triggers the "Trying to vfree() nonexistent vm area" warning.

The error path dates back to commit 7426b1a51803 ("netvsc: optimize
receive completions"). Would it be enough to set mrc.slots to NULL after
each vfree() in the error loop, or to leave the freeing to
__free_netvsc_device()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219201701.1672758-1-julius%40bairaktaris.de
