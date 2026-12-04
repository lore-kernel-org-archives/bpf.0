Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409166;
	b=BSoHGghkBUBk2BDL+Fg+N/cA8i+CdQGCdmJFIdRi0aZBRNx3Y90a8m6a/Y4JhSwf9LvV
	 UGCXHUx+cdmJIjPLeyNGTx/gr1o4A46eJNnghbAPK53eP7UrdfG0F1br57v4NQKxBXiSe
	 eF6YaMBWffIyEt7wFGyKQ28880vKQ7z2S9Zy5dSWmMf4zjZdTujlsG5jYCXyvIw92t61p
	 CerzWKwUY25nLOilD+ETOCmFKsGFj9I5kzeUlpYhgVRLlI3L/4F38ek8srrtKWJIgmNGM
	 qF4HSkxj2FJUUc50q40aqfdAd6Fcuu6hQCoqXTHJCbzQSaLtDeeHEHGRBU6SEU4xIdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
	b=5Ztbvcl+dqeKYwKZAF+ziKI+DsWqtm87ToJ/F/fl6Ehuuj6mTMIIhmWYbXiPxGLhRE6L
	 ihWRnzDT9yTg7a/lV+gyw4iafP0AFTOkcpwiAJK9t1yj6e00zmd7kr4UDOIz5rLqB/02r
	 kXMP+LOmlMP41FeT20/wnsz07bpGhF3QSbA7/7UKigYMfFLKuekJbl6V8FTxpNM8wAaaG
	 glXofd39nFufFNIpgX+ukIpaPh1iybzV8pDGfAfYmPeLiFRdFxzyaME82inBW+cJUniSf
	 M7MH7BpQrTyG3uw8ui1NueJg/yVxGGe3mOY6CNA93BY7iQqB4CAN2SXFb+pn823ZtTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3326606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3326606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so598a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409164; cv=none;
        d=google.com; s=arc-20260327;
        b=jq+CEi+e5TCAyjrvCLbgqdyL1MpM4L8CXaWpRZz42DiR8yCtu/TDwQHxwQA0sbtjNQ
         XyLgzjkmIK1NkKqU4AnXmYce8mmQk3Kz4Bpy85d3kW3oA9920ioZnqV4cH8BW+4r9c7U
         xbPuSZ6KtL0RiylmF0kpIJsQ9Dvjez+ty2Mmd5dXCpMsB3LaDeUq6mo3j9qnjB/Rc/wv
         w/pF6lNQiN086T1YHs+mRysvnuM8+6aaCoE9+rXj+GzlcgVZldKVNE9NXwhuI7H+Iu1i
         ctFeA4RmVYMO7TePqX5B1Kv9GnS43DFM9ixdi3MV0Om3lvvsFFnuSwSdgyTT5xSc+D0X
         6G4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        fh=hASqPnR+937wBS+5LDTGyuHfUcAJ0nFKTKAPUZluOao=;
        b=pkTDgm/VtSUf04ZqDZCAkXt8CJ9p9NBUDBbBrRqWU7akJ6lRz2eDSqEyzRujy+Mys6
         z6f5bRfRHqpbjRPEdhTFgytwPgF5CrI+OZLVcSgfNOrG6GSJy/kitVCsdDzXYWYYbvui
         l3M24h1bKbZOk2nSvgb9C3Mh+xgWpRR6jzPoOw1OlaV9cdbMvE+s+Q/wyCJMlICkXQEW
         Qqg9S6p7OPmMQ9OaBwSrm3trgFF14wsEBFQf7QlAUWQ9u1cfClrvc6tI0m2vQG0KVZeV
         eLe+jUP5zTaLPbxtUYz2aTRUmXA1uOjw92aHJG1LP4/UEkEuGiRo8vyS7NaYEOyGIogy
         w9yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409164; x=1797013964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=WPXGQ3hxOZje5TDmQI8l4GlLzI/inIjUWjDTiczV0l1VeYuSDW1hRBLdzaIT4P3E64
         6C/L7lltIOQb9xWTbpQS4rlTjg4+TVqfy28ojXP67Pph6ORgLzCS4riBjN0b8wovqYr2
         DXQA+Fpi3e9kdMfdEth7PeJtk9SuANvbrp30CEjX7cf3ZHOrRfGoQB1DjtwgHYvhMwiB
         7J59uZwqT6zfAJxo5m6ous7ttHnt7Yr+9RNuQQPO0j6njitRtdqbGbjIaDFNISECZzvk
         iONv53ESW9ov6WbcXbGBXdmuSyuS/glRzAuW5j5cmtd2ATPYOpcnLQksJzVBMXVkMOK1
         BzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409164; x=1797013964;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=22FBD4u365q1sgFJD8udORxBNROllIGJy+xbnP4i9kkU8uLWNgEgOLRVKBaG7deBeD
         22NIpnHUWHRlJytIyk2+Ydgtf7aXxfyuTSFEeQo+g/1lMWIWc7JXVX8/MDtGrr0EwBMB
         cwarlw579qbpNhZix5Br6ERojKxeSFOjsurTep50EtNMJK8eVd0dytTJ+hLRt+iSCwS5
         dSlx5wkN12pa4XBzd8tAaLVPNJOoOeZYRDZB6Fj3TYV++qOS40Tiy/QSTph6eVZVUh3Q
         Bep7jWmYYzDxMzmtNx8pkWkFcLFwQHH8WXoB98JzjjWE0bVR9Mo6KefQcQVf2ZXfWk4I
         PTQg==
