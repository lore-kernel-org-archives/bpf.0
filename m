Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797847;
	b=BKmSaDs+utlE5KbKcUzVFQX7oSKOJSCzjjELdfg2CraRi8gBQujv8ZURgTmGc2WcBajq
	 +RHnrpSNMOUvnL16VVhg76kSRTB/UkgJV8+i15ttMa5qfUhmIj9Lm9oRYZ6+BAst/GA2k
	 Cj+0h3bq4rnSKLWmCRAJtRpV9QmQJBTl1RnTnvlxbNuwgbOXK45wPdbmEJCenFUFN/puZ
	 YpTTqM+jSRBQ5evpIMtBN7gBiE2b0s66CNZ/Fo7EZF+uWo94P0ke2awfQB3AL140OETH6
	 WNo2VNZ5Q2bCje15XXkHIA6qfw+uO2Eb0ZlFfRjO5yhOcTPjmyc2sbI9T/Nd1Lwjofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TWrJErnd6FJtE1MSajdlRMy1IuI8l9AQ0Y7KxQ9sH5M=;
	b=ukHKir0rk40OYavgZPFPkSL7GdarXV+3KY3WfLhj2AUG+LbFmYiv2DeZdxBYLRzJ4Im3
	 Naxkq6hZDRokYrs3OfUIvOzm0uhJHQqP+/rL/MP7SjxY/n2Hzgocq0mggO6yD2ReFEA92
	 S2NChycqH6rYyX4rHy+izNn2kGj1SKRKzLWjHVxYH+stadLETuBzVJpDxwi41Hv/0b6Qz
	 VQxb5E6WGHS4+od9+zelVbqVN/QEUpeR4zr7eC3804Uc4zN4Ct8x4Yum+vUGy5c2WMbJ9
	 t8lP92yJQ5iXwCwqN7SJTWEqpgnUoloqzNUaiG2akO4kE/R+jhSQqipAVRTXkpsWr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlHByOh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD51606A31A;
	Sun, 20 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlHByOh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381D61F000DB;
	Sun, 20 Dec 2026 20:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797847;
	bh=TWrJErnd6FJtE1MSajdlRMy1IuI8l9AQ0Y7KxQ9sH5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlHByOh522OZN7yRjiUuFThKHt5cDY2/4Ldsk5j+aLirY3v4LSXbmDm6agHf06iDn
	 QpyvOY6hWGAQLzwWsLsrgn5oiBwluAmyez9m5ncLPTj6o4HjmgTsw8MCiBYRwhHv2i
	 AhiNjptLrsLuvKxIwIzQJBWJwFV1YWf4AZxzeUDQcZuJobWYufWU9w8G5xbPBjeOrp
	 L4q+8HywYkUiM3En8UaZq2sazFgTydsRiZSOcWJFFOjgDUzweTi6PsgdG9H1eG61iE
	 TbVAnm4V/fzoEQYI+H5pqH4wVuc91L0I0LMhdl7hKFj7IEe2jAarusPRVTC7qQa4Wl
	 gpttpqeKo8PPA==
Message-ID: <sashiko-outbox-280657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 1/3] hv_netvsc: delete the NAPIs of the channels
 a lower count drops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261219201701.1672758-2-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
 <20261219201701.1672758-2-julius@bairaktaris.de>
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
Date: Sun, 20 Dec 2026 20:17:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hv_netvsc: netvsc_drop_channels() races with lockless
  netvsc_sc_open()
--

commit 9a1592fe7406e83eb517d65b37733e3b73ebb2da
Author: Julius Bairaktaris <julius@bairaktaris.de>

hv_netvsc: delete the NAPIs of the channels a lower count drops

This patch adds netvsc_drop_channels() to lower nvdev->num_chn, delete
the NAPIs for dropped channels, and put their XDP program references, and
defers populating the RSS indirection table until rndis_set_subchannel()
has the final channel count.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..2e247c505d73b 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,40 @@ int netvsc_switch_datapath(struct net_device *ndev, bo=
ol vf)
>  	return 0;
>  }
> =20
> +/**
> + * netvsc_drop_channels - lower the channel count of a netvsc device
> + * @nvdev: the netvsc device
> + * @num_chn: the new channel count, at most @nvdev->num_chn
> + *
> + * Deletes the NAPIs of the dropped channels, which must not be enabled,=
 and
> + * puts their XDP program references.
> + *
> + * Context: RTNL held.
> + */
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
> +{
> +	u32 i, old_num_chn =3D nvdev->num_chn;
> +	struct bpf_prog *prog;
> +
> +	if (num_chn >=3D old_num_chn)
> +		return;
> +
> +	/* netvsc_sc_open() checks the channel index against it */
> +	WRITE_ONCE(nvdev->num_chn, num_chn);
> +
> +	for (i =3D num_chn; i < old_num_chn; i++) {
> +		prog =3D rtnl_dereference(nvdev->chan_table[i].bpf_prog);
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

[Severity: High]
Can netvsc_drop_channels() race with netvsc_sc_open() and leave enabled
or dangling NAPIs behind?

netvsc_sc_open() runs asynchronously on handle_sub_chan_wq without RTNL
or rcu_read_lock(), so WRITE_ONCE(nvdev->num_chn, num_chn) and the
trailing synchronize_net() do not exclude or drain in-flight
netvsc_sc_open() callbacks:

CPU0 (RTNL)                       CPU1 (handle_sub_chan_wq)
                                  netvsc_sc_open()
                                    chn_index < READ_ONCE(num_chn)
netvsc_drop_channels(nvdev, n)
  WRITE_ONCE(nvdev->num_chn, n)
  __netif_napi_del(&chan[i].napi)
  synchronize_net()
                                    napi_enable(&chan[i].napi)
                                    netif_queue_set_napi(..., &napi)
                                    vmbus_open(...)
...
netvsc_device_remove()
  for (i < num_chn) ...
  vmbus_close()
  free_netvsc_device_rcu(nvdev)   <-- rxq->napi / txq->napi now dangling

Because napi_enable() does not check NAPI_STATE_LISTED, netvsc_sc_open()
re-adds the deleted NAPI to napi_hash and binds it to the RX/TX queues.
During teardown, netvsc_device_remove() only disables and unbinds
channels below the lowered num_chn, so vmbus_close() frees the subchannel
rings while the NAPI is still active and free_netvsc_device_rcu() leaves
dangling queue NAPI pointers that netdev_nl_queue_fill_one() ->
nla_put_napi_id() can dereference (use-after-free).

Similarly, if a misbehaving or untrusted host (such as in a confidential
VM) sends subchannel offers before returning a smaller num_subchannels or
an error in rndis_set_subchannel(), or before netvsc_detach() sees
open_chn < num_chn, netvsc_drop_channels() calls bpf_prog_put() before
synchronize_net() while netvsc_poll() may still run XDP, and calls
__netif_napi_del() on an enabled NAPI without disabling it or clearing
the queue NAPI bindings.

In addition, if netvsc_sc_open() increments open_chn past the lowered
num_chn, wait_event() in rndis_set_subchannel() checks exact equality
(atomic_read(&nvdev->open_chn) =3D=3D nvdev->num_chn) and hangs forever with
RTNL held.

Finally, netvsc_get_stats64() reads nvdev->num_chn with a plain load
under rcu_read_lock() without RTNL, which is a data race against
WRITE_ONCE(nvdev->num_chn, num_chn).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219201701.1672=
758-1-julius@bairaktaris.de?part=3D1
