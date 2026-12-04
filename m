Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409120;
	b=YFJP55Nsd2BalVSjNr4HX4SqwbQeLU4sZ4y6oR0qDmM8NMQ7nWKAbPK0VTPjmXjeVZvF
	 rcM7yuAzXdZ3l1ZCvRO1gJHqt37E3SiG7KJVTaGdlIVMyx7QAA4PSgplvxRe0qNBNLrTz
	 OMlGv/x8hsILlvK0YWfLGggBuXG9XAgDfa++kSlOW4Zjlzz1kfCtxbOtRYl82HVfAmB9v
	 r996xLUuML71BXP7eWP83MfcoUYZN2zR56usBfPcNGt5ZHxebd/6kmLKti6O+hkpeMtw3
	 2yPTdplDCC1Po55UWzLSKDHJpbcSuTPexSOyqA5tgGLy+MDA3WbjPs92JLQrkstZu7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
	b=RekiHuyrzB1XwdDApMgFxbjV5ytBgz1le4dIXoL0GPGyEhScpD3VVWsoz9o3gS2JgLp7
	 5flPQhwMjaHBNYsmCO4WTYSJLQK+VOaIE/Jyj9QmefGWGH1Yqi8vXz5jmk02crvsZftSB
	 UlCjFbAT04qm97/6RzMzScumYKAO5ViUFtY2iUIQhvbjY+BNgDTeu6s+eN874WhS+He8W
	 FG9cEN9HUoi4nuXxz13jDSST3H5KGGtha4GAMHduXdj6bY+gR0TOvRWJ2Ruh3aREYH2SG
	 OSeL5Zj22YEsQazFHRaEvEHpckGZNTNV44ks7oJGK4Ud0TMhPaFT8lfY0zkj7qWhEfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2D0606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so601a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409118; cv=none;
        d=google.com; s=arc-20260327;
        b=AkTTjkplJmUIE0OtSBg7Qfn4fEw9+TqS7e9ErYkTq0RjDD9cXKUJvoEGkwN3RwD6sy
         gypcDN/mdwCNPLXkAycEYE/gbR6uKywp+DOISoTUkAMKGWJmy1SPSOr/2Et+SNg4NYGN
         HikNrE8L0xgR9OnDR05we2y15YoWHd+od9oqRDwrZ3IBfN9eG09UjE8i1zjwwAUrSuUH
         dK5VdswvGWqiqqhO7Wd5uA3nKOppodde3KYnCJQnwCpDgVSmkOTll5jzyzwleK+UP3Xl
         RGgRKrWw6lDVXpHp1YG+pG5g8P2DFNQ5jy4SqE3FPakvwW9zPbmA4D6dZeIw/rARsy5y
         5E2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        fh=s069/FcVjbXULB6h4JSdokgD5p5U5WLAmkGUO/RTpxA=;
        b=Z0YfmEpCzZU9LUmdM8idlT2G6T6LfBTYULQKB6ar/0+h64B73in5O/kXpYDY9YuK+S
         IS5CaRbhfScHlwVTvy1q2lhreljy1EJh46KIZUh8C67HB4HBQRMlOFNFwT2m86C75VRb
         M3gHf6a4pj26uJTbg9BPnQKqGS2u0zUZub7WluNw3ALZ5GehSg9Gl2gftKuKXi5+DFSv
         O/SEURibEIeINmIZeKzkeq62l06mwphNQRQe6j1+5WZW3RAI3CbWXEs4NHkZtgR3y0mK
         QY1VNUGgoAna8lyQ94np3p0e6HaF991YQED2jbrplZlomSFmwHSYDGGR1ch/CTv/ZLb+
         xPFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409118; x=1797013918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=B9z3gmz4vQMr48J+bPc/g5j3f6IVcVAXTreiCgPliXHMfsTpf0bgBW23hSTmd6AIbN
         U2Xxb8aOSx6KmJGeXBVkncUd7V/NqCbXxWvShV1BwNH3WqK2G9cTu82CgensybVfK4U0
         /n0IPYOkwZcefVo7UqqCMi/8ocq6v1J0HnFoCnialoLIUPE31EQPuQQ6lLj9xOS2Tbho
         a9BmujBYn2Rj4ILTDGFAO4laeo+n/8L5hNSa0DYpcCt+eB8xmI5EK0CuBckCMznNKmBV
         tuPVAjZ8M3KZNisrRGGsfhYRXZe2V7MwndMsrgS8igojGWeSVbgEmK/VnTwYyj6WKwu5
         3RhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409118; x=1797013918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=nU+Du064nSR2f0oYZ6iWXca7F2AS6G+kKIdiI+ZgE89U5IRytzQK5ggTr1YRqATVrV
         xybslS1aQ5/hDcy9SVJw6GqV4fk+kM7W5JmzVre4Bhyrwt/x9Fd9bKqq8EDXZamrziyt
         eXvGJ/OrcXYtB3rdVzG5A1fIFv2Sf6NxiF3qpGzmexB5hFblK2eSGOIidrPHPYdRneyX
         nzlc4lvUOmFAdSTBxVfPobmqEMiVc5CfwOwDoev2OnD69NeZoAJjsFF0LZ967pfTANFi
         DD/F914329w+yBfggWQ/Dw3yS3BkfkldJHqPvGFQwxD1vIu+XIZxgHNFi1zN7XITvedi
         cSsA==
