Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.149.7.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749269;
	b=fcAsUh8uviwbToljoEUziY1jWDw6RzgcYZPeAhrC/EqDZWL4DVdyGHuBfiTCWRxJzlyX
	 lc/zTsueybO57M5z7y6ya1yoHqmT9kivRYMrUb8PK9O6ntanYFiI3prM/66I2d3n2z55F
	 IsKuJJF/zqRXyajrgI65e1tl7qrLViN+3c7AkSt5leTw1Od9qCZIH3AkWVZ03YKXqVvgz
	 XeF3UAmEBRQ4Rt5VyFwRSvWIFvlCY9lVDn06fy3iZfQVfZLAcX7EbCoLmpPBBSOIKn2DA
	 q6HbYfhKR4qjm211L6oNyRHtd99wsfsIJtZutt/JNzRgRQPrVHY+z6BNcjpzufetpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749269;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qRcnPY4/jZUt0bf1iURy7kp9PI4eWRlcE/eDUMWN/sM=;
	b=H7vsajb4wGvFtbGz6dhnKbpbKle+NXcd8fewh06srgeTft5EqxVhiurCSSPdQldisGhA
	 7EqTLF81auy4DQpcukCIlkosFYA18tSUsGtmZ7BmKS0nwswXVNdDFI5eYpHAKwu6EaPxo
	 KfQNqNOrBbTJUo34F3NWg/TmDLQGHS76X9Z8aFFmep/FpaQBTrYBP+DAQyOlsHkGT2R8U
	 p6wt4Ta7KBh5GO9gbWdOaMel0F9MUaYkeyK1M2JDD0hkaQm7ml6mgkJlMlmdUO+03z4Fm
	 sR0YNwNMArQdzQBCvSr/fOJRA52zypsdtLfhAkkN0oQDsrIRAz6/mDIpKGdHGkedxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-berlin.de;
	spf=pass smtp.mailfrom=tu-berlin.de;
	dkim=pass header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=OSBayoUO;
	arc=none smtp.remote-ip=130.149.7.70
