Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645575;
	b=j2RVmfid+NZLeALi4M0npVvt4Mi400eoJrBq/FupE2V58nhoK1+KOsHSNvfYwBexuf9U
	 SzCRtCVYWncGJ6He9A7KzA/2zLQLvGczZQToYpJMFMWQhHmskx/HVbmZu3mLdB5Vs4aQ2
	 A833CAbrOoYtqDtU7TBUCqIpGNnsz1usiaZkIRBpjr4iEv+hBt/m4ANccqRgr6/xN5Gmy
	 S24HMiZnKRnlOyogoE0Nwl4dCYuk3SI8wgu9twQhl+yQ4Ni6sDQRYu/zRG5mxohQ0tbIg
	 2aze+lexq3fJbujjHLy1TMzGAIDni6K2imRESVNN205Viw6nM81hhryPZBO8FIrwYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645575;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2v+D5hCa3OR8snjDflyJtfcO9d/5KyIErS+UdANAWus=;
	b=ctjeqBQRzEJuJzRQWiBDKqTufIYPoxwMbCdGExzD63YC7VS1GnQenegGhjhmH6Q/bXmI
	 IuBCrbx5sVsRihV5TlXWoAV74F8Em/eX1dA8N1EGklUU1lRuMHL4jCjKRO4zt1VNfS92r
	 VF+Dv2fMXNk2rKwOMaLz1w7uzEp4YoEjdJIDh6oee7k9mG6bznE2gr7vlc/sVUckFpzGX
	 cTSHBv2QAYjZ4JekprqgslSYwTUG0JXjjQJG3kmBloIbTsk3ved6VvQiK4CBNsfXu2Ryn
	 g4IZMiMnuO+81oO4bGHnphDhsWGrIMyppLBeR6jt5ZMyUfEqB5ilNNz9pS46vA8C0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8B6606A31D;
	Mon,  7 Dec 2026 12:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jjgvk0NdCz1yvv;
	Mon,  7 Dec 2026 20:12:18 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.75])
	by mail.maildlp.com (Postfix) with ESMTP id 41EF84056B;
	Mon,  7 Dec 2026 20:12:43 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP2 (Coremail) with UTF8SMTPA id Syh0CgCnT9S5ohZriEmZAA--.59337S2;
	Mon, 07 Dec 2026 20:12:43 +0800 (CST)
Message-ID: <7ba29932-3dc4-4966-bd90-9466479d1330@huaweicloud.com>
Date: Mon, 7 Dec 2026 20:12:41 +0800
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
Subject: Re: [PATCH bpf-next 0/6] bpf, arm64: Reduce instruction sync IPIs
Content-Language: en-US
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Puranjay Mohan <puranjay@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
References: <cover.1796545068.git.xukuohai@huawei.com>
 <DNE8U59ZT843.1UKB50FHOLDBK@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <DNE8U59ZT843.1UKB50FHOLDBK@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:Syh0CgCnT9S5ohZriEmZAA--.59337S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JFWfWF15ZFy8WryxuFWxWFg_yoW3uF43pF
	n0vFyfCF4UXr4UAF97JF4jqF13CwsIgry7Gr9xCa48Ca4UZrnrKFs3KF10vFWrC34jkrWF
	vrWqvFZxXF1UJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_
	WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	UAwIDUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/7/2026 1:16 PM, Alexei Starovoitov wrote:
> On Sun, Dec 06, 2026 at 01:23 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
>> On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
>> program with multiple subprograms can trigger this synchronization
>> once for every subprogram during loading.
> 
> There is not a single number in the series.
> Pls add the load time of a prog with many subprogs.
> For the free path pls run the test from the log of commit 3c61cdf2d32c.
>

OK, I'll get benchmark numbers.

