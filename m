Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460273;
	b=yimlOzIiT92e8z7iPBv/CPs1nXUkJvI0x8RF8lFxPAPBqgZpl6JEA3AAUo+Dj2NEuZDB
	 P20Fk6J+rWTxmkySmfB2uGO8o1AKrKlM3oKOdVA0vVZhxRz6mCOpCSdcJXN7BT+8sR+ZF
	 P2c/fT/kqQdPcMCKo3rDJnEOKN1iRJsNvc/1pmV5ew93cgES5dSf3o3K2AB4/h/5aF6bz
	 GQvJEs0tJNOLe4gxewUqI6Mkh7QYSIAA/RQEsaO5HrQAJg1Nl40Uz7EXvdJuYj7hVk44v
	 3Wpn+6jsXkbxPqOhz6X9GSB8tJilwWyl3ohxCYM2BJZtn2UFhViPHMy4YYinpGso2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460273;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4L8AZkQ55M+v8I2cybr7fE8AyTdr+aq+SdXvmWuojcY=;
	b=YzbhJ/ABuFd6qNtMoIaFvJBnZWpMqSd/ro0l7XXsYHx9IVXLC6vzZVni2+qlGSadj4ma
	 JTj5K/FDj1K2MEws9pT0cxzBXVmspFNIGpjvcWfIci03uWhVeQtNDD37FfxW+r+5sbixK
	 OTidHIcx7wgtg7YTw6I1PLL7FGJoD3TYvZoijPZ5VhiPOp1f8QHh2vtwAcJW6CkVP2beh
	 W5dFZCkpTwgDweUp3+aWONrBhfQ8Mjc7kxTLrgSPMkCNwa6nteTsN6rfbHr7zxuZBm4Lj
	 seznjARfBuEM3NRpFBA4QP8RGSLAdUNOZ8EgpmRyTaN7DlNk4U0Cg5vN0YbbpKUkj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N9uVptwT;
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EFF606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N9uVptwT
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0rwv7Rgy8KJuweDTWoHz8SfNMKNb6jsWOMni+dBQu+w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460270; v=1; x=1798065070;
 b=N9uVptwTjyZhRpv5D9SeZysQlEtyOYsLe5ZqTduba8UfXT1A6c76nzi+MvVMp/PN/dNkZWrN
 Vg/w56/vMBTuXP2UzvC6fuEXRthBlQFYZwEFdJOk0PyIRsd/zHrcsY5sF56TqMDZmOUTBFGdtjC
 S0pZLpWd+zjI6l8yR9ynY/Go=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fa3c973b1f31358b;
	Wed, 16 Dec 2026 22:31:10 +0000
X-Mizu-Trace-ID: fa3c973b1f31358b
X-Migadu-Flow: FLOW_OUT
Message-ID: <397ab3c7-33f0-4331-a21d-66eeded43b69@linux.dev>
Date: Wed, 16 Dec 2026 14:31:08 -0800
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
Cc: bpf@vger.kernel.org
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
 <CAOu3gNgWXsAj9+DdYLK4JBxX2Sfr+Y1h8-oeVKnePYNqucLTOw@mail.gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <CAOu3gNgWXsAj9+DdYLK4JBxX2Sfr+Y1h8-oeVKnePYNqucLTOw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/26 7:58 AM, Andrey Grodzovsky wrote:
