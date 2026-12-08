Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748454;
	b=ZW+t+dM3CfrdgwnfxAjXeI1E6DVSkxnPpKxaB/VrsstVeB2B9TGmaz8g1K7digoH5EiJ
	 xH85J6v8sqcRatNs7T3570pSK/dwyneHX3mts6v+7/CJqqnD/YSQn8jxuDPrAJhEYAZ4a
	 Qri+Ul/z/F4JuBpHwFaScb6JZoK2rKaIJ0+A6HnE+qwloCrq4PaP3UaplCc/1Y0xa/5VI
	 Us+tTulzJZW2SGY+QMSH2i7ZNshbOp621/SDOJTsnUMGxkTDbIseZVOx0Rium3wy/JHmC
	 XQ3DIiM9rjLX/RsJnGEnHfkR+9iEfIN15MCl3UKPyjfZe8jPWVCGU6N2mYYPUvHJFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748454;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wFWIr8AeHFqIWU0xlxufbZimZ6DktRm3hf3yLEP3j2I=;
	b=4r9gNb8VmcPmglLhSmFKiYLyw8ohoNHDqoef6/Ly++ys1ryc+Cl5MGwbSN+XdreSiIzy
	 DfClNahxJucRzYbvxvWuFCvmU4Yb4pO3I9sKuPZpqfhf47AJxTDnZewy4Xsr1yr47sBWA
	 b0QxZfNtCQpMLkdZFPYDXxHDvtYWvNDaSsiciF+qyLB19fmsOBOObDBcakB8ewp+iNnxr
	 +vJctRb+IhP64UkoXmB5Z28vkMGYq49inaukL+PQ6It73w+Y22YAK399D8uwIFn9HUKyj
	 hWxcrCOoQ/WD80aSytO8PbMwplkSqV1i+FgTws2kSnmeDmQw00MdaevyxI3oz2tltAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNHrSwix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA7A606A31D;
	Tue,  8 Dec 2026 16:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNHrSwix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF6F1F00A04;
	Tue,  8 Dec 2026 16:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748453;
	bh=wFWIr8AeHFqIWU0xlxufbZimZ6DktRm3hf3yLEP3j2I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cNHrSwixTRX8qQOZTeEkG6jDw+VpSOnKpKv1lv6rhcR3X92i6xT5d/IG8aEyR8NVM
	 NFZG0nPbSJytUNFDMp2ZRAqMXaOVNNHx9jCqncl5qtjuUItcuaigw8F+KCbARtt9/3
	 YI60XKQOSM6RaPa7Ut0zsXsDKSQsIQ1aSoibaLOzOuMk7xbJx1XFbSO6oXmwp2zgiD
	 o95OTlp6s/4iROx9yRuNEJnpBPAlJ/eqptSH+wAVTwDDgSnv5jRB5cHXoUdlYIo69g
	 ZhPwrhmj6In6UPWLkrCDEKwh7a1Mi3qObsgXJFiDQEfQ3aSR1Gzy5cC2jK5N972P4L
	 n0Pd1I4Ne9qBA==
Subject:
 Re: [PATCH net 3/3] bnxt_en: Return XDP_TX fragments when freeing a TX ring
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, michal.swiatkowski@linux.intel.com,
 ajit.khaparde@broadcom.com, somnath.kotur@broadcom.com, dw@davidwei.uk,
 horms@kernel.org, gospo@broadcom.com
Date: Tue, 08 Dec 2026 16:47:32 +0000
Message-ID: <179674845216.3148.13385347588182111157@kernel.org>
In-Reply-To: <20261207163704.3826223-4-bjorn@kernel.org>
References: <20261207163704.3826223-4-bjorn@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new synchronize_net() in bnxt_tx_queue_stop()
  (bnxt.c:11888) only waits for NAPI polls already running.
- [Low] The commit message and the Fixes: tag point at different commits.

--

bnxt_en: Return XDP_TX fragments when freeing a TX ring

This patch makes bnxt_free_one_tx_ring_skbs() return the fragments of
in-flight multi-buffer XDP_TX frames to the RX ring's page pool. It also
adds a synchronize_net() in the TPH path of bnxt_tx_queue_stop(), so NAPI
can finish completions it already saw before the TX ring is reclaimed.

> Close is not affected, as the NAPI handles the completions of a freed
> ring before its completion ring goes.

[ ... ]

> Fixes: a7559bc8c17c ("bnxt: support transmit and free of aggregation buffers")

