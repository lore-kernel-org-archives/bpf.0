Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966274;
	b=Dv+50TcEu4NhrsRPieBcN8Cu821j5Xij38WTDwgwqzu5udanrRSl46hS4RFcVs8Cm5vO
	 BPDfNQS2tOHFG5YPZn1WVGFNJ+JKLsfDEv8zjIu5vs1BtnnS2JSGj4+huyXqYwpnEoWId
	 jE0eCzfx140c0T261cck/7EwwgC7+RkpI89KsifWmV3UdU7xuT/PCOT8Ad+9enIs4ixFz
	 wwcSbU3KB9xu7RlKIHqkvrQD31wQFg7i397D3DOp0pf1pi/GT1VQLQphE4Y8haU0I1KWU
	 e6dMoqzGt2YOVFnFlQ41ZEvMYrHPGD6AhMYTvCjJDMgimf7eGn8Cqbu2S2BfsEHBpaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966274;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zu8eLarzi2xGrNm/4nVbzI/x6UcNvfKsUv2rVJx4Z/g=;
	b=LdLDfe+fcn+Y7jnHm/M6Rg9xzsQGSoT2i7gUl72o3UrdN69Oyrrfy51aBRnsFjfth4OI
	 TakBb/XfvDmoXj+VLyzyjOf547MRv4K+B3P9sG93vDnv0cd8cjgJk+fmwyjG9VkbNoYJ6
	 7ccAyUBAG9rEQfxmRmJGG/d84eZV606pan48Xn44v9FEQaILSAwmtIQGPvWiISuyzL8+L
	 WI0TY1aFgOfPaaIYQW5xsWayFfIyqbnyJ/8qRtiJj1Xi7xaikEz3ANx83Ojc/XG8+avnx
	 PzdvuUJzvzOmHjFZ4+iQm50k8w7PxiVopSvawZdBP/djgGpgR/oLPWTk2OsZXhxjUig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDdEj4Py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66768606A31A;
	Tue, 22 Dec 2026 19:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDdEj4Py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C51C1F000D9;
	Tue, 22 Dec 2026 19:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966273;
	bh=zu8eLarzi2xGrNm/4nVbzI/x6UcNvfKsUv2rVJx4Z/g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bDdEj4PyhcFMhSMC4FlRkk58ihxHlNWdgjdHNk48rUGuO9lgnk8UsBnZTmtOXmKAD
	 8w9+u5aI1KPI/IkGWn/ibJHK/G5vMLMa6fZTZZkHQWDw1NpgXB1g14Qz+b5O4uSSfR
	 QJhmgY847rAgzoFhVvuc4Dju1jb4ubhCvzETfhe3XzlBJ6ETAhdQGgIE+CixCxweQR
	 LdCVikFmYQvyF4vtutP3JnvGT6apkHg8usn0ErntncI3m3n8OklascKBqJbB5NnuA/
	 EBuDComNYfP/fu/liACD7rMJyZIELku/pRJ1cXrnVPRjbFwu74NeAi2+HqIwyh0c70
	 QAt3OcUJmqCMA==
