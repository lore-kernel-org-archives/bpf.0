Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728147;
	b=nTD+98WWc7x4N6vwf5KxGf/FSELvcmjWHAzC9WSu9bpnaoYL63PLWHXVa4PnWfWvhnJY
	 DdxpafCpED8dtdsT8WM6XGV++2mCzOwuPSS/6kX5AVPxYZYcYsyvtVwQn/i5uJ3JbZAKe
	 mOdcoaDODalEmH/VJuLoITIP3Xrvd2+ghBUy2Z1AyAOkBFMKLhMGmbl4Jrzg5USgbZMi5
	 CkMVoptKghkhPwik0z7xuSqmjuCFjVDEIxwH/rdIPXkSS30rlDxa740n3gpz/17pGVZ9c
	 YNId5PQNVIa1upnatqE9Oof5N4PdMA/dSm8/HWZj+ofCbuITE8leOBsR02pofmQeBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728147;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FFTkfKtgSAtZmx86Pw3zjMN5di4bIVg2Z/lILrn8He8=;
	b=0oBG5OtvIx1AJiZ5Yp7hpz3bblaj7Ils7PEETtaDnte40BPEEyvjnA3+tsSFOEfg3ZVL
	 hYP7BM5wzhMsw12YaMtiCG0LD58ctpge9fC821x6+OjCOTSLXO+5PzqPf9cPxAwZj9qjL
	 xqQJgoiq7aS66Gn+AY3xCfU7w4VRRza47QMZswwkvJHLHh74Kh1WKG2wBcVaDRrJ2/swY
	 YzSXAXQymQiM8gBxe/g4mYFPr+mHTtXqObbLwLR1M24SMSLc7cIuxRNbbE+NUFEeMfD0Y
	 zcGlgoKO1VJUHVFQZlCSPLGs94kYx2fYdceq/kErFEOA7vjvNfyurV27s2Mh9D3KjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmrSnnaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6940F606A339;
	Sun, 20 Dec 2026 00:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmrSnnaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABF91F000D9;
	Sun, 20 Dec 2026 00:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728147;
	bh=FFTkfKtgSAtZmx86Pw3zjMN5di4bIVg2Z/lILrn8He8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DmrSnnaSDLWwaAq+98MZwS9sZnShVhYTFY9vcV3kf8ml7xPfIYAFA6pEWgXCZJoAY
	 WyOz1lZVSZI9IScSSXEsqYwnwPRD9jzKMWgnutBRiV8aSUjMgv9pNR3Pk7CudPeJjL
	 QD2CnszXBQ2hcSYDEKJWieV/YvxaxLYu+DFfvSoGX967ndK+KHRDwWZxs5tdanfFIU
	 JCibfc1kT7O+zljFuzhYonMzRSPxRsTFUfG3BQ4+fm7t78VG960mEaFKwohC9EVmZm
	 wBaczRecl9RltMJuzLeTaIXuZ4gtFwKDiloVzz6rxyEf5fv7n/AkmDGc+YXkj78w9G
	 MHFvxvFEDRkjw==
Subject: Re: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Date: Sun, 20 Dec 2026 00:55:45 +0000
Message-ID: <179772814504.3147.1767002209634323491@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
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

- [Low] This finding is a false positive and is kept only because
  requires_validation=true; the baseline decision is false.

--

net: xdp: add __xdp_return_buff() helper

This splits xdp_return_buff() into an exported __xdp_return_buff() that
takes a napi_direct argument. xdp_return_buff() stays as a static inline
wrapper that passes true, so existing callers behave as before. The stated
goal is to let stmmac release an xdp_buff with napi_direct = false on its
queue teardown and reset paths.

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 7f9f4cb7dbd30..8b4cf859658ae 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -546,7 +546,7 @@ void xdp_return_frag(netmem_ref netmem, const struct xdp_buff *xdp)
>  }
>  EXPORT_SYMBOL_GPL(xdp_return_frag);
>  
> -void xdp_return_buff(struct xdp_buff *xdp)
> +void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct)
>  {
>  	struct skb_shared_info *sinfo;
>  

[ ... ]

>  out:
> -	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type, true, xdp);
> +	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type,
> +		     napi_direct, xdp);
>  }
> -EXPORT_SYMBOL_GPL(xdp_return_buff);
> +EXPORT_SYMBOL_GPL(__xdp_return_buff);

[Severity: Low]
This isn't a bug, but at this commit nothing calls __xdp_return_buff()
with napi_direct = false. The commit message says:

    This lets stmmac use the common helper with napi_direct = false on the
    teardown paths.

The first caller that uses napi_direct = false shows up later in the
series, in "net: stmmac: rework stmmac_rx to support XDP rx multi-buff".
That patch adds:

    __xdp_return_buff(&rx_q->state.xdp, false);

in both __free_dma_rx_desc_resources() and stmmac_reset_rx_queue(). It
also calls __xdp_return_buff(&ctx.xdp, true) in the NAPI rx path.

All in-tree callers still go through the inline xdp_return_buff() wrapper,
which passes true, so runtime behaviour does not change here. Adding the
helper first and its user later is a normal way to split a series.

Would it help to say in the commit message that the stmmac user comes in a
later patch of this series?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com
