Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711421;
	b=giCjnsJG7SVZL0/apNSxYdFNEa7Yxqpp+uBDfqmkMlzNYPTL5G3hvwvATXcZ30NCoN9L
	 bn4ouSsxRnSFeiYnaKJ8PYbKcQojo4O/7bJLl+xeNhZ+nIj5lSLVfc+Uu5N+r3p96OIkx
	 dROQfegFSFLHI6OviKeCUADCrgYwDs/43ve4wXLRj35xt+gZLhMistTL2BhLUgmlh7uHJ
	 Ds5bCJqVg3dNxZ1t5t7d19h7JYLJQaKtNDe588V4rZmkoiD/yeUnErnX9HqDRT/7LWq5E
	 4ma8mojPz/sGG7GTNIQaCUMx8hIaAp2kOXuQ95wGdUowe+3aJ06SS3EyqnElXx6884A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711421;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ldGbsmf5O70XKhnH7Qp356baD8j7ceRub9TkWTeFkJU=;
	b=vdB64UaoED9jCjZJaxFHTpuzPmSHsmd8M+sFdtER0p5QN/f2f+lJigbflaNLEZ273LlL
	 axLXpjqp2KoI5SQ9Kprv3ADjOhc4NVjsEKQ/w77WcSXh2ee4rcxynunTIRZ+Mv+xYcQD0
	 JVL/HsmXH/QP3SdOHFTXpc+shFBl/nGd/DtraFm9xRzRnyVMzZB2itN0yA09dW40CQvTl
	 AKe+2XYMFa4F3upcDftyCh/SeUCmKn0PecNM3Ea0YXxwE5HLkhZWS1FuTD0+SD1RNfJDf
	 tZr8XRORcWSBPbp4879HMu9Zk6ThYMAaK1M8O8Eswr4aQdSvtQD8D7XFXmN/6SAFUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bUO7bxbr;
	arc=none smtp.remote-ip=95.215.58.198
Received: from mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA2A606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bUO7bxbr
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tNFVNzh4F0j15LA6bN+YupnRG2RQbOpq2/vKFnl/Mqg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711418; v=1; x=1797316218;
 b=bUO7bxbrelNCB0N5krteuY5fAT0S9lNf7UIlq0SMfGQ7XaErLkkrfcc/GuGwBJJJFpFmEQOH
 dIQcm+LlBch3OZQTBmDWi4V0N+WyTHXUDDyshArp1owxk4b3DO+h7+4YcH5+S3Bz0MvmpAvv+gO
 iciTnwsd02v6P5OJVTvER5W0=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 40772769f50db679;
	Tue, 08 Dec 2026 06:30:16 +0000
X-Mizu-Trace-ID: 40772769f50db679
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee455cb3-b599-4132-b53b-d8fd743271f1@linux.dev>
Date: Tue, 8 Dec 2026 15:30:00 +0900
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tun: release BPF program reference when attaching it
 fails
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Xuanzhe Yu <xuanzheyu6@gmail.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>
References: <20261208051013.17645-1-yigejiang86@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261208051013.17645-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026/12/8 at 14:10 Yige Jiang wrote:
> tun_set_ebpf() takes a reference on the BPF program with
> bpf_prog_get_type() and passes it to __tun_set_ebpf(). If allocating the
> struct tun_prog wrapper fails there, __tun_set_ebpf() returns -ENOMEM
> without taking ownership of the program, and tun_set_ebpf() returns the
> error without dropping the reference. The program is then never freed,
> even after its file descriptor is closed and the device is destroyed.
> 
> Drop the reference in tun_set_ebpf() when __tun_set_ebpf() fails.
> 
> This was found by an LLM-assisted static analysis tool under
> development. It was confirmed under QEMU (arm64) with failslab error
> injection and no other kernel change:
> 
>    echo N > /sys/kernel/debug/failslab/ignore-gfp-wait
>    load a BPF_PROG_TYPE_SOCKET_FILTER program, open a tap device
>    echo 1 > /proc/thread-self/fail-nth
>    ioctl(tap_fd, TUNSETSTEERINGEBPF, &prog_fd)  -> -ENOMEM
>    close(prog_fd); close(tap_fd)
>    the program is still listed by BPF_PROG_GET_NEXT_ID
> 
> With this patch the program is freed. The fix was tested against that
> reproducer and the tun selftests (tools/testing/selftests/net/tun.c),
> which pass with and without it.
> 
> Fixes: 96f84061620c ("tun: add eBPF based queue selection method")
> Reported-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
> Link: https://lore.kernel.org/all/2026120712-erratic-refresh-3357@gregkh/
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks,
Xuanqiang
