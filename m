Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711797;
	b=E63eZJWNb5tHGzVJ4JQhl737hhYEloenkxgQxpfUPqzWUu6ORdlVOPZULcCcn2LcDrDd
	 +U2PppZAypzy5ENY4nYAZDgbJ/3W8XjTDZi/3tH8gHu+6Nrs+KbSyk7lUSWWu6f++aneW
	 9Dw8fTRNPjVs/zseGGPUXjthn5ERaIX+sAmP3dtaKch8q4DuLnA1z6Qq3i32gO23+W6g6
	 HJFM5iuCuOIkShniHAJqMriP177aJqUALUbnkEgZYT8xRn1NOqRkhVAvfYYUvECK5rmPs
	 6maSn/29D1h8tV/ItxUzs8KEqTDFIcd2skU6NLSGVSYfR5mHasR2T918HdZqz935UEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
	b=RTq3eiYR3giLIzPEI4tc3ekq9pSSeAqpLSlEAvD1UxVnV7R4XXSucVRjwRnrUiNe52uY
	 p5sDTRi5FRnwqQf3EZGD3rOfGEUBuDPWuEt+hJ7g8YaCWNY39GHePHRevxohT0BjwKakR
	 DliJph79bA88zdlXxrli7NEMUgXTz388iDu/CunWDwGF6EtRzzTnqP5eG2SalPuBKSoqc
	 voXcUh7vtNL3iQzp6S4oq6lkCGaG3Gs6Sezl/zfIMEVPj/5yoydn8GGn5dskXfVvXZXmi
	 lRbXnoVitZkRnlGjGGnk5Oq0qTySm0DSD66EsZanBmes0ynbW/GRpHPXe5iSNs1hbYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="driCwD/S";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3DD606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=driCwD/S
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so882634eec.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711796; x=1797316596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
        b=driCwD/SQ2AMat8sXeyZQiY8/XnUZNTxH3El1QcR/T3Byeyw8fm76T8XJJLMCaC8nr
         pwMcZ5sQlGcLLXnYnfB/gYed6C2EBjbJswKz4bGqEMzySvXb6vtD5+WaayzUOGPaBdKC
         IABxiDqokG03g2ceCgzm0bGjmDm6+Ci7CPnypArG/fiP9G3dGtAi9btCoGqkRVBeayGw
         vwpuT7MhRSYUVB4s0dsQlCXnsVKrziSyNSS4lI6Jxum7xDEiVE5nn7Z+m8j9D6vc6Owi
         vcSkJy5kyCerwK/PzVXavbouPfbpuM0nPyvnteT9e4MCtakJc/51rsPaHPfPUBk+BwDH
         7Q4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711796; x=1797316596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFDXqKKyGLu1XW73bVuXIL/ZIfOO5l/YFkuSudqg8wc=;
        b=LP4MRRzjyosSwmHSs4cZnoWuRjOMtyJ6kizuNuyNTldarDT8cf9tSSHs1aW547KuYP
         KCpiJbW+uwC8sah/uY/eh6N8MRrlbiCvgxWPsfPJyGe2VweFv7mea0F93a0EuEozyRRz
         vzg0zguSS1DOdX3gqJQxQBNt8LtRosc3Zgd3TYlGuKMEZCWF/fP1ivIUrHSGgtjBLQnF
         ImvAui3OkqTHdeSzWp9OEPBVdSJ1XzNbPmnV1fqpggfOs3WBF/LbXvwKhDDdo55yo1V0
         NlnV+zGo6J2FLDD69/GTstJAluxAtnMWpfIP1KYLQk4XIm7Ka0ve5sqDw9c8tXivUKTD
         OQeA==
X-Forwarded-Encrypted: i=1; AL+hErGdqcNcA2GJfTDsw0plKLeUWdUU0tBY5Hz4ZyPULobKU7fVeFsFm5k3Py93jyoN0KjxR4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4IZcfcfrvGYEQiJl+FI1Fw5P5tnahrZJOKocAoAhL5r5KQDs5
	HTyic9wCdweIepzjv++b/XtWrUTb5o6Gs2GpawmjHRIKs0j3lZCwE/wf
X-Gm-Gg: AZFdTZdIQ/HbCLomP3qv88e1tullD0q0pSKCUP89pJurfmyBCV1nxKRh6eVcZfZ5V0a
	IR1vttxpIUq8DHWc1tcMKR8DwlXy1fCRnYQJsXd/k05B6N4D9iWQ6kyHd9EByJSGEwONCk4QJ3M
	pkG5vVnqmsaZGX1GOf61dMqdammerTdgcb8lXkFL4j6MVJiXLDARo7/xCzPtGqmbZKadikTE2CY
	p54mT1NoDDIpJjhbp0FMFDsfACuyLgu+uiPKvBB5Op+wzyNsfLnC6h8qN3SwjyMH2zMADip2YFG
	QRmunL8+6ONZ1hYDVce3epGLhwfviLBho55yBIIR+F0C/us1ytN7HRu3FkyKSG844kI3kH7atxw
	b21I4/IJ3HsUBzTn4CKYC2p5X5P60nAYlzKqIet/EEpJcyfno5edS6e0z0QseaYuqnJYUyArU3Q
	fW2Bg3fvbBF1QBKh6tUJPux7miQYBgcL85Ffq43l94P2slC6NgX3xIG1Cb10HI0X8dfC1f+Kg+/
	SJiYNPCH+V7mQ3ZfeXpEt3rQguhJ0h6ccQnWZLJfSWiHSaMrC/2dCdv6a53XgjyBqqkmgaBhsfS
	OMxxJeDJMJavoFdKYXevCVILjvOZ
X-Received: by 2002:a05:7301:fe94:b0:383:600a:4577 with SMTP id 5a478bee46e88-387521129cdmr13094068eec.23.1796711796465;
        Mon, 07 Dec 2026 22:36:36 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6d::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm53395729eec.25.2026.12.07.22.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:36:36 -0800 (PST)
Date: Mon, 7 Dec 2026 22:36:33 -0800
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
Subject: Re: [PATCH net v2 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
Message-ID: <axelccioIMjifFPI@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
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
In-Reply-To: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:40PM +0000, Octavian Purdila wrote:
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
> 
> Similarly, when inet_frag_reasm_prepare() wraps an unreadable first
> fragment that already carries a frag_list into a freshly allocated
> clone skb, clone->unreadable was left clear.
> 
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and copy
> head->unreadable onto the wrapper skb in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
> 
> Because head->unreadable can now be set while head's own frags[0] is a
> readable page (with the unreadable net_iov living in frag_list), update
> validate_xmit_unreadable_skb() to check skb_frag_net_iov() instead of
> unconditionally calling netmem_to_net_iov(), and validate any
> unreadable frag_list members as well.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/dev.c           | 39 ++++++++++++++++++++++++++++-----------
>  net/ipv4/inet_fragment.c |  2 ++
>  2 files changed, 30 insertions(+), 11 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
