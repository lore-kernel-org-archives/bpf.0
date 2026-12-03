Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295957;
	b=g5fzojnjXqmluegCt/pNAYuN9A5VKLZHJG+x8McQkECQtvftvjKGW/iGW2FQfnELu5N/
	 1H4RB9NKZCiY1JKaPXoJZZmVRiKuziavKdjCTuwdztPHFU5DyI3Vei5wonJ74+j3SJ6M0
	 +rS/ZWZ0aDX1vJTQqw6nsjfcTOfDtBD8w+ERN7z+ej9DN6QO1iDkeLovwxV6/sjwyxnmI
	 V069V1udFx66eFakB0MViQ2Grt5WD+e48PYI6Cx5Pf1uhHKhN4AcuDHKFk9GgLsq1CxQw
	 ZwKYUsjklqr4RaCVmHj3CUM3C9isfMcoMZL++pZuDirg2roAA+UX1Uibvyqq26KK/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295957;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=juZddpVVFoFtcOzJAalMKTai3ZvN+JcVaF0LxaA9aKU=;
	b=sNJBaleY3FeFf/jKUxMSNKGyicokxI+SlPg4iYYaIxezJ2f79mxUNDGRsZ2b9VgZ9LRf
	 XeDKxJkwfUibWvbVa7EWpezFCeMiMI1DsoXrn4x6GUPZ2y8tUTWuB6faJ4bpgIanMVICM
	 uYL7slBxUECVqeefSwk6Hclo4dcGzkiree36CElKDqhXuf4hQPDmKV8cI3g5j+vDWdZru
	 VN9szopEX794qeawo3KAmqkaa9Z/Uyx+r9v1/zzSSY67bLQM8UYbcFEwJ1QvAG5kZ4mQi
	 LS7m/ixmaBDg5ZG797OAP2agkmww+P7ANwNqzfTTKhdYfFtph7lPCDZit2SXIEr2sMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8818E606A322;
	Thu,  3 Dec 2026 11:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8818E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jgBcZ2C6Nz1rqcG;
	Thu,  3 Dec 2026 19:05:34 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id DDEB140573;
	Thu,  3 Dec 2026 19:05:51 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3j9QOTRFr35e+Gg--.44631S2;
	Thu, 03 Dec 2026 19:05:51 +0800 (CST)
Message-ID: <50efdda3-ba47-473d-9477-51c71e6800d3@huaweicloud.com>
Date: Thu, 3 Dec 2026 19:05:50 +0800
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
Subject: Re: [PATCH bpf-next 3/3] bpf: Move branch predictor flush out of
 pack_mutex
Content-Language: en-US
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>
References: <cover.1796223449.git.xukuohai@huawei.com>
 <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
 <DNASAX68PUUX.3L29FR0XD30E4@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <DNASAX68PUUX.3L29FR0XD30E4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgA3j9QOTRFr35e+Gg--.44631S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuw43tw4UWF45AFyDJrWfGrg_yoWxKw4xpF
	s8Ka1UC3y2qa13Gr13XayDWF4Iqanaga1DXFyft3WrZ3W3Xrs0gry0gFWrtr1Yk345Jay8
	Cr4Ykr9FqayDWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AK
	xVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
	0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFyl
	IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
	AFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UAwI
	DUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/3/2026 11:40 AM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 07:13 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
