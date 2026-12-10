Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889860;
	b=v1sJYmUMNRoMxhMYzSRG3HsaEMntZZkeCMFnSNIgoMKbC3LKrZzA0NfjdLyXgreZJY5i
	 0N7jSTqbRJoQ8+qbAJoxM/H+M22SI1wwD9jGg3HDfjCv3nHX/tdhaJBHuV/JEyViNfd9r
	 g1Niin/TLwmXKVYyR4j8MBHQP2l/r4HwpGuPcO+VCs4Zq8mrFphd+fl0sl+hXyuE+/9wb
	 pdaigPAF3yKW3aZSUD/7T1daruDnv4Y5upVF4XEfxqM54/L2j8RQlj1ikdacKJFI7DRvP
	 xh5l6INYFKxPfJjEq0o6V8MSUQAss/TK8h+V89r36SGW7cFHzd9PsXXsx1814fJkCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
	b=lw6Q31hPffJfY+7O9RAn0z9mmoZw/avs+Fy16b0+XqEXAsxp/at9k5nzK7wGRelmCKb6
	 Tj6sAla88Pon3feYWaFxJ+alaIIfEol9ydOLQUWRbt4wBwPyLlAuwmD50XMVlkRc6fIQW
	 rTPLAUKgF86kZn0xUNUTgxEiw/TvIw6DjZe5ywM1jEVKArtSn1XpDcTO6v9V3DK9UaQ2a
	 XP3COtm7nuii1OMgcO/JaKoP2KCQhUry7fJrIKUyiM34FevzatUp2ydV2brBlk6lhHVcA
	 pv5HlhWthinKX+3L7jOPI3kwghTT4APvY4d8CPqivaCdF6zWexaeYwu6kUk9MEBVxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgwveeOP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C13606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C13606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgwveeOP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso801109eec.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889860; x=1797494660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
        b=fgwveeOPFaASXaImGp9skVlCVlpxgPQ9Zfl4mYaeWU+b6OQLQQHGZiLkDHUaHys85+
         2Kid5l02i92KjcrlLdYmrJJCPEk84M/x7DbxvEIHHqQo+uc8hYvN9qF3raoQM2yTa/js
         9bFliVpkjhNHvZew59VbRo6XU9FauAw25T7n10rTsWwfeLDuYEXD6SPbsrT2wyvIXmU9
         PwNXE+O20qio9bq+Q4b9RY5nZS3u2AzmkfqIX9rBFofpW/nkl1uulOzTWSRRWHxUG4o4
         y9lyxRJcgH5VaDrjaLWH54QCmfbWHRLb3PkIuoUfW/Zvz9BcQAieIInHglcuxoX87aKa
         qhZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889860; x=1797494660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1NQFfjq/m3/nBdEogHpS4qomgUX8coSCffsAVnhPp0=;
        b=Zpx4TVEBzZuYawIIGuN+f23HrUsmSYip8StLhowrnATUESwX0e2JH+hUWpiLcYs0uV
         i1e/CTpLMOdmpdlIXkcVxJlzAYoZ+zsJ/CUmwv4YfrlE+lf6/JOkMZ8f7gvR43ON6k11
         YzhCYL1yB64pVl5QV49+ls7m2L2djqpUcSHG6K3x0C/Ol1bXBt5wNsIJeN1C232SKCmH
         MfDStGNQTw1itTTuA7KO+STqQ8We3BVRQSMDJD3wrQD48qHUIeZMISAxDMO9Z20AJbV/
         MbcVgVqmjdQcWE40qbLdsqCloJ82uwHTVHJ2g4LzjPiTc+RUbyNHCpscY8LR5Y+JNVbc
         5SVg==
X-Forwarded-Encrypted: i=1; AL+hErH7mP0Jkc7DNQX1r6VQFvZl/LFDqgMGaewBjvmutZbl2Fg7wZ/4vwR6iKtynymlXNBB97o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQlF3C3bGseF9Mzfi4K2YjTbSFq+EeOIEBKegl9CUQd21RaP41
	tpRGm9jky5dFSNZ3xlOahCSYGwN+181/WBxugExbKw3cSJDRb/6aua0F
X-Gm-Gg: AZFdTZdk4gFoQwEHXB3zeP1coVuqDgrPIM879PkTYjPVtFn7/YnEF0YinB6DhB4IggM
	sB9AyY+BWaFp9I78Ya6f6qBMAK0o2np0ZpV+K3ebWXZ7C185O509xJ89RXPz8lzEanS/1rv3Tmz
	E3fiLp5y/7WeJpNUbsSnlXQfWfWFA2hMcyuwaZeTLLI2UamVWty5nu4Ccd3QS0x/DAUpbDf4xQg
	maY8EzduDeKUxYueIdyLFFYnn3tj7zWXoQdRV/JGAzE48nw7NwV7EsdwYwgdeTqRI3uZr/vYtkc
	0xZh3f1kfY4nvMiDUL2s3ctmKbnuUpt9wmaye+J4o2cyfbzx+rt8kfNfZ6gdyv4hjjTbgqr8b1j
	XhN3OTJ4mVI7EcENtaoWtfD3ObsdWu0857S5yKRTZZREaQvNEqBBm7RZxg19CH/1o6EDf3jQ36I
	q/QRXqXgYsISSoOg7ObDh90VSMH1q0Y0OJNpR4OXQFwVp19YnORaYv4xflmCoKjUOcVQ1VYx9c5
	L7HwROcVsCdz4taYxmnYzDtuwHTTysqquo9Ral+J75NUctbV+ax8dTFdBoz4z+h0wGRrVjreQK0
	sXfzv/8Yux1MB9TE1b8DmDAEXSxK4EA=
X-Received: by 2002:a05:693c:2207:20b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389ccbb7719mr1795877eec.13.1796889859414;
        Thu, 10 Dec 2026 00:04:19 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6f::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm17178257eec.2.2026.12.10.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:04:19 -0800 (PST)
Date: Thu, 10 Dec 2026 00:03:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in
 napi_reuse_skb
Message-ID: <axpc4ydPE1k/ezUA@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:06:57AM +0000, Octavian Purdila wrote:
> Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> fragmentless head sk_buff on napi->skb whenever incoming fragments merge
> into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
> on the cached skb before the next napi_get_frags() call, but does not
> clear skb->unreadable or skb->pp_recycle. When an unreadable or
> page_pool-backed skb is cached and later reused for a readable or
> non-page_pool packet (for instance on a shared NAPI instance or a driver
> mixing readable and unreadable descriptors on the same NAPI), leaving

Are these scenarios currently reachable, or is this theoretical?
gve reuses napi->skb and can mix readable and unreadable buffers, but
as far as I can tell an unreadable napi->skb only got reused on the
header pull failure path. I think patch 1/8 already removes the only
way of hitting this issue?

If so, it probably doesn't need backporting, so maybe drop the Fixes
tags and target net-next instead for this one? Either way, the code
looks correct to me.

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
