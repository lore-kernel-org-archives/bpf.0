Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063976;
	b=hJLG9ASpddhPaGk/CM7VribDIwkQ80baF+VL4ooB+Bvl/ATL61EdcwAFvD40km9mf8yq
	 0kKE8+yLtn+D9gYTonc0mUAd8U9Zzb5ZsP6WjiEbAUgwHgosJ7kix0P7QDAtML6ZOq5Ls
	 LXnGMMjK2UZZ6PxgI8DfirLlytpIujhxQhBdS3W+v9PMT7f6MRDqa7atLHjgobELHGU0v
	 RAlnvw00dk72wMfkL22K53puvm8UZAe5k1JtxF0rHYptPpX0663MMe3MotmOg8pw4lJ4l
	 1hEsGbbgtK5YUR75CEU40aPsQJnswb+IsghJYsq+ycAQDGAyICLbUiQwS2tgNGeZ3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jcy7Of3Xg6ea4/ZIAYesO/5S4mANFeufKES7RrI4x18=;
	b=bp7GquqHriu+8o9MYrgoTA4bF+7iq0t9EL8G/vthAk9UIu4JiHUkBtYwJJ87pWqDXDgm
	 giis/r1DL+ndlz27GP+A72ZR7gZeiSqu2XOD8aIcRVZ6HrZNZk44M2vRmZT2xlzYBayrZ
	 iPaBTgJ1zcMLjmzjP3L3LYWNfByRdGSRRSr5hEyXnhcp0PhORW+blUwbcLz8/WNLK52Af
	 pIlqJE7TGdNHK++GHC2z1HWzcIuay9Lph9FtLO4Il4Gi0xI7a+2cn3AGeJ34URXiOnuj9
	 7eI/FXD7KPVJ5L/q23NVRuTbiiZSljKQ8UYjJ+4ocgktImkhOogqnKOP7GEiGxMn3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="MG3/owZw";
	arc=none smtp.remote-ip=95.215.58.62
Received: from out-62.mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8956606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 22:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8956606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MG3/owZw
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xEDn75hXM57p5L5BI+5wcnRh0CyQOTWGp5dBnaVJmQ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798063972; v=1; x=1798668772;
 b=MG3/owZwFKsYahkNi34w6WLkRt4eHXLfUQZ1S8HAFIlVF0rcrkTnOKwDJAEJResxIlalBzLI
 v8vU2Knfn7MR1eGxRTOFM1PTcFh8KvaOknd7tWd5F5lUSFvijqtEoBI8RRFbBY5LhEi5WHWJ0n0
 apGDrsmqJdJgvLfmJ56k6d5U=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9625cde93eb910c5;
	Wed, 23 Dec 2026 22:12:52 +0000
X-Mizu-Trace-ID: 9625cde93eb910c5
X-Migadu-Flow: FLOW_OUT
Message-ID: <789a0b7d-4626-4338-878f-b337c01306e2@linux.dev>
Date: Wed, 23 Dec 2026 14:12:50 -0800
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
Subject: Re: [PATCH bpf] selftests/bpf: Stop the arena_htab inserts when the
 arena is full
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261223031313.3503536-1-vineet.gupta@linux.dev>
 <sashiko-outbox-285386@kernel.org>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-285386@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 7:24 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: arena_htab_llvm() fix fails on 16KB/64KB
>    PAGE_SIZE kernels
> --
>
> commit fc91aba76c912191144c7a03fedee0eb0fd25784
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
> selftests/bpf: Stop the arena_htab inserts when the arena is full
>
> This commit breaks out of the first insertion loop in arena_htab_llvm() in
> both arena_htab.c and plain_c_arena_htab.c on the first failed
> htab_update_elem() call instead of continuing to 100,000 iterations.
>
>> diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testing/selftests/bpf/progs/arena_htab.c
>> index 80cc14bb1c0f9..5ea8f58250633 100644
>> --- a/tools/testing/selftests/bpf/progs/arena_htab.c
>> +++ b/tools/testing/selftests/bpf/progs/arena_htab.c
>> @@ -34,9 +34,10 @@ int arena_htab_llvm(void *ctx)
>>   	cast_kern(htab);
>>   	htab_init(htab);
>>   
>> -	/* first run. No old elems in the table */
>> +	/* first run. No old elems in the table. Stop when the arena is full */
>>   	for (i = zero; i < 100000 && can_loop; i++) {
>> -		htab_update_elem(htab, i, i);
>> +		if (htab_update_elem(htab, i, i))
>> +			break;
>>   		arr[i] = i;
>>   	}
>>   
> [Severity: Medium]
> Does stopping on a failed htab_update_elem() still bound the loop on kernels
> with 16KB or 64KB pages?
>
> The arena map is sized in pages (max_entries = 100), so its element capacity
> scales with PAGE_SIZE while struct hashtab_elem stays 32 bytes.  On a 64KB
> page kernel (such as arm64 or ppc64le, which both support BPF arena and timed
> may_goto), 100 pages hold over 190,000 elements.
>
> That exceeds the 100,000-iteration bound, so the break is never taken and
> bpf_may_goto_slowpath() is still called 4 to 5 times, leaving the test
> exposed to -ECANCELED under load.  On 16KB pages, about 45,000 elements fit
> before -ENOMEM, which also hits the slow path 4 to 5 times.
>
> The same loop in plain_c_arena_htab.c has the same issue.  Bounding the
> element count independently of PAGE_SIZE (or sizing the arena from a fixed
> byte budget) would keep the slowpath count bounded across page sizes.

Sashiko is right as this is not arm64k page safe. I'll send a v2 which 
caps the iters to 15k and also breaks out of loop when insert starts to 
fail.

-Vineet
