Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608976;
	b=lNDsYroxiP8rIqjbgZfxWfxQqub8Wl9obYFUBWF1I/DlGuh1IUu1hDh/aLjuI18Bll9r
	 vI1ffUwmh06FaUiobGo7YA3/5pO/04n/JqKJ7Er55NQpON3ugRym4j6lJb/R9T2b7lN4W
	 q6yhv3DVB6jCe9cab6N4kuQJZh295r7XzmCwPR2T3nhcV/XXmDxaBJXiYfC8+IYouTkkF
	 SEBrb9nGcaxQtvUN+ycniEfTotIRrS6Hzn4ZrIl/l11AFuevPhJ5XXt89xKW3ld4PWEV1
	 eoJ9j+4GkHEb5W0zGvp1ugMxJX32HBg9++xmT9OyvzY2oaqhZpfkIbH6mRBARXY7uWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ErUjMpjwlZls41ALwfMfyPOgfCGmG3lBdH409ataYA=;
	b=wYLmlvKECMk1eR1R3xOlViYcT19ENQX9M7Qd7nmL8+GPNX6y7UmLNWBoZuBkkb27qgDt
	 o7N8HDA7kjSfdk71B1ukPwevMDtJGYf+ggKDtSKWY77URFmyR8HpZYk04ECSQaLtCwZT9
	 kPovLB7Pqi4DlnkL6S0BZiDttGtHTFWaZ4WmCQmbcLWT7Bpij48ZvW+rVjm9xkbHkxt/x
	 i63oEQ7vs0vhi6+2YqQVIHmmArze4Dd/cHtAyqtU1VPFUVJdyDrITLiEgs5rYlbYDa7rQ
	 DHvbZlyrg6ld1TL1jQEcC/3Ib97n59JUhOEndAZ+HK4WBHfLbSCWSUm7S+BLC497DBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGKDSq7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6231B606A334
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGKDSq7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB711F000E4;
	Fri, 18 Dec 2026 15:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608976;
	bh=3ErUjMpjwlZls41ALwfMfyPOgfCGmG3lBdH409ataYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AGKDSq7nBu9Sscz1Aba9e0hRQrtMBjFkYBNjezviQZCq6i0KyDYTFGcDhNIOR0E+k
	 DFuJiBVddgO93/PVuvuT0YWRb3FsLfkqIpVmm5md4UINLk8ineOll6JyXVrXr6Y5VZ
	 skgl5++jvLKUYIfWhf292wYny4WgdUESjXPC6RhpRNJA5mJDwBEOt3phQ0I2tQE/K/
	 9+71/A6EH9J10H3Dt+Da2brTHuSazSYoPsCEr/NsOT63Gb589Psu56mOU1Da7/z+/E
	 KKLr1WTb8K/BlX9mJP00wDJ8PLA/efAYvl6Miwq4dQ0pZb5ynLHGP90k2BvDKB5gi3
	 ZDk70C/ctySwQ==
Message-ID: <sashiko-outbox-278094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 3/5] igb: fix RTNL assertions when resuming from
 runtime suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217154909.2455384-4-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-4-antonio@mandelbit.com>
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
Date: Fri, 18 Dec 2026 15:49:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] igb: deferred NAPI linking breaks AF_XDP busy polling in
  xsk_bind()
- [Medium] igb: igb_rtnl_resume_task() races with __igb_resume() on
  queue counts
--

commit 3e5364a49bfd01de3631db4c75344cddbf3aec81
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: fix RTNL assertions when resuming from runtime suspend

