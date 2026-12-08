Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711823;
	b=yiqK1fCoj1MwahK6hnx4Vpl7P8OFmKzZxY5210jkP/sCn3aOJHq5TKsJIZsvFD38D8Bc
	 8ta+ZDmWRaCxiiqQaZFgU8d/jl8qHCcUPp30sl6EWgmizVhelZNtjcslZg/r+liVKtzlH
	 6lsnRep9QI8ArghECm2PpiilScSbIv0qKNyiJ9yvP0+wyvpPsYagfQqB5h7Y1G9F/RZPk
	 BWuTG+7Fxav4QVhF28hgMypCSCOjL2PwK72K2z1RWJsRmnRHjg7HHQdWO4cObC0M6iQsh
	 E/bvBPhl1ELTNRy6cnmdZn9GLluIsdShF5XeYo+W/8KqOAgeEoQ9+OahK37+diSEFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
	b=FiTpo+EW5p3LWxQb1fxWafXwMrrpEUCUxtq0xD5rVLoVqcfX7H7tLtj4Aoq6GM8ebtqd
	 RKjGQFSnj07AHThW2KquuT+51byZFncorSeWKGHvyP1waruOgbk/EE6CG8Jdz9b4tjxOs
	 CFvjM6PZLf7x6Vi3+/rg3ZMW8yiNlCKUE3FcG8mI+782adTXORsQSnlOdo1MZVKvo+ggO
	 I+ICaRivjVPLF4L7JNyunLnfgicQMDnw+aMjJp8nIZh/pFluCAN9EE/MR4ytgSSQscyUA
	 tkbu/y7t4x27suRc4tpHYc0VmtbpcMGFGFc6Vw54eXvmRIRl57DkbpkOXK5rdYi3Kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uk33De/Y";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E769F606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E769F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk33De/Y
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4945176c88.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711822; x=1797316622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
        b=Uk33De/YWKcRkJN8I25eEplQYHf2HAUwAFTZHxjvduWJkPLMp8Yp7uDeg2VDJUEKN3
         WNMja/sc02tCtfq1AxT+E1cJOlqMAB6Y49tpHS746P2ytQTAIZtAK77rxeTvS1Zv+nxD
         rGs6itjrd30CJTS5Owsxw3U+pvp9LPcJsQaJmNHlBolc+nspudO2Og0nxzCF31ubM6cH
         pPsVGj68ZAUaMoaPOHTuzZIV5bGpDHus6hS6q3uPYdH3tCsAwjS3y0C5kET7ln1y33Eg
         woBUTyn+x4Dc6b+mftnL2cUGqyDKEaMWetACdecRgM3mKa9xT5Q6ZbGMJEYyE7bylKyM
         U/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711822; x=1797316622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zinCIUEp9panaR+i2a8TlcKVcq90idTLO8/yxDenY8=;
        b=Ewr5gap3vOVXY2MqX3/c/aZBhP93daf0VvdMwJ42yWflJM8C0NCa1GocLT5JUoiC0A
         /UdNVTB87DmdSm6gMYIsM/oO+Fo0Qyzv51xgokR7CKAqQHtQto3bZ9m4f0AKPDhfVauq
         yj0MkQqQ3BunSB3wV7o1ZvhrtTeEPHeQX2EL1VcgYKuinAT41ZarTNhXkII/nPqFYemI
         GVR29lfctqb9Vzzx4eH2g4eQv7HjNEkyXO4S+9m4Nx2GSOQfxX58wBicTeBizoEfk/ps
         9yiQ/EKCP/CRdYiV5vCsGrN8GWi2L1+UDG0lajhIY0hghfdS+//MFESCNQVIbz7jyFfL
         t9uw==
X-Forwarded-Encrypted: i=1; AL+hErFIt7crgtIg2X9Dip+0/WuIXaSLVWhiXl6YnzshT0KBLFnDvidTpEzwEHUWVwZZR2Ns288=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTiUsdIbnjeEXfT2M1TD33pquP9jQcXcSY1hrHzCeV93V6UKZp
	dkpgjJor6dkK9PB4Afjnz7CZhPKXapPVA6A3kl+WuSPukShXG3ckaLXb
X-Gm-Gg: AZFdTZcmj64oj6WMa6hkQAfbr4UkCRdD6uaQNWQaJsmJlCSUceKile84LbNysN6j9gR
	d9GNhbw/X1vRH9MekSSpwB7ZAfCsg2+tIvDYtHUvAmc/nXpSMmSaIRq+8N664ixqDMSS41+o0Qy
	R+AYuHidXq3Gwz+w1lLBL/bGh1UTbBb3zLr93q9kHaE5s6kFvx6aHXsIgR3WWatDGNJThmZfidt
	ZTTXb+YBpfAaBgmy8weap8vz3Y5Hcx6270HQ40Ihg5oiv0igB9a691SFSuy0OaHIBHiNiUuxEDH
	fKgcAk9lmPyKjt9cB3GQ80io8aTKUTvekVl3bsVEeEBGcmfwFXQMSIr4W1CrrwyUxQoWEE28tXZ
	pFpZVwI1vJPDA07kqo8Ati27gU+E14fIuBWNvIWPrKwozKW+LT9fbKk2FlVzNLNrEGcS0NTbwlt
	nH2ur3VO8GWTjPVsN786NBHmmwKX73MgnIeXplJbaDL1mBGzJEZ7sf0g8B69hVUX//Lql/28Tl9
	H7+8PLsH4PWH0tyXGIrRpZ7/J5ixKHbrrXZ4nOo5fDxbCAIqR1BoEkstqu9psHaukufr+/if516
	kmD837mJ+4VzJ2Zqz3MwbCDFsoOl
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr14045940eec.4.1796711822012;
        Mon, 07 Dec 2026 22:37:02 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:63::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm56123971eec.0.2026.12.07.22.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:01 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:59 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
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
Subject: Re: [PATCH net v2 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
Message-ID: <axeli7les80FO3pc@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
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
In-Reply-To: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:41PM +0000, Octavian Purdila wrote:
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

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