>> So defer instruction sync until all JIT images have been created and
>> the program is ready to execute. Apply the same approach to trampoline
>> creation so struct_ops can sync multiple trampolines with one IPI
>> broadcast.
> 
> I like the idea, but two versions of every helper is kinda heavy.
> 
> can we drop bpf_arch_text_copy_nosync() and let bpf_arch_text_copy()
> on arm64 skip the IPI ?
> After the series only bpf_dispatcher_update() calls the sync version.
> arm64 has no arch_prepare_bpf_dispatcher() and never gets to the copy.
> Nothing calls aarch64_insn_set() after patch 6 either.
> Only aarch64_insn_copy() has a user that needs the IPI:
> module_write_place().
> 
> Patch 2 adds the sync right after arch_protect_bpf_trampoline() in all
> three callers. On arm64 that hook is 'return 0'. The IPI can go there.
> 
> IPI broadcasts on arm64:
> 
>                                  today   series  diff below
>    ----------------------------  ------  ------  ----------------
>    load a prog with N subprogs   N       1       1
>    free it                       N       0       0
>    update of a trampoline        1       1       1
>    struct_ops map with M progs   M       1       1 per image page
> 
> A struct_ops map has 8 image pages at most.
> 
> Then no need for 'bool sync', __aarch64_insn_copy(),
> __aarch64_insn_set(), the weak fallback, patch 2,
> most of patches 4 and 5.
> 
> The generic part compiles on x86-64. The arm64 part is not compiled:
> 
> diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
> index 587bdb9..33d4ebe 100644
> --- a/arch/arm64/include/asm/text-patching.h
> +++ b/arch/arm64/include/asm/text-patching.h
> @@ -8,8 +8,9 @@ int aarch64_insn_read(void *addr, u32 *insnp);
>   int aarch64_insn_write(void *addr, u32 insn);
> 
>   int aarch64_insn_write_literal_u64(void *addr, u64 val);
> -void *aarch64_insn_set(void *dst, u32 insn, size_t len);
> +void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
>   void *aarch64_insn_copy(void *dst, void *src, size_t len);
> +void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
> 
>   int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
>   int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
> diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
> index 09f019c..0b58ffb 100644
> --- a/arch/arm64/kernel/patching.c
> +++ b/arch/arm64/kernel/patching.c
> @@ -126,7 +126,7 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
>   	}
>   	raw_spin_unlock_irqrestore(&patch_lock, flags);
> 
> -	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
> +	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
> 
>   	return addr;
>   }
> @@ -144,14 +144,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
>   }
> 
>   /**
> - * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
> + * aarch64_insn_copy_nosync - Copy instructions into (an unused part of) RX memory
>    * @dst: address to modify
>    * @src: source of the copy
>    * @len: length to copy
>    *
>    * Useful for JITs to dump new code blocks into unused regions of RX memory.
> + * The caller has to kick_all_cpus_sync() before the new instructions can run.
>    */
> -noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
> +noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
>   {
>   	/* A64 instructions must be word aligned */
>   	if ((uintptr_t)dst & 0x3)
> @@ -160,15 +161,24 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
>   	return __text_poke(text_poke_memcpy, dst, src, len);
>   }
> 
> +noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
> +{
> +	dst = aarch64_insn_copy_nosync(dst, src, len);
> +	if (dst)
> +		kick_all_cpus_sync();
> +	return dst;
> +}
> +
>   /**
> - * aarch64_insn_set - memset for RX memory regions.
> + * aarch64_insn_set_nosync - memset for RX memory regions.
>    * @dst: address to modify
>    * @insn: value to set
>    * @len: length of memory region.
>    *
>    * Useful for JITs to fill regions of RX memory with illegal instructions.
> + * Other CPUs are not forced to refetch. Nothing is supposed to run there.
>    */
> -noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
> +noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
>   {
>   	if ((uintptr_t)dst & 0x3)
>   		return NULL;
> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index 3ac2875..e4f7744 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c
> @@ -353,7 +353,7 @@ static void jit_fill_hole(void *area, unsigned int size)
> 
>   int bpf_arch_text_invalidate(void *dst, size_t len)
>   {
> -	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
> +	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
>   		return -EINVAL;
> 
>   	return 0;
> @@ -3283,11 +3283,16 @@ bool bpf_jit_supports_arena_args(void)
> 
>   void *bpf_arch_text_copy(void *dst, void *src, size_t len)
>   {
> -	if (!aarch64_insn_copy(dst, src, len))
> +	if (!aarch64_insn_copy_nosync(dst, src, len))
>   		return ERR_PTR(-EINVAL);
>   	return dst;
>   }
> 
> +void bpf_arch_text_synchronize(void)
> +{
> +	kick_all_cpus_sync();
> +}
> +
>   u64 bpf_jit_alloc_exec_limit(void)
>   {
>   	return VMALLOC_END - VMALLOC_START;
> @@ -3957,6 +3962,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)
> 
>   int arch_protect_bpf_trampoline(void *image, unsigned int size)
>   {
> +	/* All trampolines of the image are copied and none of them runs yet */
> +	bpf_arch_text_synchronize();
>   	return 0;
>   }
> 
> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> index 4f8d419..ccf1c0f 100644
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h
> @@ -4504,7 +4504,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
>   void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
>   			       struct bpf_prog *new, struct bpf_prog *old);
> 
> +/*
> + * Other CPUs may still hold old insns after bpf_arch_text_copy().
> + * Call bpf_arch_text_synchronize() once before the new text can run.
> + */
>   void *bpf_arch_text_copy(void *dst, void *src, size_t len);
> +void bpf_arch_text_synchronize(void);
>   int bpf_arch_text_invalidate(void *dst, size_t len);
> 
>   struct btf_id_set;
> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 4249abb..ade7585 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
> 
>   	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
>   	prog->aux->kfunc_tab = NULL;
> +
> +	/* Once for the images of all subprogs */
> +	if (prog->jited)
> +		bpf_arch_text_synchronize();
>   }
> 
>   /* The jit engine is responsible to provide an array
> @@ -4072,6 +4076,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
>   	return ERR_PTR(-ENOTSUPP);
>   }
> 
> +void __weak bpf_arch_text_synchronize(void)
> +{
> +}
> +
>   int __weak bpf_arch_text_invalidate(void *dst, size_t len)
>   {
>   	return -ENOTSUPP;
> diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
> index 79f0c22..a49c3d3 100644
> --- a/kernel/bpf/dispatcher.c
> +++ b/kernel/bpf/dispatcher.c
> @@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
>   			return;
>   		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
>   			return;
> +		bpf_arch_text_synchronize();
>   	}
> 
>   	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);
>

Agree, this is cleaner.

> Also pls cc linux-arm-kernel on respin.

Sure

> pw-bot: cr

