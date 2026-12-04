Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409873;
	b=MC++86Ne4UW8EveAXL7qqNmRb4iCLNIFQniBqF5+HtzLfcNfSuUdiPMquG2VNm9iomxO
	 ARqeaE9vN4+cWUChd3u8kroK0eoHChu6PnXNHzpNlT93ivzxV5hR9GN3dFD+apoLinbsF
	 6p5/pOSF8AEUFGvGE5GX1OkNlWBoX1sVBAQlX8yistfKwsStHK1vJkCOFn6sP99DM47oB
	 /Lt2wGx3/jc3sP9eAvOZz/o0w4kWpLEkKcBKBFF++NrWeIViS2exZPHyXu04st9I0/ZY5
	 WxupqZhYGs5ha9UpNeulTvKFxGbQJiRZhGPuWyXe9ylDqfWCTcTgqaHvW/C+K+7YcAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
	b=bsaGEV1mECPfufg3dMly3dtvUnoPc60Q8zjp59GB6Oox2Usre5QPPYBWCWHwc0Kg8VzZ
	 NmroOiNOUAWJto5GwZgO1ULi2GvqyeNiy0HL/F3yMs4wlGNNfsAF+yiAxBDT32vkqU9wB
	 af4h/ojhR7qEAEQPCPZdvxCiK/4Xo2QBxaN0wDW2SwI4M8O5r989FyPC+lFBsZ3LEQu8w
	 FmE7PGiPJLkH0TxBPWes1rWYWgLWUjeQ7nPOPbjdU3k2fmLv4l+C78I5SvNh7tTL9tj03
	 GEeJfpcx7AnI5p+hB8rvC2RscX4K5GBzmrBU7MnAl9zmNm+r6/9Mvmeb441XcbPMMBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478C4606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so867a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409871; cv=none;
        d=google.com; s=arc-20260327;
        b=Kk2ecqaNgR044jR/gSmtY8E18BPiU01H/6ReSfaVcApA8LvUQc7iBx0aTh6wwI/lHd
         9T8Plkgw6YufAp6K3bTJ0K7QD6CY37RdH4qpkky4+HU5/ly99OLw+HTpBf8FSmJNAMPB
         C7KmgWUU/KjewybLZxZUhQyOI7uRB1Q9pPblRI3RBKyWxpB55D9QuAh74IAk48MDl2bs
         +0n1bffTU2OK9CDdo/hrd3+OBDff4RnPQPdAFTVyEI5xB97JgtPdowb8Wd3SWfQvEKX0
         d1Xvh6XsOjm5149qm8Qq9d41QK4+61yNhhErfhjmmlin0fodF7FgoBGAYl7tsZqymqbp
         bS9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        fh=MpgyIbeXQsuWNAPbe/SAtvQ+pr1FHYv+rQSCZuxDZEo=;
        b=m4sXTkvkogysmtTAcHEHky/WKZkChH7g8jOZdiddBhBgUcr/82oOXv8PcnNQRN0Bzw
         BKTQiU1uV2rX1qdFsuCPGAXH6mr+GtLMKApWpqgpjz7Yw9jL73ozS3ydWLNEFVamz4/h
         NnpdkBRWsVwEoHA/7dRUn9dkswkVcYYsTzwRUO/9HCJRVxmjzYRXthq7Aws/90Jkyozc
         GYP54UTuES96fSdH6ladcktdog3v56vQX84lXHa0KIBe3njY75rglkEV09hGIFfCJbjK
         fAQDhTuv8qfpX1QGlfo2+XwcqPvTZgobKrWyh7eVRHPy0IPT7tyBmVGfKM1jxe7+MEdk
         86hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409871; x=1797014671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=Dw5KeOahmnGi+Wz1EJICH1Tx+3BuEPg4q3MuxZY0YkM6/Kb0tueLpn1KcEbhuq8e9K
         riazOCfyYGwTGWca++QFw7WSfWJr0sTOlLj6h+vk7Bn/onzU9TE0NslEvzICue6mId2f
         Lwcyd7buOJyr6cpnrWVXH2RnVI6puY+CF76jRMqAdJV4msW+cm3D+X6N+jHkpqQH9XqW
         HquXwqngrqDZj0GTndubnjYxToSUYWADCTh82HUqI5fKxGkByx7P7yiw7Y00vEOjK34B
         vWX0CruCk1hnENqO4HLQoIQ4ZmoG0MNvpCDewfEOr8b+JOS0nJrJCi9fHInhLGYWFshT
         Vsug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409871; x=1797014671;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=g+f+wV4tGTij5Szdz+1VJ3QJXssewtCsODMZRBvoo+fO4DkcMMOzVO23M8k3rfQ7tM
         FbPISB4Mac3aoIZu6SLa4N4IJnObr64jalq+jNi74eIVfvwA7A4GzXh6HUxaVobuYufO
         GL+2gJ6p+yWJVm5aCFQoqcQY5m295IvOc5uK5pV9zuSCscx/279jBB+8C2GraPa2TIdQ
         vwliOoGCsbGpjEZcTzfXWbQ5RN8lrNUgTNXSOpMg/NC8tIBiunoDQljw9Fniy8dXiH8D
         PzrCchW42g2zw6MdKjkjAfFh2+MkdJp905dUdPe56kxa43ngrRGhsR3g00N4y8NqLd9R
         WY+A==
