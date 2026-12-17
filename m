Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503056;
	b=3zxfBONlpSRONFjixprdRcMz20Xw1f9v+l7mwVERZ1I5UjRzPZ6NVyQVvNPAE8tRu4kG
	 NWDL6QwEUVrgJkgobT7I2NYLbDlucD/takOgwoVHQZbGKRmsMzWuGhO44DUUQzoqoqXTc
	 vlU1fr2ZMNOr0FeD7TBNGjS5VjYxU8m9WI6QtS72kqH5I/jIqZc6FkSVQR7vRNuWe6E+R
	 JMDiJ35bKlmttAmyUPkObdrZPGBP7UGPLpPex256xo78u3EBngielhtNuERYI5oC4Xxoy
	 fnZYyLIAh9tS7qUxKHHpWIvS8aQOYXsKXbrBJwRSrAM5VFJejAoIUIY0tG6gzpto0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p06Bczfcf13TsMqF/X5OiSOTzJvlwynmZRjqCGAutLg=;
	b=Enj9NMK8EAUqmEYuTXxyRitxyNtHyV9wUzqP+FodjQr6IGlzBKXVuyLuIXv3I73Ov0ue
	 iXsyBXo0Uij476Qmv/+CR64l5V1oKP+cttnwcukGmxSk/kpiR1lb2h+SFQweRIrH5bur7
	 f3GeIfAnZUfLDW4XRUY/eXJLKPbP4T4NEoR3spTCZ2IPnR4uQQxh56VD4hIy3cju56Gww
	 pOvyQo3lAUv71J2nXeflq8dRbbSsNXwS6t/AugYbJqmQPKF6P2DEgTrxo1sAW58tjx/M0
	 06EzPMohIgOVLoyWl0LV7NQBZmK5HZ8RbIxZY7ZX6AS2WaPgSLZ0jTpwzpydPmuWnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCpHKkhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DE8606A334
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCpHKkhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D7F1F01564;
	Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503055;
	bh=p06Bczfcf13TsMqF/X5OiSOTzJvlwynmZRjqCGAutLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LCpHKkhnuXFIznQhEhBCBVw5lPk/3KGvcraUF9FAeq6s+ESNDK7JkzgdPIDjWA25B
	 hTEL9OdQJrgVoPWNX5eCG2ALyH7KzBomqy6WgY7G0uLDMTTNZ85Jk12OifEhDJ6RPT
	 9FUcFT+5BrXTtt0aAtpJw6P5r1z8ONQH99jhkla+rs2nj3iSjc3Jckfl7ge2tuN8x+
	 4JOgHODggZ5dG5v6iILZ+T7t3daNJQSY2CkBzIFBbS607BnHIEaHi5yx/M6HyenN95
	 5MUsOy6MbmOmxBGRnGpvLoq7Fgh/iTMW4ewH2+4yvExWv1B0j6buUqlmsaXT9iMreo
	 OYy5hEIKasvkg==
Message-ID: <sashiko-outbox-275042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from
 runtime suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216102346.2580138-5-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-5-antonio@mandelbit.com>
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
Date: Thu, 17 Dec 2026 10:24:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: igb_rtnl_resume_task() links queue NAPIs while
  __IGB_DOWN is set
--

commit 20823608821739e830e4c8fbbafd700cf235ce70
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: fix RTNL assertions when resuming from runtime suspend

This commit avoids RTNL assertions on runtime resume by deferring
netif_set_real_num_queues() and queue-to-NAPI linking to a new work item
(igb_rtnl_resume_task()), dropping packets for out-of-range queues in the
meantime, and moving the RSS key RTNL assertion into igb_set_rxfh().

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index d11bb83ff70ab..7b93c0d53c381 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4169,10 +4172,45 @@ static int igb_sw_init(struct igb_adapter *adapte=
r)
>  	return 0;
>  }
> =20
> +static void igb_link_queue_napis(struct igb_adapter *adapter)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < adapter->num_q_vectors; i++)
> +		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
> +}
> +
> +/* Some settings need RTNL, which isn't held when resuming from runtime
> + * suspend: apply them from here instead, if the device is still up. Once
> + * it's resumed, no resume or suspend can run until pm_runtime_put(). Th=
ere
> + * are no q_vectors after a failed resume, or a system suspend or shutdo=
wn
> + * that started after the runtime resume.
> + */
> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev =3D &adapter->pdev->dev;
> +
> +	rtnl_lock();
> +	if (pm_runtime_get_sync(dev) >=3D 0 && netif_running(adapter->netdev) &&
> +	    adapter->num_q_vectors) {
> +		if (netif_set_real_num_queues(adapter->netdev,
> +					      adapter->num_tx_queues,
> +					      adapter->num_rx_queues))
> +			netdev_err(adapter->netdev,
> +				   "error setting real queue count\n");
> +		igb_link_queue_napis(adapter);
> +	}
> +	pm_runtime_put(dev);
> +	rtnl_unlock();
> +}

[Severity: Medium]
Can igb_link_queue_napis() leave dangling rxq->napi and txq->napi pointers
when __IGB_DOWN is set?

If PCI error recovery runs before igb_rtnl_resume_task() takes
rtnl_lock(), igb_down() sets __IGB_DOWN and unlinks the queue NAPIs while
netif_running() and adapter->num_q_vectors stay non-zero, so
igb_rtnl_resume_task() re-links the queues to disabled NAPIs.

CPU0                                CPU1
----                                ----
__igb_resume(..., true)
  schedule_work(&rtnl_resume_task)
                                    igb_io_error_detected()
                                      netif_device_detach()
                                      igb_down()
                                        set __IGB_DOWN
                                        igb_set_queue_napi(..., NULL)
igb_rtnl_resume_task()
  rtnl_lock()
  igb_link_queue_napis()
  rtnl_unlock()
                                    igb_close()
                                      !netif_device_present -> returns 0
                                    __igb_shutdown()
                                      igb_clear_interrupt_scheme()
                                        kfree_rcu(q_vector, rcu)
                                    netdev_nl_queue_fill_one()
                                      nla_put_napi_id(rxq->napi)
                                        <-- use-after-free

Once the detached interface is closed, igb_close() skips __igb_close() and
leaves the queue NAPI pointers set, so a later __igb_shutdown() frees the
q_vectors without clearing them.  After the RCU grace period,
NETDEV_CMD_QUEUE_GET hits a use-after-free read in nla_put_napi_id().

Guarding igb_link_queue_napis(adapter) with !test_bit(__IGB_DOWN,
&adapter->state) keeps the queue-count update across PCI error recovery
while preventing dangling NAPI links, since igb_up() re-links them when
the device comes back up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102346.2580=
138-1-antonio@mandelbit.com?part=3D4
