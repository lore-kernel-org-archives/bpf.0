Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032263;
	b=Bikg/IvuJOXwRTAufX24XshMRs6Gxk/yvq3jdlkfgzFzXseRJDQeI6nNFKX0Hb9TRf23
	 rzTFKlfAC668VozCV/edLt15NqA2O1WP/LOe2nhpktiCtkkkAzeRWHvhFfL8qwY5MGgNQ
	 d+EiYQeD/BCO1eIYiXzp+Vj3RkzYeDm4PidEQs/DolrCByy2I/JNevVssmVxN0fBzcPEp
	 yKHDdq7sraq+d1DDWWPvGV3o/HzHzKqPeSmUfiOUIczr4NBipz90drTuKuyvgvsr2thNw
	 nHkD2OjKuUNItWBw+ZqFQcxsuydSmPIRk0fc3nG1vWWJWsVLqYhhim+5gDvST3U+tNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032263;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Hu7CqjJm1ASOq89K1ALmbiEQL/VVELUyjwr6ve/PlE8=;
	b=ejjK4fhPQpPOlwAUtEwY7ow21o9mdlHddmqNNEm+x7f4KCsu8b1TOKnq73cd+gczKQVu
	 sKZhZpnGptLBIKfLxRIjPnNzr+uINIZ2cooOgpRVGeJ+4125OUlMlpgc4EVi8BT8Af5qU
	 sQEgvDJ8rUnR1LA+YVCz0WkUBBssMKel2giTaAMzTstiLUGR1QkDOBvP2e9pk/ucFNMva
	 nKBo7X13P1mBbzuLGVa3vdtH313aTYj6krxdH7Uf4R/kTKaeD65MeCE5SdOhSG6xly0PO
	 qV5prQd9wqH+tnxLEipb4bv+dTZF26D4PtSH3JO3xdhe1CxIj4V/uNJtHbUqOdRNUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CB5E606A331;
	Mon, 30 Nov 2026 09:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB5E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrUDRw1rcj0kAA--.8632S3;
	Mon, 30 Nov 2026 17:50:59 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxFs3_Rg1r9D04AA--.53616S2;
	Mon, 30 Nov 2026 17:50:57 +0800 (CST)
Subject: Re: [PATCH v3 5/5] LoongArch: BPF: Add support for arena atomics
To: George Guo <dongtai.guo@linux.dev>, chenhuacai@kernel.org
Cc: hengqi.chen@gmail.com, guodongtai@kylinos.cn, bpf@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261126034048.7370-1-dongtai.guo@linux.dev>
 <20261126034048.7370-6-dongtai.guo@linux.dev>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
Date: Mon, 30 Nov 2026 17:50:55 +0800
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
In-Reply-To: <20261126034048.7370-6-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:qMiowJAxFs3_Rg1r9D04AA--.53616S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGrWrZF48Jr47Wr1fKw4fXrc_yoW5Gr1xpF
	4kG39Ykay8JFW2gaykJF1UCw43Kr4rCrZxJ345Jayxt3y3Xr13WFy8KFySv3s8CrWvkryx
	Xr1q9r9Iv3W3JFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxk0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4oGQDUUUU

On 11/26/26 11:40 AM, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> In order to support the atomic instructions on arena pointers
> (BPF_PROBE_ATOMIC), add the arena base held in REG_ARENA to the address
> and add an exception table entry for the memory access instruction of
> read-modify-write, fetch, xchg, cmpxchg, load-acquire and store-release.

...

>   static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   {
>   	const u8 t1 = LOONGARCH_GPR_T1;
> @@ -429,9 +436,15 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   	const s16 off = insn->off;
>   	const s32 imm = insn->imm;
>   	const bool isdw = BPF_SIZE(insn->code) == BPF_DW;

...

> +	bool zext = false;
> +	u8 zext_reg = src;

...

>   	switch (imm) {
> @@ -502,15 +515,14 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amadddbd, src, t1, t3);
>   			break;
>   		}
> -		if (!isdw)
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +		zext = !isdw;
>   		break;
>   	case BPF_AND | BPF_FETCH:
>   		if (isdw) {
>   			emit_insn(ctx, amanddbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amanddbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	case BPF_OR | BPF_FETCH:
> @@ -518,7 +530,7 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amordbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amordbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	case BPF_XOR | BPF_FETCH:
> @@ -526,7 +538,7 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amxordbd, src, t1, t3);
>   		} else {
>   			emit_insn(ctx, amxordbw, src, t1, t3);
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +			zext = true;
>   		}
>   		break;
>   	/* src = atomic_xchg(dst + off, src); */
> @@ -553,11 +565,30 @@ static int emit_atomic_rmw(const struct bpf_insn *insn, struct jit_ctx *ctx)
>   			emit_insn(ctx, amswapdbd, src, t1, t3);
>   			break;
>   		}
> -		if (!isdw)
> -			emit_insn(ctx, bstrpickd, src, src, 31, 0);
> +		zext = !isdw;

...

> +
> +	if (zext)
> +		emit_insn(ctx, bstrpickd, zext_reg, zext_reg, 31, 0);
> +
>   	return 0;
>   }

To make this patch easier to review, please split the refactoring
of the 5 bstrpick.d zero-extensions on src (using the zext flag)
into a separate preparatory cleanup patch right before this one.

That way, the preparatory patch is a pure no-op refactoring, and
this patch will focus solely on the arena atomics additions.

Thanks,
Tiezhu

