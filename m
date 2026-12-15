Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341780;
	b=EJEYhWNY+tcKtVJGcisX5zdxIL4/puL+Jtne4zuKP/zEjtA79P9PRbphv1avdp1gw/+x
	 S7N/Yru+uZhGD0zolOVDBT+YKJQ8CKkJIv24YycrBhhn9JHQsssdN98MqHoBhw/9rfO2d
	 tOrRbIdAVHqgdrf4B0oY/Yjq9uvBcIYdhPNWmRBDdI82cHspxCdscpvfZQwhMEs6zo1Rt
	 1FIRBwDzObgurK09gG5QUyiU30yDB1Emmr4mVQrQ6ty8MiTUdsImR0ajy2C84qo+7dw36
	 7J7yqU2ouYH330qPtDPOtiSx2jAGcR2eULtd9d19md6w+kHvGepy+bJTfETMyz6oUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341780;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o8Alfs5plZEbKY/2Z9oxyRA1BJPK2WE/SSjMXnxF160=;
	b=nsF3bOOkTFNpVINebfaDc4sdnR0ZGt+QtoXc4XvOXA4FLDTw/+AJHcmbKroxFnOHCMLO
	 lfxg5u6AJl18aiI+lSKkM0UuhS1LUpcGPKVJUMmB5hJJ60G+bXrmw4WLeooIdvj2sMMZi
	 LzqQQj8xPRZZ6b6B7NJSunpawz5ni5NdCwcja7vKfgygquj9ixgEtts24xjIVPGMAyLMA
	 Mk7dXzNgW4ABqa7wgDtm+RlzekpId/ip+F2J9IvpUMnENq2prt7gMX96S9dnvAstdnrSk
	 hwOpPv4bNQF2PAxkh3cTu9QVfnl1g2u+9qhMRpfX/fK7JvqPOkp3y7XH6dK7sg+TTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1xir9wj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C4606A31D;
	Tue, 15 Dec 2026 13:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1xir9wj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895541F01564;
	Tue, 15 Dec 2026 13:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341779;
	bh=o8Alfs5plZEbKY/2Z9oxyRA1BJPK2WE/SSjMXnxF160=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R1xir9wjzGJ6CZD5QiRbfmUyx8Q07GaKH9IEjiMLN+Q1xdKvQJSq6Ql1zqxxS0qOM
	 wuOet+g1QUyDbZbiFSkJ74PxeQ0RguoHrqn+Pao+8QrIXkvQUX5Fp9dFYM1FGZN4kB
	 lNeSFX5aovta12gIJCg5cv2ymWXKG+0dsAVUmOU/vszcDZejjOCQk482eKXMgpWsfD
	 aqj0XqdGLf+GyEhtDbp4gOUvI3qjRjam00vXjuzB5NnlL3P5H7fqIZXSWmxJ5dXX8C
	 RXOeannpP3cGgMQF91PKigtPkoh8c2oFXUczyhSaGjLhv+Cm214urf+mApZgeweWjz
	 qLBRI0Ktf/4JA==
Subject: Re: [PATCH net v3 3/3] bnxt_en: Return XDP_TX fragments when freeing
 a TX ring
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, michal.swiatkowski@linux.intel.com,
 ajit.khaparde@broadcom.com, somnath.kotur@broadcom.com, horms@kernel.org,
 dw@davidwei.uk
Date: Tue, 15 Dec 2026 13:36:18 +0000
Message-ID: <179734177811.3136.11441517660048962287@kernel.org>
In-Reply-To: <20261214133447.3099126-4-bjorn@kernel.org>
References: <20261214133447.3099126-4-bjorn@kernel.org>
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

- [Medium] The commit message and Fixes: tag describe the bug as limited
  to the TPH queue restart.

--

bnxt_en: Return XDP_TX fragments when freeing a TX ring

This patch makes bnxt_free_one_tx_ring_skbs() return the fragment pages
of in-flight multi-buffer XDP_TX frames to the RX page pool. It also
changes the TPH queue restart in bnxt_queue_stop(). The TX completion
ring free and the TX ring walk now happen after napi_disable_locked().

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
Does this branch also fix an older leak on the regular close path? The
commit message only describes the TPH queue restart.

Before this patch, the walk skipped XDP_TX slots on every path.
__bnxt_xmit_xdp() never sets the skb/xdpf union for an XDP_TX head.
bnxt_xmit_bd() only records the page on the frag slots:

drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c:bnxt_xmit_bd() {
    ...
		frag_tx_buf->page = skb_frag_page(frag);
    ...
}

So the existing check stepped over all of them:

		skb = tx_buf->skb;
		if (!skb) {
			i++;
			continue;
		}

The close path seems to have the same problem. The hardware TX rings
are freed while NAPI is still enabled, and the walk runs afterwards:

__bnxt_close_nic()
    bnxt_shutdown_nic()
    bnxt_disable_napi()
    bnxt_free_skbs()
        bnxt_free_tx_skbs()
            bnxt_free_one_tx_ring_skbs()

Three things use this path:

- ifdown
- reset, through bnxt_reset_task()->bnxt_close_nic()
- attaching or detaching an XDP program on a running device, since
  bnxt_xdp_set() does a close/open

If multi-buffer XDP_TX traffic is in flight, the frag pages are never
returned. The RX page pool is then never released.

Frag transmit, and frag recycling only on completion in
bnxt_tx_int_xdp(), both came from a7559bc8c17c ("bnxt: support transmit
and free of aggregation buffers"). That commit landed in v5.19, well
before fe96d717d38e.

The commit message does mention close, reset and failed open as running
"the same walk". It mentions them to argue the walk is safe there, not
as paths that leaked.

The patch carries only this tag:

    Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")

Would stable trees that have a7559bc8c17c but not fe96d717d38e (6.1,
6.6, 6.12) miss the fix for the leak on close, reset and XDP detach?

Only the bnxt_queue_stop() reordering depends on fe96d717d38e. Could a
second Fixes: tag for a7559bc8c17c be added? Alternatively, the patch
could be split into the XDP_TX walk change and the TPH restart reorder.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214133447.3099126-1-bjorn%40kernel.org
