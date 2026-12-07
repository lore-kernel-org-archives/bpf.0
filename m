Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645834;
	b=TZEUuGkxerQtVyZ3IHDGq3/zwlRnucNM8HBdEIb/cM7FUv+X3CY0nibaz2h/Zu5hIhO/
	 RF2ea7Lag+Cz1Za5gC4sNhjI8aLw0DPr63jt2/3vgWK2BasV5qYIQh2h9Kq/2hXS9cXhC
	 QEpgQRYeWU/9r1NWWazhkGTxbD2X0OMgMnIMEjlqS2Jh8f1sDlJl+f6nQC1Y1RIqbnVA4
	 ONXLqa8Gh0AT/c8nkrFirKdW7CzORs/5j+Vdmnng9XNGmzcDRpjy07tuIMUWoHm1aimqO
	 mUNelUlM3p0/4i/pyTIgZpbXrL/RNaeATc3fEUl7dFTMeACOeCZz1VZU5Q09Uj7xeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645834;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0GI9q2IXOvvlK6yg0nLthmJNUYXzoily0StApSoUp40=;
	b=2EIp1caWzsO+2OQi3raefpAO//vvIc6c1L5PjlN8ZYp9OP/Q3GvBdb0tmuTPvUhvnFnw
	 vcGe1+nEO/vu3BHBNkz8z2ejDIWWJzm23Y/gOnJBsYmn7/3HwB6oSwZ5ftXwAdpI2jRkn
	 sF1tuPSd+RFlex2/FEEVKXQ42Xb2JCq4PICbwt3cOMa01O5jgPeBYjlpJulMnTC4Aigze
	 9vAOACUz4x/YLHqeyVTBPqXYwJdejtD2KZ2ITxA+YrBheoeHlGid87xApn8MZ2ddbWNmI
	 V8Pe9i/oSk56NcbuIPDBBZX7m7IqKEN7NQDU4BujLvgpUjSETI1JbSshg4UmQpAa1vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C490606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C490606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jjh0m4Sv5z1xrx
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:16:40 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.75])
	by mail.maildlp.com (Postfix) with ESMTP id D12474059A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:17:05 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP2 (Coremail) with UTF8SMTPA id Syh0CgA33tLBoxZrlK+ZAA--.60149S2;
	Mon, 07 Dec 2026 20:17:05 +0800 (CST)
Message-ID: <7411ac36-f3e2-4f8c-a3f1-e03f1e1bc22f@huaweicloud.com>
Date: Mon, 7 Dec 2026 20:17:05 +0800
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
Subject: Re: [PATCH bpf-next 3/6] arm64: patching: Add nosync helpers for
 instruction copy and set
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796545068.git.xukuohai@huawei.com>
 <bbcaf7df94dcdd01625a78ad3038fbe8fc6bac65.1796545068.git.xukuohai@huawei.com>
 <sashiko-outbox-252337@kernel.org>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <sashiko-outbox-252337@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:Syh0CgA33tLBoxZrlK+ZAA--.60149S2
X-Coremail-Antispam: 1UD129KBjvJXoWxurykJFyfJF1UXw17WF4fGrg_yoWrWFWkpr
	Za9r4rXw48ZrWjkw1UXa1UXr1xX39YqFW7Gw1kGF9a9rn8ZF97KFn3Kr109Fy5Cr13CayS
	vF4qvr93WF15AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUglb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7
	CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4
	IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07UWHqcUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On 12/6/2026 6:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: missing local ISB on task migration before
>    kick_all_cpus_sync()
> - [Low] arm64: __text_poke() duplicates flush_icache_range() and its
>    KGDB check
> --
> 
> commit f0adbfc81bbc8b0254c57fd9e19c900c17d58113
> Author: Xu Kuohai <xukuohai@huawei.com>
> 
> arm64: patching: Add nosync helpers for instruction copy and set
> 
> This commit adds aarch64_insn_copy_nosync() and aarch64_insn_set_nosync()
> so callers can defer cross-CPU instruction synchronization instead of
> sending an IPI on every poke.
> 
>> diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
>> index 09f019c6547a0..5e28476db046c 100644
>> --- a/arch/arm64/kernel/patching.c
>> +++ b/arch/arm64/kernel/patching.c
> 
> [ ... ]
> 
>> @@ -126,7 +127,15 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
>>   	}
>>   	raw_spin_unlock_irqrestore(&patch_lock, flags);
>>   
>> -	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
>> +	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
>> +	/*
>> +	 * IPI all online CPUs to force them to refetch the new instructions.
>> +	 * KGDB uses IPIs to round-up the secondary CPUs during the patching
>> +	 * operation, so we don't need extra IPIs here. See the comments in
>> +	 * flush_icache_range() in arch/arm64/include/asm/cacheflush.h.
>> +	 */
>> +	if (sync && !in_dbg_master())
>> +		kick_all_cpus_sync();
>>   
>>   	return addr;
>>   }
> 
> [Severity: Low]
> Can this call flush_icache_range() when sync is true and
> caches_clean_inval_pou() otherwise, instead of duplicating
> flush_icache_range() and its in_dbg_master() check here?
> 
> arch/arm64/include/asm/cacheflush.h already implements this exact
> sequence in flush_icache_range().  Calling it directly keeps the KGDB
> workaround in one place and avoids relying on a transitive include of
> linux/kgdb.h in patching.c.
>

Makes sense

> [ ... ]
> 
>> +/**
>> + * aarch64_insn_copy_nosync - Copy instructions into RX memory, no sync
>> + * @dst: address to modify
>> + * @src: source of the copy
>> + * @len: length to copy
>> + *
>> + * Same as aarch64_insn_copy(), but does not IPI other CPUs to refetch
>> + * the new instructions. The caller must do the synchronization before
>> + * the text is executed.
>> + */
>> +noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
>> +{
>> +	return __aarch64_insn_copy(dst, src, len, false);
>> +}
> 
> [Severity: Medium]
> Can a task that migrates between caches_clean_inval_pou() and
> kick_all_cpus_sync() execute stale prefetched instructions on the new
> CPU?
> 
> caches_clean_inval_pou() only executes isb on the local CPU.  If the
> caller migrates to another CPU via a voluntary switch from a thread
> sharing the same mm, switch_mm() is skipped and __switch_to() issues
> dsb(ish) without an unconditional isb().
> 
> CPU0                              CPU1
> aarch64_insn_copy_nosync()
>    caches_clean_inval_pou()
>      isb (CPU0 only)
> ... task migrates to CPU1 ...
>                                    __switch_to() (same mm, no isb)
>                                    kick_all_cpus_sync()
>                                      skips this_cpu (CPU1)
>                                    execute new text  <-- stale prefetch
> 
> kick_all_cpus_sync() calls smp_call_function_many_cond(), which excludes
> this_cpu, and sending the IPI does not guarantee a local isb() (for
> example, GICv2 gic_ipi_send_mask() uses dmb(ishst) and writel_relaxed()).
> 
> Executing newly written text on CPU1, such as a reused BPF prog pack slot
> that held AARCH64_BREAK_FAULT, can hit stale prefetched instructions and
> cause unexpected BRK faults or corrupted execution.
> 
> The same preemptible window exists in __text_poke() when sync is true,
> and aarch64_insn_set_nosync() shares this contract.  Using on_each_cpu()
> to run a local isb(), and documenting that callers of the nosync helpers
> must also synchronize the local CPU, would cover every online CPU.
> 

This bug exists before this series, will include a fix in v2.

