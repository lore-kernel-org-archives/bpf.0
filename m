Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944181;
	b=kDDT1huPwa7cuinGyTRCje3KNIJWc1f7hEpEfaTod/z3AAVoyzoDoscOqpFuncRyTuAD
	 +LY4c1RGE+KAjnFgxBA6WScoulKAQWAB6IRu80daqB52bI/LdBaafzVnxEvkwmJbi82dh
	 uuatqS6DVeT4ZoszrQKGYzPUfFEr/bGdE9pkMIL4cjS8oMuRqNfxSKee5HY9Kmhtq8MyB
	 39NdRqfOH4oD7Tk3yC6/3GqHWGvon7BSI50IbteoCwN1WHETGsACtFmQVB5hYtTxLorsn
	 9v1pLOn5MIqwn/+mYN5Zd5SbLYFEZGuyTd4vMOB1BDJ/UZbjh7TWbtXvF1OIyAxhhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944181;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2ulUe0KhX8VZYgw6e3YfQ50F8ZRNumFDTaRS8JYkROU=;
	b=xW28+N1zqF5mw/PCEjILGdvWoWBl53kUTacYa/0L0Lal1Gb4mTDwfBgJ1+YA/hgTUuym
	 00Jvbjd9QK+p9jyN7H9TQ34E2I+zSop6eTOGS6IZbOb2yWppgL/mOYbGw9DPuLUMKL5Lj
	 ei11yy2jhA4KYUoP7grPsKxABlQVJE1k6WzvOIVUWyS3HrMQik9lJAuP5v4+LqTr6cyNR
	 XK5OQxB++NOZ1nF4R4JGieOWyK5CChK3WnQvj1T+gsuCGYLfR5xmp0/LCishBlWjgM5WF
	 Mc8z0pUPKSjZOnkb4oOSuRuahS+gn4obM4hFHIkA3ndDtk35a5+GqPBmEcQorFAvweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr4mspah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2564A606A31A;
	Thu, 10 Dec 2026 23:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr4mspah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A624F1F00A04;
	Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944180;
	bh=2ulUe0KhX8VZYgw6e3YfQ50F8ZRNumFDTaRS8JYkROU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nr4mspahMw8HiMB9ZvZLpgIiRXNDFMt/+PEDhYGszB6T0jW4KR41LlzFTV1XGPIjx
	 r60BsCLa7VBrVoOREuO0G5DOX/H473XEX3MuWvR1Zd6VNLSTRcxAd1UMEpECXar+/z
	 qzZSSCm5Yengpj6LuoCp2FfTv+tACESY6yc4d2pLIe1rhdWfsrwDcxeJEH8KxAjizn
	 3qYjVlwPR9QCiiOOf/3fX8M905YMWjNMKud1ArOj2bewMUNrUNIpKl/Jjf4DrAJzEp
	 z2EqA/61RfrXtWGg3jhyGYL3a7XGRBy2As73Z8/voeouRh46YWTLljXmlCwuyXc0nF
	 c58JxVfXhvvYw==
Subject: Re: [PATCH net v2 2/8] net: gro: reset unreadable and pp_recycle in
 napi_reuse_skb
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, sdf@fomichev.me, kaiyuanz@google.com,
 dsahern@kernel.org, idosch@nvidia.com, john.fastabend@gmail.com,
 jakub@cloudflare.com, jiayuan.chen@linux.dev, sd@queasysnail.net,
 ilias.apalodimas@linaro.org, hawk@kernel.org, herbert@gondor.apana.org.au,
 ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 23:09:39 +0000
Message-ID: <179694417918.3148.14078522572484044804@kernel.org>
In-Reply-To: <85955fcda28a7cbb8082cde1fc34b73c9ef0c95e.1796673102.git.tavip@google.com>
References: <85955fcda28a7cbb8082cde1fc34b73c9ef0c95e.1796673102.git.tavip@google.com>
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

- [Low] The commit message overstates how reachable the unreadable half
  of the fix is, and the Fixes: 65249feb6b3d tag makes the patch a…
- [Low] net: gro: napi_reuse_skb() guard can simply reject skb->head_frag

--

net: gro: reset unreadable and pp_recycle in napi_reuse_skb

This commit clears skb->unreadable and skb->pp_recycle in napi_reuse_skb()
so a cached napi->skb does not pass stale flags on to the next packet. It
also frees, instead of reusing, an skb whose linear head is a page_pool
page. That keeps the head from later being freed through the buddy
allocator.

> When an unreadable or
> page_pool-backed skb is cached and later reused for a readable or
> non-page_pool packet (for instance on a shared NAPI instance or a driver
> mixing readable and unreadable descriptors on the same NAPI), leaving
> those flags set leaks stale state onto subsequent packets, corrupting
> readability checks and causing skb_gro_receive() to refuse GRO merges
> due to mismatched flags.

