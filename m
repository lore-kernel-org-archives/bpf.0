Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933806;
	b=VDZBLj0Wna/Ky38HapGFrGYWrqZoCkRp/3wYMA3i9p00+n+CZVRO33Sr9e4bm/BSmX9Z
	 gEUu3+e+5BoHc3Zs9Auc6BII22VEQuGU9EjgXltBab1EiSZIBJWlsmGeUQLgiNRhqhWtp
	 9O8bGyvIzAGxeRKOsgV2CsWpKHpmvZ7YiCLS2AyqsOzvMeoeVE+NLN3d+GqOLT3FfydW1
	 54saGeo/r2uzSZ4143D8nTnDaYceR8JYJBSGkawzpEjZU5Qzexn3bPegJDjzk3veciUUl
	 A6JOd06dPcYvkt8SQKv7DJtmXQE7BX8ucsismJvFKw1m8RegogfwSSyjIN14aQz0Ujg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
	b=TukE+i8KTCbZQvZp55RZ2eC5iBOmA22GO9h3v68Z+i8vhwvftwA/q7NNY8wXiRwltTnw
	 CUmDwYfKshmzBkr9qZqgZZPidriUNytUfArb+OwCWwaqp4gRdCl5yc5fnWWtbE46dGXB0
	 Q2BFYBH+3c243m0+4GwDukB4biZ53wov3TUnPvumepaqtSp8s0RH//5CjyTWZLDgJ8QPI
	 cOjKpS2A+R+vgAj+YnLMmaSCNazly2c3jPFaWCjP/t7M1F5Gp5mk1lD0+IyL+BaMkkwsA
	 /QxpuMKRT2Aq503YZrQZctdj2yhDIYa0Ms5rvSvB8FcStM8dlPnNoijzCXJMoApzOPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmeUJdtr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09D3606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmeUJdtr
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so2638a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:16:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796933804; cv=none;
        d=google.com; s=arc-20260327;
        b=IqOmgq7Fa8wnX1A/sCRohlZX0COZ4AxkbBB4n0lLahf/pkr52ZpnigjHpUnJhT+6rS
         iQVWhO1M+3ztKqDGQ3ixyNRq9zW3Or+nSIIoJJfsHgfPV4CFpP3TD5ZABntkRyMilqN+
         I+14N0gO/47whxykFN0JQ3fdxuP4hqxgFODd1tzSAHZpgABSheCgiEk7/3SX3u1DFN4R
         4o/FefNPexatVjy+9Qnz8pjVp+IjhlEVMvSMPtReznRMK6ChEOKOLsADWfuo12LFJ5Fi
         UepQfK4Q/QC8wwQ8ySTxixOqAy9VwyFmbS4d5WCcKPG4eNlf+Y8c8XMFNWZNMQ3P/ldJ
         6oGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        fh=YAHgUU/Vcc4BsABjxblrNCRliuMUx8lU7IW5IVY6bfM=;
        b=Jbcg7kAYgfNBb9mqLuXUwszLRBjcYNsEWjz/1v8zuIKdAX7d/pTg4zbQvf0YQydwhB
         AaphXC03p48uw8B91gQy+cwqYSAVZxXBevAUMT/cK8SV9fA1JVQphHQU1Ifqm3put7GT
         cASGGNp42m1SPyyB9hvFbpApVK/hpoxEAbiovT9vspMvMu97ELnXaUD0Nk8mKFURbonN
         yaf/4FTjFBqms6hirq610T7ycfSjWpoVExkdfNjbySGQ70RM4A7Ae4RCfWsvgryJruND
         levK3llyNY1ij4B6VSstv30gxChksZ5jghTONqkJQOXWb4AnJ6ttD41HDSP1fuBtTMdH
         UGIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796933804; x=1797538604; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        b=FmeUJdtrDkOX45b0nK5HT/lXltWHYoKFUap3U9jaBSwHkW/HgFA2L30xKhq2/GOFE2
         kjTPgMIevNgC8TKXWpr3yB7G+gYB/C+sQ5CGS6giiDTVSDiyFHjtbPKgp/xXaY1Cg3kI
         Zcd9m6poUOhwjB6ccXJuH4OwyXEW9u33fMXc+TYTuNGFyNC/hwM4efq2gyKG4KpJaRZZ
         Zj61VS0YV2nGOG3gqyutXHclZDme8PEPsPG4fLF8avM6gyg5jWL/OzhV5FzXUnRPkndI
         chnZ7amWrVfcFr6XgZHoxO6bDkvS7G0yhd6IIXogON7g9RTQ26yTD4oBXauTbFdgnJ7G
         Xa7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933804; x=1797538604;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=npyGefl6Ie2x+PBruVnTbcWPVHNHmbohGwGITYrLF6s=;
        b=itXWeyallzajDKX90ScMWRd7fIRQK8wIk+9T7UYQ+CXey6ksbDg4p2Sda4GGh/ZGDc
         yFeZWSciM4LeWHs22a6vFagBYp0Pk1Wh0W0CmOBo2gOOT0ACIJs7wbXpjznl6jjYkBiW
         SOmuoF75aA/u674qc1hGgCpB0c9Li7PwjATul3gI/HLokoQIcv45VASyXxpWmYQDmj8o
         28RJ9AwFn/uKM+ayqSR7o/FhqngfE7Ipfp686M5PF2Jz4kFbmOf5UGNDooDuU9t70uV8
         4MRmLpBpb57ccl8n6jJAqxrEFz2bqjKrAIUqK5a0V/HADBrVEzuajL2+1KbKXPe5VRlt
         E2IQ==
