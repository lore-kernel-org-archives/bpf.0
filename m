Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469806;
	b=1y+tvIQ1MCnF9vfaP6gx6uaNKER/tn2vpYtphgGCS/7CTdoP2R0zgH7N+CNgXLSOZwfR
	 JTm+PJJJ+bmS2zd2rRrgwXjXe0bgHUQvN8+CHvvhXDfbm/aqkjYxFnLwMMhikRR/jIQnx
	 xJ9hevy9kD6AAUh381S1drrWUray0D4Z/u0r5ZhDIJZlV4/N04bODMUWYf+7G0zS38LF9
	 Cdfy8XzuTHFt3C/cKskj6gwWxnbPRMLUWIb69gaXxdzkwGgF/NYwxDLpVDLVl5LSeqUB6
	 PzvNGak+uKCWbovgvD6xwZ24Rm9xs5HR5dBbXp3KocWQOmRBHyJg3ayhRY8Q0uWYVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469806;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uPXT6Njm3QXXSNJ5+bg+OLR3cF3znYqcw20zUbKk4C8=;
	b=OcyXuyEVO8qR+wQ4soM8/eLqP9e1U63q/f9jrHQpAmg+zkrp9Y8+iNfdbMUeZJS1Cm4a
	 8pkYhYUTvrIL3Uz70He1a/drzRQ1gIflqlWEf/P83WTjh18MiAYRCxcY94DKXC+l10jbL
	 Jzh9d1YxLWTYjz4fENwZx0HlGWh2DazjX/O9g4Gn8ZLGTVBjszsK4o71B5Ti5MjN1tfAP
	 I7oMVl+urMC1xE9kzOWH/hUgduihAg0lIGt6+sX6SU9JA8d7qky1kVctcm2tVH3JWnma4
	 6TwIaSsdERll+wxyeLAybFK/jIJiiZIqjhPR5Di2tvu/NV42s86kZidaFwSYX72UcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKTh3sml;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A20B606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A20B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKTh3sml
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PUvbaH+o6craQeas5cnjKDXGV0jpPhFqhrZcX0zjfUI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797469803; v=1; x=1798074603;
 b=AKTh3smla7Ba0vH8Xo2snsFBj1wl9OwZs7jLXdc/AD9HskwAiIcVj5VZe7jPA1qHc0xkCBy3
 mPjUxWiRi6djm2UNxPBLRj50/wvjucXazmbs6gb4qUgqKajTVWUQQZOIC6YlVaH9AH+PzqFXwxU
 Ag37olPUqZHg2xe5cfL336/4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 61581805eb1f9589;
	Thu, 17 Dec 2026 01:10:03 +0000
X-Mizu-Trace-ID: 61581805eb1f9589
X-Migadu-Flow: FLOW_OUT
Message-ID: <046a8963-2006-4a90-89db-329028be6b37@linux.dev>
Date: Wed, 16 Dec 2026 17:10:01 -0800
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
Subject: Re: [PATCH bpf-next v2 3/3] selftests/bpf: Link an outer map ahead of
 its inner map
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261216223623.1795514-1-vineet.gupta@linux.dev>
 <20261216223623.1795514-4-vineet.gupta@linux.dev>
 <sashiko-outbox-274128@kernel.org>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-274128@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 2:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: pointer-to-int-cast in ASSERT_EQ() in
>    test_linked_maps()
> --
>
> commit cd50f8e4a0cfb48bde3f76de4a3e45a7c948dc3a
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
> selftests/bpf: Link an outer map ahead of its inner map
>
> This commit adds an outer array-of-maps to linked_maps1.c referencing
> map2 from linked_maps2.c, and updates test_linked_maps() to verify that
> the outer map appears before map2 and that slot 0 holds map2.
>
>> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_maps.c b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
>> index 85dcaaaf27750..76de0a597891d 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/linked_maps.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/linked_maps.c
>> @@ -7,13 +7,30 @@
>>   
>>   void test_linked_maps(void)
>>   {
>> -	int err;
>> +	struct bpf_map_info info = {};
>> +	__u32 len = sizeof(info), id;
>> +	int err, key = 0;
>>   	struct linked_maps *skel;
>> +	struct bpf_map *map;
>>   
>>   	skel = linked_maps__open_and_load();
>>   	if (!ASSERT_OK_PTR(skel, "skel_open"))
>>   		return;
>>   
>> +	bpf_object__for_each_map(map, skel->obj)
>> +		if (map == skel->maps.outer_map || map == skel->maps.map2)
>> +			break;
>> +	if (!ASSERT_EQ(map, skel->maps.outer_map, "outer_map_first"))
>> +		goto cleanup;
> [Severity: Medium]
> Does passing struct bpf_map * pointers directly to ASSERT_EQ() break
> 32-bit GCC builds?
>
> ASSERT_EQ() in test_progs.h casts both operands to long long for %lld
> formatting. On 32-bit architectures, GCC emits -Wpointer-to-int-cast,
> which fails the build because BPF selftests compile with -Wall -Werror.
>
> Using ASSERT_TRUE(map == skel->maps.outer_map, "outer_map_first") avoids
> the pointer-to-integer cast.

Agree. This will be fixed in v3.

Thx,
-Vineet