X-Forwarded-Encrypted: i=1; AL+hErEAsVOHxI9ezqvRlNRx5+NkTcfFt/pNVimoqoRu4XN6g7SYtBBrvQ5jsFOBdUj3E5M9PBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kS2GH8iVXsA3xalP1XkAYUrlmjNayFve7aNoD0wqcVZv5to3O
	Vy5Bv15mzsCL2kYLWurN4CpRMhrGJCQdE6I+DsOzODGIbap4jd3AJ1wCOA8voh4Yvt575M0J6fv
	11As2SdqpFwtMpgXeXIarLlUL1m6tu3I24MqND3Ul
X-Gm-Gg: AZFdTZfXO/vU5rs2z3s1rwYPjOXNU3rD35Cul8hVY4RyrkW2P/8zVPszLKfPxR9b9KL
	QYaXchhilVtaiI23xg5OiDcFLYRSE7jbg8et5+Tr2iqKj8r2u9EQXxOan7Hje5rIuEWdMOxlhcY
	GRVOt4Ed+96r1ig63gaJ6k3iDZanxP0ayjh+0oomGhX493We5cQ7jfNMcfN+d4KFoycdcE01vOQ
	U17MoHDCQLFJVsTD9FRHh6YmmHCbxlPbBS+IttWFTVAGaWWwgWFZ9GVKn5gLY//YufEahqI7/pI
	QGZB53oykhCdC1qYfqo52IBG1Pqvz86I7g/IkJHJbjt1yLeiZEimvSRNQtomzRE5oWNgT1dDz6M
	xWE44njbDN1DoAPDStLQ1fl0J90e9LaD2Yos5bmsB3+yA2IOv8GMN6M6qM2bXdierRn9/BQKuGX
	KBgxvbDZnJRpcGMK+kjK2TnTRgM6VN3UKCfCy4dgLjDtVX9XU=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1446a12.6.1796409870239; Fri, 04 Dec 2026 10:44:30
 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
In-Reply-To: <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:44:18 -0800
X-Gm-Features: Aa3M54qqU9hYHbRwXzCOGPR3xL6m6v6JFIFOHjLGE62Zd1q_XcWkTLonkXePz1M
Message-ID: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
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
> Software kTLS receive parses and decrypts TLS records on the CPU,
> assuming queued fragments are readable struct pages. If TLS_RX is
> configured on a socket with unreadable net_iov data in its receive queue
> (or receiving from a devmem RX queue), tls_strp either anchors unreadable
> skbs for CPU decryption or triggers warnings and advances skb lengths
> over uninitialized memory when skb_copy_bits() fails.
>
> Reject unreadable skbs in tls_strp queue validation and abort stream
> parsing cleanly with -EFAULT if unreadable fragments are encountered.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/tls/tls_strp.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> index 53d3256d0114a..a9e49384a1692 100644
> --- a/net/tls/tls_strp.c
> +++ b/net/tls/tls_strp.c
> @@ -45,6 +45,11 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct s=
k_buff *in_skb,
>         struct sk_buff *skb;
>         int i, err;
>
> +       if (unlikely(!skb_frags_readable(in_skb))) {
> +               tls_strp_abort_strp(strp, -EFAULT);
> +               return NULL;
> +       }
> +

Honestly I think these explicity checks in relatively high-level
functions, I don't like.

I think in this case for example the real problem is that
skb_copy_bits is failing. Lets make this call site handle a generic
failure instead of explicitily checking readability.

Probably something similar should happen in all the other callers. I
think the call site should detect some skb helper failing, not
checking explicitly for readability.

--=20
Thanks,
Mina
