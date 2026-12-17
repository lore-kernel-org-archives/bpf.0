Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536491;
	b=fQ505vGtR06zmLtoJza2inzbnmHqwqi9QnL0i8y2d+yhxXlEOjWEMKjKQhaKrqGICn9w
	 wlAw4TpSNFrJq2PEpso8igTBkxgrRxt1A4JyPTlHGkz1gV67XI1xy9jYzVPU+pjmHx5Wt
	 4Mt0LpFFDqF5fQfELZQ2X2n4bPmCS2JHOoi+cQN2/DNLQgkswtP1GKlZjHHsEE+n4rBTJ
	 iZaCewe+PyMQvC1caK+/1cRZCms8GFWLJ+PKCkf2SqNeCqKki0rbsrtABrIDtJUKRMng4
	 lhdq1yLYsE6lmEBQ3ZjdeIvNtn9/na5QJoxKlsr6KRkxblFPPuXZGc/1YxCRuj5lhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
	b=zr+hwGV4fHr6805Dz5wtY3Oh+ET/xfWbup+ERRLapNxT8yh0UTcJK+l7IwGHP7oNYhaC
	 bOYNhSdeF6/q/fv3wI7d1IWeVR5eM2augni8V26sQfH/FSupugcKypr2OPa1J7OQG+kFk
	 nqGie6zMcVVLJh/t9+S+y6b9gS98p6LDxMzpGnpX4Cz5c7u27MSKuEY4YqUbeyAmLQETl
	 bAPMrXC0PDSAsoiUyUNaG5UFmeSYQgJM9osUbsYSdth+pr3fT4jGzHTfkAjrP/RP4cESW
	 sZN6Wmw3XcdYIUdPTa6+KO5KMjwDHvLPayJMxsPanBeQ60iaflRr3AuHzBdS68v3mNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVbkKRR7;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF04606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 19:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF04606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVbkKRR7
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1877f8f.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536490; x=1798141290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
        b=wVbkKRR7X6dJs2DltqOrT6mCRklsJeaZudw4NjXRt1RXoWi6ZGDJwGF8M12tUjbEy/
         hG2SB7AOKJDA+pKWCwbUz6LhO746lv9gUUfGZ96yS2bxicR3yJFTNvJHPHa3DfRzuFYe
         L4DM5GrmlGfpMqJxKuLSgqjN42Y7PfLL/GbUezguqnDMXYlH2mJvwBE2PxjMWrwtNDtI
         I/uSUouD3g0KAYDbdknXLLNSZHfd2d4RuaxtDi2wxUzbk86L2sz9zaYkA/X0d8RkkTz5
         W1jnDKzwEg/RoWFosl3MYLgBvVysE8rYGWI60gdwXyJo0j2uIdbyeuMZg2JVuUHuMctv
         84NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536490; x=1798141290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2F+7m2c3IQdhyf8jHpox4NHpUOCXBgQrR/kAMxS2rbE=;
        b=V9ysoTWodsibW7JRKmF5Gs5jdwXGQ+XGxMfeNfjGlsLw7e5o88z6TffL+vXFLurAzx
         mEwcFaScJlR12v15dcfQENH4S4KQP1/8o8e2DMrtyHpM26zlZQkSiEz+mKGv47zN8MoF
         2c142VSpoZrBZVbcLXQym0ykbPzkpX95FB/EaS0dnUd2gOvLWl328cBSkZitVkcCR9HX
         irouhMQzGUGgIvKmB75Ne8YOri13dXxoFFpRvsns2h9uCc1AyryxmI19BSsdzeAURneD
         t1faBxBQfGtmrPoOHoceLixqJJyYRiCr5Di7fU4lNAYfJsyaGoMlc1+mjfO6aeYD7glT
         g0yg==
X-Gm-Message-State: AB4q+uFhuHilvSuqciV7S/XbU2dmP1ATNpxNc3k8h8FSm3aAJYKWWHFB
	X9GH3Jy7h4RqQoUdcQ3FdHE254HiajZ1zVXRcADcSu/sSv8ShkDOdVhJ
X-Gm-Gg: AZFdTZcnDeDwkCZOMFP+x7vFGIDEJSViObxF9+jr+2GFSFDA+9DnvMoAX34sldmXWUN
	dpAfAsbBLOd0PgFgRE7973esuqkzv5D7fN4sMRHwe5IXZAsKrCi9YPd5z5TbcSX+cugn/v3AZNz
	aDkf+HFD8CBqR1DCdHTd44WgbjXOf5+APhGDA1eopraRVXfeOd2HKl9neBRgStHCga00O4uQ527
	2dmiyLhI431MOtpEX1wVha5OeHLO9UQ8ma3Htm17VhPfTq67sMw6BWcEIjvLFJM+glrFjbZax73
	D6DkEkA6mW7ptbL8SbEXBUYK3Bci/NvZwTdiklsSxhShc/94wUaJFrlB59X4UXQLP6BN4C/xMXB
	QA4G/ctsNekBPaZZkGmICOr/bgaZo38V4zSlo1e9kQjqx90CXKKB18H8BiiEBeL8v4FxkEHMKEq
	4LqWALsHwXOavi/gODXN/zXl+ylbJqtv3+6H3BSNI4RDIZeOrEShneRyoXmOSTPBKmDRvu0I3sf
	YMhPoJ7zXIqFk5F5O8LkqGRAikWXnAhG5Wu3OY2MOuPR3bqbqA5BDOyJpAvQkfECNIfuOFRMxLf
	9FFpH5GNNENoELbLZyf0+oktItP8OyumadiPVP5AksTIuSKLUretAtRAzUl0IAQvxvv0O7CQGIv
	beY0c5p30uKlsqBcSElv/fdmE57Fl8OegcA==
