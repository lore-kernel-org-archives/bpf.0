Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934120;
	b=XvOyW4VWdRqqm1Rt1Hi0tcFfOd4JTRbkGHEff3wLRBOxgd/iO97GxCkFHtfYjFL7D0cX
	 N5VOOJ7TdgIM446uNrdqnfjRmi6DWk2GpKYFPdyhuzXAFyyGxnYzjlSawCBl/+dPylONy
	 72WBnqk0DKWFVdypIwhJ5lAjqCQwjr1sMdAfWc7zYFiveMh5jAmZawdPTxCkwAPWNiaK0
	 SJDEAgn75Pd6s1Xiua3w2AR3URPIAak0mMrYd7OsoYqqbvA/dyJnxHf7iQZgdyHz4JhlW
	 qmkm0cwWncJNG53jld9touLq17UIAve5Yrd/ma7ZOM3ABVOKuxOYv9EEAwrH8prjklw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
	b=FDqoMylLEaor4gQ31ZKyL9lKVSPldEWFKDc1zQw4lDbDCbTCC/wngBlAwxEnccfBYccH
	 PA+zz/dJNZNg8wxC4Gemvcek9WhF94jy+x5MFXalTpX/En/BV+xTfbsaYFmMyU08bgdjv
	 gm26kahMDrWN2KvopyBGksQMbpFg1HduCCozvdlhPh6Nvr79B8YQp+X95UGDxTzVuJXeX
	 xCG2zu6kjddeJ9sjzV2jS0R4PiH23Y78afaqAH5nvInWjim2j71eirRSnomjIiLTbs/4T
	 4oUIRBuJqZpntYNL3Plb3NB1OfRjEvtQI8T/uppWQdpA9N/RS2kZ+pYHZ2bCLOh3jIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8D2KsaY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B4606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8D2KsaY
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so354a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:21:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934118; cv=none;
        d=google.com; s=arc-20260327;
        b=cQZJ7XsHcx0XVefutuwGNbGi25CYDC0BgSYqBETgITTk+Qq5mgBdFVUMoatsLL9EtI
         APsL4v8Sy4qGZukh/BHTzO2+RiR44FJRiihKPHH51ZF6TEdQi4psAP17AS8sNXcQoECQ
         U+Er54MfQaNgI5bNHl4uQ9JRf+m01gZxWJLSzYiHKIq11bouhbWc/tsOlr6Tkva8mKrh
         pI+fb3odZafr3RqQ2DKFpJH+bxi3dD2iH5IV6VAa6GbCa1J6bICESK6znlIuIcN6in1K
         jrqnjhBSfZIyFwLcEEssHzUTmCzt2XSkvy5+OEuXVBbCjtb+Jpl9l6e/4SAHpKN1Ekzp
         cZQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        fh=E/z6BcdE4qaHuq/GXBLuRS8LNCXwWlSOtT3eZ44rnJs=;
        b=BB6823ZeiTKgfYKVL/M0msbvxOZEVUa7VQefJMWy1wspUCZqkTnzFD6YPsdAD6d1ar
         WC796iXrWrSPkW3CJ2i2LYbmvsWzVvRdaVqR01eg2Ygsor0l6mClF4tiBDZUXYBNiFs2
         LD9gek/SRY1i3PqzomQnLSmn5LZ3QdO2KqSwSvo8GYFkZw2WH79lpZfZ2Hf+do5GT7BN
         toLr4iGsE306m9S8P9xgdMEbEi2zzdm0fGBlLhMTuJSkzr/f8JBKWEos9lldv4khCac+
         I0z7dRTwYjw9OyZNFfJHdWVsYL9jILvS3nHtbNtlGNHj1/AeEd9aKqWokoyGxHemyBPv
         yCRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796934118; x=1797538918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        b=k8D2KsaYx4oHr46R02T8Geyce6PJE4svqV6mINLWzedcSIQjcEoBiVLTropZVKmFPa
         aVkN6XleR0W/q6BctDXcDYW18tijo2yGDpj8gunlhSTlx2nVszr20ZWVuwEDA0Is4JQE
         zp8y0HG9iYeK55UN3chsYUlKMhit+XpL+AhQpRrQZzl48AK4jk6OkNpY4uGlN4LbFCUL
         ev5cNYqWQ4qtvL46RfC8J1aBkxxAvJgBdwSM3PH3THaL9OGzyLSaZK4sbj7GNvHcF2OR
         55lmQvnPqmUS4Vrj/qDzVOQpfROZqlMTh61drvs02F45Zdfyn8FrvJIYGy3tztNQllqp
         ipjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934118; x=1797538918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        b=lfkM3gvOMLgbhEVAHg0H9QqZHFFqootiHlQqui8IbGPOqvHM6K3k4HPf20MAH4vNT4
         arqbdNUa/Zxgr8Z0lneKgd4LdEJDhthZ+AGsqF0uJo9w3D6GsrVQwY8vX+a9NXHlh9iD
         AVmcm+yo+onR4FkMnjxblu9HbI215F/zLhE42Qebqcs8dRJSf35tkHBMxUtAOTVSFj50
         lKfpX5pOhFYS47cGCamERLmAuJcq7g9FW07QYSsyyfxTKjJ1KpclcOAzH1khKYHO/2ri
         VtelU1M3UkcY1AKRWlKoUYXTeJEFTJ5AuHIeqKNG95mNqJxxVLlqM/onUwlteVv1hiv6
         s1Gw==
