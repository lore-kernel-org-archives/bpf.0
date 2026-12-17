Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529850;
	b=N6kb3TMHqlhicdxG9ONv9m2j0bU9uDAIteQN2oqp0PuJzlchxcF8I+8SYqCgsp8MRAP6
	 OaRkrWTNSFCGq2kUZmj/CyHQ6ClJATJx9DKFNC8a7LS/Ywu1YR5Kn7fexnA8+fyWCJeFk
	 3IYZK1gAoOw7hlghFFfk5qkqChVpqVxVCejRykK6nIqY1DbkMBGThhNdOsaXRyaiwdjd4
	 Nsx2y392FF09eTpiS0Y3mExcNkP141tRxSr/+0GRvr/4Hjj6r5CEhwYShvnivX0AIEI43
	 00+kzaTRBsCNBFTk1GgmGaNLKXYQDCGDdknkOFRGBM2au+iX2VSVxlxtnbh2VincfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
	b=pOwoU5h72SzAZFxc8F+WRRYUe9Vd3gv/kcPNZKwbnVJCS29TP/HXhnq/Zb2yLGUcUuGO
	 k9+qAPKuqAufJzDOnEGAxeUOi0VVEUfCfVfZdCrO8JdhFi0U0CQdGDqtoDq5+L8DY/dGH
	 TF0dzxQ0S3fB7k8aYICV7iOzGBiz5fMOopLtSqOcHmHuBstF3kgMQ8EqIIoKDV29HnvZ4
	 o16BaHu6rGiCjxcU8zpErIvQBf1DOcz0LHSO4L5qghSWvsZHSZZfFlR9MHyk/EW9T6G9w
	 2K6RKva8HEJJnOT1CLz3pKb2iCOE+1owXFy6OE1nBdbPOq+FSvj5UM5Gvs8BtVgl7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDeTdsP6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EDB606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EDB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDeTdsP6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so604753f8f.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529848; x=1798134648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
        b=GDeTdsP6BW18JXwSv7VPd0x69LwOzsYCvvZsbISvDZTWuiaK75MOvMCD9BBMD1s9A5
         o+DIEh4HvkfuyxBIhuXbAlIP/heMA1chb0eTv9AIwNMVGA89OV71TsKGROa1xmdG1lTe
         JyZa9qOUgLAtgNiY5iBrXDpoMi3/TFsZ0OmBQ2CoMbOChdo8vN3Yc+4JYUoUMwLELclK
         Cwprqds5hYw7cd5M+yfOuzAcFuPdBOIkA/0dlslsTlMSJzP6eI35ndRupeLjLbgq2UMv
         55JEoYvKaO/Gentto0zmlWX9wDpgaUnMbMr5LP02pqNEXpbR9ci8VQrvLIf2pBdAcQ6M
         JiUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529848; x=1798134648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6e9I4JItHW2mt96w7RbkAPK3VME/LI+EQ/RdthddbXM=;
        b=LO/h8k+d16IuNB1VVf4QmLLAa9s4P7BywGXpW0KMP1P5uD2WYE1UKiu+y2uaGqiGC6
         ES0fG/tXqZlcjgHYFSwqQkeXVtOxJQncA62qpLEVIX3lNOguoW1BjEeKRcUTvjJD3ngm
         6qPRMTItQ2Ba4k7vu+mlvvlnYhD8HKM1l+5noPCi/ZB5xfwyH2xvLqqMVYnl6TyBAsQz
         NhT2aXQWTUNfqzGCX6sDEICw8FJ4Yue0gfMulZKtvpAQybVb77LdWttF2fKiLu1UwlTS
         xyMyGUB7itmnoBFOiCitKpTAWA7SbiKMGRAEmwCFILnfhH9Ypfz35sARw5PIVQdfayKV
         kJjw==
X-Gm-Message-State: AB4q+uHlGfOW0ZWEd2Do/eA2EpujHtkkiNQKkUHyZJLeuKNwe9oZkDRb
	pas/hvsYVUPSX/p92vv0OzAFJ38o1wtp4Ky7xHSr2dCN/Krp3HFfI0bC
