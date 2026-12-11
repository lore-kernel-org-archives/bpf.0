Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003312;
	b=uftcJk6dytZpR10tsnKtf3QKUY8/4NQfd/mx+/8nOG+c9pdh1UOVi3EjLFTfDWFZYA+5
	 QanrCxQMaz3LtVULmYWjmB4qz281sryg/QBRtQLoO6KajnfnZWHZXOBocLvlJqjvEw9+H
	 xSAMqYWDeFP74t09QVUT/+agKXeDwnVPBgefhMuIRlbTTV7tOlmJfoJN+jOR0THLiojdg
	 tntylI/gCbPc5ZhgvOzR9Hr6ttqYl4ZYZ/zwMFAcn/hR2U5PuZuTzS0zxJAal1FOWYXCQ
	 OevSJqNyDTQPjNhx6r7CH09MHkZbfiRhlGhuej0VTjQmX5pDwCGQC9yd7/zPw4rymKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HXYtbqntz5ijOt4uUhXNaJEpj4drm7aFI81n/0aR4Qw=;
	b=ErNHtYemSbQa9dsWGM/+LMpP7oeh7m2JjHQQ5uMuf6Xy7fWAHd5zigLEHiDHsXCTFKTk
	 y2klSDdQk6HziL72aYt/U3Oyz4LeR+0Eat9tUz15u9FTBWrIvDQWxjpgCiuV+EuddnKbg
	 8o4aq7p+oyzM8yYoVNAYcsPv16JiGAsQ6M2scQXv0gQrBWqocya+oXbiPQEteEDbiPsqe
	 9cFsYzul7ZPZG02y8kD3zVJHjGdxZ5JDielViBLQHg2OAeRBThsZ8cnKICPJlLsVi0bTk
	 UEiH6mTiYL2KXyzNMotauphnw4JB6bfkUzACVacBqQtdSclm9t9NZNi1Pblt3tIQAUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMIlH++A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3301D606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMIlH++A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75CE1F01565;
	Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003312;
	bh=HXYtbqntz5ijOt4uUhXNaJEpj4drm7aFI81n/0aR4Qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMIlH++A2NYtd4kI/EE+5UaQL9NMyomEBaw0SUZHr8349q8E3p794reDntOpxdZr/
	 7tzHDiV0t+JrAKFymNQWoeVr9aqyG83yl2iJWykxWpPgzeuvBR1lN7+ri8Nsj3zZ5A
	 QjzwWrdFDfSGd2hK5hlMnViYYAEVg+PByA/0GqbbHA49GBELd0KJk6Mh2Aw0wRvEr2
	 jO/YFjJOIKkqv7enSEHexBl9n/Aq9VXvrPkOhJLQ3tETDmogNNMfuJfCqGq2F/vLTW
	 KLdG+cc0O4nmx5eii/dQcY7cPnF3q5pFveb19/MsuZW/1Pnnxua40GLPxTV9XustmH
	 5wVJq/49RGQeA==
Message-ID: <sashiko-outbox-263833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 2/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-3-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-3-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 15:35:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: igb_xsk_pool_disable() races with lockless
  igb_runtime_resume()
--

commit 65127f65bc84a35ce7006687a06efb2fdb643d59
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: don't touch rings that don't exist when disabling an XSK pool

This commit skips disabling and re-enabling rings that are not allocated
when tearing down an XSK pool, handling queues with no Tx ring (when VFs
are enabled) or no Rx ring (when runtime suspended).

Link: https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mande=
lbit.com/

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ether=
net/intel/igb/igb_xsk.c
> index ce4a7b58cad2f..b6234e349ef20 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c

[ ... ]

> @@ -148,7 +158,13 @@ static int igb_xsk_pool_disable(struct igb_adapter *=
adapter, u16 qid)
>  		return -EINVAL;
> =20
>  	rx_ring =3D adapter->rx_ring[qid];
> -	if_running =3D netif_running(adapter->netdev) && igb_xdp_is_enabled(ada=
pter);
> +	/* The stack can know more queues than the device has, e.g. while
> +	 * runtime suspended, which frees the rings: skip the rings it
> +	 * doesn't have.
> +	 */
> +	if_running =3D netif_running(adapter->netdev) &&
> +		     igb_xdp_is_enabled(adapter) &&
> +		     qid < adapter->num_rx_queues;
>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);

[Severity: Medium]
Can igb_xsk_pool_disable() race with igb_runtime_resume() and dereference a
NULL rx_ring or unmap an active XSK pool?

igb_runtime_resume() runs __igb_resume(dev, true) without holding
rtnl_lock(), while igb_xsk_pool_disable() reads adapter->rx_ring[qid] before
testing qid < adapter->num_rx_queues and has no runtime PM serialization:

CPU0                                 CPU1
igb_xsk_pool_disable()               igb_runtime_resume()
  rx_ring =3D adapter->rx_ring[qid]      __igb_resume(dev, true)
  /* NULL while suspended */             igb_init_interrupt_scheme()
                                           adapter->num_rx_queues =3D ...
  if_running =3D ... &&                      igb_alloc_q_vectors()
    qid < adapter->num_rx_queues
  igb_txrx_ring_disable()
  xsk_pool_dma_unmap()
  igb_realloc_rx_buffer_info(rx_ring)  <-- NULL pointer dereference

In the opposite ordering, CPU0 sees if_running as false and unmaps the pool
while CPU1 attaches ring->xsk_pool and enables Rx DMA in __igb_open(),
causing a use-after-free and hardware DMA into unmapped pages.

Later in this series, commit "igb: resume the device before changing XDP or
XSK settings" wraps igb_xdp() in pm_runtime_get_sync() and
pm_runtime_put(), but ignores pm_runtime_get_sync() errors.  Because
rpm_resume() resets runtime_status to RPM_SUSPENDED without setting
runtime_error when the resume callback fails, a concurrent
igb_runtime_resume() can still race here after a transient failure such as
-ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D2
