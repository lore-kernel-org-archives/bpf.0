Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203474;
	b=v1C3acdgynNU8WU7AOKxXKhVND5HDmr7Xxvh/NWili45vEK0jrMysnpHLmMRxExS18kA
	 tzAvOzP8+hsNasqX2L8mAIlfHRVPPoHHDysyzCs+0MFScGpBel50pDqa3L5eokz9sB3+n
	 wOIbYojwlxcfR0UYdkKgJ/mhwMtdPJLOLvPEfdupxXtTQI6VMksVbPRWdazyMn0zsyrSI
	 VBbEjJ1MUncNJ4X0K89LuKefFzd4F3H8hPu4uw3dUYkkvbf/CcWOzCa+a6Cyrf1x0xL1w
	 /8XtBO+WhVy5TEfSFX4lpRsO6ykpmN9REde3NPuNbUh87Pdf868y5esmB3Mr2pw796w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203474;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Thbx6ZTNKqPdffVCqCzW5Je4fhf9S5BVhvRQu400q+w=;
	b=5Vvuqo/5AUQDLbnFJ3vFNieVahHjKrPARBaBEFbfWzVUr6S1YQbfN7khhxuy9Anf2aLt
	 p4P4L1UrL38eju/lU6y375jFJujqYkc6q/+tEfXepruPA4IagMK68oYCBv/bBYF4eNH1+
	 GH4trYVYfrGj/+x9USP1WnQmCMSL7ZgyU1JCRvFxC1KYwcFuVDWKTStV+NHYZP2ulhO1j
	 IKDjSi18w0oDZf2NC2c91NqTp3JwO1e9vjLbPLdobvJrGhvZXKR6SD+y2nBtGNZ2Ek4n7
	 Uvq6VT89T1xX0A5BJsqj93bo0sddoedWAF7H15s7fspOLjlCyiFfxXBA7HMwNMAEzYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=FocL7Mbj;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79D6606A31A;
	Wed,  2 Dec 2026 09:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=FocL7Mbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796203442;
	bh=Thbx6ZTNKqPdffVCqCzW5Je4fhf9S5BVhvRQu400q+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FocL7Mbj+fghnU7AnYY5qczDEbl7VlyLAz+JARxGHWA8MRQRYPzSvrtrbwfREWueI
	 iX+Mm5HBKms7Gjl3Nnw2Z32ei6lPBBjdhaGR0eRZf087QXY2KQv7+Il8EDG520Q6GT
	 q73NxHZMFPUKrVZHSXhxmq5yeN5sEx/kkvrazrHE=
Received: from [129.217.186.248] ([129.217.186.248])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B29O0Yx008437
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 2 Dec 2026 10:24:00 +0100 (CET)
Message-ID: <3fe11ba8-ad5d-46a0-a0d3-6ec61f090079@tu-dortmund.de>
Date: Wed, 2 Dec 2026 10:24:00 +0100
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
Subject: Re: [PATCH net-next 0/3] veth: earlier txq wake and stop under
 backpressure
To: Jesper Dangaard Brouer <hawk@kernel.org>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Tim Gebauer <tim.gebauer@tu-dortmund.de>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang <jasowangio@gmail.com>, Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125152311.805325-1-simon.schippers@tu-dortmund.de>
 <c774f09d-9704-4da7-880d-21b6ac3d5983@kernel.org>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <c774f09d-9704-4da7-880d-21b6ac3d5983@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 09:15, Jesper Dangaard Brouer wrote:
