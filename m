Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711715;
	b=XQtjh6s/JT3VK6I+NsvqCmYIrxucoJNt+RznNj/Qs1IJ0Ix5avl0zkwQXiGduKnqTajb
	 vFpV36hHABEWTUTfVN3YRouL9IRsLUoU3E2MTv5OBpdMUsHxym4ETnR6uTwaZvzoY4rGt
	 yrE9OaWe5PzaFUNQ8zvvNPcCi0LuJbSIxJJg2851EcNySbU4YI8QBxK4g4+vx9nNkyOt3
	 L6+PqDfeJWZnw+t2We8DGiirYBitbAwkqLxIUfT3wljRkx17CSNYzgwCG+BkYyTqv0vH+
	 ymNKeBtAQY/03p3JgTbBAvPNO54leOCpTEkOvf6vHuhj4RClXy0tD4M63Y/Z1O0LQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
	b=Vv5szP3UxVKZTUnRfigUR/ZWVXY0G/vx2QG/xGk1A1yNSVTUqYuD7V42y/Br0ariVdVO
	 T7vngZAuLvJ0oQaFLOddPfH3borW77QtSxeMWwndtPuTfOYsDdZbre6Yhm01DHYQ30R3F
	 sYT837TobnWDBirWBkobOqysYzyhuHGUh81qK6b/OO0bMlSDASv3ii2RkUHA5mwIkOSBF
	 BC/jl6O9CM4ikyuxsaINcuuz84X3W5Rs9terLyAW6kLJETAfODTEbxa8jsSFhLehQaimq
	 7+3dmkJWaUjHXSttmSNEkjO3K6QkXvGeZVASBnuhZjsr2uU9joMiI6eXaH0VpDhI2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbZd9Lih;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8037F606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8037F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbZd9Lih
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so6071165c88.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711714; x=1797316514; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
        b=FbZd9LihI43VSfOM15HE8jZpk+Q6SlYfAFcLZVM/ASE2l7LZ5YYl2y6YLBT3nX32Zd
         WswQRg0ys7OjOvNKIX2Ig1TI5FQnwJLzISuHeGwmox0F+L7rREY/h4x5p/GjkGkxQnSf
         i4tHekd9zgVGwndaP5AagcJyWSrhKlHzafbXieVnDluvRxSZVzJFF24sjzpWJCXRWyts
         aCuShHmrMIF0QurH4ePUT26ovaUv11iIqTjM+imqZocV2vnOsC3mfnHu595iRU1N4TKP
         BtBSevoxQDta9kGDbt0mEu0LGVgIl7gUzc50xs4QCT9GbvyGBmOo/J8McncZLwA7ufKs
         AG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711715; x=1797316515;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxAWtmpKigzeJLCH9gkRqssVOqiWC/CbSowS7agftTo=;
        b=dUA4741vpxfVvChRB6ey6VhQot6NXjwHERkrkR8hFQkogll9KJCSb+IGUs8spL5pNc
         bRfxNbazO7cACCnJXQghGsWr0CZnRPUTkL/ofdTMtLUE5RW72oThu7bu3A7valmqOcZ2
         cs4ssj+uaaiXY0hnlgcam+0FZt0xqMdmAKWYXY2g7fSv6xd0umrqa87av0d+idolmM48
         MDBm2kN/zREoC8pYd9eqmLMMDAM9fhvJiLZ8aScpoW/gFQ6zF2eWX5Rs7EzG431uEnyR
         U9AtJhljYsLJUk2rDz3hVTHRH2MkaAx7GCIcqKNLF2u4sgf3piRozdbZ6Ay9ORLVOf4R
         Dkuw==
X-Forwarded-Encrypted: i=1; AL+hErFC9I2Lbeu2FwzL8lYNhcLJov5XtwhrSYdOVcUdI9ODXAsb+U1EkpwUcr/Y0gNysHEDNvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z826hW5zXosQP3kBZlFrO0aNlVsRL4kQcIUih/dOdq2oLKP7Oqu
	D1uioJ/h+l1OCL2PjJ7879VY47QCx20zgjp83lx8ykIkHDjbA0v5FA4G
X-Gm-Gg: AZFdTZcQ3Qkx6CDE/HR9rospGwaiJRZjHnjVO14o7r+CgCp4jhn8xEE9HiTz1Yt1adD
	EQtEYx0/5cP3o/UwnIVCH2JQp199AQKLR2FmI8+aPgMSGbeCcq9vJabM2sRCzqOechv80nSr1OS
	I3SQWzJz1sgz4bNO2kf5q1oOFCJrSLfQ94gP3+5524igVtI8ycjBrTco1PrNGuQwx9bPEOcTJ+w
	dmBJ70muHezsQQW20HMXNQZKRJ7U0eRfIodPrNCce/F6yITO0GaAlgzfAgd2CmqqQUag9ZCZAG+
	rWGMwtv7UXkQEMatKJHk86Wfd9oVfa2XO4aEQujXO3Qb+SrMI3mRdXKHsYgwdBtKUxoCkTXN0Ao
	HVx1aw9brktTsTv1nLHZ42IMc5+OhjcbYs2qLEHUFXAT7T3DiEbeKjNVy+afjdPOntnZp1dy9MJ
	AtoEpvNjUChP3Fv0YY5MEmdMcCZcSWWFPoeMWVfDDiPjrVQjY4KWOphAHv+aY5Y6HXgyQqrtDm1
	JNMS2EzkCJlkwXc6dTU6t3cI/dDJ2a+LvC7qBTrV/haWavNC1KIyJIAZ7KPArUQhnx5L/gbv08D
	SmCKiLRnQ9QWQfQ2bFoq9fGVj7Ffa0ZOG54soowx6XS7+xR5dQA=
X-Received: by 2002:a05:7022:b151:20b0:195:76af:b810 with SMTP id a92af1059eb24-1b5d72339ddmr11920799c88.25.1796711714569;
        Mon, 07 Dec 2026 22:35:14 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:61::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm37302605c88.11.2026.12.07.22.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:35:14 -0800 (PST)
Date: Mon, 7 Dec 2026 22:35:12 -0800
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
Subject: Re: [PATCH net v2 1/8] net: gro: free skb on napi_frags_skb() header
 pull failure
Message-ID: <axelIO6M8C7PQa5y@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <76a7f6f628d3deb77380244fc3a4ad7c939c7b0a.1796673102.git.tavip@google.com>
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
In-Reply-To: <76a7f6f628d3deb77380244fc3a4ad7c939c7b0a.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:37PM +0000, Octavian Purdila wrote:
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
> Signed-off-by: Octavian Purdila <tavip@google.com>
> Reviewed-by: Mina Almasry <almasrymina@google.com>
> ---
>  net/core/gro.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Thanks for the fixes!
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