Message-ID: <25cb23b0-86a4-4a49-86cf-37a48158ad82@kernel.org>
Date: Tue, 22 Dec 2026 20:04:27 +0100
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
Subject: Re: [PATCH net-next v10 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: j.koeppeler@tu-berlin.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, akpm@linux-foundation.org,
 ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 sdf@fomichev.me,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org, carges@cloudflare.com,
 mfreemon@cloudflare.com, toke@toke.dk, leitao@debian.org,
 kernel-team@cloudflare.com, netdev-bot+sashiko@kernel.org
References: <f7efc333-4216-48ab-abcd-c5af0bac66fe@tu-dortmund.de>
 <20261222115408.1352511-1-hawk@kernel.org>
 <83085d2a-10e3-4039-a721-f5aa901b490f@tu-dortmund.de>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <83085d2a-10e3-4039-a721-f5aa901b490f@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 14:58, Simon Schippers wrote:
> On 12/22/26 12:54, Jesper Dangaard Brouer wrote:
>> On Mon, 21 Dec 2026 10:27:31 +0100, Simon Schippers wrote:
>>> On 12/18/26 19:22, netdev-bot+sashiko@kernel.org wrote:
>>>> [Severity: Medium]
>>>> Does putting packet counts under byte_queue_limits risk making a
>>>> mixed-unit ABI permanent?
>> [...]
>>> Jesper, Jonas: I am considering moving veth's BQL files to a new
>>> sysfs packet_queue_limits directory, documented in packets and selected
>>> by a net_device bit. It only needs a few lines of code changes and a
>>> bit of documentation. Are you fine with that?
>>
>> Yes, I am fine with that. Sashiko is right to point out the unit
>> problem, and a packet_queue_limits directory makes sense to me.
>>
>> DQL (Dynamic Queue Limits), the library under BQL (Byte Queue Limits),
>> already counts objects, not bytes. Its goal, from the comment in
>> include/linux/dynamic_queue_limits.h, is "to calculate the limit as the
>> minimum number of objects needed to prevent starvation". BQL makes the
>> object a byte. So DQL can and should support a PQL (Packet Queue
>> Limits) variant, where the object is a packet.
>>
>> We need PQL for virtual devices that have no physical bandwidth limit.
>> Their limit is the cost to process each packet, which depends on the
>> CPU speed and on CPU scheduling. Essentially, PQL finds the minimum
>> packet queue needed to prevent starvation, that is, to hide the
>> scheduling latency.
> 
> Thanks, will include it in v11.
> 
>> 	
>> On 12/18/26 19:22, netdev-bot+sashiko@kernel.org wrote:
>>> Inside the kernel, try_bulk_dequeue_skb() computes
>>> qdisc_avail_bulklimit(txq) - skb->len and then keeps subtracting
>>> nskb->len. So it mixes packet units from dql_avail() with skb lengths
>>> in bytes. The commit message says this never dequeues more than the
>>> limit allows, and that holds because skb->len is at least ETH_HLEN.
>>> But it also suppresses bulk dequeue unless dql_avail(), counted in
>>> packets, exceeds the length in bytes of the first skb. That is rarely
>>> the case.
>>
>> But sysfs is not the only place where the unit matters. Sashiko is
>> also right [1] that try_bulk_dequeue_skb() treats the BQL limit as
>> a byte count. This series must include a patch that fixes it.
>>
>> try_bulk_dequeue_skb() in net/sched/sch_generic.c uses the BQL limit
>> to decide how many skbs to dequeue in one go:
>>
>> 	int bytelimit = qdisc_avail_bulklimit(txq) - skb->len;
>> 	...
>> 	while (bytelimit > 0) {
>> 		...
>> 		bytelimit -= nskb->len; /* covers GSO len */
>>
>> qdisc_avail_bulklimit() returns dql_avail(), the room left under the
>> limit. With this series, veth counts that room in packets, but the loop
>> subtracts skb->len in bytes.
>>
>> The loop never takes more than the limit, but only by accident.
>> skb->len is so large that the value soon drops to zero or below, and
>> the while (bytelimit > 0) check then stops the loop. Subtracting bytes
>> from a packet count is still wrong. Example: with room for 100 packets
>> and a first skb of 1514 bytes, the start value is 100 - 1514 = -1414.
>> The loop never runs, and the qdisc dequeues one skb at a time, while
>> BQL allows 100.
>>
>> I added this bulk dequeue in commit 5772e9a3463b ("qdisc: bulk dequeue
>> support for qdiscs with TCQ_F_ONETXQUEUE"), and it assumes that the
>> BQL limit is in bytes. When the limit is in packets, the loop must
>> subtract packets. But one skb is not always one packet: a GSO skb
>> carries several. So the loop must subtract qdisc_pkt_segs(nskb), not
>> one per skb. qdisc_pkt_segs() counts the packets in an skb, as
>> nskb->len counts its bytes. Both cover GSO.
>>
>> The net_device bit that selects packet_queue_limits can also select
>> the unit here. Please put the fix before the veth patch, so that no
>> commit in the series mixes the units.
>>
>> [1] https://lore.kernel.org/all/179761815663.3147.15445759560157447104@kernel.org/
>>
>> --Jesper
> 
> I tried qdisc_pkt_segs(). TCP through fq_codel then loses 42% against
> unpatched. Without bulk dequeue there is no regression.
> 
> With coalescing, the BQL limit grows larger than the ptr_ring. At
> 100 us it is around 1000 packets, while the ptr_ring has 256 entries.
> My suspicion is that bulk dequeue then overflows the ptr_ring, and the
> rest is requeued. There are 23M requeues per 10 s instead of 2.5M.
> 

That analysis sounds correct.

> So I would rather not bulk dequeue for bql_coal devices at all, with
> an early return in try_bulk_dequeue_skb() before the veth patch. It is
> inactive for veth today anyway, as dql_avail() is 0 without BQL. Bulk
> dequeue for them could then be fixed later... Or do you see a better
> way? I am happy to test it.
> 

Based on your analysis I agree that we should not bulk dequeue for PQL.

--Jesper


