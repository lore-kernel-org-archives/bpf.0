Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764576;
	b=DFK8FaycJqvfjOBJbhNah8SoJqy2CKtdr8CLNTZAnO77EvmU1Ow17vXGkJ7CpFDV3j3e
	 thE9+rfbkKa9Smt0+pKzvcwwyP0c1TdkXLCXIwqn7LieG1REZpt06Cuh1tUixPI1GHblx
	 iMeDSlDbbLUZygTQUoaYYskYNbd5T9yEdm+FQqxHv3WnEw2/U6SlB1tRmWcUs/IBzAL4C
	 QTKZYIeL2c5KdCHGGrihbxbNYg0X71h9YPJANhPTqkbdSMh6Nwd6hc4yhHQ3AmDSrimOR
	 6plfe252kOxFquZiXcymAs3yiWVGDS+6BeGdXCvlqGjgYrT/I37xAcLfp85VEGzPvLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764576;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wY/Y6hBHQMNg/YAhOa8Obq1EMPE5IEsJXlfu1ub4faU=;
	b=gi1WVwHqF0s95GIxrV9ad/kZbP+ek4pcdnE8XvrradGh6j8uGOf4+c2HPCxG/Fz6RsfF
	 xFo22vwE61gEjdvkXhKv8Yjht90Bg3of6bW5d/W0xMNO6RDybo2UxjsiLZsYvFyr6ZDAE
	 j4MRIbauuSo4QpfXW+vHdgUJD+FtthE0iPRJedbf9ghqFlkxux0jVDX//ip/g9X6P4C2m
	 FE419TrF5/1fO7TKCAB9tDTqjzb6mN494oX87S1CRNpg1uDf7NTeLQpZ5cXlBgYosEN6Q
	 c6RmdL/JAq5l/9GDrHo9ItX/hEsXb+dUf6nJ01ZKuYjmFa3u9TPR5U+5KmqxMtsqmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCo5tFjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD3A606A33D;
	Sun, 20 Dec 2026 11:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCo5tFjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBBF1F000DC;
	Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764575;
	bh=wY/Y6hBHQMNg/YAhOa8Obq1EMPE5IEsJXlfu1ub4faU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gCo5tFjZvVqFLM2RaznerAbFfwCWHfdXcioXDfRuodsVtC88FQFu5zJiHZOi2pBPi
	 fD3yyoyr6EpLAJYaPEgChEPj2O61FZdTXhintvVdXAbveP+nxnY/YyOj+I/wwwbSUw
	 EN/jTT+554xWiOqXoSNEVkfzH/q+iKNVJ+F1MU9g1U84HS6Oxow2YXh1EHIW2R4VN3
	 fmgHhXZOGZg1Q/hY36VHtzZEGKeZNSIhwGD2SPVX6ikynRHPHb664qF6ExkjAs90cZ
	 /cCAmZyVJMNeLHuzOET9VGynqIwI8tf19kJArTnLmJWsN7/dwBr0JwNVSeBE+t9EEI
	 bCo0lzEHojFXQ==
Subject: Re: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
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
Date: Sun, 20 Dec 2026 11:02:54 +0000
Message-ID: <179776457409.3147.14565390060631946663@kernel.org>
In-Reply-To: <20261216102346.2580138-6-antonio@mandelbit.com>
References: <20261216102346.2580138-6-antonio@mandelbit.com>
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

- [Low] In drivers/net/ethernet/intel/igb/igb_main.c,
  igb_set_real_num_queues() keeps netdev->real_num_rx_queues at the…

--

igb: keep the stack's Rx queues that still have an XSK pool

When igb lowers its own queue counts, either on an MSI fallback during
resume or when VFs are enabled, this patch keeps the stack's real Rx queue
count up to the highest queue that still has a zero-copy XSK pool. That
lets the pool be disabled and its DMA mappings unmapped. The count is
lowered again at the next open.

Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 7b93c0d53c381..da504264356eb 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4172,6 +4172,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
>  
> +/* ethtool refuses to remove a queue that still has an XSK pool. igb can't
> + * refuse when it lowers its queue counts by itself, so keep the stack's Rx
> + * queue instead, or a zero-copy pool couldn't be disabled anymore: lower the
> + * count once it's gone, at the next open.
> + */
> +static int igb_set_real_num_queues(struct igb_adapter *adapter)
> +{
> +	struct net_device *netdev = adapter->netdev;
> +	unsigned int rxq = adapter->num_rx_queues;
> +	struct xsk_buff_pool *pool;
> +	unsigned int i;
> +
> +	for (i = netdev->real_num_rx_queues; i > rxq; i--) {
> +		pool = xsk_get_pool_from_qid(netdev, i - 1);
> +		if (pool && pool->dev) {
> +			rxq = i;
> +			break;
> +		}
> +	}
> +
> +	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
> +}

[Severity: Low]
Because this keeps a count and not only the queues that hold a pool,
the queues between adapter->num_rx_queues and the zero-copy queue are
also advertised to the stack. Is that intended?

For example, with num_rx_queues=1 and a zero-copy pool on queue 2, this
sets real_num_rx_queues=3. Queue 1 has no pool and no igb ring.

The core bind check in xsk_reg_pool_at_qid() only looks at the real
counts:

net/xdp/xsk.c:xsk_reg_pool_at_qid() {
    ...
	if (queue_id >= max(dev->real_num_rx_queues,
			    dev->real_num_tx_queues))
		return -EINVAL;
    ...
}

Before this patch, a new AF_XDP bind to queue 1 failed there with
-EINVAL. With this patch it passes the check.

A zero-copy attempt then reaches igb_xsk_pool_enable(), which rejects
it:

	if (qid >= adapter->num_rx_queues)
		return -EINVAL;

Without XDP_ZEROCOPY, xp_assign_dev() takes the copy mode fallback:

err_unreg_pool:
	if (!force_zc)
		err = 0; /* fallback to copy mode */

An XDP_COPY bind succeeds directly.

Can this leave a copy mode socket bound to a queue that igb never
receives on?

At the next open, igb_set_real_num_queues() skips copy mode pools
because pool->dev is NULL, so it lowers the count again. That pool then
stops showing up in xsk_get_pool_from_qid() until the count grows.

Until then, the stack's view (sysfs rx-N, netdev-genl, the XSK bind
range) also disagrees with igb's own counts. Those are
igb_get_rx_ring_count(), the ethtool channel and stat counts, and the
igb_xsk_pool_enable() limit.

This doesn't look like a memory safety problem. __xsk_clear_pool_at_qid()
clears up to dev->num_rx_queues, and igb_xsk_pool_disable() checks the qid
against adapter->num_rx_queues before touching a ring.

Would it make sense to refuse XSK binds to queues at or above
adapter->num_rx_queues while the count is raised? Or could the commit
message mention that the intermediate queues stay visible to the stack
for this window?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
