Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177553;
	b=Dm15v7yE2+M5xRgcf3mM5lmwWvoC07fLcO4xUXozxH1tISlJM92ZOZFb4QEzQwaJ+lz2
	 cy1fUjW0TMR4fkM1XM0plaBnA4NHXgg3HG0aBekEj/PZN2DFfI+D+o6oB61nJ/n/nn7tP
	 7M7nQFhykfdsSoVSNBYI9qc5vmqo5JONyw0/ccqbYO49BSj48yESgfc9A85r09gkSqgt0
	 iYnM9a8flWXV6n97HSYLYd47TedoRazvrOqcdYs3uCkUoyIO3FZuIZNAV/mgu590KMnZ7
	 PGG049ttyXsi0vrsg/0mlIPRPuoLvR4LMel7Pf5p70w7j3IGqTsTnCdHhpHTpG8nveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177553;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Of/wl0HNO7Xh5m5OrGL7SY6l5gqqHtVfozuZN0TGIvA=;
	b=DjGg2EX7w4eGgJzEmNZ9gqMyVNBvT6EzoE57mEktYpoGs19Kh+mdBYk1BK+dn8on5UU9
	 CNLgSE3NlJ5TNoyiF2w5a7TmeYUt7QFj8JOWsGCC9M6rNmfzvjXLCHvDS7oDpEqd0WQ1j
	 7QmqhF++KQC07cCqU2RetQno3rAFyyyKHwXAjlQ6cGSPNnD80v4NJjKYfaoHmDtY016lP
	 SXt2Y1oVzK+EYznkpx9jvJbg2i1L8aR84LI8foz8YntqdfANP/q0iF9aDgBxAT8bJRJ7i
	 FWM15jmtLo+ph/xc3er+BdcXN2K143kZuXMuXh+Ud0UwMdU5GYQMcwsQsSTcv8wER6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A25F606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 02:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A25F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jfLqc2hd5z1yFq
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 10:12:12 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BF6D440676
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 10:12:27 +0800 (CST)
Received: from [10.67.110.154] (unknown [10.67.110.154])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgDnPdOIfg9rufcKGg--.61404S2;
	Wed, 02 Dec 2026 10:12:25 +0800 (CST)
Message-ID: <7375a915-cf68-4339-a937-c817acbd47bf@huaweicloud.com>
Date: Wed, 2 Dec 2026 10:12:24 +0800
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
Subject: Re: [PATCH bpf-next 1/4] riscv, bpf: Fix forward jump offset
 calculation during JIT passes
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261201133404.2227100-1-pulehui@huaweicloud.com>
 <20261201133404.2227100-2-pulehui@huaweicloud.com>
 <sashiko-outbox-243426@kernel.org>
From: Pu Lehui <pulehui@huaweicloud.com>
In-Reply-To: <sashiko-outbox-243426@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgDnPdOIfg9rufcKGg--.61404S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CryxtrW7AF13CFW8Ar17trb_yoW8KFWkpF
	n5GF1fCayqqrnrKayvg347WryYyw1kGr17XFy5K3yxXayIqr9ag3Z8Ka17Za9xGr95Z3y0
	kF909w1kurykA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUgqb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07UE-erUUUUU=
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/


On 2026/12/1 21:51, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [Critical] riscv, bpf: UHMUL and SHMUL miscompilation in
>    bpf_jit_emit_insn() [1]
> --
> 
> commit de0e129fdf81e58df6e6ff584831841fe64b9d55
> Author: Pu Lehui <pulehui@huawei.com>
> 
> riscv, bpf: Fix forward jump offset calculation during JIT passes
> 
> This commit preserves the previous pass's instruction offsets in
> ctx->offset[] during instruction emission and extends ctx->offset[] to
> prog->len + 1 entries so forward branch and epilogue jump calculations do
> not mix offsets from different JIT passes.
> 
>> diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
>> index a9e0bd5cc81d2..a32fb59b74e93 100644
>> --- a/arch/riscv/net/bpf_jit_comp32.c
>> +++ b/arch/riscv/net/bpf_jit_comp32.c
> 
> [ ... ]
> 
>> @@ -1305,7 +1304,7 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
>>   		if (i == ctx->prog->len - 1)
>>   			break;
>>   
>> -		rvoff = epilogue_offset(ctx);
>> +		rvoff = rv_offset(i, ctx->prog->len - 1 - i, ctx);
>>   		emit_jump_and_link(RV_REG_ZERO, rvoff, false, ctx);
>>   		break;
> 
> [Severity: Critical]
> This problem wasn't introduced by this patch, but in bpf_jit_emit_insn(),
> does the BPF_ALU64 | BPF_MUL handling miscompile [1] 64-bit UHMUL
> and SHMUL instructions by ignoring insn->off?
> 
> arch/riscv/net/bpf_jit_comp32.c:bpf_jit_emit_insn() {
> 	...
> 	case BPF_ALU64 | BPF_MUL | BPF_X:
> 	case BPF_ALU64 | BPF_MUL | BPF_K:
> 
> 	case BPF_ALU64 | BPF_LSH | BPF_X:
> 	case BPF_ALU64 | BPF_RSH | BPF_X:
> 	case BPF_ALU64 | BPF_ARSH | BPF_X:
> 		if (BPF_SRC(code) == BPF_K) {
> 			emit_imm32(tmp2, imm, ctx);
> 			src = tmp2;
> 		}
> 		emit_alu_r64(dst, src, ctx, BPF_OP(code));
> 		break;
> 	...
> }
> 
> BPF cpuv4 encodes UHMUL and SHMUL as BPF_ALU64 | BPF_MUL with a non-zero
> insn->off, but bpf_jit_emit_insn() passes only BPF_OP(code) to
> emit_alu_r64(), which always emits the low 64 bits of the product.  The
> JITed value then diverges from the verifier's register bounds, allowing
> out-of-bounds memory accesses.
> 
> [1] https://sashiko.dev/#/bug/linux-1ce6a684-cefb-42c5-b3ec-d9542a7923f7
> 

This is not a bug. rv32 did not enable bpf_jit_supports_hmul()

