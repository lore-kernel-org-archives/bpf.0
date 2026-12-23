Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014843;
	b=oDaQeNGXI7k6XHQfXuO5UXtJB3RC8x8cZyXvqu1yiODTz2l8XUdr+VKsbZslGYIY6/nY
	 O1uihWev3/dM2igXp9A8jzobwlkXqnvmb9qhkb/9Bg0Ibbh6e7kYpLdI7KCmHxnMffsXJ
	 v7ngU5mBuNya2wLyHiKw7lpxEuduR2w6KRCSavPhAraAiKqxJSjvF0iJ2Ah5CSsmzCIjF
	 YyGiD9UVLirlQW+IEITzKiePUh9HBUe+XfyNRgCvabwJr8Sl/FswXmRNg9t15CzJBmK7s
	 SLDSK6ZgLdF0P4fX7L33qrTsEYWaQ2LJYEFlqGMVb8EtzYhlSTgVFkBe2KcFfwxRkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014843;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/P7Fscfv7NfU+7EH+DRQuoqqqPF1hliEC5hGofW7HLI=;
	b=J+uXVp388PA9LcotlEUpLLKn4dZ8n56g0FDb2oLU2XrJykpncMRHEMU9S4kcPfl1SP3R
	 ZcZVKysU3IQ3Op7MpIob7tFyoiYyaed1ocy3Ze49i04s0581vkk7NnVEgVOo9Bc/JFqFl
	 CeUIVQmWyFgpWB05YtfkuX9w//IgW2korf8MKbpq+0E/1QchkZQUkivIAQnZzLk0coOc7
	 4oPlZNAvqHYzb843UBpuyMrS/sCaT6V1TAhMbji4jP912B0uNqYObekJk/KdayJiMGtlk
	 g0BxoRRWiPdMSO+k0SBTAXL59XKD+Ila8pUPIz33TjkPRYTw640rSi1bCTKQvBD+EaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epTgXJ1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B43606A31A;
	Wed, 23 Dec 2026 08:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epTgXJ1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4C51F000DE;
	Wed, 23 Dec 2026 08:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014843;
	bh=/P7Fscfv7NfU+7EH+DRQuoqqqPF1hliEC5hGofW7HLI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=epTgXJ1naPMrcHiQm1X52mA4Q0xE1b13itMCQ0mlYvjF2WNAZLGIWFIIv5k1B22XB
	 5y7VK+sIDjTTLm96yFBUqk2TqzzVo5smyaDrJUQO/lGQ4UA5ND5bX1p+XqUhmDGO7i
	 46oeEF7+8yTYhRo5FrapMIqNnamKV0K8vpmKE1+DIri/dHZFvudChskPJ2De8ei4mf
	 4yVgLEWgnl89S3h9dx5CIDyYs75hpgnwV9pLKRXp8p/3JVpd1DRM/rU6vF9NF1poi+
	 BR3St0UYDajNA1/6Thw1ynXdZkVY1hiF/dF+c3eC8nk15e8toPgjS013qapZJlMeSV
	 Mm/N5tyPVx2GA==
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
From: netdev-bot+sashiko@kernel.org
To: l1za0.sec@gmail.com
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com,
 nktgrg@google.com, kees@kernel.org, eddiephillips@google.com,
 maolson@google.com, jeroendb@google.com, willemb@google.com,
 pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 08:34:01 +0000
Message-ID: <179801484151.179043.13385521005262785384@kernel.org>
In-Reply-To: <20261219082030.725312-1-l1za0.sec@gmail.com>
References: <20261219082030.725312-1-l1za0.sec@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete, and its commit message gives a wrong
  reason for leaving XDP_TX unchanged.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch's
  premise, "A failed redirect leaves ownership of the XSK buffer with…

--

gve: free XSK buffer when DQO redirect fails

This patch frees the XSK buffer in gve_xsk_done_dqo() when
xdp_do_redirect() fails on a DQO AF_XDP zero-copy queue. The goal is to
stop leaking the UMEM frame. The XDP_TX error path is left as it is.

> Keep XDP_TX error handling unchanged because it has separate ownership
> and conversion failure cleanup.

[Severity: High]
Is the XDP_TX path really fine here? The conversion failure cleanup in
gve_xdp_tx_dqo() only runs when xdp_convert_buff_to_frame() returns NULL:

