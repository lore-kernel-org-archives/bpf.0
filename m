Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460195;
	b=VNL0hTALbb3RWmcbwqGSvFvCWaUBW1YNTLAxNu/FO4p4raEDQ8rIkiFyn27cWiIupL/s
	 3hNtN/PDEiqgw6xrsuszAohMCiVNwS3Q5T9SK3SsJMW1YerTsfK2arM6ugICzRiuiYbuq
	 pcUP8mNuywlNEfCm8ROLuV3ACTRtOUXfuNtkdgIWuPqWPQx5JyeOoIs6YDe9dorIsW7pz
	 GEOQJ57bbW/sW0kDwMXFM9IIl4EKj+Z8bhFL4atRj1RTqdNBddfGqhyLDl0qMLl7tIxcI
	 hb8nrvzlJw7bbyHGpU09cjsgibn35EgcWsQh9DG5WEYdVt0KpCndoatpjzzk9fVl4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6xx06sKExy307UDqjJu0+CHE+e73QX3XNrcN0TXXzcU=;
	b=rtG5TEIPQtVqZ69cfnRh6ssrWlwRLTjRUNfSEf9eKJzOuVGRJIWYi7/jdZnzjh6EfGtD
	 cp6EKKqWACdpEJjco5Ar2hrjRnQ+mJwzWBVzUm/Ib5Lw40j1fFwZLOGU9wasFr99JEBfo
	 Q/Idt6Lxg2Q43ihKKJKFgO0Kupi8i4rdtgynAqwvA0ExIu5KD3C0XGm52upmVOjHlK1Fr
	 F8kHDil8M5yA0T78Wm7gDoak7qrwbhiB4QoF8j4jXK70I8DdbT5eVEWZwFwcdHqQtqA7C
	 YX6U2T35pML+bcPwitrCjCKLdgqT9nI/8cotjiTsyti/YHlw5CJKkeoL0UoxEV5yBcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUNR46zo;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F3D606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TUNR46zo
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hlLLaZY32RK+ylujKYDf0rvr3fGWhU4AQtmq37GltOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460192; v=1; x=1798064992;
 b=TUNR46zoBiaOw8T/hldKZBfN8UebVp4oJqvhS+GESiW+6peZ6/PTqIvdTHSwutEbEtYAN/hA
 096jR0nmwq5JGwW1+XPms0u5kYm0DY3JkSNRfDLTTnciGaA4J6n/4+2Ln4SzohjfIOHPstbdwe7
 IvA5xgE7bGmLwGxDTzqlUlb0=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cc1f8c4b992033ba;
	Wed, 16 Dec 2026 22:29:51 +0000
X-Mizu-Trace-ID: cc1f8c4b992033ba
X-Migadu-Flow: FLOW_OUT
Message-ID: <d260b233-aae9-4fb2-b13f-4f9f8f142496@linux.dev>
Date: Wed, 16 Dec 2026 14:29:49 -0800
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
To: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Cc: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
 <sashiko-outbox-269497@kernel.org>
 <06c1f667-7dea-421c-b743-69c30fa2b547@linux.dev>
 <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <CAOu3gNii6Q3ccLLO7RdJcR3NZ6mA5kkZczTPf+ZdTFr4CVBvQQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Andrey,

On 12/15/26 7:41 AM, Andrey Grodzovsky wrote:
> On Mon, Dec 14, 2026 at 5:24 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> On 12/14/26 1:38 PM, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] libbpf: outer map auto-pinned before map-in-map slots are
>>>     populated
>>> --
>>>
>>> commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
>>> Author: Vineet Gupta <vineet.gupta@linux.dev>
>>>
>>> libbpf: Set map-in-map slots after all maps are created
>>>
>>> This commit moves init_map_in_map_slots() out of the main map-creation
>>> loop in bpf_object__create_maps() into a second pass so that outer maps
>>> can reference inner maps that appear later in .maps.
>>>
>>>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>>>> index 11768129e5dbf..c8739b8013280 100644
>>>> --- a/tools/lib/bpf/libbpf.c
>>>> +++ b/tools/lib/bpf/libbpf.c
>>>> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>>>>                                       relocate_arena_ptrs(obj, map);
>>>>                               }
>>>>                       }
>>>> -                    if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
>>>> -                            err = init_map_in_map_slots(obj, map);
>>>> -                            if (err < 0)
>>>> -                                    goto err_out;
>>>> -                    }
>>>>               }
>>>>
>>>>               if (map->pin_path && !map->pinned) {
>>>> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>>>>               }
>>>>       }
>>>>
>>>> +    /*
>>>> +     * An inner map can come after its outer map in .maps, so set the
>>>> +     * slots only once every map has been created.
>>>> +     */
>>>> +    for (i = 0; i < obj->nr_maps; i++) {
>>>> +            map = &obj->maps[i];
>>>> +            if (!map->autocreate || map->reused || !map->init_slots_sz ||
>>>> +                map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
>>>> +                    continue;
>>>> +            err = init_map_in_map_slots(obj, map);
>>>> +            if (err < 0) {
>>>> +                    i = obj->nr_maps;
>>>> +                    goto err_out;
>>>> +            }
>>>> +    }
>>> [Severity: Medium]
>>> Can this publish an unpopulated outer map to bpffs before its inner-map
>>> slots are initialized?
>>>
>>> Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), so
>>> a pinned outer map was only visible in bpffs once its static slots were
>>> set.  Moving slot initialization to the second loop lets pass 1 pin the
>>> empty outer map while remaining maps are still being created.
>>>
>>> Loader 1                          Loader 2
>>> bpf_object__create_maps()
>>>     bpf_object__create_map()
>>>     bpf_map__pin()
>>>                                     bpf_object__create_maps()
>>>                                       bpf_object__reuse_map()
>>>                                         map->reused = true
>>>                                       /* skips pass 2: map->reused */
>>>                                       <-- uses empty outer map
>>>     init_map_in_map_slots()
>>>
>>> A concurrent loader that opens the pinned map marks map->reused = true
>>> and skips the second pass, running its programs against an empty outer
>>> map.  If the first loader then fails and unpins the path, the reused
>>> map stays permanently unpopulated for the concurrent loader.
>>>
>>> Deferring auto-pinning (and its retry/reuse path) for outer maps with
>>> pending init_slots until after init_map_in_map_slots() succeeds would
>>> preserve the previous ordering.
>> This is valid and it seems this was also posted as part of a different
>> series. This can be dropped if need, although the improvements with
>> BPF_GCC are worth including from here.
> Hi Vineet,
>
> Yes, I've already posted a very similar fix as part of my manual maps
> loading work [1].

Sorry I missed those.

> Since I'm going on vacation for  3 weeks in a few
> days, there's no point in waiting on my series. It makes sense for you
> to proceed with reviews on your version, and I will rebase my work on
> top and drop my patch once yours is accepted.

Thanks for the feedback. I'll address them in v2 and post.
Enjoy the vacation.

Thx,
-Vineet
