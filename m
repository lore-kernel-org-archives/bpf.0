Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565237;
	b=cTHVlNitIE7zjPxpL48qIDHfzZG7/XFOSplLHnD/GRFyg4bwH47zrkv68JRtFWJLM4O9
	 U8Km6ChPFLAgcbEgW7C0GVzAGTTTZFVB4VFiAhamFZxILoREuVq0DA3TqMbWOA4TSRR3k
	 ZBfPLRUx2Vx2iNWVIh9PKw3HYIvp/7Isv+JEpHjvwsqUlpDfNMyNgl5oMcKM4bmO8aF5H
	 fgwlNVUzzGMxx1cyFtHqpoyBXEg0iew6asYKbAlSRa91bItglxpGEVCe9mkKHNn2DE/lt
	 ZeKC3BV/WB5Ec0QBbMjnnw/O654AmIyz3XUBNoasoFq5q2BUYh1TI19iQtfXMvb40SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
	b=f/xFF8fsMhmeGuFKSY/tNpl8tFEYW65fKiqvehke/ldz6DQ3CBzEQlDZU8vUrP0lLZWs
	 oNsLPbsMpMyY1kKWoNUuqo456I6sLAvIR3qx6dHZzlvLJstpucnD/W1dFEOyN9ff9E4sK
	 Ko6jXowOZQOE94i3lj5t/T6K/VdDDNr8q2fMjSzoYRWKe5zB9aVrXeiLOMENiZ+mAg3VG
	 9xOME+OZBJsqdZOeNiQlvDs2/BERMeYoGNuQ0RjGAJB1Ljdn93FMgESMHRgVuIeN4vLJJ
	 Won2lvHiYUIevYATI/GQiLI7+iuHCuSdhINl37mDDP8XM41HuaB15EDEiuY+uZrkcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CC9606A69B
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CC9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so9905849eec.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565236; x=1799170036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=WsxcQ1rxViFXfV605vh9Ntd83BHigMVt9CudxTfGpOUwsrgVx2CLuCVqsf3lqaeF2g
         T04iH2d6uBkEonmXsTAGXt6sPiiF9VFWR14On243YdSoDU71rqxrafsqdMhVynsepc04
         QKbcm2tm3cwZePENO602JuktQZdlPL/CpLsBMazW9YeYfLvnBCtjK1Z82PObXB0DoUm6
         ocdTcrOZmLGWloDVfWvyTqEySOkpl7CaewE1l0ZX8EMJ4tqmJWSPwkZgvqmfgZqkFeg9
         kPpgNCwpZsVvRejTPDhirg/DepT1JZknVnKa+Z3pZza2LiB+bKcjVFlXrBZPyHWJQ/A0
         up6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565236; x=1799170036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=q0azXCE58gFehs+y1UZhLlJc/A/9oBYFLtM90M5WYblS+Umq1K4Tu87ig1p6vN0Yun
         IFZsUlAcXolB1ohKTjHc8t/i5FLpI2JTfDa55FYuLCx0ZRqXq1XIaJ44UmwYRXvySn2n
         RuRRdJUxm7Qvu29HsBDzXypG2zdkxcgUhnwToyCrSZlBe3CzveO10ouI5dVvwfmpOmdw
         7DddzZwdHfsORlaxF4mX2WOrkAFHijxQDe/bBxB8N0n3Zvw7GaSfenEbX97zga8vQlMk
         b8tJyHHvfUV3N9MLxYC5OxWmDYHQjUQ6DQsHa9RSRR+uyvweaYOhidoC4HVXRnpz78fd
         MR+w==
X-Gm-Message-State: AB4q+uGLvrVLq1rElxHOkKSZO39IGBOFoc2wKOGswc/SmEjmRIwmunk1
	fC+hLyPcH9DreJ7GG7mcW1nmJMscKms1YR0UNdykp0lBEbJ5KILfdJ8o
X-Gm-Gg: AZFdTZe+X64mituCbKPf1bjuKmqBftFtrfDes/OduoDuHM084dxfLeo4/THXWcm0c/q
	7GPjRWpPVc8JUMP8+YC79xhjdjK8IE50lvpba47Kce3UHND0uYPfNe+B6VDrkkpUZaGWu1W5yWu
	k/b17prvnhgLeoz0jzdXRaQYDkZ8xqhyywJ5d2qpLgTCKGvPri6iPcAtCbTxuhb2tbr1CtxkHOk
	CwIigLbJLHorrdWuu8e7Jix2y6skk+tRjObPT7H9F1X9FaowACzzP/Ub7uRMvcpLs8cqLIlnUfd
	cFlmioSOQ4rQVdTc0pb6bXWZNoZdWTkC/1nBZHIov8fonDp8Vwy4nzut/56est5ZIJiMpYXzX9d
	dgWNRpV4IVujpdXsNujDEkUliyPcs4zSzIVd/srhp8JILSMelUhJkAzopx7ZLR7rK6HOMRAypOv
	QY2aCuUUUIvEMGqpk0Q2rgKUhpEiyvLRGqfuCcqlDEzVxBWZBBlR4P+nRFH4krrOA1dm9BgpaxV
	D/N4S4NeaewFkzc8eDY8iyFCRprM4TkJaUptf0oVUWzCuOf7LldGw9u9GQ0BY0soX1EXoec1nfr
	KcgvFvTLFbygGAK5ngM59wFX6xjwgsadogRUnt+hy3eqbOKVr+j/Gr4IGrxVlGtjFu6PJmy8Wgy
	s5DCKU+7cmtNk
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr30262434eec.16.1798565235715;
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79038800eec.15.2026.12.29.09.27.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Message-ID: <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
Date: Tue, 29 Dec 2026 09:27:13 -0800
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
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
To: Valentin D'Emmanuele <valentin@devling.xyz>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-4-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228224107.3297441-4-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 2:41 PM, Valentin D'Emmanuele wrote:
> XDP_TX and XDP_REDIRECT turn a CHECKSUM_PARTIAL skb into an xdp_frame,
> which has no checksum state. The receiver drops it for its incomplete
> checksum. With XDP_PASS, after the program removed the outer header, the
> stack could accept a wrong inner checksum.
> 
> Turn the peer's checksum offload off while a program is attached, like
> GSO. TCP with XDP_PASS gets slower: sendfile() by about 40% in a KVM
> guest. Completing the checksum in veth, which must come before the program
> moves the headers, would cost sendfile() less but send() more.
> 

I was wondering that the software cost (as you noted) may be too high 
for certain use-cases which may work fine without this fix such as 
XDP_PASS. Should this patch be sent as RFC?
