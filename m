Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009388;
	b=MsZswga3mex/YEhcSq2rIyzIY6bYBhGJGmmqP/8eeHXKzLL3d7NhwMWW6GX8UI2MAupL
	 ljbX4ByH+AfSHgUgDRwl6U8Pcp6I/RZBGeSCOjKlIZi+a1h+3mGiAh5pKPMF75G9o2mgN
	 /MWm0j9dVa0MSECj5L2UF1+2D0Qfc1QYlfkqyHlhqfszQpy2XXPiJVex3vowBt6EZO1WC
	 KY0339l9Ab+zx4bTr440hFXoiZf+rZsbM0w0e48iKG5n4F7ya9eWqufX2IQNdyS7O8cbF
	 jzEyTxiDqmvipVVwKy4x/WaHQIoHP3hNfjoBtjVzNnaX/+Z/n2KryAwm5aHBVrQk2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009388;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=dcyFpE/LYBaJ9Xh7yfVd+o/uaKnLiZ8kVsselBg7A4N4EQaLF4BdLBF5S0fGawIvO7hR
	 X1YwNPS8kirlhTYHoS6Dt8kmlCnhVZsnidaKrzqFmDN6BGzJsZg1KHltbMq+fUFNMwS4g
	 UgZ0qpXq+b4K5nlF6Cl/LgNlu4u79QPNf4PnTnbrepCW+9i5W5FOCZHr+1Z5QsQZ6tzB9
	 8TCT5yjluYsEwuJpZzEPiZehAoL29KvA/NPszYFtAVg6bW4jSOK/rza6P5Doc5SERPmMU
	 qL0R+1SvQj4SnzIf8y/cfQkRrzeMYuka4GgKzRsUXWYT+8GKaKnjvaVsNvU/M78UwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXS2nbxt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AED606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXS2nbxt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PXnHY6Mb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797009387;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
	b=PXS2nbxtii6eMa7O7xZM69EarOuE6Rz8eOyjfneBCSdWJ/b+QZlS7/kRMSCwvuqU1WgiJ1
	VQszeGv4mAWHCoV1jHOZ0u//Ag4QfFF5vqdHTrJBG6EZItk2R4vVcflswgfIbCt0xTWNN7
	eEPBIjEOspYQ7AQz+G/22hsN3hXA1Os=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-601-L1LnDZlRM4aRYXmDTEL-aw-1; Fri, 11 Dec 2026 17:16:25 +0000
X-MC-Unique: L1LnDZlRM4aRYXmDTEL-aw-1
X-Mimecast-MFC-AGG-ID: L1LnDZlRM4aRYXmDTEL-aw_1797009384
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0461e040so898201f8f.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797009384; x=1797614184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=PXnHY6MbiESmJxM3DIqTCNMsWulexnGcwzJEZu2H/L6JpsnQn7BeFtqiE+tkdOOHtT
         bMaI232p4caGfWG6vXSdliOIUpxDG2QDNmTxUVeAwiC53DJvrlPDBdJKwFAa/AdmESGz
         jahQyQttNYbDymbmKZOx340QxSWPDzqMUo8UbhKCCc4qIbFYMRAsQEDJ5kfvgYnTCBRU
         TFSPVporrp960p9sKP/pDv8EgYQLWKjf1Q8cPAr5cKMlRrS1g1H+SZwqFHU1008T5IPB
         UmBIaqrx2Ze+ZtcKs7N081+zcL38QYAJCKKhX5b78pQjzuHAQGL0jbOwhtS6kDVLe8es
         KWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009384; x=1797614184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZHtRBGwqO/O7vIQP3f3r9JxDlA4IiKUbyz6bKktUW0=;
        b=1L6Unz5Uzc063Jnwx4nfa9XrpesoBKnRLnuRrHwL7/uHtD6yhBhA/XHOpwUpoA0yAo
         9jbCJkI1SP2KZvgR9KRhaO7hQkLpNZgKaWJ7bR+gXih2aZ0YussOLjH5B69uUhb793iK
         mfrL+VpxwAcZzAoefX3tevZk+3rCTVuevvZ21TxGyrS5ZbjGtqCZ55raHxLYoQ5WGhJ1
         UbRfUEFp4FYA0ikKHAETUptErb2/jlkUa+rff7Y631nrIgEakQnafU2w7csOUqG9QklM
         Uzm/utvcbpxmVhFlFE488ilmps4+cgbYEVkeDle4HdZA66mJ2ZO86EDIradmlINT5AS4
         GW2g==
