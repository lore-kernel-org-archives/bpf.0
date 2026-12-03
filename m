Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282481;
	b=SMKyFB+/XXcNWo889XsOhjz2YiRG5R2v8zl+wiFKjOlp72VxwYz8CVSpqz18HxLM+AA2
	 HnDh/LWwDkjkmFlKI6Y+j6iTYcW3/IlijoZqpzBiCYesGiCQy5Xu2v8Yvs+XwVXXx6Zp9
	 rQR52LuBYPx0G+qQcQg8zjNdRwM0xRk1izcUIejYbI/0cWtxhFBkP5t2hCDA1qAzPrkE2
	 Uq2yJXPU5Xxsv6DJQEkSCFD7JaZ4UoQKTWlD9EJeSRRqU/A0gHYtfn48+O09UEZKWmfkt
	 bFieZheqDTNszx+pVB6bmMNCs+bUtlHzd63Fix1OG6nWKZygfL8HimAg0zfmVnOtKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282481;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tDfit79IhHXZd/+6/48UQHpzIYHk3qm2qegSKCVq82w=;
	b=Wh/LHeZVlg6/eVhI/KpgJ+nw7nEYTs9sqZZmkPY48peWWBxhnWrE1jVy19QaBOCPd+Vb
	 +Nax6aBcM+UJ102iP6Kzc+B2F3U7Hr56q1pzzVklVlPoVRoKjyOg9YCkEtyYii8CUQO6d
	 BebvdDiINMXyyhTSd73KhSG+O6/1lRqcYfS8jhZXKQPFwpnOgDxHzzIYf6KbpPQUkJgR4
	 6PGqaG2P6Cst0NTszm3I3c83fXZdpRZjAambWzaejntIEKQQ6pgyJfhQ0uYlKYD0Xwd4e
	 hWfVoOdE91jDXWqk0kiiZqekgV8Q7KCEn+/MLjFpv3ClrTVIvzQSyqLwUOdASnT+qVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAE2606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 07:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jg5dN5sNCz1rqXl
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 15:20:56 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 26F2640561
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 15:21:14 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgBnvdJpGBFrDDKqGg--.21490S2;
	Thu, 03 Dec 2026 15:21:14 +0800 (CST)
Message-ID: <8f550b03-b8d6-4e0a-b9f4-d8b497373f8c@huaweicloud.com>
Date: Thu, 3 Dec 2026 15:21:13 +0800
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
Subject: Re: [PATCH bpf-next 2/3] bpf: Change dirty tracking from packs to
 chunks
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796223449.git.xukuohai@huawei.com>
 <f827fa79d579e2eec234a0ae031ba917f8539f69.1796223449.git.xukuohai@huawei.com>
 <sashiko-outbox-246162@kernel.org>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <sashiko-outbox-246162@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnvdJpGBFrDDKqGg--.21490S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuryDurW7Cr4DXw1rCw4kWFg_yoW5AFWDpF
	s0kw4UCa18tasIkrn3W3yUWrWIqws3JF4UuF15Ga40vF1a9ryUKrykKFWFq3Wj9r1ayw4F
	krWDWr9FvayUGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgvb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUrNtxDUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/2/2026 11:55 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: stale dirty_map read when !arch_flush_needed in
>    bpf_prog_pack_alloc()
> --
> 
> commit 811051fe76077420fa826110b71c4df5c0c494fd
> Author: Xu Kuohai <xukuohai@huawei.com>
> 
> bpf: Change dirty tracking from packs to chunks
> 
> This commit switches predictor dirty tracking in the BPF prog pack
> allocator from per-pack to per-chunk using a dirty_map bitmap on each
> pack.
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index 63bc7e7b95409..920c8cdaf2679 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> 
> [ ... ]
> 
>> @@ -1304,16 +1345,23 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>   		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
>>   			goto found_free_area;
>>   		/*
>> -		 * cBPF reuse of a dirty pack triggers a flush, so prefer a
>> -		 * clean pack for cBPF. eBPF never flushes, so steer it to a
>> -		 * dirty pack and keep clean packs free for cBPF.
>> +		 * cBPF reuse of a dirty chunk triggers a flush, so prefer
>> +		 * clean chunks for cBPF. eBPF never flushes, so steer it to
>> +		 * dirty chunks and keep clean chunks free for cBPF.
>>   		 */
>> -		if (was_classic ^ pack->arch_flush_needed)
>> +		dirty_pos = find_next_bit(pack->dirty_map, pos + nbits, pos);
>> +		if (was_classic ^ (dirty_pos < pos + nbits))
>>   			goto found_free_area;
>> +
>>   		if (!fallback_pack) {
>>   			fallback_pack = pack;
>>   			fallback_pos = pos;
>>   		}
>> +
>> +		/* Find clean chunks for cBPF or dirty chunks for eBPF */
>> +		pos = bpf_pack_find_area(pack, dirty_pos, nbits, was_classic);
>> +		if (pos < BPF_PROG_CHUNK_COUNT)
>> +			goto found_free_area;
>>   	}
> 
> [Severity: Medium]
> Does consulting pack->dirty_map here without checking
> pack->arch_flush_needed misclassify clean packs that still hold stale
> dirty bits?
> 
> When a flush runs, it sets p->arch_flush_needed = false across pack_list
> without clearing p->dirty_map, deferring bitmap_zero() until the next
> bpf_prog_pack_free() on each pack.  Until a free happens in that pack,
> pack->dirty_map retains stale 1 bits (including all bits set to 1 from
> alloc_new_pack()).
> 
> If an earlier pack in pack_list has only dirty free chunks and becomes
> fallback_pack, while a later pack has arch_flush_needed == false with
> stale bits in dirty_map, a cBPF allocation treats the clean pack as
> dirty, skips it, falls back to the dirty fallback_pack, and triggers an
> unnecessary bpf_arch_pred_flush().  For eBPF, the stale bits make the
> clean pack look dirty, steering eBPF allocations into clean packs instead
> of saving them for cBPF.

That is true.

> Checking pack->arch_flush_needed before
> inspecting pack->dirty_map (treating all chunks in the pack as clean when
> !pack->arch_flush_needed) would avoid acting on the stale bitmap.
>

Makes sense. I will add this check in the next version.

