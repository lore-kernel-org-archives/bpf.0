Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817916;
	b=19SRfqTwn54ox59aPitvT5wZ3KZuZFfaE5tVZ6lJMH275b+J8hkLBombUj607aAWXWSa
	 VXvHmtq37GCkhz5WzgbyMJvS43X3BQkw6xs0v+F+TynOynsC4uAM4ZFOX5+bqFINaD5q7
	 tnVYcSg1er+k/eTL5ugKzPlz9F19bzEltjq1YiSzFMG9qq9jbOkyw6UCqlKDjmp8DsyYj
	 Bt0jxphaL5H222eoVIwK3Bm9JWcWHWopMRQinmud1GaIQmaCDtkfVmiqH9DSungQY1G8b
	 KK+o6vpXIrKqpr7hLsxvQV8EDZAdKt8epPfNFpbHGzlQH6dRsWmKITMEF9Um0WRj2UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817916;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dP45J8HqN5YK9j4cmCpXKH9cpeTbjqvr67TOhsvDDcc=;
	b=t5Zy001SmC+SujEbFZgcam/A0DBCAGmwl+x/ZA5cWlqWZNFBAUxMa7Hy7YUeQ3BTnuXq
	 vBl6mkpCw/kDh+kz7o90cWA3xJtJxLN+37PHOgXHTkwTZ+H7uN6AE2FdLXG9Glv441iS7
	 xftAcNWs8ogUhuowoZ21D+en3ydzxgMhgXHHXuxCodZmmwz/+23Js1cMRFD9F+aPic1V/
	 TqjUKMVkl1yCUm5FcQG7NTGHwWGgHHhUDc7v8i/tfgIcbUSEwvmuL4CCz9G4BluVx2sEy
	 NmPWB74tGfXbPb84k2qUpPN5/ok1Fn2LFew/IaRSxSoLlgfFgbWMIbxwwSi6QK89cZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=VxWHOtuD;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783E8606A32F;
	Wed,  9 Dec 2026 12:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=VxWHOtuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796817882;
	bh=dP45J8HqN5YK9j4cmCpXKH9cpeTbjqvr67TOhsvDDcc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VxWHOtuD5ZVOsF3ceEgiX1DmJPr/4MprIlqoFW0NNqt/CbRwZ5o9Lpw9EAWkzoitU
	 vb9+tZ5TIsxTiqR/GF4O4GPzBKvqnsmgKtxNUG4E92bIIDpNLQsUCnHd2v09iKfuvy
	 towV+JN4vUVVRpnrAyZBmigzK73A0d2s2UDy41Z0=
Received: from [129.217.186.116] ([129.217.186.116])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6B9C4duM019950
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 9 Dec 2026 13:04:39 +0100 (CET)
Message-ID: <c9b2b22c-3f2e-4b27-a9e7-cd179e335c6a@tu-dortmund.de>
Date: Wed, 9 Dec 2026 13:04:39 +0100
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
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
To: =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        David Laight <david.laight.linux@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, corbet@lwn.net,
        skhan@linuxfoundation.org, rdunlap@infradead.org,
        akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        bpf@vger.kernel.org
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
 <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
 <20261209110320.09c32dce@pumpkin>
 <f4abec4b-e30d-4316-9bb5-77b3d3ae15d2@tu-berlin.de>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <f4abec4b-e30d-4316-9bb5-77b3d3ae15d2@tu-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/9/26 12:59, Jonas Köppeler wrote:
> On 12/9/26 12:03 PM, David Laight wrote:
>> On Tue,  8 Dec 2026 20:05:31 +0100
>> Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
>>
>>> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
>>> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
>>> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
>>> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
>>>
>>> BQL charges one unit per packet instead of skb->len, as veth takes about
>>> the same time per packet regardless of its size. On veth, the limit,
>>> limit_min, limit_max and inflight files in byte_queue_limits therefore
>>> count packets.
>>
>> Why is that any different from making the 256 entry ring smaller?
> Hi David,
> No single ring size fits all cases. If the receiving NAPI poll is fast
> relative to the sender, a small ring fills up before the next poll
> drains it, the qdisc gets stopped, which costs throughput. If the
> receiver is slower, a large ring (256 entries) only adds latency. BQL
> adapts the limit to the drain rate it actually observes, so it covers
> both cases. I can follow up with measurements.

In addition to Jonas answer: you cannot really predict the required
queue size beforehand. It depends on the CPU load, the CPU scheduler,
the traffic, the number of iptables rules... So queues are typically
sized large for maximum throughput, which results in bufferbloat.

>>
>> Isn't it also likely that the packets will end up on a physical network?
>> In which case it probably makes sense to count the bytes.
> The consumer of the ring is the peer's receive path, which runs the
> network stack, and its cost is mostly per packet, not per byte. If the

I agree with Jonas. In our case, the main bottleneck of the consumer is
the iptables rules it runs per packet.

Thanks!

> packets eventually hit a physical NIC, that NIC has its own ring with
> byte-based BQL in place (hopefully :) ). I think the case you are
> hinting at is an XDP program on the peer redirecting to a physical NIC. But this is the lack of BQL support for XDP. Or do you have another scenario in mind?
> 
> Counting bytes would let the packet sizes, which say little about the
> latency added in the network stack, control the queue size. If all
> packets have the same size this makes no difference. If the sizes vary,
> a byte limit maps to a very different number of packets, and BQL (or
> here, more accurately, a packet queue limit) performs suboptimally.
> We measured this on an earlier version of the series [0].
> 
> Best,
> Jonas
> 
> [0] https://lore.kernel.org/netdev/7d404bd3-4444-464e-8831-c8304ecf5b40@tu-berlin.de/
>>
>> If the BQL limit is configurable, then counting bytes would make it
>> have a similar range to other interfaces.
>>
>> David
> 