This commit avoids RTNL assertions during runtime resume by deferring
netif_set_real_num_queues() and igb_set_queue_napi() to a new work item,
moving the RTNL assertion out of igb_write_rss_key() into igb_set_rxfh(),
and dropping packets for out-of-range TX queues until queue counts are
updated.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 5aefc605a464a..8d6a0dee69e76 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4173,10 +4176,51 @@ static int igb_sw_init(struct igb_adapter *adapte=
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
> + * suspend: apply them from here instead, if the device is still up. Res=
ume
> + * it before taking RTNL, which a runtime suspend takes too; then no res=
ume
> + * or suspend can run until pm_runtime_put(). A failed resume is caught =
by
> + * pm_runtime_get_sync(); there are no q_vectors after a system suspend =
or
> + * shutdown that started after the runtime resume.
> + */
> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev =3D &adapter->pdev->dev;
> +
> +	if (pm_runtime_get_sync(dev) < 0)
> +		goto out;
> +
> +	rtnl_lock();
> +	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
> +		if (netif_set_real_num_queues(adapter->netdev,
> +					      adapter->num_tx_queues,
> +					      adapter->num_rx_queues))
> +			netdev_err(adapter->netdev,
> +				   "error setting real queue count\n");
> +		/* PCI error recovery unlinks them, igb_up() links them again */
> +		if (!test_bit(__IGB_DOWN, &adapter->state))
> +			igb_link_queue_napis(adapter);
> +	}
> +	rtnl_unlock();
> +out:
> +	pm_runtime_put(dev);
> +}

[Severity: Medium]
Can igb_rtnl_resume_task() race with system sleep resume on
adapter->num_q_vectors, adapter->num_tx_queues, and adapter->num_rx_queues?

When a runtime-suspended active device enters system suspend,
pci_pm_suspend() calls pm_runtime_resume() before igb_suspend(), which
schedules adapter->rtnl_resume_task on the non-freezable system_percpu_wq.
__igb_shutdown() does not cancel it.

On system resume, device_resume_early() re-enables runtime PM with status
still RPM_ACTIVE before igb_resume() runs.  In __igb_resume(dev, false),
igb_init_interrupt_scheme() runs without rpm_lock or rtnl_lock():

CPU0 (system resume)              kworker
device_resume_early()
  pm_runtime_enable(dev)
device_resume()
  __igb_resume(dev, false)
                                  igb_rtnl_resume_task()
                                    pm_runtime_get_sync(dev) -> 1
                                    rtnl_lock()
    igb_init_interrupt_scheme()
      mutates num_q_vectors,        reads num_q_vectors,
      num_tx_queues, num_rx_queues  num_tx_queues, num_rx_queues
                                      <-- data race

If igb_init_interrupt_scheme() falls back from MSI-X to MSI or zeros the
counts on allocation failure, igb_rtnl_resume_task() can pass inconsistent
or zero queue counts to netif_set_real_num_queues(), triggering spurious
-EINVAL errors or temporary TX/RX queue count mismatches.

Serializing igb_init_interrupt_scheme() on system resume against
igb_rtnl_resume_task() would prevent this data race.

[ ... ]

> @@ -4246,7 +4290,8 @@ static int __igb_open(struct net_device *netdev, bo=
ol resuming)
>  	for (i =3D 0; i < adapter->num_q_vectors; i++) {
>  		napi =3D &adapter->q_vector[i]->napi;
>  		napi_enable(napi);
> -		igb_set_queue_napi(adapter, i, napi);
> +		if (rtnl_held)
> +			igb_set_queue_napi(adapter, i, napi);
>  	}

[Severity: Medium]
Does skipping igb_set_queue_napi() during runtime resume permanently break
AF_XDP busy polling when an AF_XDP socket is bound on a runtime-suspended
interface?

During runtime suspend, __igb_shutdown() -> igb_down() unlinks all queue
NAPIs.  When userspace then binds an AF_XDP socket, xsk_bind() holds
rtnl_lock() across xp_assign_dev() -> igb_xdp() -> pm_runtime_get_sync(),
which runs __igb_open(netdev, true, false) and defers NAPI linking.

Because xsk_bind() keeps holding rtnl_lock() until after it returns from
xp_assign_dev(), igb_rtnl_resume_task() cannot run before xsk_bind() checks
rxq->napi:

net/xdp/xsk.c:xsk_bind() {
	...
	if (qid < dev->real_num_rx_queues) {
		struct netdev_rx_queue *rxq;

		rxq =3D __netif_get_rx_queue(dev, qid);
		if (rxq->napi)
			__sk_mark_napi_id_once(sk, rxq->napi->napi_id);
	}

Since rxq->napi is still NULL, __sk_mark_napi_id_once() is skipped and
sk->sk_napi_id stays 0 for the lifetime of the socket, disabling AF_XDP
busy polling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154909.2455=
384-1-antonio@mandelbit.com?part=3D3