>> With the flush moved out, packs can become dirty while it runs unlocked.
>> A flush therefore cannot blindly clear dirty flags. Instead, track a
>> global dirty and flush generation pair:
> 
>> -		if (!pack->arch_flush_needed) {
>> +		if (!bpf_prog_pack_is_dirty(pack)) {
>>   			/* Clean the stale dirty_map if the pack is clean */
>>   			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
> 
> This is quite heavy and it takes back what patch 2 gains.
> One free during the flush keeps the whole dirty_map of the pack.
> Say pack_flush_seq is 4:
> 
>    cBPF alloc                     free in the same pack
>    count = pack->dirty_seq = 5
>    seq = pack_dirty_seq = 5
>    IBPB on all CPUs               is_dirty: 5 > 4, no bitmap_zero()
>                                   pack->dirty_seq = 6
>    pack_flush_seq = 5
>                                   is_dirty: 6 > 5, no bitmap_zero()
>                                   pack->dirty_seq = 7
>    next alloc, no clean area
>    count = 7, IBPB again
> 
> The wait for IPIs is preemptible, so the window can be long.
> 
> can we set dirty bits in alloc and clear them before IBPB ?
> cBPF allocs hold pack_flush_mutex, so they see clean bits only after IBPB.
> Frees and eBPF allocs don't wait for it.
> No need for generations, barriers, bpf_pack_find_area(), fallback_pack.
> A small cBPF alloc has to wait for a flush in flight though.
> eBPF is back to first fit, as before commit b72e29e0f7ee.
> 
> Against bpf-next, in place of patches 2 and 3. core.c builds, not booted:
> 
> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 3653a2e..27cf96c 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -1186,7 +1186,8 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
>   struct bpf_prog_pack {
>   	struct list_head list;
>   	void *ptr;
> -	bool arch_flush_needed;
> +	/* chunks that were in use since the last predictor flush */
> +	unsigned long *dirty_map;
>   	unsigned long bitmap[];
>   };
>   
> @@ -1209,6 +1210,12 @@ DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
>   static DEFINE_MUTEX(pack_mutex);
>   static LIST_HEAD(pack_list);
>   
> +/*
> + * Held by the readers of dirty_map. The map is cleaned before the flush,
> + * so they have to wait until the flush is done. Nests outside of pack_mutex.
> + */
> +static DEFINE_MUTEX(pack_flush_mutex);
> +
>   /* PMD_SIZE is not available in some special config, e.g. ARCH=arm with
>    * CONFIG_MMU=n. Use PAGE_SIZE in these cases.
>    */
> @@ -1235,16 +1242,16 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
>   	struct bpf_prog_pack *pack;
>   	int err;
>   
> -	pack = kzalloc_flex(*pack, bitmap, BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
> +	pack = kzalloc_flex(*pack, bitmap, 2 * BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
>   	if (!pack)
>   		return NULL;
> +	pack->dirty_map = pack->bitmap + BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT);
>   	pack->ptr = bpf_jit_alloc_exec(BPF_PROG_PACK_SIZE);
>   	if (!pack->ptr)
>   		goto out;
>   	bitmap_zero(pack->bitmap, BPF_PROG_PACK_SIZE / BPF_PROG_CHUNK_SIZE);
> +	bitmap_fill(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
>   
> -	if (static_branch_unlikely(&bpf_pred_flush_enabled))
> -		pack->arch_flush_needed = true;
>   	if (!bpf_jit_mem_is_rox()) {
>   		bpf_fill_ill_insns(pack->ptr, BPF_PROG_PACK_SIZE);
>   		set_vm_flush_reset_perms(pack->ptr);
> @@ -1264,11 +1271,16 @@ out:
>   
>   void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
>   {
> +	/* Flush only for cBPF as it may contain a crafted gadget */
> +	bool need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
>   	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
> -	struct bpf_prog_pack *pack, *fallback_pack = NULL;
> -	unsigned long pos, fallback_pos = 0;
> +	struct bpf_prog_pack *pack, *p;
> +	bool flush = false;
> +	unsigned long pos;
>   	void *ptr = NULL;
>   
> +	if (need_clean)
> +		mutex_lock(&pack_flush_mutex);
>   	mutex_lock(&pack_mutex);
>   	if (size > BPF_PROG_PACK_SIZE) {
>   		/*
> @@ -1277,7 +1289,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>   		 * safe because cBPF programs (the unprivileged attack surface)
>   		 * are bounded well below a pack size.
>   		 */
> -		if (was_classic && static_branch_unlikely(&bpf_pred_flush_enabled))
> +		if (need_clean)
>   			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
>   		size = round_up(size, PAGE_SIZE);
>   		ptr = bpf_jit_alloc_exec(size);
> @@ -1295,32 +1307,20 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>   		}
>   		goto out;
>   	}
> +	if (need_clean) {
> +		list_for_each_entry(pack, &pack_list, list) {
> +			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT,
> +							 0, nbits, 0);
> +			if (pos < BPF_PROG_CHUNK_COUNT)
> +				goto found_clean_area;
> +		}
> +	}
> +
>   	list_for_each_entry(pack, &pack_list, list) {
>   		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
>   						 nbits, 0);
> -		if (pos >= BPF_PROG_CHUNK_COUNT)
> -			continue;
> -		/* Flush not enabled, use any pack */
> -		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
> +		if (pos < BPF_PROG_CHUNK_COUNT)
>   			goto found_free_area;
> -		/*
> -		 * cBPF reuse of a dirty pack triggers a flush, so prefer a
> -		 * clean pack for cBPF. eBPF never flushes, so steer it to a
> -		 * dirty pack and keep clean packs free for cBPF.
> -		 */
> -		if (was_classic ^ pack->arch_flush_needed)
> -			goto found_free_area;
> -		if (!fallback_pack) {
> -			fallback_pack = pack;
> -			fallback_pos = pos;
> -		}
> -	}
> -
> -	/* No preferred pack found */
> -	if (fallback_pack) {
> -		pack = fallback_pack;
> -		pos = fallback_pos;
> -		goto found_free_area;
>   	}
>   
>   	pack = alloc_new_pack(bpf_fill_ill_insns);
> @@ -1330,21 +1330,23 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>   	pos = 0;
>   
>   found_free_area:
> -	/* Flush only for cBPF as it may contain a crafted gadget */
> -	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
> -	    pack->arch_flush_needed &&
> -	    was_classic) {
> -		struct bpf_prog_pack *p;
> -
> -		static_call_cond(bpf_arch_pred_flush)();
> +	if (need_clean) {
> +		/* The flush below covers all chunks that are free now */
>   		list_for_each_entry(p, &pack_list, list)
> -			p->arch_flush_needed = false;
> +			bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT);
> +		flush = true;
>   	}
> +found_clean_area:
> +	bitmap_set(pack->dirty_map, pos, nbits);
>   	bitmap_set(pack->bitmap, pos, nbits);
>   	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
>   
>   out:
>   	mutex_unlock(&pack_mutex);
> +	if (flush)
> +		static_call_cond(bpf_arch_pred_flush)();
> +	if (need_clean)
> +		mutex_unlock(&pack_flush_mutex);
>   	return ptr;
>   }
>   
> @@ -1378,8 +1380,6 @@ void bpf_prog_pack_free(void *ptr, u32 size)
>   
>   	bitmap_clear(pack->bitmap, pos, nbits);
>   
> -	if (static_branch_unlikely(&bpf_pred_flush_enabled))
> -		pack->arch_flush_needed = true;
>   	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
>   				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
>   		list_del(&pack->list);
> 

Great idea, this is very clean and elegant, thanks for the suggestion!
I'll switch to it in v2.

> pw-bot: cr

