Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877758;
	b=DTb9NQynHNiUevSG4XJXwoheSxkPt+Y59N26Ra6XCDjshgDPiBN0zEeF4Qa4UMX//rM7
	 tOv4x8zlItj8Y7gRG51V6sUaORhDPHRUdI9NvnfyvYivsMbSAxbuYPtmxU1reVugdo7EJ
	 pBwI3AxoB1QzE5U8uD1LnLG8LLamYyb0XOM8io+ZpiVbzsfNJCL8ac0TKh/zQsc5XOjTr
	 UKLdoQWXBOy1HPCDKRw4EE8mfotV50vLS2g0wDFmL+KAaMnNJ74oAolIWkmMeJm1mQUMI
	 yHHNsSjSrnnBdgbPzJP+Zv0Z6zSvUVyG7prXnk8tabWxZArmb0yOsBoPSYrBLmC1U7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877758;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Us1N9AlPJ4DWuQTJma58tpKodR9bmre5Wxz+airECYE=;
	b=tokMdJsHYqhE0T+aMuER+zFobKz7821Cjrk/D0o+NETQOwfq+xesJYmcIz/Nb+ERt9OA
	 qN2yOx5pPYZ71FLBOakbrWbVbQySg1knirTDdtHVW2Y425vwvGB+j1vcsQTT9ek3zuZhC
	 mZhdEjeR41v8F5vTggk6ny2TVoueSSt0D/jS2PAV/pWXR+Fn73E/OFvyZI9MoiPV13aeY
	 dlvL8fPWWq2agG+/P15NIr4C7QMSJCfOVbZn+19lEnXfWstdMWYrBBOguNdpnlBZ1kjsn
	 JKoEfQsx/Assf14I/o4/eMsRal+LhR7Wh2grL7bnatKmNluKqeRy79qDJCPPaZsjOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a9iIVPgd;
	arc=none smtp.remote-ip=91.218.175.61
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED340606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED340606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a9iIVPgd
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eejueQGgMmyRoq255Sdr2syeBSmeh3amyvN9DGNLnAU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877755; v=1; x=1797482555;
 b=a9iIVPgdzY0zVCKRISk21rrVxDfJZdHkjfQz4J0R/JphM5zAO1pdbSlbSablQOoy4YiCi+BL
 gIbftQSr/MbFi7OftEsMRaytUsCqNhY/1Uvp2xJggR7anf4a+2gI8Fm+wHVQ2uiVhMSUkWNBDBy
 13mZNWgX0lJz0F2I8+Vnymrg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 638ec061b49a9f5c;
	Thu, 10 Dec 2026 04:42:35 +0000
X-Mizu-Trace-ID: 638ec061b49a9f5c
X-Migadu-Flow: FLOW_OUT
Message-ID: <56e4254b-6ca8-4169-b3b2-ed75a1e214fd@linux.dev>
Date: Wed, 9 Dec 2026 20:42:32 -0800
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
Subject: Re: [PATCH bpf-next v4 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261210030132.45016-1-yonghong.song@linux.dev>
 <20261210030151.45107-1-yonghong.song@linux.dev>
 <sashiko-outbox-260057@kernel.org>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <sashiko-outbox-260057@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/9/26 7:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: insn_imm_fits() mishandles signed 32-bit SDIV/SMOD
>    immediate range
> --
>
> commit 8487a327c7dca82f8fbd4c7233fb3e9c06eeb0b2
> Author: Yonghong Song <yonghong.song@linux.dev>
>
> libbpf: Poison an ALU relocation whose value does not fit in the imm
>
> This commit adds insn_imm_fits() to check whether a CO-RE relocation value
> fits in the 32-bit immediate of an ALU or ALU64 instruction, poisoning the
> instruction and warning if it does not.
>
>> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
>> index b54227faf670f..5ac4cbcfa2ff5 100644
>> --- a/tools/lib/bpf/relo_core.c
>> +++ b/tools/lib/bpf/relo_core.c
>> @@ -1031,6 +1031,14 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>>   	}
>>   }
>>   
>> +/* ALU zero-extends imm, ALU64 sign-extends it */
>> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
>> +{
>> +	if (BPF_CLASS(insn->code) == BPF_ALU)
>> +		return val == (__u32)val;
>> +	return (__s64)val == (__s32)val;
>> +}
>> +
> [Severity: Medium]
> Does insn_imm_fits() handle 32-bit signed division and modulo (BPF_ALU
> with BPF_DIV or BPF_MOD and insn->off == 1)?

The ALU/ALU64 insns here are for CO-RE relocations.
BPF_ALU/ALU64 with BPF_DIV/BPF_MOD are not related to CO-RE relocations,
so we are fine here.

>
> Unlike other BPF_ALU instructions, 32-bit signed division and modulo
> interpret imm as a signed 32-bit integer in ___bpf_prog_run() and the
> JITs.  Because kernel/bpf/relo_core.c includes this file, BPF_PROG_LOAD
> core_relos can reach bpf_core_patch_insn() on arbitrary BPF_ALU insns.
>
> With the unsigned check, a value in [0x80000000, 0xffffffff] bypasses
> poisoning and executes as a negative divisor or modulus, while a valid
> negative value in [-2^31, -1] is poisoned and regresses programs that
> previously loaded.
>
> Checking (__s64)val == (__s32)val when BPF_OP(insn->code) is BPF_DIV or
> BPF_MOD with insn->off == 1 would handle both cases.
>

