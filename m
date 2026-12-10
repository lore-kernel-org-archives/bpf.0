Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934744;
	b=yUCWPtlpKi0l3/y1F7vwjUUHLHPu0F1qSRK3CWQkKMC6PkAhoeDYHQ8HzFu81WNNFCw1
	 z5Hoac5FfGxfAjI2zVwIFCGiuT0lltZ1U3OJjDbdHThzR1gpTNQc01B14/a7EWvdG0QJ0
	 5jSR2rdRoQNQ4VSEqd0jO9WDG4xFybZzkbXaoY87I2hv9I+VJdcLwzM8cqnHscPGyvK4M
	 a/ohfefBLsYTQEHMgjJ/GiT2YWilYo6Njlen4C9NQzjOENhth6z8gcn8esFMHANr6/bUE
	 vvr3KnOQaDkOsXjH6p7bD2z3JLS2NBTjjal8bR1eadIxAbjZge+Af6veCsNEn3P1IRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
	b=o1I2eRakPFXGKRVOJCuaFWUkibff/BF/RZM8ik4DYrCy4uXsoG9teR3Iby0k3jPQxtVA
	 dNuWyStGyZ6Zc6UCQFnhJoYitUwZO/vdKsfLaWAIm/vSIHXoDeYkBZQVvVYudC0fGuydr
	 Z7oNv7epCOHZ9p3xd9n4y/sGYwxc6uCl+Z9fqnLDCBiqIoVxXTlHxjn434+4hPCxGrkPJ
	 /cga9n32a9ln1iL3eD7HzEI/aLXWHimyb9sUgHRlwK28y7p+9Iw6zgcXjvKKmiLGUEhO8
	 3DprLOWWMwTUbdEYoCGrxkCIQqAAm5a9qfgNCpNLsUEEfAI6cuJ/RcZ6fexuY+VsN9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="X/6dZhtH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB825606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB825606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X/6dZhtH
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so484a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934742; cv=none;
        d=google.com; s=arc-20260327;
        b=WXMzU1ceiNuiPLG0gIgtDF6TxhEgiyQ4Y1vGU0dBn+I78I3mh/5h4uAIPwUVjyjlVE
         AwdPmrAihsjtb764uS2EXeadQ2geqhaF710T+fWDDnr9E+3kl6sRaLBmt8aMuwOXgqae
         7s/F8PvCQEgxcTNoDVkoTp2mQFwRz0snc8n0ZyqSHn9kBGbcM1RQJzMQovNIuAPu4bf+
         webH3NsC3IpANLldKZrCbnLTrrfUQ7CtdFV3MjG2jrKZYXGyoX8GXeTcfHFcRArKuMvA
         9ae6PFPzmH68E+hUGD2PpJ1q88wTyc25xYYoKTBrIXC76PKeX3mrIq89y9HWJxVbm38g
         guTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        fh=E4PYrDXHTjWQLMltkrsIhoSk46bM55doN/nXLd6YBss=;
        b=KXGUxt1c35pTjh2FOqVOpUY8FCgZzzbmvgr9zv8gIXQYx8Uz6TGQLrfqegOyviZ3S7
         W5MTn4kzFBFoa16VE2HVkmrLEePcdSyyQkXXOcESitwYhLOBxRcZHbP0+rGgJfmw9kxK
         rPPoBQdHJhM8l9NFTaXMmHXc91xw2mRiqDQd8+VO4I2DcoC1fAay1L3A/42kF9Zc6Vbx
         k+7XJwA7HbHuDrmVzPlHhVS7r/u0iVi1p4Kh7Neb26DmucwNXi5cAIOMCsEIX5FRZmLd
         GRz6tyxBlBs3ZjLQxZlHEKsdgf/wf+OzwmxRAdMtlqEAnGQb7wkBRbytI0/jPezO0n5x
         9eaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796934742; x=1797539542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        b=X/6dZhtH0rta9lJGga6QkoBF8MuguhPpRunrz/l0C+8/pebgi1FRBdtP758C9gvjgX
         caGCUkh6HfjQODsWlqvEnMxx0iUzDdsVOIm/9ZxYA9eDhQeG/4kc5SIX8OoNsOZT55dR
         sb4kHk4fybJwGuZ3tMjv/7ZAdV5XvFKtQyZ+0wMxqYScLBrJeCALHOfpACV5AwZvCK2Y
         /SnQDopKQ10A+NveS8g83HXvUECkelG+9EkD6D8vz5dfM+N7SGubYOE/uNPWt19xA5go
         ri6wUZyTpju+nBj/6p8OV83juNwRO3yoojzYr4BLeA0sskjtkvqIoHjtaoPzcn5lYSie
         9jTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934742; x=1797539542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWQWpxHv+8GIv2RA75Ggpb6Ew4l7erndRaVjxp5NKuY=;
        b=cXVOk5xJBPwJH+4+pT/kBPIlTweRcEwDDnbt5WSZp6hn/p11JkU6S52l4el7QSyMUk
         eJXCe/kGZRxgT4RnS3YPV4ZoAZyLawyLlZ2WK7PskdSa5jHp0NQGIYpV/05HC5wEQocU
         napQBpKMkAuxLLj7k4+znSzk80wHScja5ImHGam43E3jNVtgG2gLSicAwHZWaC485VxX
         2AJriVaW8VP68iZLYYJqloNABzJnitN7sNmdQmiKNg+/QjNbS0FBjjkbdxzH3M/xubHz
         4Ef2q5JLzkldeTY1ekdlzN6hvbPqbftpTUGV82phrhMwDfHT1BwH0l8G/vyxbZKQjbbQ
         t4uQ==
