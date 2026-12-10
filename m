Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936047;
	b=tH87zlsJg31pcM0B6IyZlWh8jLywSPkXJKZorUslbUI8QnxK2B8gUTWPRwYpQSNg2b3t
	 WpXDBzFO/eMGA74nFG/r/EXFu6nPjXN2ui0OkON+CPbEQF7/C+AfZOFpB5oLc767847rz
	 h0mIQVMMih0x0e2SA5pszSwTAwovuvFlm5+Nifl5S1F7crd/h7WnMw6Dmz+GzXQswIxIk
	 mnrwk6i7fSKbTRir1rHwsNYtDyM56va13Pj9h32bfH6S9kB4P3af9TuTknAy07ut4a/g8
	 a74gHTO2IcdeqFkn13x2Agp5zc01UonRUa/SN8VHrcGyMX4fUNyVo7D97QYUHjbTbwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
	b=vJyEwJHS9rJnBifn6OSuAj8OlpAW5VfuI8h3K0wdWTZjFFGLSVtIkERkyyw2Tu8aEsxD
	 oMClo9qAYj0EGaY00GGcgXi6vXS7JEbQe909E5ltNXQAGy04i/+kBRBk1EB6Fc3N9RA+y
	 VLDxkkRtOk501EJIU0SdVmnrcYjfoJ71cipik/ytvVfbYVUCXRh0nM3UOFfiHRziqwqAM
	 ekZzTQPZqWIknAfTxPoeIb8v03WL68Cyiblgf8GAQr5CvSSLPTFwVViIuUBBWXQ0RAwjx
	 8BhopOUq9MEj7UiyAbltRsm1j6rwEJSSsoZnBuFlXKQmV8XJ05G75tnSUdBRa048fnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LK/PA9z4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7526D606A325
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7526D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LK/PA9z4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3073a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936045; cv=none;
        d=google.com; s=arc-20260327;
        b=mVkDURxYwvRnoY6cXDt8X75yffm+qn/yut42yJbzWGpouEnSL+oRlTr2T0M4YG3FrT
         tHEQ6n46/tHusqZZ956fJzWfcYgFY4LLbL/5n7oRemUCSO/ZxDV4hmPRpcu2b75Uehm0
         DeF6cKedo/op96kIIa1RPQ7F4CEvsi1/x4BUq3Ht5k2ifACmztFL3sT0a0X0ZcbAVIE6
         ekXdjA6ofELA1al3gFRL6wKWldzfTHZklcSxcCblI/pM+l6HLpa/BHOfEwPNgZMaGY9A
         UMt1OGtrBnakeEIjzoPQrFwRKeITrspGQEnstxh2Mpyu9UD62MdZta8Q6YRDaB0jiBNx
         gKzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        fh=6QuhJfR57X5yJ2Bi6i0vjq3kw+y1W6CHas/F0QwV2rA=;
        b=JxCP6RRkm1wcv99qce4ZFPnIQo0szEXkf8rRj6EnR1geh3EHTo1MFlRqMVvCy0YtvS
         yMUqfGPp+RF05vxGl9ePB5iq9lqV/gRkFGU70WcQub7bXxtw0mJyXVYg5DE9uamUDRcb
         7cxiG+CQBAt7M/beb5Lrvao8k1SIUuQn5Fpe3JwKTobIkIcSRUIRwKHkBuNiZV6AKbN2
         Fiv37ixVJvdFuCkXjwITfFt4XLstBTp4SsjqmlWhWb5anoXsC1whjwgYlz8+716RyRcX
         770iBEOet/sqhg5WrgrA/L5Z/r0OT5cUEQc4ZyVr5+FwRGbycktmT8HPmmgUwEjcMusq
         ro1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796936045; x=1797540845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        b=LK/PA9z4jyJdIkddR7pxHiHKTdF6s20DKw6DcjDSOT9yIfurluIqlXjoQBWiRNxiEI
         hZD2W7whHm+Nyh2CnNKDy0dET02SFLmxDJqub2r6dGK3Hi3ml48cgfqm8SFhVdy0GaOw
         YkWxWyCzaSbvH5982+4vuZykYEtqETIoSQbiM2MoRGgAYZ94tWBlWebxSeSxEzm/aTUe
         u5GCC9xBn4QVpm3f3nTeZpIkbx80YrV3dXEz7szSIFIdf1zTvEuenZfmn/9MjGdTg4js
         kTkX6leUYtYUMgZixJ448e5hQ8s1ZVks/ccXgeJ+mZIWb6R8eH+sECPBH1Uq9+kc3RXq
         PdgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936045; x=1797540845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9e4k/ZhEc+wPhzxd+x6ZYdKD66UGjnJ20c9f+cM+MRs=;
        b=AqAVk4cLDKXpEEqgEe51BjpQS1ExruhXiysvSu2bDu7n2Xsn4ZYsKrVEZxxb/f+7Rg
         5KjfBUsXLy4IC84i1U1I7hvlOLd8pw/hvui1WV5pfNKWkKi8Wcq9JQojyMvP2WYeOuxC
         pGm7pF+OCHAiE1OzgvdD5Lwm30O0jmwKGi7mof8UoAOqr4OYC2nLqOSnEMFtXXqDfaex
         NDfyGXbFq0xJViOMO7qJkc3QDZU9AkD6mopmK5+PqPkhrlM7K3UNv0W1ePTP4Q60EKit
         7kbNr7hzINLtjV1q6cUntGJvT6DQ0HGVBrH7tYZHWHT2tli+ZvLYYd/2adtMo2Sn0iHz
         +7ow==
