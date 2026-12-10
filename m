Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892222;
	b=nxqQSbcGUto91D+HRCXV0tX7emSW8y1A3/OCkk40hSRcJot1x/3Ax8RUPUTnqDuBCHzr
	 /EJdX6N8vM7bnyBZWPSa0ZxPzc/monukWk4gWX5ddiQ6ouIOgiBz9xQgmba7eqnOYV+pR
	 VSAWO3XgRFMCWFwthTvy4qMjWDsnNNhIk7cLDbrgrXpFwkeCqPgGmmIX4dDjy00ElE+QU
	 0y0TzLcUPlUBrtAedbBb2EV6uLyZQEfQ8toR5HPG7wzzCu10npiQeuSVr9GTgy6OK0bQa
	 3SPb0GOiJ9xqXx07iEV+jHGz4ktAtVXaAjw/15ngJJKvvwMZx9GrXdw8aCFFB4qXaiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
	b=SQ1PnBofsE/Ceg+Nvqn7dISluojfUkbmU1O2RJbm/eKdWllkSroWE1Wcowf1+/ZRD3jw
	 kh+Rvfpy28Cx74bVDt4lMH7MLFXvMVzFvW4gYC427HOpEaw9zX4Wd5walL2dc9AGF3bgC
	 a54tyxyVxR50n4sDNNPhwICP3ntHnNkfKSoQDDbJmF6zkVC6xBuMMNOzk9VmhYnsSKQ9x
	 CIbLR6PfO+BwdfPsho86H0zGXiCzeFNqAAkzswAo/RqsGzxDXod3rBS/QcLkUzbwRvLAA
	 WgpmNWRMUSDwHpa5k06ypYetxSOUQElwuIHo8ZYyUV12aW4M50f2lgk5rz7T5CJy1Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YcGINmO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DFF606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DFF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YcGINmO6
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so8625a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892219; cv=none;
        d=google.com; s=arc-20260327;
        b=XKAbeEc/IFQ39ohEGcbeirNEzRXVWPYJXbf5nKm3UjpTj8mVz6UAmxkbYsVSzShGm3
         gesuaiU8icUfN9h982GBnbIwRtl27+YrCA/zupAmBfJaYbhVxcqvQm+CgVj88CMqnIsF
         Yz6MJpb0LCP12fRhP+i7lMkczCVpRjzCQtxlx4MGJ7hE4KpeP97AvNusIvReAIuSAvoR
         L8nUsvB55JfYMdQnyOzRCrvtm2Nf1b4zPDNpFBuLsswJLc8/S3DdE6M/Lrj15kbLNUOd
         AZdVUG9V9Lr2OoCVtHxy4yJZvfr61VKUSi14/0PgsoKocQmIwsFVNONkLYBv3u979q7G
         sjEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        fh=SY38BlIAWUU/Ww/vj/v5/QFsVAnMegi9P1kyGfiZp0k=;
        b=P/Zf0SNK3dn6Z8iMOFhhVI6oCm2hbHR8YoPoVxMUGFpWm9eztfd+ZTqQpH2c6xv6yZ
         oyGpKocMAU/IimFXN72HYyhdo0+36rU1qwQYbQUTG4fxWm2h/T3HF2KOuSi2xgrBf+JX
         OjOmWVKOuQQUF3sRrIvD9dRTbb9JJViempdjujDn54DDDubqdzYfPMcDsVv/bps8y4bN
         1td8HASY6NG/Lx6sGJgEog35GuSwvtt5kp2B/rfrVXnc4zPODgKQr/nE9XpeRZWDBQ/Z
         hXDnY0ef6Yew56b0DGJYN3w4hgKdGe8dEu962GEy2ixjM9xgLRTj+FpPplGGdGwdRf58
         u2gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796892219; x=1797497019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        b=YcGINmO68v121HeVD7EDnM/Zt9tNFcoXqYj71Fn5orL/8qFgLykkRWKi00Rp5XvoWi
         R8J8VbivnSha96BT2q3im/nPnAtCvbJb3QkocqLsAwh52wOZboXTzTFkpbsAzzTI17gJ
         elsdIkWenu9Sq5DPJbZkJZJvuAHTrqtTdAQ4d7FvU1AIeZxZiICmXIfh1nhgRIIkMQR3
         q5ToMNfUXHmb+1fH+7PhqXgdjLTnx2Yr5A3DHUGoNHesrF+uqUDpa6QHvHsb1QrRbipp
         uo5eWr6PBZ7cxlHVLjcXg6FCVc3g92QikUxh4mLXpAvG5CCnBB8VdeZRYcRur2sczvhm
         u7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892219; x=1797497019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        b=ASAGUr6CKwcEVdMLkgbmMK+9Xf9skSmcRwxqwuRpiBcbo/nzCunY2TWmMe5hzF+g8a
         3riJK95F0eOWsou2+it/Yc0aAF+fKSSGjNZUV4ThBidDmc4Lvs+PxezT8pQGUHPuBe32
         YZ5rWCPzXUlbsBkMg6Kadn2F+FutDosLkVeEz1v9wXwJcM5RCO+C7pWEtVEnPVBGUIm1
         mnIH/oBjbkIuPMGfnbaLptIiltbBixk2ertjYzBx8PUCqJjyO46+F+DgbueUOTXG78lh
         j20gg0tktauIcjH7EqXh3FSwwINKetVclT92+36e8mT4Ut27HAVBMAnqeupWA5y5Qn5g
         d44g==