X-Forwarded-Encrypted: i=1; AL+hErFdWC70AiGbT8i7u1+S2KgiFc7G1aC5u9RTzTXX0L6cmvIAE2pTgN3x8QGmhhP3+s1ZPXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8BcFZcNHwHPzAcAjyyHvhYY2WU8tAah6ypnWVijmSbk9fWXgd
	nKGP6KrJVJBNip2H3T+WxRPJwYHStlNhesbx7TsrTu0pQfXqjxKzXetLbZqwnHnL7T44d+CajRN
	9Mz32jRuGcC/VWB3rQlxTBZGybWu8+Z1sZFqr/jTB
X-Gm-Gg: AZFdTZcN+Hh1xgZCPkNc5wi3yFtcM1UxNCSMLBIKWrXfyQEMgvcxPdodEijapErNK2v
	7IP5MhL4NlCLahopGU0TbHZTc2glAn+kBgft4BPPFJtlH7PgSXGxjHL2ednArMHzjCf0inMStvB
	7eRgH0wJTQwT6zcy06kDuYEasi000vuCD5JFq4CoIh9QjqIUUS9zYjgCDP39PsOETeAnKhojyKQ
	1W65b5295WR9L+u2mFIm6moT0GUIy1zYAm8O47Vmt6VJyhL61YnR1io31vJK7tDYAxHl3HgmfA8
	1i/RrUIPnh0drJx4eArw2/Ca/wB6oaGW0Yd6P/NrNKEvq4qj3njabw9BzXzozrCO7nsWZY4udhZ
	/LnFRUwkK0COhOOb6JvJRrBCOqoYFm5XGMbkhxX4j32zUXCYZkkx8BrzIJRGvDJ31JOuN1x2J/+
	hS5VdrUUFmGe/UY8XL5VAmMEKxCAzagZwwJZ9czo6dw1nqwCpBcEZIXwceaJA03YZqlbwUSQ==
X-Received: by 2002:a05:6402:1d53:b0:6b9:de8f:cb86 with SMTP id
 4fb4d7f45d1cf-6c17719bb2bmr11705a12.16.1796934117593; Thu, 10 Dec 2026
 12:21:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
In-Reply-To: <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:21:45 -0800
X-Gm-Features: Aa3M54rsNOmZx1Urla_RXMj70iXdvgpuL3PVnx1XUwDen8JQcI0hAzQy2pXU3mE
Message-ID: <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
Subject: Re: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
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
> skb_gro_receive() checks p->pp_recycle !=3D skb->pp_recycle before mergin=
g
> fragments or chaining skbs onto frag_list, but does not check whether
> skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
> skb_gro_receive_list() chains incoming skbs onto p's frag_list without
> checking readability parity.
>
> If readable and unreadable page_pool-backed segments of the same flow
> enter GRO together (for example via gro_cells_receive() or a driver
> sharing a NAPI instance across queues), GRO can splice unreadable
> net_iov fragments directly into a readable head skb (leaving
> p->unreadable clear while p holds net_iov frags) or chain an unreadable
> skb onto a readable head's frag_list. Subsequent CPU reads or
> linearization of the merged skb then dereference NULL page pointers.
>
> Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
> skb_frags_readable(p) !=3D skb_frags_readable(skb), matching the existing
> pp_recycle mismatch handling so callers flush the held flow in order.
>
> This issue was identified during review of the unreadable net_iov fix
> series and verified with the accompanying net_test KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Suggested-by: Mina Almasry <almasrymina@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>
> Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
> ---
>  net/core/gro.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/net/core/gro.c b/net/core/gro.c
> index 9cbd79e99a61e..88e76c2c0d4d2 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -109,6 +109,9 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff=
 *skb)
>         if (p->pp_recycle !=3D skb->pp_recycle)
>                 return -ETOOMANYREFS;
>
> +       if (skb_frags_readable(p) !=3D skb_frags_readable(skb))
> +               return -ETOOMANYREFS;
> +

This check is probably not good enough to guard against this bit:

```
    } else if (skb->head_frag) {
        ...
        skb_frag_fill_page_desc(frag, page, first_offset, first_size);
        memcpy(frag + 1, skbinfo->frags, sizeof(*frag) * skbinfo->nr_frags)=
;
```

We need todo something to avoid hitting that issue too, right?
Pre-existing I guess? But since you're fixing the mixing...

--=20
Thanks,
Mina
