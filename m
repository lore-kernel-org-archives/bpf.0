Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760543;
	b=BxvANaNBfHDTN7w7wU74oMSBvhc5hRHypr+bAu4t6TRC5A2etzVbyHxXZnT94RJ5Q1WH
	 EWAYLMM3b9rGCN7Gl6Wh77pVU0A6DkGbWick70xlRAAi9ZgWS/OtUhaXjq2nlHz1NO7bl
	 XgYixkOd1lZqT8PnGhYYBdL9wQOHxQ8jujslW7ZzaFp2JEkLnNkm5B/NnsGTaNKJ8CSlq
	 brH4iV07QvHjrqhotfgGRcJJs+PWNJWs611m9SVgjk1o8ztR9pYSRHimAEmoJp9Rvq7hm
	 gWoiIpwvYLM8/AVFzOljB+88Akh9jm0DykMBxoJ2cOfWzPC24OsVXVa1ZIVut9Weo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gT5Fi1j0h1RDxlGg0+UWBgd0WkTk6Agk1Sgny6jm/RI=;
	b=MZ+myC42dMga8LBfR6qeYFHw8HzyN2cCUAubMrfnRA2e/ZsnIOWsPlc/wghLZjI030lg
	 jc3nbyncYBhBEEANXrCI8e8MuWT6sNkgxkVjMaVeA7ragfMMngUdHxF7cBwa0xVqg9BkU
	 yEq+0paDLRTEhkh8RwTwQ4Q9DFdNixfXuNcmaJveHVbqv3FVciL1gwMAhX236QVxQxhZH
	 aUM3vwD9UczfT0IXk4trgDUefxLqEfYo7Wl8g10+zBLIwo/7R4raGbTk5cFYT3zy5zybe
	 gm5yG2SzNvSLW97iVGs6ivrJpZzO0gSBXEuuZJv7MqLp1/R6x76bF4EaziiCiMbeBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBQpropt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F71606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBQpropt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8526F1F00A15;
	Tue,  8 Dec 2026 20:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760543;
	bh=gT5Fi1j0h1RDxlGg0+UWBgd0WkTk6Agk1Sgny6jm/RI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dBQproptH9CGSF/l350/moHA3D5J0PLUINMbStXp3fUaKUDYTvyIHwCWF3XXr7jsJ
	 XttvE6ixTZEqRgkGB0vwGPnhl2puwthdQ7Ab+YVE/nJ8VJR455hm7e/XEXZW/z3jOo
	 DcdU5h6LburDrdXfpZPZwP9vPAXWgZr74BEuR1Rs469damTxddH6HXfbioZA3N76gm
	 YYH/cnm/TCrgq2znrmTuc/d7O8bxL3AP8NKr+tUUk9JRmoAMd4Q++O+/FTewO/dGYG
	 QEdLqqHZhowic1lRHLQspQqxtwzjS7Ctb1cO+dx5+PlDSEAN8MKygUL81Swjk3fr+i
	 DJGOIIunXrvOg==
Message-ID: <sashiko-outbox-257387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/8] net: gro: reset unreadable and pp_recycle in
 napi_reuse_skb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <85955fcda28a7cbb8082cde1fc34b73c9ef0c95e.1796673102.git.tavip@google.com>
References: <cover.1796673102.git.tavip@google.com>
 <85955fcda28a7cbb8082cde1fc34b73c9ef0c95e.1796673102.git.tavip@google.com>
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
Date: Tue, 08 Dec 2026 20:09:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: gro: napi_reuse_skb() guard can simply reject
  skb->head_frag
--

commit 01d54e2d2412983fba6eb4e0640a826a06079560
Author: Octavian Purdila <tavip@google.com>

net: gro: reset unreadable and pp_recycle in napi_reuse_skb

This commit clears skb->unreadable and skb->pp_recycle in napi_reuse_skb(),
and frees the skb instead of caching it on napi->skb when its linear head
is backed by a page_pool page.

> diff --git a/net/core/gro.c b/net/core/gro.c
> index fb730017fd3ba..1e0df5e1ba45b 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -681,7 +681,10 @@ static void napi_reuse_skb(struct napi_struct *napi,=
 struct sk_buff *skb)
>  {
>  	struct skb_shared_info *shinfo;
> =20
> -	if (unlikely(skb->pfmemalloc)) {
> +	if (unlikely(skb->pfmemalloc ||
> +		     (IS_ENABLED(CONFIG_PAGE_POOL) && skb->pp_recycle &&
> +		      skb->head_frag &&
> +		      page_pool_page_is_pp(virt_to_head_page(skb->head))))) {
>  		consume_skb(skb);
>  		return;
>  	}

[Severity: Low]
Can this check be simplified to skb->pfmemalloc || skb->head_frag?

napi_get_frags() always allocates slab-backed heads with skb->head_frag
cleared, as checked by WARN_ON_ONCE(skb && skb->head_frag) in
napi_get_frags_check().  skb_free_head() only recycles skb->head into a
page_pool when skb->head_frag is set.

Rejecting skb->head_frag directly covers all page_pool-backed linear heads
as well as any other foreign head_frag skbs.  It also avoids checking
skb->pp_recycle on every GRO merge in page_pool drivers and drops the
virt_to_head_page() and page_pool_page_is_pp() lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796673102.gi=
t.tavip@google.com?part=3D2