X-Forwarded-Encrypted: i=1; AL+hErEum4CeLwkzYWnApHAOFm+F7f/QSfRb2i0u8MIhGXHQZi2kusu4Grx/Cn80DBygY9WmGF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuY0J2uLxpcEZaJEY9YrR0+jMcPnIytR4/6asNpd3F9bi7rSKc
	duSgaAP6NP7MAQNjZ5KM5JKoqgRklpfPNJn1Pdx9Nrf4iYd2E0f9BBRm57kmDHh7wewWU07xnOv
	Ff2h/9np9vVwKr/IXLo2hue5mXcEUxGhxZR4gp6iq
X-Gm-Gg: AZFdTZcPtXWUP3E0DEBeMPwiTe/r38//KpM4AVh4W7GWgsqYDX9e6vMp6GB+ba+jLcx
	r40tfZLzE/Wrg310JNB31pJMFHJVPScmzwHZQYkL2Y8jiNsSvJG02RBn8/BcP71CMUqIvyj8Syf
	euSsKAAqYjstaYCyljU9300ccEIq6zilvpuPIKhsQe7DBamCScasCpfB/g+o9raWbORVy7+Pp9h
	GWJDyxCFpJYctvY3KrEYLfBBMNkw0LmqQxp3choBmNE+Ea3QEy2GjuwGrOy5ZxXbfWx+buToYbs
	cWc5ny5Q5ZBx4hRzk11U9VSYtFpWjzLYIrTBJDIiXSyYLcNoSZ4sh+rzo3ZGlHIt3O1uVm+uYwd
	o8D65PXJ4awUspePqflrDrVcWnGGcgCNDHkkarYg4KKzB5uI+VUDFvyfno9rSXv8Hn7p3LO4H8z
	9lrKoOckNO5kxv0pDRAg7JzX4WhGw1lsywDdFh3U6QoJqNYpg+XS8F9x0A67dn7TX/orhn7A==
X-Received: by 2002:a05:6402:20c3:10b0:6bc:ab23:6fc5 with SMTP id
 4fb4d7f45d1cf-6c17c753587mr7985a12.12.1796936044317; Thu, 10 Dec 2026
 12:54:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
In-Reply-To: <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:53:52 -0800
X-Gm-Features: Aa3M54pcTPm4VN_jtLzMG__eR_pes18LnE79O6CZ8B38upeyrHbVI6yXj8eLW4U
Message-ID: <CAHS8izM+vivbczGo1GPArBHJ39soM7R=c-QEzsDceazdFT-MnQ@mail.gmail.com>
Subject: Re: [PATCH net v3 6/8] tls: handle skb_copy_bits() errors in tls_strp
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

On Wed,  9 Dec 2026 03:07:01 +0000, Octavian Purdila wrote:
> @@ -425,9 +443,7 @@ static int tls_strp_read_copy(struct tls_strparser *s=
trp, bool qshort)
>       strp->anchor->data_len =3D 0;
>       strp->anchor->truesize =3D round_up(need_spc, PAGE_SIZE);
>
> -     tls_strp_read_copyin(strp);
> -
> -     return 0;
> +     return tls_strp_read_copyin(strp);
>  }

My superbot is alerting to what it thinks is a minor issue, please fix
in the next iteration, but this looks good. It's no longer adding
explicit readability checks, but handling failures from helpers.

Reviewed-by: Mina Almasry <almasrymina@google.com>

One small gap in `tls_strp_read_copy()` right above this hunk (around
line 437):

    shinfo->frag_list =3D NULL;

It replaces `strp->anchor`'s `frag_list` with freshly allocated readable
pages, but doesn't clear `strp->anchor->unreadable =3D 0;` (unlike
`tls_strp_skb_copy()` at line 69).

If `tls_strp_read_sock()` previously called `tls_strp_load_anchor_with_queu=
e()`
on an unreadable `first` skb =E2=80=94 `skb_copy_header(strp->anchor, first=
)` sets
`strp->anchor->unreadable =3D 1` =E2=80=94 and then fell back to `tls_strp_=
read_copy()`
(e.g. `inq < TLS_HEADER_SIZE`, `inq < strp->stm.full_len`, or
`!tls_strp_check_queue_ok()`), `strp->anchor` keeps that stale `unreadable =
=3D 1`.
Then `tls_rx_msg_size()` -> `skb_copy_bits()` (or `tls_decrypt_sw()` ->
`skb_to_sgvec()`) will falsely abort the connection with `-EFAULT` even
though `strp->anchor` only holds newly allocated readable pages.

Adding `strp->anchor->unreadable =3D 0;` next to `shinfo->frag_list =3D NUL=
L;`
fixes it. The rest of the `ERR_PTR` / error-propagation rework looks clean!
