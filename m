Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892590;
	b=osopBF5KERNaryb/lCNXKz0xaK8ukaKC4RBW1q5zX1cZqabP2/XU18u5IYdRK0xPBWkw
	 4q3xNGlCzvOkREI/djMkMhvZPdtPUFqMG9FcJHCx1KZwUKrBEM2NPcsV2arz+S3Ksq5L8
	 +1YTzXpPu0O5etubEUIB0n1zEWn/nILZzWIgWdhhX4nGDZFOqxXqK8WyfrtV8hSnZYFxV
	 0wgFDne/kFDcgLYQw6mLKoIhRJW3XbmT16qDJKsoUfoJbFs5Zqq7mKRbP71aKtqyl0naA
	 uZjfvtgSnPEwq9Lzj1jn4s7lPnoBSj1EFdiTQ9h0qOvOanKE6bg6SPkrYuAFODxkP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
	b=VYmVre35UgkR8jVqGXQkkK6xQOOC0jrdcDUL/UV8SDmaQGRS63vA7eGvAK1Lnf8XMzvV
	 CHMLV/9sVAz4xqF3T+E1Tzp8Cen67u0sWM8yR56U1o1z5RoQzR2D+Aml/otvMcKV4d+OC
	 z2Ti8G9oscEeaXS+/XLqWYzpFRilvsq+EZPotg4sV5IYtuUgLRxx+laQomT7YIbF+IYJS
	 Pw5SAklduQKwVWf2BbTH/nNCN65nM/xX1I/ZTMGTDkr8jI5SL3c+vVurQs4LcEIpuwvL4
	 MQk8CBjfM23yCEbioLjYUOUl/NYtwQQh+DXZ08cqGXHczlDeNnexw2JfMxGA3oORl4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvg50QdX;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C9606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvg50QdX
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so2694650c88.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892589; x=1797497389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
        b=Bvg50QdXORGxKh0B2eSlVHXtEi1FpxyjkW57FbhAnZq8k2PfPHfN+3FgJ4dfXaxvzJ
         IyCWXnFFVmS0aOYncK1wsV3YEIKswpoq43edu9snq+cDnezXP6TVLscesEtDY7eKxw57
         12MTZpFvbcvJuJylCwZP2/sKhGCr0dsUlUZb7EbMXYJ3EgFD/wsFmeygcsUnL/AbE5B7
         WjGW4BLeh1hvGn9BBQ/6xTslKmXgpZPiKr7DoDtKUC3p9PGZmKXqcs7CJkYQL7QGywj/
         6+tNs+BERBP6JaGtzuFJI9ObBvJpWaiOKqSbyNbSciZpgvK62AvMdEWdrDJe3734dF+i
         2m2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892589; x=1797497389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
        b=N3nCyach0roqP1+uhJr5n9q8sbUOlSy2ld7rPMTCku9mhe4biUlCEhFa5NBEp9KEFT
         xB8Y0GlkDCi3Z70op257htM1SceHX2xKZs+cg3xf71P23vatp3P9nZazjl3E3xO7tvua
         9fpiXrmOfmn4iroK/mZ36DGz3XVv1ZxvFIocKLh0ZaiyAd7+JmXHF16vm3BlJ/ciCpL7
         nFjCkFK6M5OeK9vcFYP3nD4af6DAPpCQOp0/QxalM4biO/UDoj/zxiY5/3MI/Kcv4eYq
         Z/x9/p1lii/7YQQHmg7DvrjBdQu2nhAyajpABE/WKYG4lTdYeCf6mhxEetfNcjm5gTVf
         PaXg==
X-Forwarded-Encrypted: i=1; AL+hErGtvYk4l7bsqEZTTJjlo4tvR4GJcYQY/KA+1+d+GMSRHEgMK4ywHTZbx+DQu8DLmKc+qMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9con7DE4pX01JH34sFHGGr5CDW8BprdRZUM2b7Dy0pQHsWsHhz
	3E/mVfBTHwrzvGNnEX9g8JqFwcSmfvlwvVJHljdo1mOPqbg9X4sd8wlh
X-Gm-Gg: AZFdTZfIFyPn2rP6mdN55fTxk94tf65qHO34hsZyHiLxuan2v7lcqRracyyJ1pMTBqN
	9l2BZiHMxooZLBFUDxVXO/kDKaoo9leDRAXmhHAW4/vmPnWqgT+bA637b6cCmwhvItGOLmqbBjZ
	shcMHPN5QX4sc7FwYHXxJsmeqDU4AdiT2/DnunxTKZiLx+l5tGeN/d2Dqes8aD5pFWPjvJAVlDC
	zhdqaKJtbZ+8HvPP7/cNTXlI0I2yQ2rmtL4NP/O4653J7v/CHU7ea8uYseYTgj5SsBP85x+T9V2
	cOD/ex3ShOHnJZp8ZuMzpbtDMy3c260K3GKqL4RUFYa9950FFxYTifSUYRFGZL3E/urL2TFKyQE
	sYejORNxgoYIH1pcrHN8Jb5+Nd4USuvcCTTQKn9Mw1PGNuB8PkPrls1wx/jSvIvzDcKTrkqU8Qx
	ablTDNLo9VLm1sI4gFgc/pOjv7caNjEpzDiqe/ruBeyqllHmjEI1opfhHuNAcW2aLjHUL7WGXUd
	s6N1bFkI0OmzgjVOiRz5B0IcDglzkhpzZSV36xlojUfABNWqUllnV+I1acJCuL7iuCmxa1a4BMc
	zB0eiD7EiK9Gy8EkzyR6CjmXYu7WByU=
X-Received: by 2002:a05:701b:4206:10b0:149:1feb:6da4 with SMTP id a92af1059eb24-1b5fe8bd535mr4728505c88.32.1796892589288;
        Thu, 10 Dec 2026 00:49:49 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:61::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm14924632c88.1.2026.12.10.00.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:49:48 -0800 (PST)
Date: Thu, 10 Dec 2026 00:49:34 -0800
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
Subject: Re: [PATCH net v3 8/8] net: kunit: test unreadable net_iov defrag
 and skb helpers
Message-ID: <axpnnjUMGL17JbzQ@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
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
In-Reply-To: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:03AM +0000, Octavian Purdila wrote:
> Add KUnit regression tests in net_test covering:
> 
> - IPv4 fragment reassembly across readable/unreadable and uniformly
>   unreadable fragments, including wrapper clone->unreadable propagation
>   in inet_frag_reasm_prepare(), non-coalescing of mixed-readability
>   fragments onto frag_list with head->unreadable propagation, clean

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
