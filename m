Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254544;
	b=eQ8d2OQI1LraTwl01PFLJR0zVMv9EYaJAfAgvcn1evXHQkifkGE8eYaHKtTZTGKfvu7C
	 ln+aYp2uP2HfqDnIinzMaiu7hw4Dy8c+W6oOmOvMe0Ekg19e+JMX+b7WEdbxnevWTf9sb
	 0WrD1FUh8eE4Do2j9E/HMRM5sagBWfogtfcOhOcb1p/98BXPwSb3yykBGePkJqAg84hmP
	 nzJb+0/OkOW2+imKyZzyOxx7J+ag++gjaS6u6uUsy7LWw0a15WPgfSZVCO77ysH3zQORK
	 2LG/CVUjRe3G9NSspNc9K0L32fWyum2jWE+QHrRjaOtOaPMzAwn83h4asBH/40xusNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254544;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wmY/2IYHhEnRettr7ltqx0FPNcVqdmpIDwG/GxLucQM=;
	b=mjJBbiDwsdjeBKfkvibotbMhxnfdABFdtq4B6MTxDN6yzmZL72lDB4dEzOs/7URTaX3P
	 sN+oVdBW+LWnmdut1Dc3IJVkpZZz+ZVMKlq0vx4ZieOpIsApCMEwL7U1k/dPLn6v5b0l6
	 IDwzCguXSlOOIIbs0DMUafhYz2HjfVP/XK03hWr+5qeh486OSZvmss6UxAtD/d12m1OF/
	 +lkJxX2GbNUYW7goQA/idN/Nc5ohW5zjoq52MHRCrZpH/M2Ypmj0DzQqSQQxot/q3kyGp
	 Wn/P+//E3tHud6cOuIohyPFm2tXEgPAGX76b9KjV6NAMRS2SomAc3ULrQEDMAWhvivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=EHFDJEXt;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A50F606A31D;
	Mon, 14 Dec 2026 13:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A50F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=EHFDJEXt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1797254495;
	bh=wmY/2IYHhEnRettr7ltqx0FPNcVqdmpIDwG/GxLucQM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EHFDJEXtkfbhpBiWnLYeAV3YdFJpcFoK5xiOgIwI2FvWUMgA3DatRcvPXvB3ivJSw
	 QG3bpucSUqTypqEPqdugzFH51sd0twNPw/Xo4eEah/OJAxvbisdK3NbeT1ba0ow9Zu
	 zL/1DE2/vD3BYT6xPfemgogelsM9C+Felu4EjTQY=
Received: from [129.217.186.248] ([129.217.186.248])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BEDLWnx009691
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 14:21:32 +0100 (CET)
Message-ID: <3da7329e-b968-4214-9f9e-803e412335a2@tu-dortmund.de>
Date: Mon, 14 Dec 2026 14:21:32 +0100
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
Subject: Re: [PATCH net-next v9 0/4] veth: add Byte Queue Limits (BQL) support
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, bpf@vger.kernel.org,
        Chris Arges <carges@cloudflare.com>,
        Mike Freemon <mfreemon@cloudflare.com>,
        =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
        Breno Leitao <leitao@debian.org>, kernel-team@cloudflare.com
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 11:30, Simon Schippers wrote:
> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
> latency by dynamically limiting in-flight packets in the ptr_ring and
> moving buffering into the qdisc where AQM algorithms can act on it.

Hi,

I looked into the Gemini Sashiko review [1], these are my thoughts about
it:

Valid, all patch 1:
- Skip the coal_step_shift store when the step is unchanged, and the
  smp_mb() when it is 0.
- Load jiffies only when the step is 0.
- Only move last_reap forward, and only while stall_thrs is set, so
  that the hold path cannot undo the last_reap of bql_set_stall_thrs().

Not valid:
- Unlocked read of dev->bql_coal: it is only set before
  register_netdevice() and never changes after that.
- No CAP_NET_ADMIN check on coal_usecs: no other byte_queue_limits
  store has one either.
- Packets instead of bytes: discussed in v8, and explained in the
  commit message of patch 4 and its ABI entry.

Since 24h have passed, I will run the benchmarks again and post v10 with
these fixes soon, without waiting the 3 more days for the other Sashiko
review.

[1] https://sashiko.dev/#/patchset/20261213103051.48342-1-simon.schippers%40tu-dortmund.de

Thanks,
Simon
