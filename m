Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976877;
	b=IZ3n0GfbAC0KA8ZzXz758n6rVDDLbNSrHIcZ1UWDBQw0NEdeteidOBC5g/ZAB0i1ErjN
	 ru8kocmWxtj843OUjcsA+ttxcUwq52tBRqvtTLrJwtD4YIsylWtroeW0NJH0YdPbegNcv
	 8bLp58JM8PF1FHA62feqQIJRbOqJFt8VwnENnr6Th23pDUamXJGwHSiKBPVFMkL3j4rJu
	 CKSHARWas/wmOtdtRHfs2Cgdvwvrhnh3o6BB0Q7P1CzX1XmV8WMwy1Hpyuw9rzBb9YQd3
	 SOioSlWT+VXb8RcMJK/hcsEf0+rn3/vg790PC5AYakxfXHYB85VMt3r1bDyep5Mr0vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976877;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=DLdeIvYUfOhmxLYtNflTOnCbkcQxZetQPodJASqoHq28aREqR/ANgyrH+qmOhABj91VV
	 SMAGlO5A9Tn0BX+TXwil5HzAJ3ThfR7ZOIvHwYFbbhYoemsqBYE7G2NOVkklHsK2Q+Er9
	 qUPUNfzwviGQuViOcX9DtYo7EYQgrTVR6N4qc+9GC+yWlqgInmEcbHlpjpUtoZcYauf+4
	 Ad4nONmEmp0yNAYGlgGQB/vU+VRapcvR/1xmgW9Q/cvO9gcV74HOLTQNwbK23KqOaXDMi
	 zAh8017759X8a7o5O5awZn/a6x4ZD2v85kWgGQSeyohMb7M3Mufh5yqD3Ltxd1U2M4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69816606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69816606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=PzW956DR689tOiA8mRtAnLI6y2/cT14Dip23WaIVd02oVxDa0e6tc4L3CHDmK1D6ImYi6r
	AzoFkm79pR6mLniPNlwXqGc0KYCGeYlysnePkergVhiRC4/CRV/iOCKn2f3gnBzTs84KbZ
	k5r4ItWq2jIeoQuzUfDNgia5C2/7eUk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-eMZq1IwWO0iFPkUNOF81qg-1; Fri, 11 Dec 2026 08:14:34 +0000
X-MC-Unique: eMZq1IwWO0iFPkUNOF81qg-1
X-Mimecast-MFC-AGG-ID: eMZq1IwWO0iFPkUNOF81qg_1796976874
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a589b28bddso390747f8f.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 00:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796976873; x=1797581673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=OBWwiaMMNvTJO32sMuEugLCslSBVi/1ts39AZAItBbAVzTE4wEr9reeHdwkuD2OUFi
         HxiWaiZzww++Ufm6dGpw6JCXLY2c8zzcKVlUeUh9wSS+v3jitlDG0ARTIDAr27bOixgK
         hPGwMuCG1LDytjUcvW+TDxIcvpv1j7wtq05HChCYdB/ZAg9AZ946yn8K+eKeqBvI9vSQ
         wg24WdYT3KwIsvthaNiMaRgt5fTT5OsubS4LgrzXmKk9v7LtwXh1rnsGbR2WzJi8Z/+0
         IqPk6c6tWKLYqAdbe2dRaLq8CN427gggE9jTWHmjqyDqRmjd8f8UYh4gZR3+G2lnaDjf
         DNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976873; x=1797581673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=mRpGlNzZ4Yo6H++27NtGWIudMOLZ0JnQtGE7GG4EoD0q1p2KifkkPNXs/M2utUZWw7
         kSB2pE9q0Z9hAgwX7KYqRDz5QhQJvhEUoOVaqk6zAJTwl6zDIfJoshgjAjkYNFa8XSAm
         8Z/lTVUveq2A0vbu7uAAGelYzzMMuyYzs9xXduz9tRMwXzGRfwwr3x9iJFGDv0xnADPm
         8LQmSiNBatzOmy1gJ4zCsXt6eSWnlYw5FdkwpC9h7tVXs7OGMU714Ri7R2qBvc0Hh90W
         M967yAPshWNEizWRrCC5hK+701Y16kvLbcRknVWulIreQCS/2162LUoNku1sGmo53o/h
         nO7A==
X-Forwarded-Encrypted: i=1; AL+hErHPvy9D5bLAj9OfFgvfw0P8qOZ15foLNB6thnAdAEILnXQGzHqb+DyH4SUjkGDsVop140I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8+7aEn7Bg+rpkymIrmSod279HWgVXH6J1zUpHEjUc7aNjZPm4
	NuXP8JBlxb5+VhFJk0RSrDnhU6lGA8rozkwRbeTJIj2TTh+RVm34JvsjBK93vSq0TL5jGDmfxEm
	HG5uSSET53bobr3jiU3PO/dcVX1C+Xhro+/GAwWKwVTRXxOZ5iBN1VA==
X-Gm-Gg: AZFdTZeVyrluI/zoZdxm3zBqklc6UDethg342jJziXEIAHKng/+dwM4McRbBZdXgOI9
	F457mzbPFKqF751ycIODma4Oo/LMcASh0Le0VyK4Qtr4bARSN5GhyoJELTIuDfqIDoEI126zDoH
	poDhY7FsmjDWsGIBNCm8EguhhjRjQWMffit7Jx0fPKJnkWE8oUChcOQ5XsC6HEeXGoWbxN6yt26
	5miQueQc7rDfp8QskiAJzp92PR1Q2mtt4teP/Ayu2KkdZ5vTg6WIAIoHo6r+7t1HOIuQueabYqV
	wgStLl+3VhY5tkv/PUDMNYkQ4QO3VchCeq+7KOW6SHx/1gIVKCY+6lpU1CDt02vIxy1uAPuXc0J
	VAQ8SDmFT2PujijZaeW0T6T//ah8S2MMInCDFUaOW0X2vpzynvsnfOTMus9Jr0evY4f00NUewDZ
	MdOKQNyxjvvgq5ZYXFYcFZSaPd38/AFpXQ0m/wM48hSdrr
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469213f8f.39.1796976873495;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469139f8f.39.1796976873035;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm3591890f8f.53.2026.12.11.00.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:14:32 -0800 (PST)
Message-ID: <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
Date: Fri, 11 Dec 2026 09:14:30 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Joe Damato <joe@dama.to>, Antonio Quartulli <antonio@mandelbit.com>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 22:08, Joe Damato wrote:
> On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
>> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
>>> Without cache injection (DDIO/SDCI), the first accesses to a received
>>> packet's headers and skb_shared_info are DRAM misses, and the
>>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>>> them. This caps the packet rate of a queue.
> 
> BTW: I just noticed this patch was originally submit over a month ago. I have
> no idea, but my guess is that it aged out of patchwork (?) and you may need to
> resend, but I really dunno.
> 
> Before resending, you may wanna collect all the tags from this thread (esp
> Dragos') update the commit msg to add all the tags and cite the various
> performance numbers reported by people as evidence for getting this
> applied.
> 
> IDK though maybe the netdev maintainers are just waiting on ack from some one
> or something? Not sure, but if it were me I'd probably resend.

We are simply more far behind the PW backlog than ever due to various reasons.

After a couple of weeks patches are archived by PW and fall-off our radar. If
this is still relevant, it need to be re-submitted.

/P
