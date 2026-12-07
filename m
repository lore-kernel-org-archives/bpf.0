Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610866;
	b=lQQPo1RraNI23qw2E6IqOiiCnFcYEeZp7BtQ/nQ47xYKARqeLPfNKinQl8mEPcG95AwX
	 eE3vJo4yAtuB+wtXNRdBP/2kCYEmly9YMf00hldnNUbuyBOUtMQGb738YPsytgxLSC7lx
	 H78OqGPbPO7Y+YrlZ9666ZzH+iZqOONgk9isL/h5KQF3ZL6cFOWBsSxmdt7JVkF9e9Fq7
	 OO+L5m4iUGyGi+tdEbOuLzdMB/xORFIX8S9Whg5dmn0MLYQUsv+tNYasdxOQAKmuCRuQE
	 UZNZ2P7nHnrF/gVsut1kvBFgMvWl7dLRnQd7woF+P5ns4oYVRruzdGiAoIi2M9G81aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
	b=qA7wSgQ4eeKWXQEZxoP/XWPAAcMLWilfdx2OqVyej4XmxzH0kEVdBvK5WyXiVQpFbEr4
	 trpjxonhczLJ3Xgwf9pGrkurx4DeG8eYPPMmmN6z+XuIdQpYsjKP0e8KjbJDgt6EIg6ZP
	 UXi+PytGD/tn3gba3w9kBWT/gJZ1LL49Hvk+Wf28KReh3q8PfWkKzDE4xgcDchecd/+rw
	 pmfhiP4h8pknmucQt7sItgc2obVK7J6WclARMgtsEgfMjjRlGC4f8jJ1TkggCfnEhhumx
	 aFtOA5QITisAZEcICyOCW+LpyHsFThfVUBwGyuAGVObIeJISwbbpHlmrAYXMrSHK3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313B0606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso1185889b3a.2
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610865; x=1797215665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=WfjWn2CTMxKV2Wz58J10wLxqbEo/wbVtLpmTBH3rfDjTCviY4LiWyxsOkVFxWzsq4O
         knDFlviXDfoLwwAA/FRn2roocwGVKuQzpIHCFsNFoUfouYEivVRSWlq5EBlS3rERHL/z
         r4Y4YTBaVhZsnn203/yDxP3Q+lRFdjAqGSSCYMBz7UtpwvY3obF9mR0+kQsVP0fvWiiF
         8DAVDifmwsST+X6EYqS/a84wLGr218z50Q2nSJlU1OJkb4TIO7Ew5LPNyfAtrEe++P79
         3BOBHZkr8wAUOP9U4XyW48SOsxLsINiEzKt+keImhBDBAcurEyNn8xDSpJ7GVHzZovTu
         ZbMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610865; x=1797215665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=Xif1MHlU4oLRr3SsAmgPrXkZI3N4I1vbqdD2EwHRETeWgtVKw3uX0NTAZ2AgSFPFy+
         NqVtt8srHdQxH4dOlvNNVhbdk60b/R4U9myMVm9BxHlPIkMpRAJZ9F71OXLKcI2Iy62q
         /7tvFJqsSNH/XvifKRfCcUM176NukdiELSXRECfcKokc7iuWE8UFxQFNiJo5AVzu7tmP
         M1o2OXYtOijp2wKz4BC/zz467MgQNAe5BRhXn8xpN/JM22yRLyusiek/R12SipkcO/3w
         fu3XlFqWEcoxSBUHpQu3YhElsrCxWFIC20nfsNuHBa7tohm+2pmR1G4eKPh2tzH4IML/
         EG3A==
X-Forwarded-Encrypted: i=1; AL+hErE+BbJxDbUZktwvlVrnEmP7+cgh6nZpCFBx5YwEMUzieo0xeGbZGEW9P/FKKBdJnHHqITs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1LaoJUEY5B8Ksq65ZHEhHVBZqgV+jlpZyY525dzkCPhzx7nhh
	is1T0i4ixAB4j7uOn2FIfzdGEmpj96XmfMzyVo6tc42Vy0QaQRGcJBXh
