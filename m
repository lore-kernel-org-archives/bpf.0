Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797848;
	b=vjbh3w1oV7f3ZSC0DXoa9DO6Lrt1Yh0r2Otbswn35She5O6P4jisFHEwt89uP2Lt8whP
	 OMJdPK/s6nGJ5IpVO5f/8ferQhoSO7au0Qd4Zjkk2UEKyX9IqKg/rVyyVQggib/Bdhp7z
	 vPCk2o6OjzR+twoesjwc6sfiprgn3nOdymCoeF8IJYGdpfPn8VHCf2d3/Bu5Pcnm2NhK5
	 rjXkxEx7nCj6ao0Ew+Rg262oadNnZPprCn4Bz2tiJX4s6Bcgn0Wig39CT+Yqg0eQxxFrv
	 HS28m/tp9RashCcZVzb2V+WBzB0DpxGobLUMuBVaKa5gcpmz8j3TDVc4SKB7ZDjQSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K9YJHqW6HLAta9mv7qejl+eDqKohmYlc0Nqkoxc+e7E=;
	b=C8ArePBhHHJMSX+qjEHYZkYGzVLq662SVm0Am+oepwMqaDzotsUUXWsUtBhoUHd5VE5w
	 pLhYNt6Sz3Sj6WnQMlJFHnp9buJ9up9iNAQ5JvccJKBhvQKnooj8FcIo35e/SXd4Vx6i5
	 hD/whdc9LCBURQ5jVSVyIE36gFG4KMKLWp/bb4e8oeCBZUoDm7IcXD7AHF/gw7JsA+xAy
	 ZPP7VQ+tbonF61C/akDOFS6tcDwbho5S7u7hXL81zdaRrJk4ZvnR42EDcEOX+bYFxW9UP
	 nUszYVOg1ItOBxTNVo3kMMyPKCzP5Witf/ytAJb/r01VTnSkwV5ox4RhP1KpmdR1IIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TY9Cnc6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526F2606A337;
	Sun, 20 Dec 2026 20:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TY9Cnc6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAA8E1F000DC;
	Sun, 20 Dec 2026 20:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797847;
	bh=K9YJHqW6HLAta9mv7qejl+eDqKohmYlc0Nqkoxc+e7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TY9Cnc6dxjAiboojczYH1SnrsfijdJy0Rv1fUjGnaeJ+fYGsEDv0pqthRiF1eJTcM
	 0I/YcOkMoT2d3azClliCTXFV4hk07K3/0KRUl4sXyS6ILMiZ2QWNPwEEHuCI2QqCx0
	 UNPFJsggHuWvk68vur4MV+u5KoHmyQ8o6MQJ74rlkWt+tqRu6I8UGTs6dluhxn0og2
	 kwYIdyiWVp1PygcLmnUjLlCzgcC7wZbUd1Sho0RpEMU3oLaEnaIcXHEond57LtIANr
	 TL+3+vwmad3hBjlj9v6sta/iQLqC3WroJ9ZLKWSVN8MS0OfYcK97NG7N+tJDCqlKxW
	 kGfmdXF2AIEig==
Message-ID: <sashiko-outbox-280659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 3/3] hv_netvsc: fall back to one queue when a sub
 channel fails to open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261219201701.1672758-4-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
 <20261219201701.1672758-4-julius@bairaktaris.de>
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
Date: Sun, 20 Dec 2026 20:17:27 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] hv_netvsc: netvsc_sc_open() races with fallback teardown
  causing UAF
- [Medium] hv_netvsc: failed __netvsc_detach() in netvsc_subchan_setup()
  wedges device
- [Medium] hv_netvsc: module-unload UAF in netvsc_subchan_work() after
  reopen replaces nvdev