X-Forwarded-Encrypted: i=1; AL+hErEbfWIpvNttNDFC7n4LRkcBnK2S9wnmCWXO+ose1zL01V65n9PHdXJTFC4DKacBzc+H5jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yvWiZjpt4Sh9dWqSiIYOnP1VYeJf4Ei2pt2NXVOeoJYSkQhlS
	Fz+uZYHojFgKm+ly2q8tNFIqgVMnvsAaIj0AoQhH+98eIfKd4BcZQyHGEI7nVMS/t+jVY9a4FJq
	z8pliX6E8BzPkc00TpVYnmFx5cNZ78vByxm9JH5Ww
X-Gm-Gg: AZFdTZf3uXs1DzzsL5Hvq31DaOw70TkM9X664s/tIuFQOHzx0cmQ8VP71FM4Kd8+3Ct
	WFS4weYC3EYDpEy1x+ZRfcZ3KvNmxgRujlwhne91f+f3PZFeuBDrwHrwd4eXl7Lwxy/cbHOookD
	GzAI9sNEDDziuhAL6toPBpk5QCGK54Z5+Wt/h4YjYA9GSgkYuYch1/qLwU2WUGxIsfaJ1AFGw+Z
	l7tANSylIDc8DEKGEbdWuNP0JuJHt5YTZZs2pFrZjdr3uY4avFIqdZ2UnRm5fIJ9rPQJU5mPnqE
	XwZ+TX6gxmVVJSRm8ddYw9zIc2htnfjZl5u0wNa+gQYiNt9Q2jYA9Z3JeAvoprwCmUQZ6DMjFrO
	C1xbV+qfBxqKvKaahQelNoAi/jBh2o3ny5Sm5eJBOoFhwYSxGGIVSDfMMbh9z4iLsSBbxPATNaK
	aDmNVDxCtieJ0srKLfTKj2FeWyR04kBbQUUEivNkGglR1wQFI=
X-Received: by 2002:a05:6402:4593:b0:6bc:c262:802c with SMTP id
 4fb4d7f45d1cf-6bcd85cec7dmr7277a12.31.1796409163653; Fri, 04 Dec 2026
 10:32:43 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
In-Reply-To: <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:32:32 -0800
X-Gm-Features: Aa3M54qei4p4hCn-rbgAtkmQ4HuOl2Ih6SBrDQ2UH4Xd3swYWvnW33WjQMT_vFs
Message-ID: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> fragmentless head sk_buff on napi->skb whenever incoming fragments merge
> into an existing GRO flow. When an unreadable or page_pool-backed skb is
> cached and later reused for a normal readable packet (for instance across
> queue reconfiguration or shared NAPI instances), leaving skb->unreadable
> and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> packets, corrupting readability checks and causing skb_gro_receive() to
> refuse GRO merges due to mismatched pp_recycle state.
>
> Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/net/core/gro.c b/net/core/gro.c
> index fb730017fd3ba..c1d07bca1b4eb 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, =
struct sk_buff *skb)
>
>         skb->encapsulation =3D 0;
>         skb->ip_summed =3D CHECKSUM_NONE;
> +       skb->unreadable =3D 0;
> +       skb->pp_recycle =3D 0;
>

LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo can =
reuse
napi_get_frags() on copy-on-demand without marking pp_recycle).

Side note while we're in gro.c: AFAICT skb_gro_receive() (and
gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
pp_recycle=3D1 segments of the same flow through GRO, they could still get
merged into a mixed-readability skb/frag_list (which also matters for
patch 5). Probably worth a separate check in skb_gro_receive() too.

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