drivers/net/ethernet/google/gve/gve_rx_dqo.c:gve_xdp_tx_dqo() {
	xdpf = xdp_convert_buff_to_frame(xdp);
	if (unlikely(!xdpf)) {
		if (rx->xsk_pool)
			xsk_buff_free(xdp);
		return -ENOSPC;
	}
	...
	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
	spin_unlock(&tx->dqo_tx.xdp_lock);

	return err;
}

In zero-copy mode the rxq memory model is MEM_TYPE_XSK_BUFF_POOL, so the
conversion goes through xdp_convert_zc_to_xdp_frame(). That function:

  - allocates a new page with dev_alloc_page()
  - copies the packet into it
  - sets mem_type to MEM_TYPE_PAGE_ORDER0
  - calls xsk_buff_free(xdp) and returns the new xdpf

After that, the caller owns the page.

gve_xdp_xmit_one_dqo() can then fail without taking ownership of xdpf:

drivers/net/ethernet/google/gve/gve_tx_dqo.c:gve_xdp_xmit_one_dqo() {
	if (unlikely(!gve_has_tx_slots_available(tx, num_descs)))
		return -EBUSY;

	pkt = gve_alloc_pending_packet(tx);
	if (unlikely(!pkt))
		return -EBUSY;
	...
err:
	pkt->xdpf = NULL;
	pkt->num_bufs = 0;
	gve_free_pending_packet(tx, pkt);
	return err;
}

On that error, gve_xsk_done_dqo() only increments xdp_tx_errors, and
gve_rx_xsk_dqo() only calls gve_free_buf_state(). Nothing else keeps the
xdpf pointer.

Does this leak the page allocated by xdp_convert_zc_to_xdp_frame() on every
failed XDP_TX in zero-copy mode? One example is the XDP TX ring being full
under load.

The non-XSK path doesn't have this problem. There the xdpf lives inside
the RX buffer, and gve_xdp_done_dqo() calls gve_free_buffer() on error.

Could gve_xdp_tx_dqo() call xdp_return_frame(xdpf) when
gve_xdp_xmit_one_dqo() fails and rx->xsk_pool is set? The commit message's
statement about XDP_TX would then need updating too.

> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..349b42d60fc2d 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>  			goto err;
>  		break;
>  	case XDP_REDIRECT:
> -		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
> +		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
> +			xsk_buff_free(xdp);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
commit message says "A failed redirect leaves ownership of the XSK buffer
with the driver". Is that true for every redirect target?

It is true for XSKMAP redirects and for conversion failure (-EOVERFLOW).
For DEVMAP, DEVMAP_HASH and ifindex redirects, xdp_do_redirect() converts
the buffer first:

net/core/filter.c:xdp_do_redirect() {
	...
	return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame(xdp),
				       xdp_prog);
}

For a ZC buffer, this conversion allocates a new page and already calls
xsk_buff_free(xdp).

__xdp_do_redirect_frame() can still fail after that, with -ENOENT, -EINVAL
for a missing ifindex, or -EBADRQC. __xdp_enqueue() can also fail:

  - -EOPNOTSUPP when the target lacks NETDEV_XDP_ACT_NDO_XMIT
  - -ENETDOWN or -EMSGSIZE from xdp_ok_fwd_dev()

The error label only traces and returns:

net/core/filter.c:__xdp_do_redirect_frame() {
	...
err:
	_trace_xdp_redirect_map_err(dev, xdp_prog, fwd, map_type, map_id, ri->tgt_index, err);
	return err;
}

Can this leak the copied page on each failed non-XSKMAP redirect from a
zero-copy queue? The driver never sees xdpf, so it has no way to free it.

In that case, the new xsk_buff_free(xdp) here frees an xskb that was
already freed. It does no harm only because xp_free() returns early:

net/xdp/xsk_buff_pool.c:xp_free() {
	if (!list_empty(&xskb->list_node))
		return;
	...
}

The core redirect error path seems to have been written for drivers whose
xdpf lives inside their own RX buffer. It doesn't handle frames that the
core allocated during ZC conversion.

>  			goto err;
> +		}
>  		break;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219082030.725312-1-l1za0.sec%40gmail.com
