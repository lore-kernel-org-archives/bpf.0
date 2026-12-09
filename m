Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.149.7.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817605;
	b=dhUWrMw7z3/Mpli0I89FizuapPJNfmzlVN1Pn1Qmv8TSR8zcjFtFWvnQt+aHeBsjf5Kv
	 hzXDjLbdB/lpmWsIyAfK0CSH8dIk84ti8NzwDXzkyfhi8pL5ugkPGMK22gFEonF5UNaw2
	 y35fkBU6Ut2XzdCwipw4tuBrCFKdgt86Vnv5A16BJcXExrpGyn5jAkgKr31bEQOLd/bGn
	 YQwQGmqtNJhaxsxMFu12S1vLLc/pVT/tVJdlLl5vmpTxF/4tDcnK5mNxPSHrGWmaqNJxa
	 5Kw88nhpm1EHU8j+fR6k3utyQVZ3xckV1JfXFjpKZisPzILdZtVhLPwAVpKSPCotkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZC80o8DuiUEnpuiH7eIEr46Gx+x0n2pfa8gz5zTM0rE=;
	b=EmgYmtAfg/B2LfvvXqPt1nmQGbypznXHd5lZBH0F0d7pMzeLoaofAfWVYZ3xlOCfjtln
	 iYa7AGKVm/p1cyWWIYdUk7KoJ2ZExCTAIbYxkcSMBdqnQdvHCkwIO+zONrhdRYUn/tlGe
	 HOJyVW4PQcgAQcNajps5WoD8LSH3adVXgRk4nTZOTL2te2CSN9JPjFtsYzxiQVs1iK1if
	 /m75PnbshrESHkhXsTkwOBybGwrioLqvnIVXoYAOhb9ZqfG7vxdkuDrVSm2TrybJ5lqlb
	 SsMYw+CsgVbzU/mK6wfjZYoUfNUmpwCrc/Kn2E1Swy9YR3ZId4UCv39rMVmza7NwkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-berlin.de;
	spf=pass smtp.mailfrom=tu-berlin.de;
	dkim=pass header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=dXqcwvhK;
	arc=none smtp.remote-ip=130.149.7.70
Received: from mailrelay.tu-berlin.de (mailrelay.tu-berlin.de [130.149.7.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722BD606A31D;
	Wed,  9 Dec 2026 12:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=dXqcwvhK
DKIM-Signature: v=1; a=rsa-sha256; c=simple/relaxed;
  d=tu-berlin.de; s=dkim-tub26; t=1796817604;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZC80o8DuiUEnpuiH7eIEr46Gx+x0n2pfa8gz5zTM0rE=;
  b=dXqcwvhK+zBQgIcgwVmLBO7ypMKJutbpbyjR/U2MTZNEglAr6zs3X9fw
   iJj/haZTmWymVC6TIFEx51xpVmMTULJQOoxPLmEzWqBUfD55OxOaeT9/b
   B6/qVxQMXFJ2ZRKt7Q/QdMXwLNjlSUXDDn5bLZ1FXyJYDVBhv8dsJBezh
   mYqPukh9p5sQsVlzFvFPwmDXU2xi2N2YGLoFk9aKZrFx0i6wurzyfg3uM
   LsSGzYvvF3lHHATFuKr0R2kJ4RnWkeGZGCUn1pGRT80vj0NGLyGrVtRXI
   8ESM65FgCY/DQIHuPBKroxB0vFHGHF2t6xz7APo7iSbGp+kgqsEsTpTg0
   w==;
X-CSE-ConnectionGUID: fqydyv8kSbyhzaqRohNHnw==
X-CSE-MsgGUID: JiTvQEEDR4G+YbORAFNDTg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794870000"; 
   d="scan'208";a="70605971"
Received: from bulkmail.tu-berlin.de (HELO mail.tu-berlin.de) ([141.23.12.143])
  by mailrelay.tu-berlin.de with ESMTP; 09 Dec 2026 13:00:01 +0100
Message-ID: <f4abec4b-e30d-4316-9bb5-77b3d3ae15d2@tu-berlin.de>
Date: Wed, 9 Dec 2026 12:59:59 +0100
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
To: David Laight <david.laight.linux@gmail.com>, Simon Schippers
	<simon.schippers@tu-dortmund.de>
CC: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<akpm@linux-foundation.org>, <ast@kernel.org>, <daniel@iogearbox.net>,
	<hawk@kernel.org>, <john.fastabend@gmail.com>, <sdf@fomichev.me>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<bpf@vger.kernel.org>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
 <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
 <20261209110320.09c32dce@pumpkin>
Content-Language: en-US
From: =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>
In-Reply-To: <20261209110320.09c32dce@pumpkin>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:03 PM, David Laight wrote:
> On Tue,  8 Dec 2026 20:05:31 +0100
> Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> 
>> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
>> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
>> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
>> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
>>
>> BQL charges one unit per packet instead of skb->len, as veth takes about
>> the same time per packet regardless of its size. On veth, the limit,
>> limit_min, limit_max and inflight files in byte_queue_limits therefore
>> count packets.
> 
> Why is that any different from making the 256 entry ring smaller?
Hi David,
No single ring size fits all cases. If the receiving NAPI poll is fast
relative to the sender, a small ring fills up before the next poll
drains it, the qdisc gets stopped, which costs throughput. If the
receiver is slower, a large ring (256 entries) only adds latency. BQL
adapts the limit to the drain rate it actually observes, so it covers
both cases. I can follow up with measurements.
> 
> Isn't it also likely that the packets will end up on a physical network?
> In which case it probably makes sense to count the bytes.
The consumer of the ring is the peer's receive path, which runs the
network stack, and its cost is mostly per packet, not per byte. If the
packets eventually hit a physical NIC, that NIC has its own ring with
byte-based BQL in place (hopefully :) ). I think the case you are
hinting at is an XDP program on the peer redirecting to a physical NIC. 
But this is the lack of BQL support for XDP. Or do you have another 
scenario in mind?

Counting bytes would let the packet sizes, which say little about the
latency added in the network stack, control the queue size. If all
packets have the same size this makes no difference. If the sizes vary,
a byte limit maps to a very different number of packets, and BQL (or
here, more accurately, a packet queue limit) performs suboptimally.
We measured this on an earlier version of the series [0].

Best,
Jonas

[0] 
https://lore.kernel.org/netdev/7d404bd3-4444-464e-8831-c8304ecf5b40@tu-berlin.de/
> 
> If the BQL limit is configurable, then counting bytes would make it
> have a similar range to other interfaces.
> 
> David