X-Gm-Gg: AZFdTZdI6H2AZNyi6judS6SB8jN1F3fSIGyck0Chrp8KIGPNFPKwfkR1Nefpszra2LO
	9gmL25XBFHGHwGbX6KOPf8Z4W8mrYVWb2UpU9xObZXayxcuyNfAY2P2VBJeGIIkOs2Hyt/ArgxA
	SWidpznT7EFOkMmMgi6x05jMfwE5PFQSsnTN6jbTReqTf+uNhB47EMMftNpw14ZmbDaLjSxC79y
	VpSaOzg6jw7EugSFiUs8l8bW1PuUXAwzzGapF3TE5iyfq2haPPQHPfo7oD6zWGsjVETD4Tz4ny2
	dE0l4xrkqnUhdIWGroLoBniocp4EiB8D5ToDxDEPdURbBxI20BevergZaEUOEiSowR1hkIQsFcu
	TNVPfPep7mt9XfdL+VWYHPb///8pzNF2drfTc2McYJI0CNOKPOEE1ZSR9buWBfV/m6SDG6ClKIk
	hB8KH7pqxuhNIRS/gZQkRNtLz8aGG9+ono73zdibpsWANO4tAvotc0o5avpcE1CmJ4JBVTCdLsi
	jbS3dF/NxJA47GaZXHl8XF+lQhpLBMY04aEI0/U3xnf6QVn0uK50++k/Zd2m0QuOniiNOpvkGUe
	AQSbrxfVGIpGO0smvl1W5a5HA1J7fl82Ym/RhfJzTG/oA77MvWjF8AgFwX+as3Qo3P/SQCz0MNB
	TkbjBP2Pz/9IKPGsgn+Nk1/eMPZn0ZN3t/+g=
X-Received: by 2002:a05:6a00:a20e:b0:8a0:7dc4:95c0 with SMTP id d2e1a72fcca58-8de2d032187mr8862565b3a.15.1796610865117;
        Sun, 06 Dec 2026 18:34:25 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm2935850b3a.25.2026.12.06.18.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:34:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 02:34:23 +0000
Message-Id: <DNE5ECMDD89D.3B01V3ZZQ20Q1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Fernando
 Fernandez Mancera" <fmancera@suse.de>, "Junseo Lim" <zirajs7@gmail.com>,
 "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>, "Leon Hwang"
 <leon.hwang@linux.dev>, "Yuqiang Sun" <izaiahsun@gmail.com>, "Peter
 Oskolkov" <posk@google.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
 <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
 <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun Dec 6, 2026 at 6:26 PM PST, Jiayuan Chen wrote:
>>> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
>>> index 72c86ff2a847..33f710d92106 100644
>>> --- a/net/core/lwt_bpf.c
>>> +++ b/net/core/lwt_bpf.c
>>> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>>>  		fl6.daddr = iph6->daddr;
>>>  		fl6.saddr = iph6->saddr;
>>>  
>>> -		dst = ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
>>> +		if (ipv6_addr_any(&fl6.saddr) &&
>>> +		    sk && sk->sk_family != AF_INET6)
>>> +			sk = NULL;
>>> +
>>> +		dst = ip6_dst_lookup_flow(net, sk, &fl6, NULL);
>> 
>> Is this still needed? Resend if necessary.
>> 
>> pw-bot: cr
>
>
> The issue still exist.
>
> If we can only move forward aftger gettting an ack from netdev folks,
> it is pretty difficult nowadays. We'll just have to leave the issue here.

patches that touch net/*bpf*.c don't strictly need netdev acks unless
they're doing something odd like messing with refcnt.
Above hunk adds a simple check to bpf_lwt_xmit_reroute(),
so it's clear bpf/bpf-next material.
