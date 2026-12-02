Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226021;
	b=d5hRQTc3XeeqUO8rC+g78XCFAhf3KPXNz3/PXkPoBzYQ4mwW6AMV7pKuRizIFAhkPn8g
	 +Sw35+FSqDRSPCPxYVS43t6m+JvdEXvMrmvsVDKRb4DodoFC05+sQfI0XuLzPMdL4vi+Y
	 qEXNF6+RuDIOyHhDGvGPGTdcmsGjSg5FMUdyTegjZ5yOpyyGnFmU/Y9QfWy0UnNRDpw0A
	 AyxJ31D6smeOOY1Ghuvo9Zmi+IwVlalUeIzCrf3dWa1E7jYtyIbWQIHiPcg+tHauJXuaD
	 muvznqP32SPWejF8hAqh8wGF1My1Hkhd5aOhpAQqT60EXdtRzY1JGk57VECQyIMFztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226021;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ShuRtq+MXcTTRQV0BWQFDZPOPfPo/kxf05f3puHZt28=;
	b=vNH60scOc0g6NkEAdoyXKwTMzmA9rb+V4LOwjnNIuk/EtY511cKRbYsvrSrw8pFHg+Tj
	 8iM/HJtgkLL7e6ycwy04j0HiiP1ZVY5eY4cvA1HgtRQFd8EF7ZeyQ8QydB0Ms5MF9CN0v
	 mA9dU/kCdBPS5eUwIjyf//dyXrs/WY9Yzngeoe7OAusMUfWJ61/28UK2vQwRsyLL/pmzB
	 qjfcDvPJJT0j398d8bJSVojayUzDQF/Njm1e501c3H4oyT5NrHABmzTbbNEI4/2n5SmQw
	 r26aczTWDyqNvk22lrMB8/AhvmMLdyMgqKQeeQdFruAV5Xy5DfsziWEQ103HSSoEdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vhZ0upQS;
	arc=none smtp.remote-ip=91.218.175.236
Received: from mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADA5606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 15:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vhZ0upQS
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=peFXaORro6/CU/Sjvy7RSEXyqBXJHylrGXFe2IBe0t4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796226018; v=1; x=1796830818;
 b=vhZ0upQSqFDTGtuvUJBtSNeMHvefjVUaLKhnSyWN6Bl/VQCzFoo4X7x89GdpLIQ6HUfxFA44
 XReiwSY1cQcsPLhzEX1rLE9Q/rJ2z++jp9lRwSJGCYx9ZNw9s5FEjroSgMA+N741/39K9AIJaXY
 rjtPHKxzM9J1YrfXFKlLvE2g=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8279b5142d67dea;
	Wed, 02 Dec 2026 15:40:17 +0000
X-Mizu-Trace-ID: d8279b5142d67dea
X-Migadu-Flow: FLOW_OUT
Message-ID: <a93e6c37-fa15-47fe-925e-995361884755@linux.dev>
Date: Wed, 2 Dec 2026 23:40:14 +0800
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
Subject: Re: [PATCH bpf v3 1/9] bpf, sockmap: Fix copied_seq updates with
 strparser
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261202143337.400831-1-jiayuan.chen@linux.dev>
 <20261202143337.400831-2-jiayuan.chen@linux.dev>
 <sashiko-outbox-246031@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <sashiko-outbox-246031@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 11:00 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf, sockmap: double tp->copied_seq update in
>   sk_psock_strp_read() on drop
> --
> 
> commit be2f7daeee373229683cdb43d95e41c6b5f12935
> Author: Jiayuan Chen <jiayuan.chen@linux.dev>
> 
> bpf, sockmap: Fix copied_seq updates with strparser
> 
> This commit updates tcp_bpf_recvmsg_parser() and tcp_bpf_strp_read_sock()
> to advance tp->copied_seq by per-call deltas, restricts psock->ingress_bytes
> accounting to sk_psock_skb_ingress_self(), and adjusts error and drop paths
> in skmsg so strparser skbs are not double-counted.
> 
>> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
>> index 4089901a95812..5c730eb56bc06 100644
>> --- a/net/core/skmsg.c
>> +++ b/net/core/skmsg.c
> 
> [ ... ]
> 
>> @@ -1061,8 +1074,9 @@ static int sk_psock_verdict_apply(struct sk_psock *psock, struct sk_buff *skb,
>>  	case __SK_DROP:
>>  	default:
>>  out_free:
>> -		skb_bpf_redirect_clear(skb);
>> +		/* tcp_eat_skb() checks the strparser bit, clear it after */
>>  		tcp_eat_skb(psock->sk, skb);
>> +		skb_bpf_redirect_clear(skb);
>>  		sock_drop(psock->sk, skb);
>>  	}
> 
> [Severity: Medium]
> Can this double-count a dropped strparser skb in tp->copied_seq when
> psock->progs.stream_verdict is NULL?
> 
> sk_psock_strp_read() only calls skb_bpf_set_strparser(skb) when prog is
> non-NULL:
> 
> net/core/skmsg.c:sk_psock_strp_read() {
> 	...
> 	prog = READ_ONCE(psock->progs.stream_verdict);
> 	if (likely(prog)) {
> 		skb->sk = sk;
> 		skb_dst_drop(skb);
> 		skb_bpf_redirect_clear(skb);
> 		ret = bpf_prog_run_pin_on_cpu(prog, skb);
> 		skb_bpf_set_strparser(skb);
> 		ret = sk_psock_map_verd(ret, skb_bpf_redirect_fetch(skb));
> 		skb->sk = NULL;
> 	}
> 	sk_psock_verdict_apply(psock, skb, ret);
> 	...
> }
> 
> If the socket is removed from a sockmap while strparser work is running,
> the two paths race because they synchronize on different locks:
> 
> CPU0                                  CPU1
> do_strp_work()
>   lock_sock(sk)
>   ...
>   tcp_bpf_strp_read_sock()
>     tcp_read_sock_noack()
>                                       sock_map_delete_elem()
>                                         ...
>                                         write_lock_bh(&sk->sk_callback_lock)
>                                         sk_psock_stop_verdict()
>                                           psock->progs.stream_verdict = NULL
>       ...
>       sk_psock_strp_read()
>         prog == NULL
>         sk_psock_verdict_apply(..., __SK_DROP)
>           tcp_eat_skb()
>             tp->copied_seq += skb->len
>     tp->copied_seq += psock->copied_seq - seq  <-- counted twice
> 
> Because BPF_F_STRPARSER is not set on skb when prog is NULL, tcp_eat_skb()
> does not return early and adds skb->len to tp->copied_seq.
> tcp_bpf_strp_read_sock() now adds its delta to tp->copied_seq instead of
> overwriting it, advancing tp->copied_seq twice and pushing it ahead of
> queued receive data or past tp->rcv_nxt.
> 
> Setting skb_bpf_set_strparser(skb) in sk_psock_strp_read() even when prog
> is NULL (or before sk_psock_verdict_apply()) would ensure tcp_eat_skb()
> skips the skb.
> 


Yes, but only when the socket is deleted from the map while the
strparser work is in the middle of a read. That window is much smaller
than what this patch fixes, where copied_seq goes wrong as soon as the
parser runs twice before a read. I can fix it in a follow-up rather than
respin the series for it.


Alternatively, I'm planning retire strparser with sockmap in bpf-next.


