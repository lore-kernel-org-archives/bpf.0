Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324843;
	b=IHano4KDyznOil0FlnXkTQjPwpYvySU/IiB665XZmBSg0uRmsH9r+NC2cU0AQP8zV87U
	 MTYmsfLIgJwOq6pb6ckf14ibxl+xtkr71FGiz+bEh0RukSEMoLYpJ35M6OgsWqorHGeFm
	 jtUvD30Ck0ZqW2g8BdqudSDTi8P1Fx96rOKxH+bDO3/e2EL0ZuPbPCnLQTFa4lE0t/tpA
	 9GVcsAh+/QaFo0yHKwW1oe7bddxuv4stfBLuYfRDYMAsAf8m1XR9Ek0NW74tHLUncfEJI
	 XGxBPnfAfY4dm7DU0jrmJIvgcWYgcG+4kR/cnFT0YsLl54A4B5zHQHUC34biKGTVqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324843;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=upWJwqSRyxidyNJIZDInHZDIFLYn9VJb4UhWpIBP7EPgBvaIARCdP9jwgaxat79FcPHz
	 pNQVoclDxFRs55YJruom/mFGFcJ/R2dfURPiIjDt/QJlsz+GX9NXFNsjbN1EXZ8d9O2GE
	 4zdOE2xc38ohnPM+fgK9orhNDGMYZVc2hlj0Xav1vDRmh6LGwI5DeegCL7TqCO/3JErAY
	 FXCD3ub/5hwsPtcNt/235MeJbMxTaoKb9h7SrPxuep0JYNHmxjHCjXRH3axItT3yUod1x
	 YCMYowvNegXZ5haSWQpUWDMbabcnPE8S5F/ADyH5AYNwGwNzE9E5b0iGzlAIViAfI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ikricyDD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BohoJ4Q0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E056606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E056606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ikricyDD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BohoJ4Q0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797324841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=ikricyDDkDk6rLojgzD61MW7qrHkPm6wQNSMvmm44eK15yFt9Igi0abtkKO9mDaXoVTITg
	tS09XtjzuPRNa1BQL8AMreKmLN319Gzcu5mD5EHYD5xdcBXmjnQEmhE0iwVgadIPkFSCSl
	F0AxB3Wd5WyAi9ZchX4Ccv/qNWGfDE4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-369-ReSvJsBtNmmPcSzfh4yhjg-1; Tue, 15 Dec 2026 08:53:59 +0000
X-MC-Unique: ReSvJsBtNmmPcSzfh4yhjg-1
X-Mimecast-MFC-AGG-ID: ReSvJsBtNmmPcSzfh4yhjg_1797324838
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so326570f8f.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 00:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797324838; x=1797929638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=BohoJ4Q0q4ZfPKSbODMpV50DJdYMc4msWMsZ5VXtB5K+zRGdldFBBBKHu7tpQVj6or
         j8D3FvYcrUo3ZhUI5fYElLLL14H/RYPYUeo8uUcmir3uUABGuN3dl6nXYvAVmIFe/xnp
         awNGKQcRhD8Jlvo5EAKtdRgCBktNSJdD6WaSYmx0Tr82g02Ti9XID8Oh6pSQLxLAeQGU
         o7/pM8jIdgXK1WJ23byNJovHq5ojalMrwvb6aRZSCq/oCV/sym6UNZChX9LsnW0Os7Uh
         LQrAGhPhMJcYJZ54nf5bWM22wQj/REKvNGxzn09a3oUK7JbmJP6a3u32xYnskBfVMbJW
         urpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324838; x=1797929638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=cI5h4yU7gUtseriloJj1fmXx9SF2dYgz5EF0UHRq24h9JzW4CTevyUIbmt2/Hd6Zr9
         iNem6IeqZg74j2pvsKyJLJ5bBL11vCj1ieDZl2VmswvPHchPHPDA2dX0St5QrBJ20n4D
         wL41kSH/pCg7l36+kFCB97RXu8sK+bzqsqyGtQmwweBSXymHkhr/iOIoyKbHOqCQ2F+M
         IdSVGb475jXe76zbnDcB5zblKOhdfv4HvDaNnRPv05SbYwXnCaaMveo+DuvL7ALBlHG1
         70vk1sg1h5kuPQRbDyUBIjlI4nMXMxEppznyStPOY6LK/pycUvEWzEJi3YgPNxlXDabm
         FLVg==
X-Forwarded-Encrypted: i=1; AL+hErHwwK2mPBJ/tU7zohL9JOS9odQkmW0PML0j/VVKRqYUHtX8BoIj4NCWS3noihW6NNnoI3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EH3Ytdp8vDVxMwsdgQEWOYfav7wsKktBcF8tiYXTdbOSPg0Ny
	EjOkRlCkIr60vRJMChMWY6vRv16+W2ukS8CradnuuNAsV77kftWK+5AW81lLNRqn2fQXdOsOwQ1
	plbUpjKntr6jr41/0vZZrfczT6QGNzGGBkTHDLYWmL8X2EHy3b/Tb4Q==
X-Gm-Gg: AZFdTZdYiSctm/3YmppjhkcZpH0DT014uzV1ETvlMTS7Q75iJTXh2boTjcy34aZcqiI
	uBVVsLqdFNh52J+a7vQrz86j9mRgDs6EqAZsJaJnaJC9w3VIfzkuZH7Q1LvIsjlJWHG/mz3Xp1J
	xPKu+or/oAGVJNLpaUktl97rtbrtWuq2qdZ7doa33j1VIdraYH1xAbJ67jl+bpv4ugiAYJ/mxyp
	CeAhdJUukraGm09IcsQJUCn6jjM6mrbebdRBFz+vdcayuHOO8x8wqQRJQfsGGFuvSx5NKN0OAdq
	Pq/9AsvkaWFq5hvrPvl7/WmfjQQJuGu2tQeyAKzAfV88Oy8DimODIUzHf+sYKjfG6cNwYGaxlGj
	/qMEvBI5NZhMdcARmGvzCyhfocPRCIeQtUCuREvidXstkgKN06+w9zE9ZBPzx7Xp0KxgCUs1SSP
	9Jpenl52aKIBxpKjEOHDw/RtYdPs4SoPLajP+1Z4Qs94Z6nIhtkX+qm3c=
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22581915e9.10.1797324838555;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22581545e9.10.1797324838184;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm318036585e9.5.2026.12.15.00.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:53:57 -0800 (PST)
Message-ID: <e23e0354-2297-4cee-958d-cbdf751c05a1@redhat.com>
Date: Tue, 15 Dec 2026 09:53:56 +0100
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 20:27, Björn Töpel wrote:
> An XDP program that frees frags of a multi-buffer packet, with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
> packet or passes it without frags, makes mlx5 drain one page reference
> too many. This is a sibling of the bug that Dragos fixed for transmit,
> redirect and pass with frags left, in
> 
>    commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting for striding RQ")
>    commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")
> 
> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
> legacy RQ.
> 
> On the legacy RQ the warning comes from NAPI, once per packet. On a
> host with a serial console, a burst of them stalled RCU into a panic.
> 
> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
> program per case, on both RQ types.
Since both patches here address issues present since day 1, are entirely
sashiko driven, do not look critical, we are very late in the cycle, I'll
move this one to net-next.

/P
