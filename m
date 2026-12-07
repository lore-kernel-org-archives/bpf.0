Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613535;
	b=Fr2qsy+SntV7gNX4wDD5gd25Wwt0nJXIyOHVoocD5S5yN2atfmcQaIHznx6ADyMZyS39
	 ZBvPFLbRN2X7pc+oVQF1Pwk5b3lNGchfM+M16dy4K5BywQrlFGyHkh+JZIPPzdHQstMHU
	 aauL02vM1KxFBdLsB2sAZkHqGju3lMa45N6EaX0yojdy6KOQXRppSoSHTBUeC2806DUH0
	 kdORA5CO6SdVqciLJitM3oaQizTvye4zE2s/R0kcfQB64ke0hKq2rKeQV8ck2R7zXJeMa
	 3fYDVleIBHv1RFQ7Lnk+CHuznf0W1XJagHkYWxHWn3+qP6Zi4ojVLydjT070aRH+Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613535;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wd4NMHiHuopyR0/AkaEzR82acbSCVvfD3B7zLkmOMV8=;
	b=LUZhiLnodtANMG/sbI9gTSxxztQ4ne/TiB4WpYZD4OQwa9GL+5iiG/9guIyoTJa/AS5W
	 tg6ZGFd7nyjO+joKJgf3fioOZhh6nJy6uRaUzDdreKKZ76loGGiZbZcLLGkV0rjMTlD4+
	 RaKcW1hzTB34noXrfyPj2j2Wu1eJScYc/heEmhzOq+p9cb4Pc1JAyqajYQaZzBFHkYc4k
	 oNgbbndApP5moYBGlMjmpFLPOZu/tzOhk7focZw6k5ihIOt8avV43ien9gIW08RmnBoBF
	 GlNKqFXAKxuHGsPCrbpADDOSHhRHz4/dmZNhSVrVZM5sOmbrmebkKXhri4ytYIa4mkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q49z45FB;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137F1606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q49z45FB
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3Y82iN8+hnGYrdzFNJwBbk5OOmeRJ7xRnvzF/jb1Clo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796613533; v=1; x=1797218333;
 b=q49z45FB8v6xVJCU8E+rJqKDZtZQ/C6FeG2bLgQJy8NR7alCpDj8RpRcayivxOMrYfmwPiey
 hHIDiRXh8q46neuj1T1B52SDwON87Fe+8cv7SKcpIzAkuVhOwgjFX3y7oy3FGUkVQQ8EZWJ27v+
 QxNg+hzvWsYBOsI8CKzey/78=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8570d408da49827c;
	Mon, 07 Dec 2026 03:18:52 +0000
X-Mizu-Trace-ID: 8570d408da49827c
X-Migadu-Flow: FLOW_OUT
Message-ID: <5db997d0-23c0-49e0-9edc-89b8407f88ae@linux.dev>
Date: Mon, 7 Dec 2026 11:18:43 +0800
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
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Fernando Fernandez Mancera <fmancera@suse.de>, Junseo Lim
 <zirajs7@gmail.com>, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Leon Hwang <leon.hwang@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>,
 Peter Oskolkov <posk@google.com>, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
 <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
 <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
 <DNE5ECMDD89D.3B01V3ZZQ20Q1@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <DNE5ECMDD89D.3B01V3ZZQ20Q1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 10:34 AM, Alexei Starovoitov wrote:
> On Sun Dec 6, 2026 at 6:26 PM PST, Jiayuan Chen wrote:
>>>> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
>>>> index 72c86ff2a847..33f710d92106 100644
>>>> --- a/net/core/lwt_bpf.c
>>>> +++ b/net/core/lwt_bpf.c
>>>> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>>>>  		fl6.daddr = iph6->daddr;
>>>>  		fl6.saddr = iph6->saddr;
>>>>  
>>>> -		dst = ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
>>>> +		if (ipv6_addr_any(&fl6.saddr) &&
>>>> +		    sk && sk->sk_family != AF_INET6)
>>>> +			sk = NULL;
>>>> +
>>>> +		dst = ip6_dst_lookup_flow(net, sk, &fl6, NULL);
>>>
>>> Is this still needed? Resend if necessary.
>>>
>>> pw-bot: cr
>>
>>
>> The issue still exist.
>>
>> If we can only move forward aftger gettting an ack from netdev folks,
>> it is pretty difficult nowadays. We'll just have to leave the issue here.
> 
> patches that touch net/*bpf*.c don't strictly need netdev acks unless
> they're doing something odd like messing with refcnt.
> Above hunk adds a simple check to bpf_lwt_xmit_reroute(),
> so it's clear bpf/bpf-next material.


Thanks for letting me know, will resend


