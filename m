Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287035;
	b=hyddyrsqJK6kCb0uMv4HV0APc8gjdzfCxhF11fLj0Gymxs3sKpC1XHIcVnxb0ecXyzXS
	 48YMJAt1TXzv2cYqM6eavc0tNVUfKrujAtA+KuWemd1qw+WvSPR82WuEXE1FrYNXnSFLM
	 vL4LpITMfi6AKDCu8vanK47ze5AUesgrGt+aUmTSeFt4rNfI9sr4ohq4JlFrxNPPm3xhy
	 v1o6qUUksKXHosWZaBpcg9x/w3LGGt7/dmzC2F+wpVBPPGHFmuP0Znaak6lh4p70YluNI
	 M18SwpxN0gSbqfcbdtOK/py/1YzRhFERYS0PGnWVakiv+HD9y502ck1Rnmwtrhpv45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287035;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nzQ0va6PGlW505eh5L6P2Omwl0trZTS3o0E6p7TTUkg=;
	b=0gxAXNtdBwfwxNn1ffBcZFwccTyjDoAIwRGYrnmK3yJa6thQzGMQ0DiUvhw8Ujfq3Xkf
	 9ouVL+04UagOr0p0iTwCyCal9a1SDSuBzn7dA1bhB8NjBiPBZlnlkmnCB7DCTijXoFVh3
	 TU3WuPbH2P37g0FnKy1FJVy4Trj7gbwJ2iHZrX3U3jTN44XE1oM4mvIRGkYvtuhPvc/EV
	 ZUatiqJLDls6J7FpPejBQYWFnz5Z5BBhzw6b7fA3G4UgAOW6rllnA/QSTmt5ctVCDGicQ
	 dfAmQ/8eBMwmoZba5CoN5g/LUJygKup+JyquRAXF5mt17EP/BUBEhrmLDeDD0Mg1lPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ciRyHsSA;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACB5606A322
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACB5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ciRyHsSA
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dBvzo1GLiuB4frEIwlpnfzjLv0E+EHrNb0gxf/AgnbU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797287032; v=1; x=1797891832;
 b=ciRyHsSAdt2By02SHMg+jpBadxBqG/e1d61q9l2HEYz6Yt4NzXUGTiJk/FpPg6iv72g45Ir6
 VTSzxiqRrQ8XnsonFFVyfZ3jPdaykhujQJYCfGgBjKYc3mCiQmdM0Ji5DE7XNtPw6CyhgLKdqfY
 uvL5JYUlC29vYIoSEZe4iJAA=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec7be5997df3ed8d;
	Mon, 14 Dec 2026 22:23:51 +0000
X-Mizu-Trace-ID: ec7be5997df3ed8d
X-Migadu-Flow: FLOW_OUT
Message-ID: <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
Date: Mon, 14 Dec 2026 14:23:49 -0800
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
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all maps
 are created
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
 <sashiko-outbox-269497@kernel.org>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-269497@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
>    populated
> --
>
> commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
> libbpf: Set map-in-map slots after all maps are created
>
> This commit moves init_map_in_map_slots() out of the main map-creation
> loop in bpf_object__create_maps() into a second pass so that outer maps
> can reference inner maps that appear later in .maps.
>
>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>> index 11768129e5dbf..c8739b8013280 100644
>> --- a/tools/lib/bpf/libbpf.c
>> +++ b/tools/lib/bpf/libbpf.c
>> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>>   					relocate_arena_ptrs(obj, map);
>>   				}
>>   			}
>> -			if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
>> -				err = init_map_in_map_slots(obj, map);
>> -				if (err < 0)
>> -					goto err_out;
>> -			}
>>   		}
>>   
>>   		if (map->pin_path && !map->pinned) {
>> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>>   		}
>>   	}
>>   
>> +	/*
>> +	 * An inner map can come after its outer map in .maps, so set the
>> +	 * slots only once every map has been created.
>> +	 */
>> +	for (i = 0; i < obj->nr_maps; i++) {
>> +		map = &obj->maps[i];
>> +		if (!map->autocreate || map->reused || !map->init_slots_sz ||
>> +		    map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
>> +			continue;
>> +		err = init_map_in_map_slots(obj, map);
>> +		if (err < 0) {
>> +			i = obj->nr_maps;
>> +			goto err_out;
>> +		}
>> +	}
> [Severity: Medium]
> Can this publish an unpopulated outer map to bpffs before its inner-map
> slots are initialized?
>
> Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), so
> a pinned outer map was only visible in bpffs once its static slots were
> set.  Moving slot initialization to the second loop lets pass 1 pin the
> empty outer map while remaining maps are still being created.
>
> Loader 1                          Loader 2
> bpf_object__create_maps()
>    bpf_object__create_map()
>    bpf_map__pin()
>                                    bpf_object__create_maps()
>                                      bpf_object__reuse_map()
>                                        map->reused = true
>                                      /* skips pass 2: map->reused */
>                                      <-- uses empty outer map
>    init_map_in_map_slots()
>
> A concurrent loader that opens the pinned map marks map->reused = true
> and skips the second pass, running its programs against an empty outer
> map.  If the first loader then fails and unpins the path, the reused
> map stays permanently unpopulated for the concurrent loader.
>
> Deferring auto-pinning (and its retry/reuse path) for outer maps with
> pending init_slots until after init_map_in_map_slots() succeeds would
> preserve the previous ordering.

This is valid and it seems this was also posted as part of a different 
series. This can be dropped if need, although the improvements with 
BPF_GCC are worth including from here.

Thx,
-Vineet