> 
> 
> On 11/25/26 16:23, Simon Schippers wrote:
>> While working on the veth BQL series [1], I noticed that veth was
>> sometimes faster with BQL enabled than without it. Debugging this showed
>> two reasons, both in how veth handles a full ptr_ring since commit
>> dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to reduce
>> TX drops"):
>>
>> - With BQL, the completions inside the NAPI loop wake the txq in the
>>    middle of the poll. Without BQL, veth_poll() wakes the stopped peer
>>    txq only at the end of the poll. The wake raises NET_TX_SOFTIRQ on the
>>    consumer CPU, which then refills the ring from the qdisc itself
>>    instead of consuming. Patch 2 wakes the txq in the middle of the poll,
>>    so that the producer refills the ring on its own CPU. Patch 1 adds
>>    PTR_RING_BATCH, which sets the wake point.
>>
>> - With BQL, veth_xmit() stops the txq after a successful produce.
>>    Without BQL, it stops the txq only after a produce has failed, so
>>    every refill ends with NETDEV_TX_BUSY and a requeue, which adds up to
>>    many requeues under a flood. Patch 3 stops the txq as soon as the
>>    ring is full, with a __ptr_ring_check_produce() right after the
>>    produce, as in my tun patch [2].
>>
>> Here are some highlights for the whole series against net-next, with
>> fq_codel on a veth pair with GRO on and TSO off, so that all traffic
>> takes the NAPI ptr_ring path, as with an XDP program on the peer. In a
>> virtme-ng VM on isolated host CPUs at a fixed frequency, 95% confidence
>> intervals over 50 boots per kernel, 40 boots for two senders:
>>
>>    one sender, threaded NAPI     net-next        series
>>    pktgen, 64 byte UDP           1078122 pps     +24.8 +-0.5%
>>    iperf3 TCP                      32682 Mbit/s   +1.4 +-0.6%
>>    iperf3 UDP, 64 byte               362 Mbit/s   +1.4 +-0.5%
>>
>>    two iperf3 senders, one queue
>>    TCP, softirq NAPI               25798 Mbit/s  +51.9 +-0.8%
>>    TCP, threaded NAPI              22480 Mbit/s  +15.0 +-1.2%
>>    UDP, threaded NAPI                701 Mbit/s  +15.2 +-0.5%
>>
>> With a single sender and softirq NAPI the consumer runs on the sender's
>> CPU and the ring does not fill. iperf3 stays within 0.4% there, and
>> pktgen is 1.8% slower, which I could not separate from a shift of the
>> code layout, see patch 3. No other regressions were found.
>>
> 
> Nice results, and a careful test setup.

Thanks!

> 
> A note for others who test veth with a local sender. In my own veth
> tests, the socket send limit can be the bottleneck, before the
> ptr_ring or the qdisc. The test then measures the socket limit, not
> the veth backpressure. So if you want to test the qdisc or the
> ptr_ring, first make sure that one of them is the bottleneck.

Exactly, the sender has to be faster than the NAPI consumer.

The benchmarks in 2/3 show that pretty well: many qdisc requeues mean
that the sender is faster than the consumer. With threaded NAPI,
pktgen and a single TCP sender are fast enough to fill the ring, while
a single UDP sender is too slow. With two senders, TCP fills it with
both softirq and threaded NAPI, and UDP with threaded NAPI.

I just ran a single UDP sender with 8 MB wmem and rmem. The throughput
did not change, so the sender is still slower than the NAPI consumer,
but I am pretty sure the socket limit matters.

Thanks,
Simon

> 
> veth does not orphan the skb. A local skb is charged to the sending
> socket (skb->truesize in sk_wmem_alloc). Its destructor releases the
> charge: sock_wfree() for UDP, tcp_wfree() for TCP. This happens only
> when the skb is freed, or orphaned in ip_rcv_core() on the peer. So
> every skb in the qdisc and in the ptr_ring counts against the sender's
> socket.
> 
> The limits are:
>  - UDP: SO_SNDBUF, default net.core.wmem_default, max net.core.wmem_max
>  - TCP: net.ipv4.tcp_wmem, and TCP Small Queues via
>    net.ipv4.tcp_limit_output_bytes
> 
> The default wmem_default is 212992 bytes, defined as
> 256 * SKB_TRUESIZE(256). Each skb counts with its truesize, not its
> packet length. Even a 64-byte UDP packet uses at least
> SKB_TRUESIZE(256), so at most about 256 skbs fit. Larger packets fit
> fewer. That is the size of the 256-entry ptr_ring alone, before the
> qdisc holds anything. pktgen skbs have no socket, so pktgen is not
> affected.
> 
> --Jesper
> 
>> With two senders and softirq NAPI, TCP through fq_codel was 36% slower
>> than with noqueue. With this series the gap is 2%.
>>
>> The measurement setup, the test scripts, the isolation of the host CPUs
>> and the benchmark runs, were done with Claude Code (Claude Opus 5.5).
>> The scripts are in [3].
>>
>> [1] https://lore.kernel.org/netdev/20260612083530.1650245-1-hawk@kernel.org/
>> [2] https://lore.kernel.org/netdev/20260803183641.96882-1-simon.schippers@tu-dortmund.de/
>> [3] https://github.com/simoschip2000/veth-txq-wake-bench
