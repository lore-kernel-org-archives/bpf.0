Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606460;
	b=mwJLwM5ruyhu0Tg/YEtJ8pnvwZ/A+3j3AwLh7RSXRuAS6NWQWx0Fl3iCRPEtS4RmPh8d
	 Lv4+dKC0vhi+HAIRZ47OXdvpvJgoXqv1xZn79j5NoFGAQMhivvusjwe8gEsgf3WheIQlu
	 bI2P7zkEP9j3HdMR40XPPmCGDmvAFYIIhcvJURwCqrsXvcPrlWUD8TJdj55U87VK6MTeB
	 baAhNWZZcZgy9+Ru8QyoofmD908xCKD3cakdAbSbX6QLFkssSb3hHoW0hDFYfsLy2RLAL
	 WLjSLv0kl8kNSvSSgnk9QzWfm2io3+BOmm76VpoxxzOECg4OZY/suKerV/YyBOH85lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
	b=YVZL9X+8qMC6uG79fO2Tsm6BOEYJ7dl+sAmwDUgbWROaoqBSewYSt4Mt9qFQkhwp0cik
	 4UKCbrCNuSKs3OKCzbArCmD8gEcywUf7AiqgFLcL4zxUDo7CrHGuLFM79eKUS9zURA0Bu
	 //Dm/JmhG4BLDj7tXi+xnNcyNjxJBJpMa/GAkI2DL11MqzcKKTSGA6BD1TN1qT6we5123
	 scgsZqJZg3SfJoWYS0QHHOzb01zZancNINhLZwfEi1gh8JP+1pVbjPmsg2KqYTuKbkKqg
	 XxBrzF+45diDr/e5vGW3WLRrdgNzr4DAQ2AF+3ZmHN1fqnJrmwyUGU9SeZ6Zoux21Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBE2feJI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF350606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF350606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBE2feJI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso6722945e9.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 07:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606458; x=1798211258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
        b=oBE2feJIBho1qIfDKFClNNR/5vVtZnGsC0FDTA2nZUbkXj9+n4JoV4dMWQABwFt5Hf
         FduELu9F7wLii7PvLEyi91RkzWmeISwMm1LFV5twtkrcalIFhOefodHGj1aA1vlt1TpD
         X3SqTJ4gv7kfClHmMLKeXraXCbgMVtjVSMc8hf+ypIxIYqHy7M5JAqGK5J6G2jBu3h7k
         stgd/8sQqWD3KyG56lzeBdyepxvYS37dOV34CEXmpRgf3yQUUQdgepyp7TLMsxP3/zgm
         fpOsGBUuVQMZp7DncWbKw2cOhUgDKCQOcNZ3Yu3n1g6KlIYr/xYvUlEdm7DdauoNFXHB
         vgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606458; x=1798211258;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVDut4oOu4IHKDTvzn4gmgvqEVYISf9bDD1pABwBUPI=;
        b=hA+vh2XlohP0jEvnKArnBe8k4NkaFiIGKM5dTN7OYBV3VgSIn6IiZEkOy+fueHs4Rz
         erPaxhOOYBvZv7oOIHRczGvyJ8OfzD1mNE04oJr4hHXp2HOcrowVGcKCorRRsBl2LQ2R
         2tF2MLiPBp/24L7U1+D5cadp1MGlJxvYBds+r24n9A8vztBCCKM6N6p7yOLHVr4+09Dv
         rpb+/V3SefCt40uyGa/KYtGdhHZTWPonOOWcUJvB+K6mPqOLoPwcSCCEJ9KuZMwarIoo
         ioxywUZKnrvVQxKaZC3UOu0UMy4e4vVzCPkd0JyVsM2j9I+mOEb0xgwM77W+N2RbPA3n
         JOkA==
X-Gm-Message-State: AB4q+uExpDFogUFtVmZ/tl2uYDawVI/uHofTWt8rP1Un9WIh8bvznNL1
	vUhxbXvEctop6w61mEvupPrpGgHr9/fsWsk0vr/T1ydCPB8JaOVD+43xlDuIZe768Og=
