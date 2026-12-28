Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488895;
	b=uAnQRhwpUVAUrRkaWGN3OflczIcnUCoYKZSqZ0c2oN45E7E9qOTpNUc/s8Yk6j2GmEfr
	 kDBxYI57/aS6d8UVou6tmQOMHpoXTJuFrumj9CyYsbyXqxpi7qb7g/Tcw2ClYUe64tU/Z
	 u1nQWGo+GFPts71Qj7v/GxVpxKBFIe9KAOrSXDpcEUYn7AXZG0cGYWSBIP4YupFPaRZF1
	 7NTjUZdSS/b+zfUY2jmJ40ENJAfr5RBtneOh9C2Zt7EWDYt8M8pGjSQ8q5q7SGmP5oIT9
	 i1QnhIRrtBMU7h4UI22jg92c+C7jVicj28Fk6TQHwUz8bcZO4K8Px5Hy3811SNM8u/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
	b=ZWleI2ctOsAew7zVf9YD2CJAiOlK9TF4PNdDRpNzTEivoHWD0iIX7egP8E1LApg3W7X3
	 6P3k+XcXgJzZD73IFcOqu8I6UO4Pz0xdzpO+sC6OPUEcG7zgcholSLl+DcceOqFxhZwf+
	 JS+lSwpZGKdnFZXRYaxdiTNXvtY3p92pgPmzFZXlvinJf72OSPHb7KhbTraQfRSHlUHEx
	 h/pPUL8gCQMxpVqwT4JQACboMZ4ptD1dpLXHUK1tAXBpLf966FTX0Z23Qe+Ju1ciGBKQa
	 SNmJIvFhVlqHI6oeO2ZmvG7e/j5bBgBcj5j4guyZfTIZ8xgQuyn/gh9Fly0fs/WQ4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mX7x4Q6S;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19877606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 20:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19877606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mX7x4Q6S
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10599786eec.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488894; x=1799093694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=mX7x4Q6SVN7aoP5cv4ulnvV2n5SKuktbMQQ4qavh5a0Jily0pWcr2SyIhIVNhbbdFU
         /iR+slAtx6/nxnvGS1zv4nsUUZ2BbyihpQX0Y5xo0hNGGk1ZfP36i6Mc5vmghOjlpKcn
         /rLMTSkjziU/BUuMxJmyzUpJwDRPjKLgXfolI2MtFhXHLZVhYfFVQfywVm5tAz6bGmpn
         oHTA9qKSMamMQvrAYGOoYPYPLALCQ9Ol+v11y2wsI0iVYtwEnSN6moHhLfwsHnKipm2o
         2p59n42UuW0xGSrIaugUmJl+ThTIIS5YViV95WKQwsK10zJSaG5RbdKaGMfL3v2YTJ9V
         EPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488894; x=1799093694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=0TNUi2v0anDUDpxGOBMQ/oIHRgWN0xuv03HanqMVrFca+LqZT8L1J2Bn5X0CQrQC49
         JBjqNWiKGBl/AXEe4fekHyr9mlx6H//BIXABaFvatHM/Jqwv0CGrpOuaNsHVzPcafC9z
         nMDtUMLSJXSCPguYQSx0dcihKMH6hiHCvFkgnM7eIKVa82rmliea1tBWomwANaOj00j/
         csUlrFikJxsyaXTOaBPKxMO15atAjXy/yw9owUYwJ6KdLZOmFL+SOXMz35Hv3SksfZi6
         FZnu5U3vsiocDqSjUHusuTsxPBKTSjn4lxzAXIUNi8OtpeK14ec9CSz3L8sdUouEV6Xs
         mChg==
X-Forwarded-Encrypted: i=1; AL+hErEoOwmVI6XDirPdODvJnZSlklFq4yUxhXw+SegaqqljRg/fbVu+ti5s/Sahq2Ixpg5iD8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZZ+vIUPXrFglWkA5L8NnR9BCqIh2sAWY2n9L3E4bZAUT8tmA/
	i/cfAHm/bE0qLO2MzI4vfgaNkBXuePoAwS3O8lBiUJtKI7WDh5RF1LOn
X-Gm-Gg: AZFdTZe99a9MSS69/w36LVycgxmsDapF2mKTK7If+XWQyr/M1rM8SRqVAZJTWs+VU7r
	iurBWVI9Cd63E3dKOXivAkq41Q5bNyBUFzoSoRNS4nwIIaifQR5tN8bU6dzJkEiPuaTI40GkSIq
	XC3sc76Ln06GwyaEJ/CehP3SNZ8cwTqtsCsZtq+C9NhdwTNw0ctXc/GGKq4VWFtp2hMoB09lx1K
	iH2Zse9+fysHtnNSDkeVLBJvpT8ZoCSEczLuUxg2MmmfW8psinu9Ge2G0obUqyI81CE5DPlUgt6
	L0wEINWyqjgxNNS/05cg+umykEYeYBvNY81ktOh+Si+5fFahv5WAADhZbcDLaY6SU/RBp1pzCkG
	gyOu8mxrBF1mKUJEFeWrwDdRAerJGq+KMX9pfhxkEpVlXNV40hHWkbJVtccIWU4oIhKt/ZSoq9w
	3304OLBMpOejDq1I95WfPNyW7etuJ+KqN2Ath+cqhm5G+6NmYEJaXuBut7Vm+4I7UtgCNvQ/9b0
	wihuBOJZJga/SyzWNPLutmxn5Qq6NQKITHrcYHidVoSPmp7EVHwVsewgTJPKDkAoy9hh51kc9T0
	D0wtKt23/ceIcHHJ6Re0PTlGAtvTRg8feLeOyMqy8tQDRxfjKCcmfHBqGWNkS/816Nv8l3G+Ce5
	/tJzBqnsbzFsy
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr30645751eec.4.1798488894085;
        Mon, 28 Dec 2026 12:14:54 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:3632])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm66011424eec.0.2026.12.28.12.14.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:14:53 -0800 (PST)
Message-ID: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Date: Mon, 28 Dec 2026 12:14:52 -0800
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
Subject: Re: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
> receive_small_xdp() passes the full buffer length as frame_sz, but
> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
> the packet into the skb_shared_info area and build_skb() then panics in
> skb_over_panic().
> 
> Subtract the offset from frame_sz.
> 
> Found by Sashiko. Reproduced in QEMU with a program
> that grows the tail: the guest panics without this patch and passes
> traffic with it.
> 
> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>   drivers/net/virtio_net.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c315963..2b58b7e4f059 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
>   		page = xdp_page;
>   	}
>   
> -	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
> +	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
> +		      &rq->xdp_rxq);
>   	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>   			 xdp_headroom, len, true);
>   
The bug looks real and the change should fix the issue.

I was wondering if instead of subtracting the offset from buflen, can we 
update hard_start in xdp_prepare_buff() just like we are doing in the 
merge path virtnet_build_xdp_buff_mrg()?
Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

