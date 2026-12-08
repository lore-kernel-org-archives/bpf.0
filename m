Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747856;
	b=BEaYY+LsJDAwBbgiomeKdKHETngz2QswaVYFg4s7dJH0vempP/Gv/MQoMP7ZPYdsmZ00
	 BVLlPsFH60QoHybdCacMk93EGwWrM2PEIiBU6gxz45yPkuqxR4VGUPVwl3PzLmsYDt6lT
	 fkwC9tQG4ghqJkW6K5+KOnPxKO3X473Q7cXr25xASLySCjLTmDYlk2NaVrlLA2N8dktq4
	 y3sp2DAyoYn9GAhy2TAj5Hnj2yCNXfbRfbIkvZD1OfQ2ezreOZ7fhy/S0iGVoaJ3OBqb1
	 dU5WmBrNDkorDAZo7G8QPe2hQdh1wdeptLJ30eThBXVMOQpLfgDFu697B4a5aduTiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4L5gliL2woF0/ahI5be+zTfgn8YPITjoMp8/Z6mgsn0=;
	b=IIh6oJdAsLyyxDpr+MvljFxj9CeLtC5pIXxpps5wzl4hdWQNG3IgX5+g0dsC72dYipWj
	 buGOzB/4OLfIUkLbuwvMcDw8hUN4a6x6ORlvJbcfPA9fe2XOz6Gz+AmoYUYAx9HpSjYq7
	 p9us3KW9wOQtdMhUZawmbi6VCiLKX9knDNQ1OT1Uym+izU1Obugop6X4H29ca1gDMKUFC
	 IqsogSz6+waJDZOhhhmsa7Oq8HbPFXGIXc0y49+kkCQhYO2k5mH4/Xvo9md/AfDRNOWMe
	 jOiloxkweUZrYP/jWA98i8ai4YjTQmuYp2J+oMY1ezVy/ex+8GMPU7/W3jqwk0pLv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE1jRehm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F089606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 16:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE1jRehm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37361F0092B;
	Tue,  8 Dec 2026 16:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747855;
	bh=4L5gliL2woF0/ahI5be+zTfgn8YPITjoMp8/Z6mgsn0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FE1jRehmRJKO0b5cKnbhu/3sJFTpvrr+bGY5VJBQ9ac21DqamFqQ/b7JeA2WpTo7F
	 7LnFBHsfDBqkG+0idKsxyxQYWnc0gd1qQlT8wSoFG8uvBr/YmhAIN9+yon2MxtvJy3
	 ow3FRVr5NYQ1lIsOHjm6C6s3xQNmnUmMAiGgpBK/Z+MHC8i66P/7pgot1CEDEmeOLC
	 8dSgDiIFu5/t3eVTzQYo4k7uyO7omYutfDt9lg2YfrbWWzV3BAYQ9y0zxM1rLhNnTB
	 8PP6sag09nmi50QLJ53Fk3QhjtBLwopFgaF6s+gu4ME9l77oneFf8GjgXkb1qQZoy9
	 1B4VAA4k+Za0A==
Message-ID: <sashiko-outbox-257050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 3/3] bnxt_en: Return XDP_TX fragments when freeing a
 TX ring
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261207163704.3826223-4-bjorn@kernel.org>
References: <20261207163704.3826223-1-bjorn@kernel.org>
 <20261207163704.3826223-4-bjorn@kernel.org>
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
Date: Tue, 08 Dec 2026 16:37:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bnxt_en: synchronize_net() in bnxt_tx_queue_stop() does not
  stop NAPI races
- [Medium] bnxt_en: per-TX-ring synchronize_net() extends RX blackout on
  TPH restart
--

commit 4cac59508f189dba15ed6ed71e9e2aa725ca179b
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

bnxt_en: Return XDP_TX fragments when freeing a TX ring

