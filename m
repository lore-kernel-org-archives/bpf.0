Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935941;
	b=yQQfTJF76H+V9pgC4D2xyG83L06IYEFzugW0XP7UnVjaSK2YjeW5chNd5JdCGH7rIWx/
	 nPoU9Q2DYqE7AtkEm1oKUF58nt33gENr6yq9/0KZMI3Pjr/Dn0/Zvns44CJAFM8XsCDZw
	 tRmKW2UMYWDdm0YH7t2wNsa8n2Z3VvNRMmT0MZxkLTGjY5lFJqPc0m38+gO6pT+JJONE0
	 nrJhmTVRSAM5EXT9iAM37gqIqeVF9jNmSWIg9WjkXLDLSDegxH40mfZ9QKEe/iQFzcD/8
	 emGtu47ONUfLotoBlKXbXi626inkTGZIKtDqsE5VDkVvWZA99rnlj0aVTyRwDZT1WiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
	b=Q2W/6zcIXaAJRi+JTnR1LSWgR1yv5HL/rRyumz4yelIHXg9nwdBcN+PtYqQuf6uMPzgK
	 pGxfyDsSjTzLbma+su6X2qubYA2OmqS6jGQO9s+DIcvUxzX0cAuiZh01AvqHtz1OgK3QF
	 9jxhXmrBPlO6JwMU6jS2gIia+AcHVW40Qvs2LbL9NlNOzRb1raxinPInOX1vGYCcL1DbI
	 maVN2vUgcP8Q2Az4oyQuMHb+dRCZaEJ5A81EEywngXuqC4q8wJ74oeQB/X2o5zsXpuNQc
	 +7sJ9JjfYRajlEAeRvIeoaoWdOAzpOhs98gYPsZEDSXimsKyzR3Oja/yMx+YHPtbJmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gek2rzZA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66085606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66085606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gek2rzZA
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so694a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:52:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796935939; cv=none;
        d=google.com; s=arc-20260327;
        b=f8985N8UHPvkRdHrsrygk4piMCtX7YS9wGCWUpj6x0nrVHeTvCXFTD1mAPxq4lZDUF
         HK0/FlgCmIUkpuzOrFnJCahq79BbV7XMZ0/hXYma0ppW/72ixzO43KfVJY0KUL/I6Yto
         qNjCCORCbHgalo3Eg8okhQ6WrwgnsKdjhjfABcxXLWmvwB3/ndypuibVPEHakzUz5V96
         9L3pVH+ipEAOGhMbywD2fDWq/stsQREYHYRGDpkrLnirh3NUO+IzuUipGbLru7VBe9VY
         yMs0L8byfpzVK1He720chA88zC/lWwEuNy+rOJbXkjFzjkTwSwY9GfcT9hLHpm5Eaqo/
         fKPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        fh=wEtfvzIg6i9Oy/ykerAMvS0EzZO1kPMqqB3dbbgQt8E=;
        b=U4oGVCYIgR6CMmwA817YWxPbFAOx3UOvZ/A1qgqMEVqQ4WIfPbky8pN+uGVWRVGOR6
         JBPU8lv7mTKbOf87aKjuwaIxtDzY6PxyoXB7dcdRmk1qchwIR2YoNjYMEivPFTxXwuHJ
         7tpkkJh3Bk/cVjevEpiRWDlvPyiKR+SXZj4WHudP7jnReQVBDYn+1vUNjRahK0+NN4Z+
         ZGYjz9izndNZb0OtfVS0u4y4SHz48IHsKeNG2uQY/nieGEMBxQenY1EJt/xZ5RK0RCoS
         5nW+JW8wmoogKtinlN6eKHaaSIV56ihZGCyhepVC+Rf1mDGWIyi9t+3q4J9wkud2lSop
         NU5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796935939; x=1797540739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        b=gek2rzZAHnDedZjGChGjjrMAkB6pgOmVfNW6LAlKWRes5cvEYB/oDxthG0MxOqtsTj
         Yn0C7jrRldC9QFUDTd7qhn6ti7Fb6FNqJlD8QWg/1yY4T8L9R8Zms70pBItLMWKqiR0w
         xXlX+QZxpjj/hMK5FX8yeCT2Z3/FjbPdmZCpKGgdZxZqOMTevzClpYaIkY4ypRNE4EqZ
         bldgjqrPpQgJue6GatnH5jJoWzt6aYpslne1qAo+48yUPyjYMFkQZ73a/f95AzCgVzcw
         6qEmrf7VJEckqhEpDrcsV0ETpFl/uqdHEAdN7+VGUEd2y8YAtMPqSA88IdSpcKhr9R0O
         HIcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935939; x=1797540739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        b=qjhSG9JnEY4J7KIYN7pM9q4tt0+/J4NEmXutpMufowXZIwa9q4M/JsIX93ZU3iEMyK
         gV47jiUxBFH3a1Znh6ysA4JMFdoYrVGr73x2RM37RFbMnApjIh5LaW0eBZJNZtK8xONQ
         QF2OvUSxvIv+iCaSRcBp8/M50g157izRnIW7aLCdugtgi1jfHemgqyUB7CrJBoguj8zQ
         lmIGQuVaAL4yeEocE2cPZb1gi182tSe2oOXzK9EzlxzZEcapmZhTtEnj5zTPk+C5leYM
         WqzutbWlFDoZouKIwjEd6nvnUj/YQwO9AvI2fR9DYJMMCwRYCVvNagTcjlwBZyAeBfYy
         UG7A==