X-Forwarded-Encrypted: i=1; AL+hErFqW1LfHnA9DmFifecmX+z7n5icmEZ1dWYWVt41BMbDQ8FU3MzD1ADkjbAMLlrxDLt2Vqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z88sb1vFRwCfqxA4jZt/4ZsIpc74A9100FcWHffeq7LA+JU1Hpo
	L0JcE7P9Qkc/NJxmZ6gu9Gkd1CbytQN7Iw2iXkd3Oj8fJ3WVNY2qB8Bj+l+Oyh+IXAe88SvsA0p
	BAF+z/oQuPV5vgyhcgeiQr8OBte/P7nlYTgubZvwY
X-Gm-Gg: AZFdTZcWwkCgpxdXRKwycQyfMVQR9BzC7VXyV8+omBLs7eYshylZGhQ/9m2Yr8vBPWA
	mdeuba2/xSuIWSq0tK/EJE0mQ/gW3LvV+cKmKmWNANHvs/f1pijSzWKdWkl4gLB5Pkl2RR78o6Y
	gBNnxK/QqjisVR5u5Jv56nDOY2yeO1bTCavp+kztXNhiMop7j+0M4nx+GqC6GoTmHDjSkLFZ6kd
	ycarDwC66xLIqmUlH2Ir4Y0z7yJM6dv66AeIVX8igSuDkyeZZ7cPeE9c9ckNNNrCPdBjR/w2b6j
	J0+5MEG0ezct5UrGVasOj0EJwOuI+ySUbfWzFkJ/ZS9gTLOR7JGBysOoBVi32+BlKdClE/GMduf
	mEbvVHR58x85rlMnsRXF465okDSQ18gBsDT2/VdJnhC4H1xNJRbTczKzu3T6ZOtshn2pY6g4LD/
	9hn0M5pPzYnkBhAxD9pbhFpoWIQMxZEwCfunRh5/vEkAyHrrY=
X-Received: by 2002:a05:6402:42c6:b0:6bb:1279:5758 with SMTP id
 4fb4d7f45d1cf-6bcd91bc719mr2241a12.2.1796409117533; Fri, 04 Dec 2026 10:31:57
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
References: <cover.1796329894.git.tavip@google.com> <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
In-Reply-To: <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:31:45 -0800
X-Gm-Features: Aa3M54pOmonjaVeAiLCHMYRdWm2PT0TwfU7LWj2oJFBSqsRmwbigNYVS0FNVges
Message-ID: <CAHS8izPfPD1y5Ngiaj2aroZM=POcVe2RY9UyJS9xaXteTojkww@mail.gmail.com>
Subject: Re: [PATCH net 01/10] net: gro: free skb on napi_frags_skb() header
 pull failure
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
> When skb_gro_header_slow() fails to pull the Ethernet header in
> napi_frags_skb() (for instance on an unreadable net_iov fragment without
> a linear header, or a short/malformed packet), the skb still has its
> attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
> on this error path caches the dirty skb back onto napi->skb without
> releasing or clearing its fragments, leaking attached fragments and
> corrupting length metadata for the next napi_get_frags() call. In
> addition, napi_gro_frags() passes the resulting NULL skb straight into
> trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
> pointer.
>
> Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
> so attached fragments are released cleanly with their original recycling
> state intact, and return GRO_CONSUMED in napi_gro_frags() when
> napi_frags_skb() returns NULL.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
> Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