X-Forwarded-Encrypted: i=1; AL+hErENrGiiDPKk0jJQVIxPrzyBKcXkDIC74VBuUPDbhi5VA4BxeBFtf41xUri0TDrU+7aUO6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaX/bPZQ6cOcUMyggBmzD2AWPLnvpLJvAXGAic6ggg417wTXcD
	bccrtWl5JaaHDR5+WT8OqKnlzalWJUC59Vxeg2vXZ60X6ylinKKo2MqZE5zuxF/7uhB0C7HkNZt
	SVszteI7NHgoB6QL6PvhWp1acXO7c/wtEOtdRZ5b3
X-Gm-Gg: AZFdTZdAw1eTN/on46+5d9/Sm19FJZ9ZE4AvuCLB+mt+CkYLthRsG1vGmP99qs3yIi5
	TwZRwGZMUJMG/Tt/64T3FvPdDB2kgU69gVaCYvv3Rmejbaz5n7yayw/39JJS7g5SVzz1AXutzF4
	8Auugp/SEzwLbQBeM9x1h+CiPtJX5jiKC1t6fHhMF6DMkDxE0pbQGv7yb3bjsIwBWhWP8RzaapB
	EBL8FwHPua3LhfKgYwA7j1AYwU9kh/TPYifTBbWWy9EX2Ux8wnUV+m/EOqSKGVNyHXyqQQFGFVU
	JzHGyWq58D5kySE4GUaiJA2K/tFZpL4ztSi4I9uAtxZxsa79Nu9TQjonIhSqHeCMaLJkBC9iJ/o
	hy/poJG0vf0PqQJ4ELwZO5fzdcu+xCtjgAETq9yop2WHPiHuUQFzxuWAvc46gXvLTOmTzm5/Ex8
	JSsm5Eypq4pCG4hua+D+zLDEJAsk8ptB7PGvQqRg==
X-Received: by 2002:a05:6402:20d8:10b0:6bd:2ed4:d0f2 with SMTP id
 4fb4d7f45d1cf-6c0122b5387mr21318a12.24.1796892218904; Thu, 10 Dec 2026
 00:43:38 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
 <axpc4ydPE1k/ezUA@gmail.com>
In-Reply-To: <axpc4ydPE1k/ezUA@gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 00:43:26 -0800
X-Gm-Features: Aa3M54pxYjh_lHbHs2F9BQQsRCXkMz5MfvsyyWC6O36oee7fk78wQjPTyMNeCWg
Message-ID: <CAGWr4cTpsBU81aVacNOHAYbkyXK0Z-PdBmKcNRuiQp1tOon9hg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:04=E2=80=AFAM Narcisa Vasile
<narcisav.kernel@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:06:57AM +0000, Octavian Purdila wrote:
> > Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> > fragmentless head sk_buff on napi->skb whenever incoming fragments merg=
e
> > into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
> > on the cached skb before the next napi_get_frags() call, but does not
> > clear skb->unreadable or skb->pp_recycle. When an unreadable or
> > page_pool-backed skb is cached and later reused for a readable or
> > non-page_pool packet (for instance on a shared NAPI instance or a drive=
r
> > mixing readable and unreadable descriptors on the same NAPI), leaving
>

Hi Narcisa,

Thanks for the thorough review and the Reviewed-by tags across the series!

> Are these scenarios currently reachable, or is this theoretical?
> gve reuses napi->skb and can mix readable and unreadable buffers, but
> as far as I can tell an unreadable napi->skb only got reused on the
> header pull failure path. I think patch 1/8 already removes the only
> way of hitting this issue?
>

You're right about skb->unreadable specifically: once patch 1/8 closes
the napi_frags_skb() header-pull failure path, no current in-tree driver
passes an unreadable skb with a linear header through napi_gro_frags()
into napi_reuse_skb().

However, the skb->head_frag / skb->pp_recycle part is reachable today
via tun (IFF_NAPI_FRAGS) with generic XDP:

  tun_get_user()
    -> do_xdp_generic()
      -> netif_skb_check_for_xdp()
        -> skb_cow_data_for_xdp() / skb_pp_cow_data()
           (allocates a system_page_pool head_frag=3D1, pp_recycle=3D1 skb)
    -> tfile->napi.skb =3D skb
    -> napi_gro_frags(&tfile->napi)
      -> GRO_MERGED_FREE -> napi_reuse_skb()

Without rejecting skb->head_frag (and clearing pp_recycle),
napi_reuse_skb() caches that system_page_pool head_frag skb on
tfile->napi.skb, and subsequent tun_napi_alloc_frags() frames reuse it
with regular netdev_alloc_frag() frags while pp_recycle remains set.

So patch 2/8 still belongs in net for that path, and keeping the
one-line skb->unreadable =3D 0 reset next to skb->pp_recycle =3D 0 avoids
splitting a trivial invariant fix into a separate net-next patch (happy
to drop the 65249feb6b3d Fixes tag or split it out if maintainers prefer).



> If so, it probably doesn't need backporting, so maybe drop the Fixes
> tags and target net-next instead for this one? Either way, the code
> looks correct to me.
>
> Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
