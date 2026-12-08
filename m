Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746852;
	b=LLwFsKabgFHFgSM5Atr1Z0jMfjZClu0OonT73qU2D0Cadv5gVkywxTvtKrV7GFvr+cWt
	 m2Haadj5kiHAA9qR0CynuXPILCeT65UklEippLfsqceHLpjVQcg6PPkr29KN4W2G5zBY4
	 amT4099YKrxb4QSMez0MIH0nyGJpCJEPNli4bvtbuOMm385w0GUUAFuoLQOGpuY9Ejqw1
	 n9CnsXnkVjOuSqrn+YrOxSimgSrUsGJHH4iM+3Um1OcyPTNIOIsKOJ9JMhN156OmhY2N+
	 ULoJNhhGBEFWKyovMEEoRaXoemaJq5QtLVhTtPyaHfOOCT2IuH27CcfcD+7aeBgdFWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746852;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xQDIepzj5SNdMMghncKIRkYtytsnxOupZRD9ZG4pLPA=;
	b=HKR9bEJ/yDdQPCSN8WMBImca/7/CYDTPfIy/EVAXH0xl/mquZ3kJw3HYie6eyqqQZnWR
	 DRX1QHS/ync3uR42M/HYZL84+M9Iq76CXji2J9mAnMxsPkbQgd7IJXC+zY/SghtDW+ECJ
	 t86NbA4/NJRWHztgrjU7StpuTfqLxx2LZi4cvCZku3boqhl0mDjvKDwExr1NLjLX20N4z
	 uyLoiOLoIXwqyq6CzOomxokIbgnmBkTKyy2qTEMmhjzOsqoxERUypHg1Sb630YE4Eh4ou
	 +zL/VM/DHjsoyer6Ni4cLin+D5UxPYPKB2hC/KsanAFaldT7XuJAxk7ILG58klBnZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b="WOQ/76fr";
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C43A606A682;
	Tue,  8 Dec 2026 16:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C43A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=WOQ/76fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796746812;
	bh=xQDIepzj5SNdMMghncKIRkYtytsnxOupZRD9ZG4pLPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WOQ/76fr9WajvRV59PyYmqrIKQpBKE9GRnT3fwXiqiJQL2UpNrgTcAP0qGi6d81w3
	 +HGkgX5hTPzk6bVlshEqNNcCc5Vfklzl+82MF/BMwtxtGoZhx5cPkDKWyj3lzuw1tm
	 NdT9DIhIeVEXFmk+c7TXTwYVICwmQq+Fxpi4Iiwg=
Received: from [129.217.186.248] ([129.217.186.248])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B8GKASE006516
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 17:20:10 +0100 (CET)
Message-ID: <66a713c4-4eb2-4663-aaef-ccdc20627739@tu-dortmund.de>
Date: Tue, 8 Dec 2026 17:20:10 +0100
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
To: Jesper Dangaard Brouer <hawk@kernel.org>, netdev@vger.kernel.org,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>
Cc: kernel-team@cloudflare.com, "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Chris Arges <carges@cloudflare.com>,
        Mike Freemon <mfreemon@cloudflare.com>,
        =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
        Breno Leitao <leitao@debian.org>, Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org,
        fcarli@gmail.com, Tianyi Gao <tianyi@cloudflare.com>
References: <20260612083530.1650245-1-hawk@kernel.org>
 <b242abfe-d022-446b-9bdb-79161f6afd3c@tu-dortmund.de>
 <bf4b0ccd-4aed-4ba1-8091-95c4d8cfedaf@kernel.org>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <bf4b0ccd-4aed-4ba1-8091-95c4d8cfedaf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 16:26, Jesper Dangaard Brouer wrote:
