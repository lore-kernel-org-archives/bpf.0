Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743576;
	b=igHCgnIyX7jtKhs5i9cDsJ1+e3K0R1O7s2phyZ+GcnAHVfdl4cOTGxVXjdIwmZEZmGSI
	 Oi7qK9nJPy+u2b+1+bu8RXjwH0550FodAs5s0lBsOksV+KEXQ8kPBM0fO4OCvCOUx1JBM
	 bGqI2QZiTvm5dJr8oLUGIuRKs3iKomP1ql1eIxMCotq0Q+rKJdSctHdxqLd16KrN6P+v+
	 VCZesjROXKRZO4hIDjYGqf8sInjVnXsOAeKmkNEXMyPUtcQf44yDdADiMkQCoQFdWAnY+
	 fc8AMvLq5KBN6mphJ4s2zSQTF+H4DpyHDtocsZqHwg/RVyZeM7fWFe88VpBxbgFJOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743576;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dx7p5gcOQWf+ea39Ay26vXVH1eOrBo7zt8hQLh6PU1A=;
	b=buGi7/BHBvDtWbNUk5hcgOGCLb2j3JeDXmC3oxIz0+aP6Ty6qQf3U+lm8OnPLL5FvMsN
	 SDqnPbWhhpb81EvD6ZyPdctVhvJ8wK7i2agZJCG4ToSnzbJMkJF50S5M+KXIeJ0UV2ISN
	 uGLLkDmArEvD3tizZfHSYlPFXHvGjlJOUdQijhKtoR/pGYBNmw9KvMXu8xTNOhBuuG3DC
	 ikoRmNk0NTuPXMybPHrDXv4MOTlH+zKbY8wjPvvg3kFibXrlHbvlwTRwsvt7B2z58AXNo
	 EjB02haq5zHIBqEsHyTVaR4jo9e/juNRx92cVQQw5qx7k5nLma5OcPwA21ugoh48yKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn2WC9Jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81977606A335;
	Tue,  8 Dec 2026 15:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn2WC9Jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4DB1F00936;
	Tue,  8 Dec 2026 15:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743576;
	bh=dx7p5gcOQWf+ea39Ay26vXVH1eOrBo7zt8hQLh6PU1A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Cn2WC9Jz0lYfX7EW2xI1Pi2CqHbd2vOK1wwSBMRbQ+ocU1c5ZBhxrjprnWCgli788
	 6eqBdX3zs41QYAFjeG8Q3/YGEfujP+zpfUa3yrL5Vt3Z9pfwf4hlyTs11u7L6DLgp+
	 pRw0Pzmg1uVWiOzmCVyjIjTUAEj3Ufbtq0pH8zt/v+ejS4mVp9XepwFm0pYGTjj9KM
	 o3/TUfA8e9AG06Ruhxaj678CkLH1nnXzFfCpXJkDSlUbRDalzOxkrIvhHr1RIG8j2i
	 DIhfAeiv2CQdc5haWEhE54q9apPzexHZlmM02N+8umecWSNPP3Yef3oU0vQkGk5heP
	 n3Uzq0SNd23zg==
Message-ID: <bf4b0ccd-4aed-4ba1-8091-95c4d8cfedaf@kernel.org>
Date: Tue, 8 Dec 2026 16:26:10 +0100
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
To: Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>
Cc: kernel-team@cloudflare.com, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Chris Arges <carges@cloudflare.com>, Mike Freemon <mfreemon@cloudflare.com>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
 Breno Leitao <leitao@debian.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org, fcarli@gmail.com,
 Tianyi Gao <tianyi@cloudflare.com>
References: <20260612083530.1650245-1-hawk@kernel.org>
 <b242abfe-d022-446b-9bdb-79161f6afd3c@tu-dortmund.de>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <b242abfe-d022-446b-9bdb-79161f6afd3c@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 14:17, Simon Schippers wrote:
> On 6/12/26 10:35, hawk@kernel.org wrote:
>> From: Jesper Dangaard Brouer <hawk@kernel.org>
>>
>> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
>> latency by dynamically limiting in-flight packets in the ptr_ring and
>> moving buffering into the qdisc where AQM algorithms can act on it.
> 
> Hi,
> 
> with the recent veth fixes in, I could get back to the BQL series. Here
> is my current version, so that we don't duplicate work.
> 
> The changes since v7:
>    - Move coalescing from veth into the completion cacheline of struct
>      dql, with a new completion function, so hardware drivers are
>      unaffected.
>    - Read the clock only when the completions cross a step of limit/16
>      to limit/8, instead of for every packet.
>    - Use BQL sysfs (byte_queue_limits/coal_usecs) instead of ethtool
>      tx-usecs, which fits better now that the window is in struct dql.
>    - Add the missing smp_rmb() before completion. Without it, a weakly
>      ordered CPU could read a stale num_queued in dql_completed() and
>      hit its BUG_ON().
> 
> I think it is ready. The benchmarks look good, with at most 2.7% less
> throughput without rules, and I can't think of much to improve further.

Fine that throughput is still good, but the most important results for
me is the AQM works which allow up to improve latency.  This is also
part of your results[0] (reproduced below).  The results are really good
for our production use-case that have a slow consumer (simulated with
3500 iptables rules) RTT p99 reduced from 13.5 ms to 1.02 ms.

                                BASE                V8
                                RTT avg  RTT p99    RTT avg  RTT p99
   one 64 byte UDP stream,
   3500 rules                   13.1 ms  13.5 ms    0.79 ms  1.02 ms
   pktgen, 1000 rules           3.26 ms  3.72 ms    0.24 ms  0.29 ms
   pktgen, 100 rules            0.38 ms  0.44 ms    0.19 ms  0.25 ms
   two UDP streams, 100 rules   0.61 ms  0.69 ms    0.30 ms  0.68 ms

[0] 
https://github.com/simoschip2000/veth-txq-wake-bench/tree/main/veth-bql#results

> The only idea I have left is to end the NAPI poll early with softirq
> NAPI. That lowered the latency there, but the patch was too ugly and it
> can be addressed separately.
> 

Our latest trick is to change the scheduler priority of the threaded
NAPI threads.  It has a significant latency improvement to change the
EEVDF time slice (e.g. 300 usec instead of 2.8ms our default) and this
can be combined with a negative nice value (e.g. at -10 nice we see
packet latency gets close to RT policy, but the kthread stays a normal
policy task). (No kernel changes needed - except Tianyi's changes for
making it easier to get the PIDs for veth - c6d21717a602 ("veth: link RX
queues to their NAPI instances") (Author: Tianyi Gao))


> I now benchmark with my new veth-txq-wake-bench [1] instead of
> veth-backpressure-performance-testing. The commands and results for
> this series are in veth-bql/README.md.

[0]

> 
> I added you both as Co-developed-by to patches 1, 3 and 4, as they
> build on your work up to v7. Is that okay with you? If so, please send
> me your Signed-off-by.

This is okay with me.

Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>

> 
> How should we continue? Should I post this as v8?

Yes, awesome! It would be awesome if you takeover the BQL patchset and
post this as V8.  (It was on my todo list for this week, but I've been
sick since the weekend). It makes sense that you takeover given your
recent changes to veth (e.g. the __ptr_ring_check_produce() tricks).

I see you have dropped the watchdog changes.  I guess, I will pursue
those changes myself (in net-next as Willem just asked me to drop the
net-git tree change for the watchdog).

--Jesper

> 
> [1] https://github.com/simoschip2000/veth-txq-wake-bench
> 
> Thanks,
> Simon