- [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
  when none open
- [Medium] hv_netvsc: early rndis_set_subchannel() errors race with
  netvsc_sc_open()
- [Low] hv_netvsc: duplicate subchannel offer causes double
  napi_disable() deadlock
--

commit 68011082cfe258d72a9cca1d5cf6ab460c97e6da
Author: Julius Bairaktaris <julius@bairaktaris.de>

hv_netvsc: fall back to one queue when a sub channel fails to open

This patch tracks which sub channels vmbus_open() succeeds on in
netvsc_sc_open(), disables their NAPIs in rndis_set_subchannel() if any
sub channel fails to open, and falls back to a single channel by
reopening the device when at least one sub channel opened.

Link: https://github.com/microsoft/WSL/issues/41622

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index 2e247c505d73b..0e7d2c585f012 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c

[ ... ]

> @@ -145,16 +163,8 @@ static void netvsc_subchan_work(struct work_struct *=
w)
>  	}
> =20
>  	rdev =3D nvdev->extension;
> -	if (rdev) {
> -		ret =3D rndis_set_subchannel(rdev->ndev, nvdev, NULL);
> -		if (ret =3D=3D 0) {
> -			netif_device_attach(rdev->ndev);
> -		} else {
> -			/* fallback to only primary channel */
> -			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn =3D 1;
> -		}
> -	}
> +	if (rdev)
> +		netvsc_subchan_setup(rdev->ndev, nvdev);
> =20
>  	rtnl_unlock();
>  }

[Severity: Medium]
Can module unload free hv_netvsc text while netvsc_subchan_work() is
still returning after a reopen?

When netvsc_subchan_setup() takes the reopen path, __netvsc_detach()
removes the old nvdev and netvsc_attach() replaces ndev_ctx->nvdev with a
new one (or leaves it NULL on error).  Because subchan_work runs on
system_percpu_wq, a concurrent rmmod no longer waits for it:

CPU0 (system_percpu_wq)           CPU1 (rmmod hv_netvsc)
netvsc_subchan_work()
  netvsc_subchan_setup(ndev, nv1)
    __netvsc_detach(ndev, nv1)
    netvsc_attach() -> nv2
  rtnl_unlock()
                                  netvsc_remove()
                                    rtnl_lock()
                                    cancel_work_sync(&nv2->subchan_work)
                                    rtnl_unlock()
                                  netvsc_drv_exit()
                                    netvsc_workqueue_destroy()
                                  free module text
  return from netvsc_subchan_work <-- use-after-free