> On Mon, Dec 14, 2026 at 4:28 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> bpf_object__create_maps() sets the slots of an outer map right after
>> creating it. If the inner map comes later in .maps, it does not exist
>> yet. Its fd is still the placeholder from open time, and the kernel
>> rejects it:
>>
>>    libbpf: map 'map_of_maps': failed to initialize slot [0] to map 'inner_map' fd=51: -EINVAL
>>
>> Clang puts an inner map ahead of the outer map that refers to it. GCC
>> does not: in linked_list.bpf.o it puts map_of_maps first. The BPF static
>> linker gives the same order when the outer map is in an earlier object
>> than its inner map.
>>
>> Set the slots in a second pass, once every map exists. The light
>> skeleton records populate_outer_map at the same point, so it follows.
>>
>> In test_progs-bpf_gcc this fixes 11 tests and 156 sub-tests, 115 of
>> them in linked_list. None regress:
>>
>>    before: Summary: 829/8114 PASSED, 812 SKIPPED, 70/283 FAILED
>>    after:  Summary: 840/8270 PASSED, 812 SKIPPED, 59/127 FAILED
>>
>> Verdict changes, before -> after (sub-tests as fixed/total):
>>
>>    btf_map_in_map                         FAIL -> OK
>>    fd_htab_lookup                         FAIL -> OK
>>    inner_array_lookup                     FAIL -> OK
>>    map_btf                                FAIL -> OK
>>    map_in_map                             FAIL -> OK
>>    map_uninit_mem_exposure                FAIL -> OK
>>    ringbuf_multi                          FAIL -> OK
>>    syscall                                FAIL -> OK
>>    test_lsm                               FAIL -> OK
>>    timer_mim                              FAIL -> OK
>>    verifier_map_lookup_refine             FAIL -> OK
>>
>>    linked_list/*                 115/133  FAIL -> OK
>>    spin_lock/*                     24/28  FAIL -> OK
>>    map_in_map/*                      4/6  FAIL -> OK
>>    map_kptr/*                       4/26  FAIL -> OK
>>    verifier_map_lookup_refine/*      3/3  FAIL -> OK
>>    btf_map_in_map/*                  2/2  FAIL -> OK
>>    syscall/*                         2/2  FAIL -> OK
>>    map_btf/*                         1/2  FAIL -> OK
>>    test_lsm/*                        1/2  FAIL -> OK
>>
>> linked_list, spin_lock and map_kptr still have 3, 4 and 1 failing
>> sub-tests, none with a slot error.
>>
>> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
>> ---
>>   tools/lib/bpf/libbpf.c | 21 ++++++++++++++++-----
>>   1 file changed, 16 insertions(+), 5 deletions(-)
>>
>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>> index 11768129e5db..c8739b801328 100644
>> --- a/tools/lib/bpf/libbpf.c
>> +++ b/tools/lib/bpf/libbpf.c
>> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>>                                          relocate_arena_ptrs(obj, map);
>>                                  }
>>                          }
>> -                       if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
>> -                               err = init_map_in_map_slots(obj, map);
>> -                               if (err < 0)
>> -                                       goto err_out;
>> -                       }
>>                  }
>>
>>                  if (map->pin_path && !map->pinned) {
>> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>>                  }
>>          }
>>
>> +       /*
>> +        * An inner map can come after its outer map in .maps, so set the
>> +        * slots only once every map has been created.
>> +        */
>> +       for (i = 0; i < obj->nr_maps; i++) {
>> +               map = &obj->maps[i];
>> +               if (!map->autocreate || map->reused || !map->init_slots_sz ||
>> +                   map->def.type == BPF_MAP_TYPE_PROG_ARRAY)
>> +                       continue;
>> +               err = init_map_in_map_slots(obj, map);
> This is an existing issue in the base code, but did you consider
> adding the map->autocreate check inside init_map_in_map_slots for each
> target map as well?
> If the target map happens to be disabled, you will hit the same issue
> where the FD is still a placeholder, leading to a kernel error.
> Providing a clear validation error on the spot seems like it would be
> more helpful.

Good point. v2 adds it as a patch of its own [1], with your 
Suggested-by. Instead of

   libbpf: map 'outer_map': failed to initialize slot [0] to map 'map2' 
fd=8: -EINVAL

it now says

   libbpf: map 'outer_map': slot [0] map 'map2' is not created

A map set up with bpf_map__reuse_fd() is still allowed, as it has a real fd.

Thx,
-Vineet