> 
> 
> On 12/8/26 14:17, Simon Schippers wrote:
>> On 6/12/26 10:35, hawk@kernel.org wrote:
>>> From: Jesper Dangaard Brouer <hawk@kernel.org>
>>>
>>> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
>>> latency by dynamically limiting in-flight packets in the ptr_ring and
>>> moving buffering into the qdisc where AQM algorithms can act on it.
>>
>> Hi,
>>
>> with the recent veth fixes in, I could get back to the BQL series. Here
>> is my current version, so that we don't duplicate work.
>>
>> The changes since v7:
>>    - Move coalescing from veth into the completion cacheline of struct
>>      dql, with a new completion function, so hardware drivers are
>>      unaffected.
>>    - Read the clock only when the completions cross a step of limit/16
>>      to limit/8, instead of for every packet.
>>    - Use BQL sysfs (byte_queue_limits/coal_usecs) instead of ethtool
>>      tx-usecs, which fits better now that the window is in struct dql.
>>    - Add the missing smp_rmb() before completion. Without it, a weakly
>>      ordered CPU could read a stale num_queued in dql_completed() and
>>      hit its BUG_ON().
>>
>> I think it is ready. The benchmarks look good, with at most 2.7% less
>> throughput without rules, and I can't think of much to improve further.
> 
> Fine that throughput is still good, but the most important results for
> me is the AQM works which allow up to improve latency.  This is also
> part of your results[0] (reproduced below).  The results are really good
> for our production use-case that have a slow consumer (simulated with
> 3500 iptables rules) RTT p99 reduced from 13.5 ms to 1.02 ms.

Nice!

> 
>                                BASE                V8
>                                RTT avg  RTT p99    RTT avg  RTT p99
>   one 64 byte UDP stream,
>   3500 rules                   13.1 ms  13.5 ms    0.79 ms  1.02 ms
>   pktgen, 1000 rules           3.26 ms  3.72 ms    0.24 ms  0.29 ms
>   pktgen, 100 rules            0.38 ms  0.44 ms    0.19 ms  0.25 ms
>   two UDP streams, 100 rules   0.61 ms  0.69 ms    0.30 ms  0.68 ms
> 
> [0] https://github.com/simoschip2000/veth-txq-wake-bench/tree/main/veth-bql#results
> 
>> The only idea I have left is to end the NAPI poll early with softirq
>> NAPI. That lowered the latency there, but the patch was too ugly and it
>> can be addressed separately.
>>
> 
> Our latest trick is to change the scheduler priority of the threaded
> NAPI threads.  It has a significant latency improvement to change the
> EEVDF time slice (e.g. 300 usec instead of 2.8ms our default) and this
> can be combined with a negative nice value (e.g. at -10 nice we see
> packet latency gets close to RT policy, but the kthread stays a normal
> policy task). (No kernel changes needed - except Tianyi's changes for
> making it easier to get the PIDs for veth - c6d21717a602 ("veth: link RX
> queues to their NAPI instances") (Author: Tianyi Gao))

Interesting, but this does not really address the bufferbloat, does it?
As I understand it, it lets the NAPI thread run sooner, which improves
latency in general, but a consumer that is slower than the sender still
fills the ptr_ring.

> 
> 
>> I now benchmark with my new veth-txq-wake-bench [1] instead of
>> veth-backpressure-performance-testing. The commands and results for
>> this series are in veth-bql/README.md.
> 
> [0]
> 
>>
>> I added you both as Co-developed-by to patches 1, 3 and 4, as they
>> build on your work up to v7. Is that okay with you? If so, please send
>> me your Signed-off-by.
> 
> This is okay with me.
> 
> Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
> 
>>
>> How should we continue? Should I post this as v8?
> 
> Yes, awesome! It would be awesome if you takeover the BQL patchset and
> post this as V8.  (It was on my todo list for this week, but I've been
> sick since the weekend). It makes sense that you takeover given your
> recent changes to veth (e.g. the __ptr_ring_check_produce() tricks).

Thanks, I will! Get well soon!

> 
> I see you have dropped the watchdog changes.  I guess, I will pursue
> those changes myself (in net-next as Willem just asked me to drop the
> net-git tree change for the watchdog).

Yes, it is best if you post them, so they don't get stuck behind the
rest of the series. The watchdog should not interfere with BQL, since
the BQL completions happen in the NAPI poll that the watchdog triggers.

Feel free to add my previous Reviewed-by to the watchdog patch (and your
other net patches).

> 
> --Jesper
> 
>>
>> [1] https://github.com/simoschip2000/veth-txq-wake-bench
>>
>> Thanks,
>> Simon
> 