X-Gm-Gg: AZFdTZdSdgk/lI/hX1gTCUe0hw7XTz2RM1lJgYX1yDFvVf4i56QkWP/X1SZbxXSMeLf
	hFrbAx95xcnHCjF0u74EPis2DyqF0YHpw7PnKrmEDvDZgE4UgnbhmqGq1Ddrm2gFaGsmDRwwL0h
	SzbWP6tM5Z7EmLOT8L9awU+OlbmDbEapyLB8pfBq3sTSeN5m1wDBsHaHqOE6oov5UITUzZLF6ji
	nKpMr0GZXlOh7pZrS1axI7aJMvAN+tnihJW6Ri1fFo08mrYnIVkV1KRqZ10L69f66N3qIx+vlSr
	2uB+EXbb6dmxTSFZysIiNtHUDvkO3vDDbvNND6W34sbE/StJjxEfbfAoe+i+h04UfQVMoNQZM+8
	/X1PIxfTaw5aGQ67671xS70ao2JnAmDtJkbRwHqX77QA/wrbIozNyZkLAOxXmK16D6TFaoAbYYu
	Euoo8Nmnrta7ugZ4PwF0ZXCAfyqdoZTSHkHd9w/+eim3usdb0kvmnLA/sHOyELfQz+ZXl5z8HIM
	qmAIeaJSvWfRnRay/drQC8IiZSV9+sAbNQfrqnJGyXWB5WEW9tHXCXlRwNkP0skebV8pup2Oq9U
	blTr15EtF4AWmkiH52j/nbVhpiCmE91eeNwT5diEgZc4lmPdLAhF32R5NPG4SLkbrof8CWPNZCC
	3LDBd4KkTFbxHmo2/rnBf83Prg2VuAEIMoQ==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr3194035e9.17.1797606458093;
        Fri, 18 Dec 2026 07:07:38 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:a859:8482:6dd6:ec44? ([2a02:8109:a307:d900:a859:8482:6dd6:ec44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm27056065e9.3.2026.12.18.07.07.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:07:37 -0800 (PST)
Message-ID: <84e23e43-59c1-4d3c-a0c2-6c7a35fd6db3@gmail.com>
Date: Fri, 18 Dec 2026 15:07:36 +0000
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
Subject: Re: [PATCH bpf-next v2 5/6] bpf: tcp: Prefetch values of hot sk
 storage maps before transmit
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
 <sashiko-outbox-275796@kernel.org>
 <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Content-Language: en-US
In-Reply-To: <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 7:41 PM, Mykyta Yatsenko wrote:
> 
> 
> On 12/17/26 5:40 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] bpf: RFO prefetchw() in TCP sk_storage prefetch hooks bounces
>>   shared lines
>> - [Medium] bpf: unfiltered sk_storage marking adds per-TX overhead for
>>   non-egress progs
>> --
>>
>> commit 703e34748a6b72167d861da9d8f09b0969bedf3d
>> Author: Mykyta Yatsenko <yatsenko@meta.com>
>>
>> bpf: tcp: Prefetch values of hot sk storage maps before transmit
>>
>> This commit tracks per-CPU sk_storage cache[] slots accessed by
>> bpf_sk_storage_get() and prefetches the corresponding storage elements in
>> __tcp_transmit_skb() before ->queue_xmit(), clearing the per-CPU marks
>> every 256 transmits.
>>
>> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
>>
>>> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
>>> index 875fff681869e..a98445e191e7f 100644
>>> --- a/net/core/bpf_sk_storage.c
>>> +++ b/net/core/bpf_sk_storage.c
>>> @@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
>>
>> [ ... ]
>>
>>> +/* As in a lookup, the RCU read lock keeps the storage and the elements */
>>> +void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot)
>>> +{
>>> +	struct bpf_local_storage_data *sdata;
>>> +	struct bpf_local_storage *storage;
>>> +	int i;
>>> +
>>> +	guard(rcu)();
>>> +	storage = rcu_dereference(sk->sk_bpf_storage);
>>> +	if (!storage)
>>> +		return;
>>> +	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
>>> +		sdata = rcu_dereference(storage->cache[i]);
>>> +		if (sdata)
>>> +			prefetchw(sdata);
>>> +	}
>>> +}
>>
>> [Severity: Medium]
>> Can prefetchw() here cause cross-CPU cacheline bouncing on read-only or
>> RX-only sk_storage elements?
>>
>> On x86-64 with X86_FEATURE_3DNOWPREFETCH and on arm64 (prfm pstl1keep),
>> prefetchw() issues a write-intent RFO that invalidates shared copies on
>> other CPUs.  The same applies to prefetchw() on storage->cache[] in
>> bpf_sk_storage_prefetch_cache(), which is read-only in steady state.
>>
>> In full-duplex multi-core TCP workloads where RX and TX run on different
>> CPUs, every TCP transmit steals exclusive ownership of these cachelines
>> from the RX CPU, defeating the prefetch and adding coherency traffic even
>> for maps that egress programs never modify or never read.
>>
>> [ ... ]
>>
>>> @@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map, struct sock *, sk,
>>>  	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
>>>  		return (unsigned long)NULL;
>>>  
>>> +	bpf_sk_storage_xmit_mark(map);
>>>  	sdata = bpf_sk_storage_lookup(sk, map, true);
>>>  	if (sdata)
>>>  		return (unsigned long)sdata->data;
>>
>> [Severity: Medium]
>> Does unconditionally calling bpf_sk_storage_xmit_mark() from
>> bpf_sk_storage_get() add per-packet overhead to __tcp_transmit_skb() when
>> no egress BPF program uses sk_storage?
>>
>> For example, a sock_ops program called from bpf_skops_write_hdr_opt()
>> just before bpf_sk_storage_prefetch_values() in __tcp_transmit_skb() keeps
>> bpf_sk_storage_xmit.seen permanently non-zero on that CPU even when no
>> egress program runs downstream of ->queue_xmit().
> 
> This is the limitation of the design at the moment. Potentially we can
> set a different helper for the programs running on the transmit path.
> 

Or we can set some flag in the egress programs window, so that all bpf_sk_storage_get()
would mark map access.
>>
>> While seen is non-zero, every TCP transmit executes
>> this_cpu_inc_return(bpf_sk_storage_xmit.round) even on sockets without
>> sk_bpf_storage.  That disables and re-enables hard IRQs on architectures
>> using the generic per-CPU fallback (all except x86, arm64, and s390).
> 
> this problem can be fixed:
>  	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
> -	if (!seen)
> +	if (!seen || !rcu_access_pointer(sk->sk_bpf_storage))
>  		return;
>  	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
>  		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
> -	if (rcu_access_pointer(sk->sk_bpf_storage))
> -		bpf_sk_storage_prefetch_hot(sk, seen);
> +	bpf_sk_storage_prefetch_hot(sk, seen);
> 
>>
>> When sk_bpf_storage is present, every transmit also makes an out-of-line
>> call to bpf_sk_storage_prefetch_hot(), enters an RCU read-side critical
>> section, and synchronously loads storage->cache[i], which stalls transmit
>> when storage is cold rather than costing just one prefetch.
> 
> storage->cache[i] should be prefetched by that time, so not cold.
>>
> 