X-Gm-Gg: AZFdTZd0S1jphahGb0blyKEMwvZVoyuVgef+aUchycpGM+egZgqk27GKRwh7++jzUrv
	TsrD2S2S+vuwNUWhcVblV8Acrymrg5CoDWLk+STOiw5QzNu6uepHGWoM1Zmp3nuG68qx5v90nPt
	P1sHaCgEUWerd31oorAewMf3F95rSeHi4ZET7HC6OmkJKPvaNM8fM/sLQgkhOrV3RFC9AaDyBPk
	IF7t93imitVl3YsgTh8wHKR5qDonWW4/80txHnuwWbImn7hMFKDeS1gr41MCC2VTKultiyFigHO
	ncbblw5/4GTNAS5q3Dv/slqNOeKbRJjgW1ld6aSwdiUfbmkZiY6KMooyBpJnUCvwVAiXouy7Nuj
	IT15YnKN6prhjUqujA98XTvP0AIZv9XMpzPIH162esB6WoC+wsGfIMnmRVIV+dU+nDMS3ro2/Pw
	Q+4HtwyPGJ9Q0pZQBlVpTAU5MJstNuB2YxBls7BNDrhrpn0uPUhliosK3jPtGN2kA7a4grunaJM
	viX6+ai8jSJ79Q/A/HS9+2o9bpDYyxCV6+De/DhdJb3s/sNGudMHxGycdcc7hHN3et5K9NgBP8i
	nrureh1jymoTzTER/BKlDBgjmkuur9CAKDxmUXswTsZ1aB97Ru8LVir14GdnNHOp6VajMEfxdo7
	+3jlxgNkzY2TokQU9EcZPUAAMwnv3oS/f59k=
X-Received: by 2002:a05:6000:22c5:b0:4eb:f97c:8b17 with SMTP id ffacd0b85a97d-4ec1a883bdfmr4602559f8f.4.1797529847912;
        Thu, 17 Dec 2026 09:50:47 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm15686518f8f.4.2026.12.17.09.50.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:50:47 -0800 (PST)
Message-ID: <7754fa7d-4d58-45ef-b6dc-37f2606b729a@gmail.com>
Date: Thu, 17 Dec 2026 17:50:46 +0000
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
Subject: Re: [PATCH bpf-next v2 4/6] bpf: tcp: Prefetch sk storage cache[]
 before TCP transmit
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-4-20d342ea2f4f@meta.com>
 <sashiko-outbox-275789@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275789@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 5:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: prefetchw() on read-mostly cache[] in
>   bpf_sk_storage_prefetch_cache()
> --
> 
> commit 4d29f2e5e4ed05dff81e4c941b3adafbc9f8c485
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch sk storage cache[] before TCP transmit
> 
> This commit adds bpf_sk_storage_prefetch_cache(), gated by a static key
> updated from delayed work when sk storage maps are allocated or freed,
> and calls it from tcp_sendmsg_locked() and __tcp_transmit_skb() to
> prefetch sk_bpf_storage->cache[] before TCP transmit.
> 
> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> Link: https://github.com/llvm/llvm-project/pull/248194
> 
>> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
>> index 2926f1f00d656..c97cbc299bbb2 100644
>> --- a/include/net/bpf_sk_storage.h
>> +++ b/include/net/bpf_sk_storage.h
> 
> [ ... ]
> 
>> @@ -29,6 +31,29 @@ struct sk_buff;
>>  struct nlattr;
>>  
>>  #ifdef CONFIG_BPF_SYSCALL
>> +DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
>> +
>> +/*
>> + * Prefetch cache[] of the storage of sk before a TCP transmit, so that an
>> + * egress program does not wait for it. There is no RCU read lock: the storage
>> + * can be freed at any time, so only prefetch it and never load from it.
>> + * On x86-64, clang emits no instruction for prefetch(), so use prefetchw().
>> + */
>> +static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
>> +{
>> +	const void *storage;
>> +
>> +	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
>> +		return;
>> +	storage = rcu_access_pointer(sk->sk_bpf_storage);
>> +	if (!storage)
>> +		return;
>> +	/* cache[] is at the start of the storage: one or two cache lines */
>> +	prefetchw(storage);
>> +	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
>> +		prefetchw(storage + SMP_CACHE_BYTES);
>> +}
> 
> [Severity: Medium]
> Can prefetchw() on sk_bpf_storage->cache[] cause unnecessary cache-line
> invalidations across CPUs?

We can switch to just prefetch now, as llvm fix got approved. Although, 
it's unlikely wider community will backport that change to whatever 
compiler version they are using.

> 
> bpf_local_storage_lookup() only reads local_storage->cache[], so those
> lines normally stay Shared across CPUs.  On x86-64 CPUs with
> X86_FEATURE_3DNOWPREFETCH, prefetchw() requests exclusive ownership and
> invalidates Shared copies held by other cores.
> 
> On multi-core TCP flows where RX softirq runs on a different CPU than
> sendmsg(), tcp_v4_rcv() -> tcp_filter() reads storage->cache[]
> concurrently with TX prefetchw() calls in tcp_sendmsg_locked() and
> __tcp_transmit_skb(), turning Shared hits into coherency misses.
> 
> Using prefetchw() in generic code also forces non-x86 architectures such
> as arm64 to emit store-intent prfm pstl1keep, even though arm64
> prefetch() already uses read-shared inline assembly (prfm pldl1keep) and
> is unaffected by the x86-64 clang -mno-sse issue.
> 
> Fixing read-intent prefetch() for x86-64 or adding a read-intent
> prefetch helper would avoid penalizing both shared readers on x86-64 and
> non-x86 architectures.
> 