X-Received: by 2002:a5d:5f48:0:b0:4ec:afe8:b04 with SMTP id ffacd0b85a97d-4ecafe80bcfmr3308796f8f.45.1797536489786;
        Thu, 17 Dec 2026 11:41:29 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm17651726f8f.44.2026.12.17.11.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:41:29 -0800 (PST)
Message-ID: <f3995464-8bbc-400c-bd1f-5402a90f309d@gmail.com>
Date: Thu, 17 Dec 2026 19:41:27 +0000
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
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
 <sashiko-outbox-275796@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-275796@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 5:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: RFO prefetchw() in TCP sk_storage prefetch hooks bounces
>   shared lines
> - [Medium] bpf: unfiltered sk_storage marking adds per-TX overhead for
>   non-egress progs
> --
> 
> commit 703e34748a6b72167d861da9d8f09b0969bedf3d
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> bpf: tcp: Prefetch values of hot sk storage maps before transmit
> 
> This commit tracks per-CPU sk_storage cache[] slots accessed by
> bpf_sk_storage_get() and prefetches the corresponding storage elements in
> __tcp_transmit_skb() before ->queue_xmit(), clearing the per-CPU marks
> every 256 transmits.
> 
> Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
> 
>> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
>> index 875fff681869e..a98445e191e7f 100644
>> --- a/net/core/bpf_sk_storage.c
>> +++ b/net/core/bpf_sk_storage.c
>> @@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
> 
> [ ... ]
> 
>> +/* As in a lookup, the RCU read lock keeps the storage and the elements */
>> +void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot)
>> +{
>> +	struct bpf_local_storage_data *sdata;
>> +	struct bpf_local_storage *storage;
>> +	int i;
>> +
>> +	guard(rcu)();
>> +	storage = rcu_dereference(sk->sk_bpf_storage);
>> +	if (!storage)
>> +		return;
>> +	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
>> +		sdata = rcu_dereference(storage->cache[i]);
>> +		if (sdata)
>> +			prefetchw(sdata);
>> +	}
>> +}
> 
> [Severity: Medium]
> Can prefetchw() here cause cross-CPU cacheline bouncing on read-only or
> RX-only sk_storage elements?
> 
> On x86-64 with X86_FEATURE_3DNOWPREFETCH and on arm64 (prfm pstl1keep),
> prefetchw() issues a write-intent RFO that invalidates shared copies on
> other CPUs.  The same applies to prefetchw() on storage->cache[] in
> bpf_sk_storage_prefetch_cache(), which is read-only in steady state.
> 
> In full-duplex multi-core TCP workloads where RX and TX run on different
> CPUs, every TCP transmit steals exclusive ownership of these cachelines
> from the RX CPU, defeating the prefetch and adding coherency traffic even
> for maps that egress programs never modify or never read.
> 
> [ ... ]
> 
>> @@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map, struct sock *, sk,
>>  	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
>>  		return (unsigned long)NULL;
>>  
>> +	bpf_sk_storage_xmit_mark(map);
>>  	sdata = bpf_sk_storage_lookup(sk, map, true);
>>  	if (sdata)
>>  		return (unsigned long)sdata->data;
> 
> [Severity: Medium]
> Does unconditionally calling bpf_sk_storage_xmit_mark() from
> bpf_sk_storage_get() add per-packet overhead to __tcp_transmit_skb() when
> no egress BPF program uses sk_storage?
> 
> For example, a sock_ops program called from bpf_skops_write_hdr_opt()
> just before bpf_sk_storage_prefetch_values() in __tcp_transmit_skb() keeps
> bpf_sk_storage_xmit.seen permanently non-zero on that CPU even when no
> egress program runs downstream of ->queue_xmit().

This is the limitation of the design at the moment. Potentially we can
set a different helper for the programs running on the transmit path.

> 
> While seen is non-zero, every TCP transmit executes
> this_cpu_inc_return(bpf_sk_storage_xmit.round) even on sockets without
> sk_bpf_storage.  That disables and re-enables hard IRQs on architectures
> using the generic per-CPU fallback (all except x86, arm64, and s390).

this problem can be fixed:
 	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
-	if (!seen)
+	if (!seen || !rcu_access_pointer(sk->sk_bpf_storage))
 		return;
 	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
 		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
-	if (rcu_access_pointer(sk->sk_bpf_storage))
-		bpf_sk_storage_prefetch_hot(sk, seen);
+	bpf_sk_storage_prefetch_hot(sk, seen);

> 
> When sk_bpf_storage is present, every transmit also makes an out-of-line
> call to bpf_sk_storage_prefetch_hot(), enters an RCU read-side critical
> section, and synchronously loads storage->cache[i], which stalls transmit
> when storage is cold rather than costing just one prefetch.

storage->cache[i] should be prefetched by that time, so not cold.
> 

