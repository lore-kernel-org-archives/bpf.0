Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038609;
	b=vBxqoWkCxHTyaCxT+YgvcbX0tcGouJSA2T/6nm0Hg05wSVrObevJYjpCV+5jCGUCGn8G
	 kssarLOClcjQQQSe5Drg0I4fhuMF15JvNqLaIj3Vtc+VOdRHOuMMzEBVxZ6NhrA8c5o+I
	 DIt1Plzb16MsiBlznRjx/crcDZx8eR4hfX7/NOEnPCadXiajaC8pCHgzIeKyQvwHxQj/a
	 GAALR0uAWh0e5STmRhjwdNDDY8gP1uGPz4VtgPL2FYQSy2mcHkwLIqNdgBHox/ICpEaSH
	 Jz56fk9WynlVhUy2S7Kwstu1t9EYE9rc0w/dGnmQvXQfJgY7USYHctxYFXxsRb+Cfmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038609;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=GY8H+EtTlAUtMCEGmVvRSWqmjn5l50f4H8HEDaJG4t8=;
	b=gxmO2X6wsko4zKy9v4P2/MEU2ArxNNd32Fs7Sn6uo6fmXd0XWu4e/MgiptvVkLy/Y7un
	 DWizeqIWcJyG8+y/ZpEzqQXie3GxL4/OiOtCKOxPO+C4yQg+4VWxgxqR42M5GoD9gHZTI
	 MYOiugswWLRnaaNr+Pi7WkqYpopI9ipYhCq9PA8kEI8WptcnAsltNJEioBFQW45T7l9VA
	 7srvaI9JlvzB7c47yslXEWtdQBGwSNZOw5ShJyOADozkN9Ki8pPj8f7nj1Mp5dST3xWrA
	 cUwzpbrBtR0t1HzmeV5zPhlcePvo3uJdqhoZbebZGuyD8xDVIAwxww9LwR7ipUkjqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8715F606A31C;
	Mon, 30 Nov 2026 11:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8715F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxvtDMXw1rpUUkAA--.9128S3;
	Mon, 30 Nov 2026 19:36:44 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx1czGXw1r4UM4AA--.17281S2;
	Mon, 30 Nov 2026 19:36:40 +0800 (CST)
Subject: Re: [PATCH v3 3/5] LoongArch: BPF: Allow programs 2 KiB of stack
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261126034048.7370-1-dongtai.guo@linux.dev>
 <20261126034048.7370-4-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <a4e07c34-3cb7-caf0-002b-63386b80f726@loongson.cn>
Date: Mon, 30 Nov 2026 19:36:38 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126034048.7370-4-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAx1czGXw1r4UM4AA--.17281S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoWrKF17Jr4fGr1UJr1rAr4rCrX_yoWkGrgEkw
	nFvrW8WrZYyr4kAr1rKF47XrW8Ka13ArW0qr1UXryxJ3y3t3y09rWvvF1UZa47JF48tr4f
	Cas2qayDAasFqosvyTuYvTs0mTUanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbS8YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q
	6rW5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc7I2V7IY0VAS07AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jz2NtUUUUU=

On 11/26/26 11:40 AM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>

...

> @@ -140,27 +144,25 @@ static void build_prologue(struct jit_ctx *ctx)
>   	 */
>   	const bool is_exception_prog = prog->aux->exception_boundary ||
>   				       prog->aux->exception_cb;
> -
> -	bpf_stack_adjust = round_up(ctx->prog->aux->stack_depth, 16);
> -
> -	/* To store ra, fp, s0, s1, s2, s3, s4, s5 */
> -	stack_adjust += sizeof(long) * 8;
> -
> -	/* To store tcc and tcc_ptr */
> -	stack_adjust += sizeof(long) * 2;
> +	/* To store ra, fp, s0, s1, s2, s3, s4, s5, tcc and tcc_ptr */
> +	int size = sizeof(long) * 10;
>   
>   	if (ctx->arena_vm_start || is_exception_prog)
> -		stack_adjust += sizeof(long);
> +		size += sizeof(long);
>   
> -	stack_adjust = round_up(stack_adjust, 16);
> +	return round_up(size, 16);
> +}

Patch 2 modifies the frame size calculation and this patch
immediately refactors it into jit_save_area_size(). Please
order the 2 KiB stack patch before the exceptions patch.

That way, the exception frame changes (s6-s8) only need to
be added once in jit_save_area_size(), IMO.

Thanks,
Tiezhu