netvsc_workqueue_destroy() only flushes netvsc_wq and rcu_barrier(), not
system_percpu_wq.  Queueing subchan_work on netvsc_wq (or moving the work
struct to net_device_context) would prevent unloading while it is still
running.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index ab9f13d7b6211..e246f2f03a6b6 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1042,13 +1050,27 @@ static int netvsc_attach(struct net_device *ndev,
>  	if (nvdev->num_chn > 1) {
>  		ret =3D rndis_set_subchannel(ndev, nvdev, dev_info);
> =20
> -		/* if unavailable, just proceed with one queue */
> +		/* If unavailable, proceed with one queue */
>  		if (ret) {
> +			reopen =3D netvsc_subchan_opened(nvdev);
>  			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn =3D 1;
> +			if (reopen) {
> +				rndis_filter_device_remove(hdev, nvdev);
> +
> +				one_chn =3D *dev_info;
> +				one_chn.num_chn =3D 1;
> +				nvdev =3D rndis_filter_device_add(hdev, &one_chn);
> +				if (IS_ERR(nvdev))
> +					return PTR_ERR(nvdev);
> +			}
>  		}
>  	}
> =20
> +	if (nvdev->num_chn =3D=3D 1) {
> +		netif_set_real_num_tx_queues(ndev, 1);
> +		netif_set_real_num_rx_queues(ndev, 1);
> +	}
> +

[Severity: High]
Can an in-flight netvsc_sc_open() use a freed netvsc_device when the
reopen path runs?

netvsc_sc_open() runs on vmbus_connection.handle_sub_chan_wq without
rtnl_lock() or rcu_read_lock(), and sleeps in vmbus_open().  On an
untrusted or misbehaving host (such as in a Confidential VM), an early or
unexpected sub channel offer can race with the reopen path here and in
netvsc_subchan_setup():

CPU0 (RTNL)                       CPU1 (handle_sub_chan_wq)
                                  netvsc_sc_open()
                                    nvscdev =3D rcu_dereference_raw(...)
                                    vmbus_open()  [sleeps]
netvsc_attach()
  rndis_filter_device_remove()
    vmbus_close()
    free_netvsc_device_rcu(nvdev)
  ... RCU grace period frees nvdev ...
                                    nvchan->opened =3D true  <-- use-after-=
free

vmbus_close() clears sc_creation_callback without flushing
handle_sub_chan_wq, so the worker can outlive nvdev.

In addition, if rndis_set_subchannel() returns early before wait_event()
while netvsc_sc_open() already set rxq->napi and txq->napi, and the
one-channel rndis_filter_device_add() then fails before real_num_rx_queues
and real_num_tx_queues are lowered to 1, those queue pointers remain
dangling and can be dereferenced via NETDEV_CMD_QUEUE_GET in
netdev_nl_queue_fill_one().  A racing netvsc_sc_open() can also finish
vmbus_open() after netvsc_subchan_opened() returns false, leaving an open
sub channel with a deleted NAPI.

[Severity: Medium]
Should the primary channel also be reopened when all offered sub channels
fail to open?

When NVSP_SUBCHANNEL_ALLOCATE allocates sub channels but vmbus_open()
fails for all of them (for example on a 2-vCPU guest under fragmented
memory), netvsc_subchan_opened() returns false and both netvsc_attach()
and netvsc_subchan_setup() leave the primary channel open.

vmbus_process_offer() has already bound each offered sub channel to a
target_cpu and linked it onto primary_channel->sc_list in
CHANNEL_OPEN_STATE.  Later offlining that CPU fails with -EIO in
hv_synic_cleanup() -> hv_pick_new_cpu() -> vmbus_channel_set_cpu(),
which requires CHANNEL_OPENED_STATE.  Reopening whenever the host
allocated sub channels would let vmbus_close() clean them up.

[ ... ]

> @@ -1087,6 +1109,50 @@ static int netvsc_attach(struct net_device *ndev,
>  	return ret;
>  }
> =20
> +/**
> + * netvsc_subchan_setup - open the sub channels of a device after probe
> + * @ndev: the network device
> + * @nvdev: its netvsc device
> + *
> + * Falls back to one channel if a sub channel fails to open.
> + *
> + * Context: RTNL held.
> + */
> +void netvsc_subchan_setup(struct net_device *ndev, struct netvsc_device =
*nvdev)
> +{
> +	struct netvsc_device_info *dev_info;
> +	bool reopen;
> +	int ret;
> +
> +	/* Taken before a sub channel opens: the fallback needs it */
> +	dev_info =3D netvsc_devinfo_get(nvdev);
> +	if (!dev_info) {
> +		netvsc_drop_channels(nvdev, 1);
> +		return;
> +	}
> +
> +	ret =3D rndis_set_subchannel(ndev, nvdev, NULL);
> +	if (ret =3D=3D 0) {
> +		netif_device_attach(ndev);
> +		goto out;
> +	}
> +
> +	/* fallback to only primary channel */
> +	reopen =3D netvsc_subchan_opened(nvdev);
> +	netvsc_drop_channels(nvdev, 1);
> +	if (reopen) {
> +		dev_info->num_chn =3D 1;
> +		ret =3D __netvsc_detach(ndev, nvdev);
> +		if (!ret)
> +			ret =3D netvsc_attach(ndev, dev_info);
> +		if (ret)
> +			netdev_err(ndev, "unable to set up one channel: %d\n",
> +				   ret);
> +	}
> +out:
> +	netvsc_devinfo_put(dev_info);
> +}

[Severity: Medium]
What happens to the live interface if __netvsc_detach() fails here?

Userspace can bring ndev up before netvsc_subchan_work() acquires
rtnl_lock().  In that case __netvsc_detach() strips XDP from channel 0
and calls netvsc_tx_disable(), then can return early if
rndis_filter_close() fails (for example with -ENOMEM under the same
memory pressure) or netvsc_wait_until_empty() times out.

Because __netvsc_detach() returns before netif_device_detach() and
rndis_filter_device_remove(), ndev_ctx->nvdev is left attached with
tx_disable stuck true, channel 0 XDP out of sync with ndev->xdp_prog,
and the opened VMBus sub channels still open with their NAPIs already
deleted by netvsc_drop_channels().

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index bb0fde6487f85..d9857fa708e84 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1272,6 +1272,8 @@ static void netvsc_sc_open(struct vmbus_channel *ne=
w_sc)
>  		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
>  				     NULL);
>  		napi_disable(&nvchan->napi);
> +	} else {
> +		nvchan->opened =3D true;
>  	}
> =20
>  	if (atomic_inc_return(&nvscdev->open_chn) =3D=3D

[Severity: Low]
Can a duplicate sub_channel_index offer cause a double napi_disable()
deadlock?

vmbus_process_offer() only rejects sub_channel_index =3D=3D 0 and does not
enforce uniqueness across channel->sc_list, and netvsc_sc_open() does not
check whether chan_table[chn_index] was already used.  If a duplicate
offer arrives for an already opened chn_index and its vmbus_open() fails,
netvsc_sc_open() disables nvchan->napi without clearing nvchan->opened,
so the fallback loop in rndis_set_subchannel() calls napi_disable() a
second time under rtnl_lock() and hangs in napi_disable_locked().

Extra offers passing the bounds check can also push open_chn past
num_chn, hanging the wait_event() equality check in
rndis_set_subchannel().

[ ... ]

> @@ -1331,6 +1333,30 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	wait_event(nvdev->subchan_open,
>  		   atomic_read(&nvdev->open_chn) =3D=3D nvdev->num_chn);
> =20
> +	/* Pairs with atomic_inc_return() in netvsc_sc_open() */
> +	smp_rmb();
> +
> +	/* open_chn also counts the sub channels that failed to open */
> +	for (i =3D 1; i < nvdev->num_chn; i++) {
> +		if (nvdev->chan_table[i].opened)
> +			opened++;
> +	}
> +	if (opened !=3D nvdev->num_chn - 1) {
> +		netdev_warn(ndev, "%u of %u sub channels opened, using one queue\n",
> +			    opened, nvdev->num_chn - 1);
> +		for (i =3D 1; i < nvdev->num_chn; i++) {
> +			if (!nvdev->chan_table[i].opened)
> +				continue;
> +
> +			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
> +					     NULL);
> +			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
> +					     NULL);
> +			napi_disable(&nvdev->chan_table[i].napi);
> +		}
> +		return -EIO;
> +	}
> +
>  	for (i =3D 0; i < VRSS_SEND_TAB_SIZE; i++)
>  		ndev_ctx->tx_table[i] =3D i % nvdev->num_chn;

[Severity: Medium]
Can early error returns in rndis_set_subchannel() bypass this NAPI
cleanup and leave enabled NAPIs for netvsc_drop_channels() to delete?

Because rndis_filter_device_add() registers netvsc_sc_open() before
rndis_set_subchannel() runs, a non-conforming host can deliver a sub
channel offer before rndis_set_subchannel() fails on an invalid
num_subchn or a non-success status and returns before wait_event().
netvsc_sc_open() then enables nvchan->napi and binds it with
netif_queue_set_napi(), while netvsc_attach() and netvsc_subchan_setup()
call netvsc_drop_channels(nvdev, 1) directly.

That calls __netif_napi_del() on an enabled NAPI, hitting the WARN_ON in
__netif_napi_del_locked() and leaving stale rxq->napi and txq->napi
pointers on ndev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219201701.1672=
758-1-julius@bairaktaris.de?part=3D3
