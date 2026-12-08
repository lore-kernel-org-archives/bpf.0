Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711867;
	b=NNR7RXQCUswOIJWE3c16euWzS+mc+oJBqI84V/iaInxIldai8eokVGPIAwqzecJzdbQo
	 rYMc3RDPcMmR3+aY7jL68traFrA2nmXeG1M+33d4cGkCnoxZ1660aO6mz75suMl+kWfPG
	 WHv5Ztd4EbHbaOVQLvUEW6I5TTb9/TraLroEEmiSmFgh47NP7/9uaUrYkue/c9N3MmMRH
	 CCCbmL1V5XUYEg2fexgUMitaikjn3zIZ8ELGVhnhCGktkzwXvX8yXF+yodH/hnYH7u5av
	 jXqz9pifc15njku4cmhzB+L0FDQglWOxM5pB8LzMkroRRoUW5AamEtpkJJQtPkD9e+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
	b=sfzbzHDLDJCBkT6C9U3CQw42IBZRBI6E3RM1p6UN6SEVY4bdblwnH0isSdqBIKSbj8ez
	 mOx8mHPobfRjrOS+pQpc0hTajDCNPcPXY/RJxy4Gg4r9QSn6PfDCCWaMAVnb51DEz2P6E
	 3h7o2v63uzBKD9c6EzRXRTD6CsFjA/X85inQklX9pBAm90cvdU4J1vkgDE+IVKU6V2hBI
	 zVeULLR0ehUcEwMZ3wot02Y3O0BKLpyS/f+eJCFoiRhd5UoyPLhGWbN2G+GHIVcX+112Y
	 DRt3xv7pnj+PaXzSxMHbf3W4iox6Z49H37GxOM902katso6kVpAx/Nuwt0+N6eJLP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="auf036/9";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB47606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auf036/9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso7474420eec.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711867; x=1797316667; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
        b=auf036/9h38YYkVL/1eDwFznZwj9k8c3ufZRboPL9AMHFfFuCxJTFz9w9SSEfr/HO/
         8912/VyfWIPFgSpGUMv50h7IV/79Xcl+UCcuT0xqUGdBspE6gPl4ImE1wq8srB0DImxt
         h7aaq4xGsDXr2WSv1ztirAwN8Y/WzvfbptPKYL3wJfEzhigHHKuhVknNKKYanc116LIg
         VpaZzUq+oyR98pfF+VYHv3aqNoBZIWdTZwb6N6j7VpMtEgFy4Vm7xk9vaUhuWEivvVag
         D2oDTci5OKD+tlVmAOndV+KhZU8a3aEiHFgWMDpUkPQtEl84tnJ5QTCc/mqtxdpQhiGd
         bJNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711867; x=1797316667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JA3NG4ZQFhVFYzRdIoa208Yg7MaDu/3M3wj0H2hsNOk=;
        b=f4LQHzTU9MAHskhPcU4Pq//61mdeqYAuSfJ8H6BO9qUQKeDLBHIwZac/XfQQDG3oPu
         2jK3b2lF+Y+Z1elkwgeod9IYg5so8MDHabZwZnMobEflKTmmacM6+00n1JPEkRDs+RHu
         0TOJhifWsRNOOPRBaYFdBgwaUyM5ZlrXxllh1nKnIUGnVsoGz0U0hakNJIY5CEcAFixB
         an4mLU11krl9XrQbEWtMklhYQaVIMmkTdHOKEgW7bZFLloN2ZY/KKaUXItYoUBSpjfZn
         Z34e6IaOZ4idDpPSCkotZifc1Kaq4zd0hsGKaIbDK5Ai2mEXpK3AS9V+ZewdR+BUAV6x
         XFWw==
X-Forwarded-Encrypted: i=1; AL+hErExIP4GWP3NuzebfahhsgG4CKUBuOAHiTI2GsWqcW9ug4OMVmjr1+Vc4vquPS7VnXP2d7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfaKkN88fITd0hWaqHgjT25WFX1izewRliyCmE3CuotMoqom2d
	LRGukD9BxI0HaNivw3eMpTSuqZGVntobE3qt0HFjtPK2i9mp0JPFiTXu