Received: from mailrelay.tu-berlin.de (mailrelay.tu-berlin.de [130.149.7.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DAA606A32F;
	Tue,  8 Dec 2026 17:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=OSBayoUO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/relaxed;
  d=tu-berlin.de; s=dkim-tub26; t=1796749267;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qRcnPY4/jZUt0bf1iURy7kp9PI4eWRlcE/eDUMWN/sM=;
  b=OSBayoUOSzsoE+LvrBKuPibdTxxe0Fe6CIpehAUssdAI+XX4FCOUfjUo
   SCEj/fonKaL3meGQVmwWv5R+1csJ9QP9PJMFXJtcl6+mcMu4m56aq707c
   pqW33pBMW+uzCt1oDZ5VoynfzvmKf/Z4rE9CleSDvnJXlDZCpGL/Gd2kf
   VnDyoc6XjonYUohjauj8SX/Qf2uNdlr1HfdezLhlqYzCcE2XY75eHp44N
   fFhtxtQjODtkN3BBGjLAF/ZOg6cGUQHlC+qJOBZAdvAfO8dLoq4vLZSaI
   KdRHBFeGJPVMacSvzMiklb1LRM02HI96Zr+lx86qsEwwmsuDpkiRad7rc
   Q==;
X-CSE-ConnectionGUID: uSJaJ7wnR528opv+n36zfw==
X-CSE-MsgGUID: lN6haqiqQIa/14urF8FJNw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; 
   d="scan'208";a="70544436"
Received: from postcard.tu-berlin.de (HELO mail.tu-berlin.de) ([141.23.12.142])
  by mailrelay.tu-berlin.de with ESMTP; 08 Dec 2026 18:01:05 +0100
Message-ID: <04684632-bcfa-4c49-a0f7-af4a22e1111e@tu-berlin.de>
Date: Tue, 8 Dec 2026 18:01:03 +0100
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
Subject: Re: [PATCH net-next v7 0/5] veth: add Byte Queue Limits (BQL) support
To: Simon Schippers <simon.schippers@tu-dortmund.de>, Jesper Dangaard Brouer
	<hawk@kernel.org>, <netdev@vger.kernel.org>
CC: <kernel-team@cloudflare.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Chris Arges
	<carges@cloudflare.com>, Mike Freemon <mfreemon@cloudflare.com>,
	=?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, Breno Leitao
	<leitao@debian.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, Stanislav
 Fomichev <sdf@fomichev.me>, <bpf@vger.kernel.org>, <fcarli@gmail.com>, Tianyi
 Gao <tianyi@cloudflare.com>
References: <20260612083530.1650245-1-hawk@kernel.org>
 <b242abfe-d022-446b-9bdb-79161f6afd3c@tu-dortmund.de>
 <bf4b0ccd-4aed-4ba1-8091-95c4d8cfedaf@kernel.org>
 <66a713c4-4eb2-4663-aaef-ccdc20627739@tu-dortmund.de>
Content-Language: en-US
From: =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>
Autocrypt: addr=j.koeppeler@tu-berlin.de; keydata=
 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
In-Reply-To: <66a713c4-4eb2-4663-aaef-ccdc20627739@tu-dortmund.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 17:20, Simon Schippers wrote:
> On 12/8/26 16:26, Jesper Dangaard Brouer wrote:
>>
>>
>> On 12/8/26 14:17, Simon Schippers wrote:
>>> On 6/12/26 10:35, hawk@kernel.org wrote:
>>>> From: Jesper Dangaard Brouer <hawk@kernel.org>
>>>>
>>>> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
>>>> latency by dynamically limiting in-flight packets in the ptr_ring and
>>>> moving buffering into the qdisc where AQM algorithms can act on it.
>>>
>>> Hi,
>>>
>>> with the recent veth fixes in, I could get back to the BQL series. Here
>>> is my current version, so that we don't duplicate work.
>>>
>>> The changes since v7:
>>>     - Move coalescing from veth into the completion cacheline of struct
>>>       dql, with a new completion function, so hardware drivers are
>>>       unaffected.
>>>     - Read the clock only when the completions cross a step of limit/16
>>>       to limit/8, instead of for every packet.
>>>     - Use BQL sysfs (byte_queue_limits/coal_usecs) instead of ethtool
>>>       tx-usecs, which fits better now that the window is in struct dql.
>>>     - Add the missing smp_rmb() before completion. Without it, a weakly
>>>       ordered CPU could read a stale num_queued in dql_completed() and
>>>       hit its BUG_ON().
>>>
>>> I think it is ready. The benchmarks look good, with at most 2.7% less
>>> throughput without rules, and I can't think of much to improve further.
>>
>> Fine that throughput is still good, but the most important results for
>> me is the AQM works which allow up to improve latency.  This is also
>> part of your results[0] (reproduced below).  The results are really good
>> for our production use-case that have a slow consumer (simulated with
>> 3500 iptables rules) RTT p99 reduced from 13.5 ms to 1.02 ms.
> 
> Nice!
> 
>>
>>                                 BASE                V8
>>                                 RTT avg  RTT p99    RTT avg  RTT p99
>>    one 64 byte UDP stream,
>>    3500 rules                   13.1 ms  13.5 ms    0.79 ms  1.02 ms
>>    pktgen, 1000 rules           3.26 ms  3.72 ms    0.24 ms  0.29 ms
>>    pktgen, 100 rules            0.38 ms  0.44 ms    0.19 ms  0.25 ms
>>    two UDP streams, 100 rules   0.61 ms  0.69 ms    0.30 ms  0.68 ms
>>
>> [0] https://github.com/simoschip2000/veth-txq-wake-bench/tree/main/veth-bql#results
>>
>>> The only idea I have left is to end the NAPI poll early with softirq
>>> NAPI. That lowered the latency there, but the patch was too ugly and it
>>> can be addressed separately.
>>>
>>
>> Our latest trick is to change the scheduler priority of the threaded
>> NAPI threads.  It has a significant latency improvement to change the
>> EEVDF time slice (e.g. 300 usec instead of 2.8ms our default) and this
>> can be combined with a negative nice value (e.g. at -10 nice we see
>> packet latency gets close to RT policy, but the kthread stays a normal
>> policy task). (No kernel changes needed - except Tianyi's changes for
>> making it easier to get the PIDs for veth - c6d21717a602 ("veth: link RX
>> queues to their NAPI instances") (Author: Tianyi Gao))
> 
> Interesting, but this does not really address the bufferbloat, does it?
> As I understand it, it lets the NAPI thread run sooner, which improves
> latency in general, but a consumer that is slower than the sender still
> fills the ptr_ring.
> 
>>
>>
>>> I now benchmark with my new veth-txq-wake-bench [1] instead of
>>> veth-backpressure-performance-testing. The commands and results for
>>> this series are in veth-bql/README.md.
>>
>> [0]
>>
>>>
>>> I added you both as Co-developed-by to patches 1, 3 and 4, as they
>>> build on your work up to v7. Is that okay with you? If so, please send
>>> me your Signed-off-by.
>>
>> This is okay with me.
>>
>> Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
>>
>>>
>>> How should we continue? Should I post this as v8?
>>
>> Yes, awesome! It would be awesome if you takeover the BQL patchset and
>> post this as V8.  (It was on my todo list for this week, but I've been
>> sick since the weekend). It makes sense that you takeover given your
>> recent changes to veth (e.g. the __ptr_ring_check_produce() tricks).
> 
> Thanks, I will! Get well soon!
> 
>>
>> I see you have dropped the watchdog changes.  I guess, I will pursue
>> those changes myself (in net-next as Willem just asked me to drop the
>> net-git tree change for the watchdog).
> 
> Yes, it is best if you post them, so they don't get stuck behind the
> rest of the series. The watchdog should not interfere with BQL, since
> the BQL completions happen in the NAPI poll that the watchdog triggers.
> 
> Feel free to add my previous Reviewed-by to the watchdog patch (and your
> other net patches).
> 
>>
>> --Jesper
>>
>>>
>>> [1] https://github.com/simoschip2000/veth-txq-wake-bench
>>>
>>> Thanks,
>>> Simon
>>
Signed-off-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