[ ... ]

> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")

[Severity: Low]
Can an in-tree driver actually reach napi_reuse_skb() with
skb->unreadable set?

After the preceding commit "net: gro: free skb on napi_frags_skb() header
pull failure", net/core/gro.c has only one call site for napi_reuse_skb():

napi_frags_finish()
    case GRO_MERGED_FREE:
        if (NAPI_GRO_CB(skb)->free == NAPI_GRO_FREE_STOLEN_HEAD)
            napi_skb_free_stolen_head(skb);
        else
            napi_reuse_skb(napi, skb);

NAPI_GRO_FREE is only set in the headlen <= offset branch of
skb_gro_receive(). That branch runs after GRO has parsed the Ethernet, IP
and TCP headers from the linear area of napi->skb:

skb_gro_receive()
    skbinfo->nr_frags = 0;
    ...
    NAPI_GRO_CB(skb)->free = NAPI_GRO_FREE;

So to get here with unreadable set, a driver would need readable headers
in the linear area of napi->skb plus net_iov frags attached to it.

gve DQO is the only napi_get_frags() user that adds netmem frags. Its
header-split path copies the header into a separate skb via
gve_rx_copy_data()->napi_alloc_skb(). That skb goes through
napi_gro_receive(), not napi_gro_frags():

gve_rx_complete_skb()
    if (rx->ctx.skb_head == napi->skb)
        napi_gro_frags(napi);
    else
        napi_gro_receive(napi, rx->ctx.skb_head);

Its unsplit net_iov path puts the frag on napi->skb with no readable
header. In that case skb_gro_reset_offset() skips frag0 because
skb_frag_page() returns NULL. The Ethernet header pull in napi_frags_skb()
then fails, and the skb is freed with kfree_skb() rather than reused.

The only concrete pp_recycle case is tun IFF_NAPI_FRAGS with generic XDP
replacing tfile->napi.skb. That case is handled by the new consume_skb()
branch, not by the resets.

If no in-tree path triggers it, should the commit message say that the
skb->unreadable = 0 reset is hardening for future devmem RX work? Should
the Fixes: 65249feb6b3d tag stay, given that it makes the patch a stable
candidate? If there is an in-tree path, could the message name it instead
of the "shared NAPI instance" and "mixing readable and unreadable
descriptors" examples?

[ ... ]

> diff --git a/net/core/gro.c b/net/core/gro.c
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -681,7 +681,10 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
>  {
>  	struct skb_shared_info *shinfo;
>  
> -	if (unlikely(skb->pfmemalloc)) {
> +	if (unlikely(skb->pfmemalloc ||
> +		     (IS_ENABLED(CONFIG_PAGE_POOL) && skb->pp_recycle &&
> +		      skb->head_frag &&
> +		      page_pool_page_is_pp(virt_to_head_page(skb->head))))) {
>  		consume_skb(skb);
>  		return;
>  	}

[Severity: Low]
Does this guard need all four conditions? Would checking
skb->head_frag on its own be enough?

napi_get_frags() allocates napi->skb with napi_alloc_skb(napi,
GRO_MAX_HEAD). GRO_MAX_HEAD_PAD is folded into SKB_SMALL_HEAD_SIZE, so
that request always takes the small-head kmalloc path, and the
resulting skb has head_frag == 0. napi_get_frags_check() already
asserts this:

napi_get_frags_check()
    skb = napi_get_frags(napi);
    WARN_ON_ONCE(skb && skb->head_frag);

skb_free_head() only reaches skb_pp_recycle() when skb->head_frag is
set. So any skb whose linear head is a page_pool page must have
head_frag == 1.

That means an skb that reaches napi_reuse_skb() with head_frag set has
had its head replaced after napi_get_frags() handed it out. The tun
IFF_NAPI_FRAGS generic XDP case in the commit message is one example.
Would something like this cover the page_pool case just as well?

    if (unlikely(skb->pfmemalloc || skb->head_frag)) {

It would also catch a head replaced with a non-page_pool page frag.
The current check still puts such an skb back on napi->skb, even
though napi_get_frags_check() expects that never to happen.

It also drops the virt_to_head_page() and page_pool_page_is_pp()
lookup and the IS_ENABLED(CONFIG_PAGE_POOL) test. What is left is a
test of two adjacent bits in the same byte of struct sk_buff. That
matters a little on drivers like mlx4 or gve, which mark napi->skb
for recycling. On those drivers every GRO merge currently evaluates
pp_recycle before short-circuiting on head_frag.

Is there a napi_get_frags() user that intentionally leaves a page frag
head on napi->skb and relies on it being reused? If not, the simpler
check seems preferable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796673102.git.tavip%40google.com