X-Gm-Gg: AZFdTZe9yzx4MsudAUE86aS3Kc3FvmXdsClmXnaqHlg1TwOXhfaFYNI7ZTnCAm/WFX2
	acWjbH6myYukEKXmpFw/ajopGY9UkEpz7FeeqkpTCISj9KA5W+GRR+uh51Ycdgz27T5o90QoF9b
	OJ8roKXMtswFBK7cellsA1Dn/ZmLqx20iMiYa3NO9KIMn85sIHsbqJ4lr1jg/p5teV4S+ITp9BG
	8O4n0Q2oQI7E1P9sMMSx1G6YMTTTRIJBc5L+ovpBTUSkd/reEM/2H1+jqihB5O10eI9QX+pQjIJ
	0mi39D8L3UlM9CakDy6IDnzfsT1ZzfbKPcOohgr4/L4tiWgO/Sw9aXh36NVbGzFmZV+MaVx9V0q
	1/zNdHFsLHJ2MS9Lk5f2jxHdk9XbmfEoFJe9+Pvuq4PAwQnzA3eDH8E6Zr+gR1B1pHsVxifGLdU
	EmCJ4MQx8MmGB7MdhFzWtmXZuIHVOM9vjhEm2l2FqSMrR5Hoj/+75FHqxMbwx5a1rcNI38LvIRu
	quMDnJuiq3FYs+Yna2383xHCCw4JERFiJ5JcBorIBnQILaVspIxf679oFxNdLY9F1bdeiy6AXwz
	msPdp2QhXDwVrt14Mek8Lq5yj34PCHCZNIJ5/pPtVCUghdzoxg==
X-Received: by 2002:a05:7301:c88:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3875221b1fdmr12010436eec.37.1796711866629;
        Mon, 07 Dec 2026 22:37:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6b::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm54694972eec.2.2026.12.07.22.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:46 -0800 (PST)
Date: Mon, 7 Dec 2026 22:37:44 -0800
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
Subject: Re: [PATCH net v2 6/8] tls: handle skb_copy_bits() errors in tls_strp
Message-ID: <axeluFAxLz14y8XS@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <27e1ce48dfbdf09cb07d47546ca697f15de2098d.1796673102.git.tavip@google.com>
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
In-Reply-To: <27e1ce48dfbdf09cb07d47546ca697f15de2098d.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:42PM +0000, Octavian Purdila wrote:
> tls_strp_skb_copy() and tls_strp_copyin_frag() wrap skb_copy_bits() in
> WARN_ON_ONCE() and ignore its return value. When skb_copy_bits() fails
> (for instance with -EFAULT on unreadable net_iov fragments in the
> receive queue), tls_strp triggers kernel warnings and advances skb->len,
> skb->data_len, and fragment sizes over uninitialized pages allocated by
> alloc_page() or alloc_skb_with_frags().
> 
> Handle skb_copy_bits() failures generically across tls_strp:
> 
> - Return ERR_PTR(err) from tls_strp_skb_copy(), tls_strp_msg_make_copy(),
>   and tls_strp_msg_detach() so callers distinguish permanent copy errors
>   such as -EFAULT from -ENOMEM instead of misreporting them or
>   scheduling tls_strp_wq retries, and clear skb->unreadable on the
>   freshly allocated readable copy in tls_strp_skb_copy() after
>   skb_copy_header().
> - Abort the strparser and return the error in tls_strp_copyin_frag()
>   (before advancing skb/frag lengths) and in tls_strp_copyin_skb() for
>   non-ENOMEM failures, and propagate tls_strp_read_copyin() errors from
>   tls_strp_read_copy().
> 
> Together with the existing skb_copy_bits() check in tls_rx_msg_size()
> and the skb_to_sgvec() check in tls_decrypt_sg(), this handles
> unreadable skbs cleanly without adding explicit readability checks in
> TLS.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/tls/tls_strp.c | 64 +++++++++++++++++++++++++++++-----------------
>  net/tls/tls_sw.c   |  9 ++++---
>  2 files changed, 46 insertions(+), 27 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
