Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695861;
	b=4DMHlm+88W96ZXF0ZzaCU8/84TXNOwMerM7cot69kax4TPL8k44sZISvUeMVT9tTq1jT
	 B5oEwD2N/O3NA6j0KcTiD92mHWe42Ji8moF+wEgVF/Sgnw9T5mH17ITduZOTZQ8pPMv6o
	 R4t4xCjsZ8Q/ZgScUh7Up6gttVJZge838vN9rdIi9wng4pTjQtpw4ECsceyudf8KH+9w1
	 EAfiTffEKl3lvFsFO5J3ABXofNp24cgYkFK4DbIG6sEzvi4i7nF+4UzOXjYR9wdD55hVy
	 4+omPpDA7E/m0jSgfnNjRzS1eoQJmpV55CXZLta3bINYrBGkux6w2888jyMdHCsmlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695861;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gWMr/DQXafucGX2xkOhmu4EgmaTgOvnaFWWWzcBh7ww=;
	b=BgWOJFHjOieegrLTrWJvGzeHyVBrFlJ5e/zlNIphax1hGoOSqNi98jZt5zmrQIcBG4DS
	 qPu0SXHRmWzx6/W66cLQ/J60DwLZMGc0g3g4V5XCT/apNmb5jCp40kYUyFLPm3IRSptfq
	 P+Ngnkr0OVEHJ2oWABECtSVvvXBfsdERYHdVAK1wlqhUABYp6zYlqeDNu9GshvEMKni2E
	 o2iPJOaENxD+90opvm+XeZbGTWwhRF8pUGIJ4nXnHfKUz5e9eds4vhV5M0QeKbZAGqg5f
	 smxG8proLNiOGJ5p0zevJmhgzm8Trv92XL7FQlWtxXwz2bbQxb6IVncPelxy65U8IJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RsF/gsdX";
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB12606A33A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 02:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB12606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RsF/gsdX
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ysAmBUauSQ533nsCBKDFGWnldF34/uN1zmwFHXoPg78=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796695858; v=1; x=1797300658;
 b=RsF/gsdXdnyDlBavuoVjpr6FxknZ3VdD6Yma/Hhsy5n1vGcFLGU3LTtRxG5z2ORPm/2MiKvD
 AB9ESjjCCkoRj9seuIPAhkAIzcoatkq7utLfVf22gtgSb7Hnqt42a1mQvB9GP3/iyBwR1ndvRAv
 6vBoyGhc512yBplguBheGiWQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49da65696543657f;
	Tue, 08 Dec 2026 02:10:58 +0000
X-Mizu-Trace-ID: 49da65696543657f
X-Migadu-Flow: FLOW_OUT
Message-ID: <073ddccc-94fd-47a1-84ad-ae859bfb4463@linux.dev>
Date: Mon, 7 Dec 2026 18:10:52 -0800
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
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
To: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, kernel-team@fb.com,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185929.26595-1-yonghong.song@linux.dev>
 <6c0c25059c67332a1ec89f6423ef76b1bb31c5ee.camel@gmail.com>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <6c0c25059c67332a1ec89f6423ef76b1bb31c5ee.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 4:09 PM, Eduard Zingerman wrote:
> On Mon, 2026-12-07 at 10:59 -0800, Yonghong Song wrote:
>
> Hi Yonghong,
>
> ...
>
>> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
>> index b54227faf670..b2c863294d56 100644
>> --- a/tools/lib/bpf/relo_core.c
>> +++ b/tools/lib/bpf/relo_core.c
>> @@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>>   	}
>>   }
>>   
>> +/*
>> + * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has no sign of
> I don't think we care about the kernels older than v6.0.
> Especially given that this is a safety net feature.

This change requires llvm24, but it can still apply to older than
v6.0 kernel with llvm24. See https://github.com/libbpf/libbpf/blob/master/README.md.

>
>> + * an enum, so accept both forms when bit 31 of the local value is set.
>> + */
>> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
>> +{
>> +	bool zext = val == (__u32)val;
>> +	bool sext = (__s64)val == (__s32)val;
>> +
>> +	if (insn->imm < 0)
>> +		return zext || sext;
> Could you please elaborate a bit on why exact `insn->imm` value
> matters at all?

The exact value indeed does not matter. The only care is
whether bit 31 is set or not, and this tries to accommodate
pre v6.0 kernels.

If we only allow >= v6.0 kernel, then this can be simplified.

>
>> +	return BPF_CLASS(insn->code) == BPF_ALU ? zext : sext;
>> +}
>> +
>>   /*
>>    * Patch relocatable BPF instruction.
>>    *
> ...