X-Forwarded-Encrypted: i=1; AL+hErHmygXRful5T8c4mtno5lXQzLQN0GS7Z8sgxx+ULiC2R/ktNTo9ILywMJP8m4IkqDawjzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqVdD0+UpSXwqaRGrSn2gPddVeUXqz61L77k4QGZRGXk6Zxk5M
	IG/c38LBnCTvzhkIZfgpjHPAoJC1h5WU2L5KdnJEv+4Aj3bNdIXTIqkBpa3i16ZkjMwKGbsKsUg
	CaZARbHey3UAgfjYwhX2nkntbYGbDN1g6KgwMulmf
X-Gm-Gg: AZFdTZdec9RH2sNDTE1M4olzhO0C7zokHOcPsJAdZF8cEWvj1sZyB/3OEvV1aoIyNc2
	w2XrW6OptVo0vomMiYMYPDwDbjk826kLS+2acdr88ksTWDF580f/iGBX4NXvU6YaP+sM4tfk9gc
	qFmm+kJsBVKlkX3T1ikrhPHMF7Oi/FH0rs1ijHd8N6dflZJKvy2EdhR+Z5v7CxELxrHTn1N2Rko
	9V0iDM7XlTEn4DNcXRtaMYWT0rhXIhZY3HK8/ZMnS1d3KkXO8kEG1B6YR3eI7h7nTIVQdE3hjmd
	UhZ5w8vQeu3sXU2BSurf+Vg1yJqs3E1h0y6xpMY6I7OmHXz2O6GtJpae35muhOaG2p1bXbEgEXd
	yfSUU8HOOymqcF4P2sN6VEGb6IxOEkdsVU2bxXXiDnFhOI8xBLQs1rce2i8dolZcHT2hfdg2CiN
	XWK/DzWtrcO75BUCn/kl7RYC03UfbkXdfIKuHksi+fJKM5BZZHtZMwFLC0eNQZ5P+EXNB4mw==
X-Received: by 2002:a05:6402:f:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6c01419213bmr67009a12.33.1796934741779; Thu, 10 Dec 2026
 12:32:21 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
In-Reply-To: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:32:10 -0800
X-Gm-Features: Aa3M54qgc_RcsI2C9YLj94bnspNgLALjgY-MI4LRj0Vmqsb0AOiP1q1l7Iccycs
Message-ID: <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:07=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
>
> Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
> already carries an unreadable frag_list into a freshly allocated clone
> skb, clone->unreadable was left clear.
>
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and compute
> clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
>
> Because head->unreadable can now be set solely due to an unreadable
> frag_list member while head's own frags[] hold readable pages (or vice
> versa):
>
> - Recompute skb->unreadable via skb_recompute_unreadable() when
>   frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
>   after trimming in ___pskb_trim(), and after carving in
>   pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
>   remains on a readable skb, causing spurious -EFAULT on trimmed or
>   extracted datagrams or allowing skb_try_coalesce() to mix readable
>   and unreadable frags.
> - Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
>   via skb_frag_net_iov() instead of unconditionally dereferencing
>   frags[0], and walk unreadable frag_list members as well.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/linux/skbuff.h   | 21 +++++++++++++++++++++
>  net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
>  net/core/skbuff.c        |  4 ++--
>  net/ipv4/inet_fragment.c |  7 +++++++
>  net/ipv4/ip_output.c     |  1 +
>  net/ipv6/ip6_output.c    |  1 +
>  6 files changed, 61 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b4031..b7e0307a42c82 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4241,6 +4241,27 @@ static inline void skb_frag_list_init(struct sk_bu=
ff *skb)
>  #define skb_walk_frags(skb, iter)      \
>         for (iter =3D skb_shinfo(skb)->frag_list; iter; iter =3D iter->ne=
xt)
>