This commit returns in-flight multi-buffer XDP_TX fragment pages to the
RX ring's page pool in bnxt_free_one_tx_ring_skbs(), and adds a
synchronize_net() call in bnxt_tx_queue_stop() before freeing the TX
ring buffers and clearing its completion ring.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethe=
rnet/broadcom/bnxt/bnxt.c
> index a998d5c0a7022..1bb77f0ab7ce3 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -11862,6 +11882,10 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, =
int idx)
> =20
>  		bnxt_hwrm_tx_ring_free(bp, txr, true);
>  		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
> +		/* The NAPI may still complete frames it saw before the ring
> +		 * free, so let it finish before freeing what is left
> +		 */
> +		synchronize_net();
>  		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
>  		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
>  	}

[Severity: High]
Can synchronize_net() really stop NAPI from racing with
bnxt_free_one_tx_ring_skbs() and bnxt_clear_one_cp_ring() while
bnapi->napi is still enabled?

bnxt_queue_stop() calls bnxt_tx_queue_stop() before
napi_disable_locked(&bnapi->napi).  synchronize_net() only waits for an
already-running RCU/BH section to exit once, so an enabled NAPI can poll
again right after it returns:

CPU0 (bnxt_queue_stop)            CPU1 (NAPI)
bnxt_tx_queue_stop()
  bnxt_hwrm_tx_ring_free()
                                  bnxt_poll_p5()
                                    hits budget, repoll deferred (RCU QS)
  bnxt_hwrm_cp_ring_free()
  synchronize_net()
  bnxt_free_one_tx_ring_skbs()    bnxt_poll_p5() -> bnxt_tx_int_xdp()
    sees tx_buf->action =3D=3D XDP_TX   sees tx_buf->action =3D=3D XDP_TX
    page_pool_put_full_page(...)
    tx_buf->page =3D NULL;
                                    page_pool_recycle_direct(..., page)
                                      <-- double put / NULL deref

When __bnxt_poll_work() hits budget or tx_wake_thresh, bnxt_poll_p5()
exits with DBR_TYPE_CQ leaving had_nqe_notify set, and net_rx_action() or
threaded NAPI can pass an RCU quiescent state before repolling.

The concurrent poll then races on tx_buf->action and tx_buf->page,
causing double page_pool puts, a NULL pointer dereference, or a spurious
TX ring reset via bnxt_sched_reset_txr().

A concurrent poll can also race with bnxt_clear_one_cp_ring() on
cp_raw_cons and cp_desc_ring, ring the CQ doorbell in
__bnxt_poll_cqs_done() after bnxt_hwrm_cp_ring_free() has freed
txr->tx_cpr, or enqueue new XDP_TX frames from the still-active RX ring.

Only bnxt_hwrm_tx_ring_free() needs NAPI enabled for HWRM_RING_FREE
completions.  Moving bnxt_hwrm_cp_ring_free(),
bnxt_free_one_tx_ring_skbs(), and bnxt_clear_one_cp_ring() after
napi_disable_locked() in bnxt_queue_stop() would close these races.

[Severity: Medium]
Does adding synchronize_net() inside the bnxt_for_each_napi_tx() loop
unnecessarily extend the RX blackout during TPH queue restarts?

bnxt_tph_update() holds netdev_lock(bp->dev) without rtnl_lock() and
restarts up to bp->rx_nr_rings queues, so each synchronize_net() runs a
full non-expedited synchronize_rcu() for every TX ring on the NAPI,
including non-XDP and multi-TC rings.

Because bnxt_queue_stop() zeros VNIC MRU before calling
bnxt_tx_queue_stop(), this extra grace period directly lengthens the RX
packet-drop window and netdev_lock hold time across up to
rx_nr_rings * num_tc iterations.

Moving the TX completion ring free, bnxt_free_one_tx_ring_skbs(), and
bnxt_clear_one_cp_ring() after napi_disable_locked() in bnxt_queue_stop()
would also eliminate this synchronize_net().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163704.3826=
223-1-bjorn@kernel.org?part=3D3