X-Forwarded-Encrypted: i=1; AL+hErEO9UX8nuwUm99uKF/8CntJq8wip8M2CPzEE2uJTONs/zFDj1Qupp2wxa2aWCghau0+lHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLybmnG+dz1b0YMBBX6sovopMhOSnnweXjq4K7Xyfa3OYbhOI7
	WiaXYKFJ5jSl+atDDR69D36pZF1/DMlohPzoyWSCEtbHVBurBNdCdGkJu6hPqnpycgp5M76RYOp
	24jSCvc97lnTYsFDFRPullAnv4fsLwxCkYcmTRui+
X-Gm-Gg: AZFdTZefzYoTm2ljb/NK4pYG024ew8vby7HKc6kaarFw7rZJlJBjpgZDKFX4ku1zym5
	rTsWhYdG0NtfMVPqqyKbzdilWFiuLja5MHpiocIM9k52XCukkCzdAIttWCQ2S5mZRb7WZwUOqbZ
	ws9AIebhoVedGdc1kxbK93aaa5OyeCTFqp7F0DRO0Z1pWOa+l04/KdmSpy6xGkQdzjpYOBDEA6d
	J9ivUwYVLMXr9vJgvgBJ3JCuSwCcR/AaW6nZydKUk1cURMZ5ExxucE2MREbQjIqv9IJ0Nh633aX
	r9RcpnRg8jd0nQDIvnsxnEYhfdGaFUsVzRiJ8wqiBsQhN/Jtsi8Ad9M4ppQ6RON/QymnFjDhqzb
	RuGNmG09rlqaZqfQs/RX7bc3aTvrYkNA3Aot8vYNglBm35suw/lwGeJg5zlTFkW2kM79YqJQobt
	Y8fUMbTq/o3KFjTD7TD4oxzBWn/9pmDVIJ68CvcpzUl6R3cNB7wNxLlwooDSvB2wuHaNSQNdmee
	mdSZv3iMjsY7iFcXYY=
X-Received: by 2002:a05:6402:a0c7:b0:6b8:7775:5154 with SMTP id
 4fb4d7f45d1cf-6c17a8376f1mr6890a12.9.1796933803676; Thu, 10 Dec 2026 12:16:43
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
References: <cover.1796769075.git.tavip@google.com> <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
In-Reply-To: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:16:32 -0800
X-Gm-Features: Aa3M54pJmhOutIUBomi1WOU1gpt1PqHTxNEwD75tBmkop8anDWyjmfTfr3da4g8
Message-ID: <CAHS8izNkXj0HF-r+octVh0FLnmcoWfNm-5nWw+Skq43SpB+_Sg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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

On Wed,  9 Dec 2026 03:06:57 +0000, Octavian Purdila wrote:
> @@ -681,7 +681,7 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
>  {
>       struct skb_shared_info *shinfo;
>
> -     if (unlikely(skb->pfmemalloc)) {
> +     if (unlikely(skb->pfmemalloc || skb->head_frag)) {
>               consume_skb(skb);
>               return;
>       }
> @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
>
>       skb->encapsulation = 0;
>       skb->ip_summed = CHECKSUM_NONE;
> +     skb->unreadable = 0;
> +     skb->pp_recycle = 0;

Much cleaner than the page_pool lookup in v2, and lines up nicely with
napi_get_frags_check() and skb_free_head().

Reviewed-by: Mina Almasry <almasrymina@google.com>