[Severity: Low]

Does this Fixes: tag point at the right commit? The message places the
leak only on the TPH queue restart path and says close is not affected.

The TPH block in bnxt_tx_queue_stop() came from fe96d717d38e ("bnxt_en:
Extend queue stop/start for TX rings"). That block calls
bnxt_hwrm_tx_ring_free(), bnxt_hwrm_cp_ring_free(),
bnxt_free_one_tx_ring_skbs() and bnxt_clear_one_cp_ring().

The synchronize_net() hunk sits inside that block, so it can't apply to
trees without fe96d717d38e. The previous patch in this series fixes the
same function and uses Fixes: fe96d717d38e.

The bnxt_free_one_tx_ring_skbs() change also runs on close/reset through
bnxt_free_tx_skbs(). That might justify the older tag, for example close
with BNXT_NO_FW_ACCESS, where no ring free is sent. The message doesn't
give that reason, though.

Should the tag be fe96d717d38e, or include it? Alternatively, could the
message explain which pre-TPH path a7559bc8c17c covers?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index a998d5c0a7022..1bb77f0ab7ce3 100644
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

[ ... ]

> @@ -11862,6 +11882,10 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
>  
>  		bnxt_hwrm_tx_ring_free(bp, txr, true);
>  		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
> +		/* The NAPI may still complete frames it saw before the ring
> +		 * free, so let it finish before freeing what is left
> +		 */
> +		synchronize_net();
>  		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);

[Severity: Medium]

Can NAPI still touch txr->tx_buf_ring while bnxt_free_one_tx_ring_skbs()
walks it here?

synchronize_net() only waits for polls that are already running. NAPI on
this bnapi is still enabled at this point. bnxt_queue_stop() disables it
only after bnxt_tx_queue_stop() returns:

bnxt_queue_stop() {
    ...
	bnxt_hwrm_rx_ring_free(bp, rxr, false);
    ...
	if (bp->flags & BNXT_FLAG_SHARED_RINGS)
		bnxt_tx_queue_stop(bp, idx);

	/* Disable NAPI now after freeing the rings because HWRM_RING_FREE
	 * completion is handled in NAPI to guarantee no more DMA on that ring
	 * after seeing the completion.
	 */
	napi_disable_locked(&bnapi->napi);
    ...
}

The RX ring is freed with close_path == false, so RX has no completion
fence. A poll that starts after synchronize_net() could still handle
leftover RX completions. That could be the has_more_work repoll in
bnxt_poll_p5(), a ksoftirqd-deferred poll, or busy poll. Such a poll can
reach:

bnxt_rx_xdp()
  __bnxt_xmit_xdp()
    bnxt_xmit_bd()
    tx_buf->action = XDP_TX

That path doesn't check txr->dev_state. Its stores to nr_frags, the frag
tx_buf->page entries and action are not ordered against the plain reads
in the new XDP_TX branch above.

Suppose a frame is posted after the walk has passed its slot. It can
never complete, because the HW ring is already freed, and
bnxt_tx_queue_start() resets tx_prod/tx_cons. Wouldn't its fragments
then stay in flight after the page pool is destroyed? That is the leak
this patch is meant to close.

On weakly ordered CPUs, could the walk see action == XDP_TX before the
frag page stores are visible? It would then call
page_pool_put_full_page() on NULL, or on a stale page that
bnxt_tx_int_xdp() already recycled. bnxt_tx_int_xdp() doesn't clear
tx_buf->page.

There is also the budget == 0 case in bnxt_tx_int_xdp():

	if (!budget)
		return;

By then __bnxt_poll_work() has consumed the TX completions and the
HWRM_DONE for the ring free, so the ring free wait returns. Meanwhile
BNXT_TX_CMP_EVENT stays set and tx_cons stays behind tx_hw_cons. A later
poll before napi_disable_locked() would walk the same slots:

  If it runs while the reclaim is running, both sides check-then-clear
  action == XDP_TX non-atomically and could put the same frag pages
  twice.

  If it runs after the reclaim, it finds action == 0 and calls
  bnxt_sched_reset_txr(), which turns a queue restart into a full reset.

The new comment says NAPI is allowed to finish and only what is left is
freed, but the code doesn't seem to guarantee that. Would doing this
reclaim after napi_disable_locked() in bnxt_queue_stop() close these
windows?

>  		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207163704.3826223-1-bjorn%40kernel.org