First, I think you're combining 2 unrelated fixes in 1 patch.
skb_recompute_unreadable and its fixes (for skb->unreadable
inconsistency) and the other for dev-xmit ok. Break them please.

> +static inline void skb_recompute_unreadable(struct sk_buff *skb)
> +{
> +       const struct skb_shared_info *shinfo;
> +       const struct sk_buff *iter;
> +       int i;
> +
> +       if (likely(skb_frags_readable(skb)))
> +               return;
> +
> +       shinfo =3D skb_shinfo(skb);
> +       for (i =3D 0; i < shinfo->nr_frags; i++)
> +               if (skb_frag_is_net_iov(&shinfo->frags[i]))

Lets stop using _is_net_iov as a readability check, especially with a
patch series that adds some readable net-iovs on list. Use
skb_frag_address_safe here. I think it should give the same info with
no more negative perf, I think.

> +                       return;
> +
> +       skb_walk_frags(skb, iter)
> +               if (!skb_frags_readable(iter))
> +                       return;
> +
> +       skb->unreadable =3D 0;
> +}
> +
>
>  int __skb_wait_for_more_packets(struct sock *sk, struct sk_buff_head *qu=
eue,
>                                 int *err, long *timeo_p,
> diff --git a/net/core/dev.c b/net/core/dev.c
> index 3202166848563..22990226848de 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -4168,12 +4168,36 @@ static struct sk_buff *sk_validate_xmit_skb(struc=
t sk_buff *skb,
>         return skb;
>  }
>
> +static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
> +                                  const struct net_device *dev)
> +{
> +       const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> +       const struct sk_buff *iter;
> +       int i;
> +
> +       for (i =3D 0; i < shinfo->nr_frags; i++) {
> +               const struct net_iov *niov =3D
> +                       skb_frag_net_iov(&shinfo->frags[i]);
> +
> +               if (niov && net_is_devmem_iov(niov) &&
> +                   READ_ONCE(net_devmem_iov_binding(niov)->dev) !=3D dev=
)
> +                       return false;
> +       }
> +
> +       if (unlikely(skb_has_frag_list(skb))) {
> +               skb_walk_frags(skb, iter) {
> +                       if (!skb_frags_readable(iter) &&
> +                           !skb_devmem_xmit_dev_ok(iter, dev))
> +                               return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
>  static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
>                                                     struct net_device *de=
v)
>  {
> -       struct skb_shared_info *shinfo;
> -       struct net_iov *niov;
> -
>         if (likely(skb_frags_readable(skb) ||
>                    dev->netmem_tx =3D=3D NETMEM_TX_NO_DMA))
>                 goto out;
> @@ -4181,14 +4205,8 @@ static struct sk_buff *validate_xmit_unreadable_sk=
b(struct sk_buff *skb,
>         if (dev->netmem_tx =3D=3D NETMEM_TX_NONE)
>                 goto out_free;
>
> -       shinfo =3D skb_shinfo(skb);
> -
> -       if (shinfo->nr_frags > 0) {
> -               niov =3D netmem_to_net_iov(skb_frag_netmem(&shinfo->frags=
[0]));
> -               if (net_is_devmem_iov(niov) &&
> -                   READ_ONCE(net_devmem_iov_binding(niov)->dev) !=3D dev=
)
> -                       goto out_free;
> -       }
> +       if (!skb_devmem_xmit_dev_ok(skb, dev))
> +               goto out_free;
>
>  out:
>         return skb;
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..c854bfa850f35 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -2822,8 +2822,7 @@ int ___pskb_trim(struct sk_buff *skb, unsigned int =
len)
>                 skb->data_len  =3D 0;
>                 skb_set_tail_pointer(skb, len);
>         }
> -       if (!skb_shinfo(skb)->nr_frags && !skb_has_frag_list(skb))
> -               skb->unreadable =3D 0;
> +       skb_recompute_unreadable(skb);
>

So everytime we do any of these skb modifying funcitons, we do a full
skb list walk? Wow.

Also, what if the skb is on the skb->frag_list of a 'parent' skb.
Don't we need to go to the parent - and all the siblings - and make
them unreadable too?

I think we need something more efficient here. And before any of that
is done. I'm not completely sure this is not a hallunication. Is this
actually triggable with a real world scenario? The AI says it
reproduced it via kunit tests, but that doesn't necesarrily mean a
real world scenario is possible or likely, no?
