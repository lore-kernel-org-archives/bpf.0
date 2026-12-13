Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177715;
	b=yIQScHmUkfuCcK/ZG/uqgp60WOUsE3Xq8YU92KOMMNid9Kfw8m0BEELjRKlRdAYJuXgA
	 wI4MvAEXoVin+tRi/iERrhTxqF4KJ6bXKreOEkM1wR7yPQn1pAEt16H+n89FAUTGCHi8X
	 Kj2IH1rGFbBtTTEfiqhFJMB3OFs+f9FtsqWc6kXOFu6oXHiiq3q6yqN73JisZH3z6tNM8
	 cCqok9n2/msC2ac7Oczs38407yGecPNhmvkgaB0J18H92a+tcfwdwfOyGrqlk7i1uJoOx
	 nqkhUwdqJSfnLgerMAfjTK2ACr9jU7fxfSiJKI1wyAQFsaofjqrY3Nq95rQmt2k2ZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177715;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jQMozNy3aD4CPwX8RxMvAlwVpCBckCePzviTYYDZ3Zc=;
	b=0GB4dZieaQYkbPhEuUwLrepqGAfGfJbpo7f79tXRR4Uhhxf9kfnL4RTMuB9CBNDAHz3c
	 xAJf02FZmGKJp+N5c3bvOr0mW1qAnq9KoVh9cL3qJNcrTIh37hpSsj2x5M9+FKxyklFre
	 zYa1ADJ/hToQ5WFi7tb2Kz21KRaMgLcEop8PHxWU4V1Ks9+429Im5bG8ibhAg7UsqRiTl
	 CkS1zPSbdHvzie4gedeR2NYgmQT2fuQKZO0F3h141UbsJaTVJph/4hNx2vGEPj6Ccykoc
	 WMbfVepSqIOQE4/Ef1pi5NLCGXXHX51xWSbrwq+HKAZT1TgJmp2FJqO7kX7G3E2/TSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifg3L7OX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBC1606A31D;
	Sun, 13 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifg3L7OX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE391F01562;
	Sun, 13 Dec 2026 16:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177714;
	bh=jQMozNy3aD4CPwX8RxMvAlwVpCBckCePzviTYYDZ3Zc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ifg3L7OXu38Z+PbcT4Xsg7nN5yUbMmDBHLna9XrmvMO5QHXcweGuHoNuDwA++bOm5
	 AKkyjCTCh6jd9k5uBuSON2zk0tuRNfBp6FcCqRLwo6NdcYTVtUFmA4HcfXNyMQxdL9
	 ub5/wmMMX1KkjkUgbRXH4OvFabS7waRk7bY5gx4tFux3R4cB0QEXUXOufb43VSOPF1
	 qncSZgF86Ga6b4zDvmxXtkYn2hLDypfQmRg5mqh+hjbwMWytlvsWOi+93+ytW6MaHg
	 7OUDDe+DE6w/7zH/4lvJDA76j9NXKautcG4YG60l695sh0j3JX7qyAmx6d3LNqJ+4Z
	 N/h13bRXsNFfg==
Subject: Re: [PATCH net v2 3/3] bnxt_en: Return XDP_TX fragments when freeing
 a TX ring
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, ajit.khaparde@broadcom.com,
 somnath.kotur@broadcom.com, michal.swiatkowski@linux.intel.com,
 horms@kernel.org, dw@davidwei.uk
Date: Sun, 13 Dec 2026 16:01:53 +0000
Message-ID: <179717771312.3136.8113771795459418265@kernel.org>
In-Reply-To: <20261210165050.3047125-4-bjorn@kernel.org>
References: <20261210165050.3047125-4-bjorn@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the Fixes tag describe this as a bug in
  the TPH queue-restart path only, but the main hunk changes behaviour…

--

bnxt_en: Return XDP_TX fragments when freeing a TX ring

With this patch, bnxt_free_one_tx_ring_skbs() returns the fragments of
in-flight multi-buffer XDP_TX frames to the page pool of their RX ring.
In the TPH queue restart path, the TX completion ring free and the TX
ring walk now run in bnxt_queue_stop() after napi_disable_locked().
Only the HWRM TX ring free stays in bnxt_tx_queue_stop().

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 00a2d5b36c111..5e8ce7cffe861 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3511,6 +3511,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
>  			continue;
>  		}
>  
> +		/* The head of an XDP_TX frame stays on the RX ring, but its
> +		 * fragments go back to the page pool only on completion, see
> +		 * bnxt_tx_int_xdp()
> +		 */
> +		if (idx < bp->tx_nr_rings_xdp && tx_buf->action == XDP_TX) {
> +			struct page_pool *pool = txr->bnapi->rx_ring->page_pool;
> +
> +			last = tx_buf->nr_frags;
> +			tx_buf->action = 0;
> +			for (j = 1; j <= last; j++) {
> +				tx_buf = &txr->tx_buf_ring[(i + j) &
> +							   bp->tx_ring_mask];
> +				page_pool_put_full_page(pool, tx_buf->page,
> +							false);
> +				tx_buf->page = NULL;
> +			}
> +			i += last + 1;
> +			continue;
> +		}
> +

[Severity: Medium]

The TPH queue restart path is not the only caller of
bnxt_free_one_tx_ring_skbs(). bnxt_free_tx_skbs() also calls it:

bnxt_free_skbs()
  bnxt_free_tx_skbs()
    bnxt_free_one_tx_ring_skbs(bp, txr, i);

bnxt_free_skbs() is reached from __bnxt_close_nic(),
bnxt_half_close_nic(), and the error paths of __bnxt_open_nic() and
bnxt_half_open_nic(). So this branch also changes what happens on every
ifdown, reset and ring reconfiguration. The commit message doesn't
mention this.

Doesn't the reasoning in the commit message apply to close as well?

In __bnxt_close_nic(), the TX rings are freed while NAPI is still
enabled:

__bnxt_close_nic()
  bnxt_shutdown_nic()
    bnxt_hwrm_resource_free()
      bnxt_hwrm_ring_free()
        bnxt_hwrm_tx_ring_free()
  bnxt_disable_napi()
  ...
  bnxt_free_skbs()

Until bnxt_disable_napi() runs, NAPI can keep handling RX completions
and XDP_TX them onto the XDP TX ring that was already freed. The XDP_TX
path in bnxt_xdp.c has no dev_state check; only bnxt_xdp_xmit() checks
it.

Before this patch, bnxt_free_one_tx_ring_skbs() skipped entries left
with action == XDP_TX, because skb/xdpf is NULL for them.

This gap looks like it goes back to a7559bc8c17c ("bnxt: support
transmit and free of aggregation buffers"). At that commit,
bnxt_free_tx_skbs() already handled only XDP_REDIRECT frames and skbs.

The tag here is:

    Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")

That commit only added the TX ring free to queue stop. With this tag,
would stable trees from 5.19 through 6.13 miss the helper change that
covers the close and reset path?

Could the commit message describe the effect on close and reset? Should
a Fixes: a7559bc8c17c tag be added, or the message explain why close is
not affected?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210165050.3047125-1-bjorn%40kernel.org