X-Forwarded-Encrypted: i=1; AL+hErFuSEi2BjOfgCF4c1C4WBjXRHoJ+o6XNiTyYCUKwQq1zOPJF8w4dE7xG4gDeAUI90pe5yM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCHGj3oQF+F47qCf8mtaEdDZDfTKgTKsjy81dYX/IGb7uHfbF0
	XFDtmcT1t6hyHLjSsJ9ZY1atHsytrZj3FyM76xA0g6M20iEbOml+AnQV9KvSLgm0HKE6wYAde0S
	Q5qWf1SmlXj9e5G2ocmIK+jYvTefxfj/sBfsniywf
X-Gm-Gg: AZFdTZc20Wj07wHU6wIXRSRurLVO+ib4hCMkQ7ZfSwjDBdL8Iboj4AH4Nil900f5p05
	lE5YZGLeMDfQ5rFIGCLEF//5OJ1Eoh7VxKkQnHQzSJbLOwWy4718q6+ngcBobpqxwtis4vxJthU
	r8fH04pb2c9G2U7dYlIc2RBR9Iuih9SdFNhiRzDkugd4h1chyPX/3D9KFEaevaE7R6ONtANnvM6
	rX4FHViH8xtTUO9hLNjFpzyl3UXBPkmvr3H7QdbznFoC9TD58hwk3wLXwSlgJfciRoLHuzIwK2G
	E6g+xgi6M/NUnMQhRdOOAutxekLiCSmPVtQodc/Au2d66hzcq53PAox/C15mWa/6eBE9IJoaj4G
	fchnpTrUUr11EVIsSyZrA9eh+jQD3wZmP1z5ESYNxqSymoXXVGzvksfF127HfFSXfGL4X5v3aKH
	0IEJirvvZ20rCm4KNeWPZG70Wdz2MVKDGI/OKv6qGSY/LXDYslf7VtdgYYDxO2HnCLFRvoOA==
X-Received: by 2002:a05:6402:f:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6c01419213bmr68212a12.33.1796935938326; Thu, 10 Dec 2026
 12:52:18 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
In-Reply-To: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:52:06 -0800
X-Gm-Features: Aa3M54r9_ni9nFP643azKHxkiP5nETFFoIF0i598aOwGMv6DW3rgYp0TC2JHOLo
Message-ID: <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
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
> __skb_to_sgvec() and __skb_send_sock() assume paged fragments are
> CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
> and bvec_set_page().
>
> With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
> unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
> sockmap attached to the receiving socket:
>
> - kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
> - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
>   __skb_send_sock().
> - BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
>   sk_psock_backlog(), which retries skb_linearize() on any negative
>   return.
> - strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
>   re-queuing indefinitely, and does not propagate skb->unreadable onto
>   head when chaining onto head->frag_list.
>
> Fix these paths as follows:
>
> - Return -EFAULT from __skb_to_sgvec() when the requested range touches
>   unreadable frags.
> - Pre-validate the requested range in __skb_send_sock() so no linear
>   prefix is sent before returning -EFAULT.
> - In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
>   return -EFAULT before linearizing an unreadable skb.
> - In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
>   unreadable skb, and propagate head->unreadable across frag_list
>   appends.
>
> Found by code inspection while developing per-socket devmem RX. The
> sockmap crash and livelock were reproduced on netdevsim, and the
> underlying helpers are covered by the accompanying net_test KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
>  net/core/skmsg.c          | 18 ++++++++++------
>  net/strparser/strparser.c |  6 ++++++
>  3 files changed, 61 insertions(+), 8 deletions(-)
>
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index c854bfa850f35..0bcad36c437b3 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -3340,6 +3340,41 @@ static int sendmsg_unlocked(struct sock *sk, struc=
t msghdr *msg)
>         return sock_sendmsg(sock, msg);
>  }
>
> +static bool skb_send_sock_readable(const struct sk_buff *skb, int offset=
,
> +                                  int len)
> +{
> +       const struct sk_buff *head =3D skb;
> +
> +       if (likely(skb_frags_readable(skb)))
> +               return true;
> +
> +       while (len > 0) {
> +               int headlen =3D skb_headlen(skb);
> +               int pagelen =3D skb_pagelen(skb);
> +
> +               if (offset < pagelen) {
> +                       int slen =3D min(len, pagelen - offset);
> +
> +                       if (offset + slen > headlen &&
> +                           unlikely(!skb_frags_readable(skb)))
> +                               return false;
> +                       len -=3D slen;
> +                       offset =3D 0;
> +               } else {
> +                       offset -=3D pagelen;
> +               }
> +
> +               if (skb =3D=3D head)
> +                       skb =3D skb_shinfo(skb)->frag_list;
> +               else
> +                       skb =3D skb->next;
> +               if (!skb)
> +                       break;
> +       }
> +
> +       return true;
> +}
> +

Unfortunately similar comment to the previous patch. I don't think
it's good perf wise to do an skb->frag_list walk to determine
readability. It's pulling too many unneeded cachelines in the fast
path AFAIU.

skb->unreadable exists even hough we could have walked
skb_shinfo->frags because these checks are usually in the fast path.

AFAICT we need to design something here. AFAIU, if readability varies
between skb and skb->frag_list member, that means that flow steering
was reconfigured mid-skb? If so, we could call that an invalid use
case, and drop ip frags such that skb->unreadable represents all the
skbs in skb->frag_list. That's one design. We could think of others,
but I don't think we can walk all of skb->frag_list like this
everytime we need to check readability.

--=20
Thanks,
Mina