X-Forwarded-Encrypted: i=1; AL+hErFZYttEQ6GKUv0Lbg0cN69hWMcf3vx6PCYW5cImgvla5nwfQz4dU+yKlpNDoprXWc6wfCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt3LtR8RvOIiop7U6rtJ0BhJ0ToMZZSFudonJBzwzPmqePzdHp
	2Ycjs5nPsoH3gChTmXvLiB66vUL25Tjo5nSMVnLpYP7YkA/LbV3F1pOrzRQRSK8y0KjlnaCYIFb
	YIGvFj1k/Qzj+ECpTjKh3Pjgiwn4RHKbwceWth6LXwGK5Xn84lb5wlQ==
X-Gm-Gg: AZFdTZcDquiGzALYhdkuqaiOhjY6LvXrBkVY6eVWewGBgGmPb7q1w/9C9DBqQG8Kn+i
	isezTp/AC0KEAycF6PTvC9r1sNkD2vDcKXrO9OIn17LNGLbWlJ9W62rk7IJXbUull+wqPRBPrzJ
	rapbyHnvoR24yTcUcPP3ORuXGFvPGp2RBg3gs2WwTy2xL/vwOfbXaEzkNXlv+uTQNc/wPXbXVr4
	3C+S1K5GIeGCqe3X18NuhfslDlQctO0Tl6/kGxjwgtVgS1/CTzsJ8hJjD4M5KvYkT3s9FMPYGYa
	tid5qXy6P1bpq5g8kBqDNJ4ML41l3olMkgfp1kdMjG85aVpqoPzkkWWBPdGNYuNfJe8Af1qimYG
	UGUrKzOibA+LIWFNDUsXH5MNaW852IQ25C/1RGd74ia1o6SWMvGuvbgFeCdJyZSIa02cUuPwMH5
	jKgvXo3YsqX+xjy6oXv4PMXbk2woB0v4KSC3OBWU/ZgYzv
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593150f8f.47.1797009383998;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
X-Received: by 2002:adf:e010:0:10b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e33f40c946mr4593090f8f.47.1797009383592;
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm6033726f8f.40.2026.12.11.09.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:16:23 -0800 (PST)
Message-ID: <f841ff10-27cf-4e61-bd3d-24e66f40e8f4@redhat.com>
Date: Fri, 11 Dec 2026 18:16:21 +0100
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
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: patchwork-bot+netdevbpf@kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211103028.119482-1-antonio@mandelbit.com>
 <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 18:10, patchwork-bot+netdevbpf@kernel.org wrote:
> This patch was applied to netdev/net-next.git (main)
> by Paolo Abeni <pabeni@redhat.com>:
> 
> On Fri, 11 Dec 2026 11:30:28 +0100 you wrote:
>> Without cache injection (DDIO/SDCI), the first accesses to a received
>> packet's headers and skb_shared_info are DRAM misses, and the
>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>> them. This caps the packet rate of a queue.
>>
>> In the linear striding RQ path a packet takes one stride and the device
>> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
>> strides ahead is known without its CQE: prefetch its headers and page,
>> and the line its skb_shared_info will use if it has the length of the
>> current packet, as in bulk flows. That line matters when every packet
>> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
>> 4% without.
>>
>> [...]
> 
> Here is the summary with links:
>    - [net-next,v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
>      https://git.kernel.org/netdev/net-next/c/c8324f589658
> 
> You are awesome, thank you!

FTR, what really happened here is that I applied the v2, posted long ago
before noticing (the identical) v3 on the ML.

The bot got confused and assumed v3 has been applied (way too early).

Hopefully not a big issue in the end.

/P
