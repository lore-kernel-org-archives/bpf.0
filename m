Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564718;
	b=vKqUi5N/sw6U9x5MHhciuUPfdvCcp5Nr30XfaRHGhJZX4Unt16z42Yb/Dne9VSIJosJF
	 QIatOcigQqpqB+wL5Mqws3QPiwChoKC+9ZYG51wLTBvr1NbbKQRH0ikNXcbs0bls6mffG
	 VOIGofwxdlvA0uxEGQABuOzqHDvgRjT2e25vgM0HE670lmlBSZzYYM9K7lZY+qRs7tiLI
	 +ingQCyujkxtHvq/4vN9mbshWSfRuaOZSVrCHCWzLh+MabGjBrYrFkB53b13UBUDGKJcT
	 AfMCWt9x57O9mzr7pNmNA63LGJl2M0tbFWn3zFZjZsnlFTRlLbP2p0gvWU4wCPcJF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s/Osz3vpwWlAyZ/w5h4rAHtrijstYbLZt0zXBwIKO9Y=;
	b=ws5432JwJMt3q192r7tu3f1wIcVqHawf/vT5Mx1JXibYtNfyg3zKTa7x/8iD9wh+ELRZ
	 iTIktpTbc7U39fAre7iOzIehKfyCiWM3dXG8qD3Gaqg11LlqelgfVY++rqzHkq//bUHcJ
	 QuDNHFh0qsJ03BguIkngWaE/sZuzXrd0KhYWlWs4LmvdH3cg9gMZtG9XVNNxYIEqqqFr7
	 9mEPAKeDtSFZnE1h0XrK6um51WezstKZi8cyz5gRcalZAfQzMUp1ryJB9UElVU/peuIjb
	 EtrLifVwfUpvx9w0w+pYtFyW/LjhVtwJsPruP3CITyMoOHxZRWIXjhE/IcQ4nDZjM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Lkr///3X";
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE39606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 03:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lkr///3X
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VI1G8eejXNi8O3EQkZXuyyLYbFnUWde71DVDGLTJpRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797564715; v=1; x=1798169515;
 b=Lkr///3XhIZDR5y8+MLk+8/ecVTWReFBz0kLqiwzG4OZxSNlRqg0UbuRcuHvgkxg45ljA7p6
 zwkwJ6tZUGl0K8NHxVGgMtnbAoTuiD2rU9Wcr6rfAds78L5cmIS4FeBXWZ/60498TxqbyF2U8ce
 cyTo1mb0StyUTLIi8ip9a+UA=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 42ea63a14cd17035;
	Fri, 18 Dec 2026 03:31:55 +0000
X-Mizu-Trace-ID: 42ea63a14cd17035
X-Migadu-Flow: FLOW_OUT
Message-ID: <b8987c84-d702-497f-97f8-326fb75838cd@linux.dev>
Date: Fri, 18 Dec 2026 11:31:45 +0800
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
Subject: Re: [PATCH net v3] net: xdp: fix generic XDP on skbs without an
 Ethernet header
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, Kenneth Lee <kennethbwlee@snu.ac.kr>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Kuniyuki Iwashima <kuniyu@google.com>,
 Wang Zhan <wang.zhan@smartx.com>, Martin Karsten <mkarsten@uwaterloo.ca>,
 bpf@vger.kernel.org
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
 <20261217111856.2eb3638f@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261217111856.2eb3638f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 3:18 AM, Jakub Kicinski wrote:
> On Tue, 24 Nov 2026 22:25:39 +0800 Jiayuan Chen wrote:
>> @@ -5844,6 +5844,10 @@ static u32 netif_receive_generic_xdp(struct sk_buff **pskb,
>>  	if (skb_is_redirected(skb))
>>  		return XDP_PASS;
>>  
>> +	/* XDP is Ethernet only, skip skbs without an Ethernet header. */
>> +	if (skb->data - skb_mac_header(skb) != ETH_HLEN)
>> +		return XDP_PASS;
> 
> I'm sifting thru 16k emails after vacation so forgive me if I missed

Welcome back !
> context but shouldn't we fail closed and return XDP_DROP here?
There is one exception: IP mcast/bcast loopback. dev_loopback_xmit()
resets the mac header before the L2 header is built, so these hit the
check on a plain Ethernet device.

If we look at the BPF prog as a whole, the verdict is up to the prog,
so here we can only skip the skbs it can't handle. That is what the
patch does.


If we look at netif_receive_generic_xdp() as a whole, we'd probably
need something like this (not sure if I'm missing other cases):

	  if (skb->data - skb_mac_header(skb) != ETH_HLEN) {
			  if (skb->pkt_type == PACKET_LOOPBACK)
					  return XDP_PASS;
			  goto do_drop;
	  }

