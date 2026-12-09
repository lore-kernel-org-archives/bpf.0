Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859683;
	b=xM69hgOLBvaUn7AqmWggoKEhJgUJg9A2+i6Z0k6oV92xZ/4bg0c4CRvwMxOWzjiESmE8
	 OtdR06OKhCruSl1Ws4XmolEuRGDuFD6e+ctKoyqWdwI481d8CChhrrgQGzzNOPln5lweo
	 eWGKp30QNMLyZbun8OuSkemVR3/aujwtkQRDhzKTbhDPhukHv+aMNVUs/zZZGfWBvLLpN
	 eUtuBAd3Xdlz2AAyJvvyyXSp0BbymdJ8mnTah/K0SOSBQqTdcmr22pHGqj50XyqItQOEc
	 kEXZIB6k9N1rTi5358ghRk8xy5/TZvaFmlxs+Ee91vJUcJM9YuLQbC6KWEZoOVAan4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859683;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=uZKMoGVj5MMxTI0IFIG9Kmusjux5XNEqqoM0Z4nelHQ=;
	b=IRlBF/lpOPs6UF2CFZUNghEALhOhyA2amxrDUkXjIyQi5GFvgbbGMLryuR45Lv7BZbTs
	 IDyKbMIbJOXUanhoThGytHRERlGZX5BHr4PKWmIIjYndOHq4ucmKSw2KHGVxakqdvSS0j
	 TGrSPgjB202TDVemJ55sNzwIpx96sQVEUb9Az3IkiFTQJikzE42SV9w0B0TNtEHutYGPp
	 zY8MIn4VaItdYcDDwImlwGDdII6FhAmOAsIwQmHW9mr6CJJgPFPRPPG8Pdjy7g2eLHoxO
	 ThF2rf4DpEKB4LLrwAzVvFVDNdlHHBPqAPWR2BY5Nc8mPMdC+Uo+sNDNa1FMXywBglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QILa45hi;
	arc=none smtp.remote-ip=91.218.175.228
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BCD606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BCD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QILa45hi
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C2rt+JiryfKKDLtCkkOOrhHtvU5Zsq0hn0/W5GGPtA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796859680; v=1; x=1797464480;
 b=QILa45hig5Qht+sICV1rm35PrFvrynxv1BAfzO99LdkYaU7Q96sCKVWYv5c74w43crVw01Ba
 raw5zm1iTYl9D4Ay0TFxTUmiefyYLymtPLPWCFUdXCWMOHhMQY0sskSxkdxoX08WSZubgUoTQgi
 WC43El9vfJvYCbPga6f+yyww=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 69e181c7f2070f98;
	Wed, 09 Dec 2026 23:41:19 +0000
X-Mizu-Trace-ID: 69e181c7f2070f98
X-Migadu-Flow: FLOW_OUT
Message-ID: <752bb502-8377-462a-b6d0-5d2bd4a485bd@linux.dev>
Date: Wed, 9 Dec 2026 15:41:16 -0800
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
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, kernel-team@fb.com,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185929.26595-1-yonghong.song@linux.dev>
 <6c0c25059c67332a1ec89f6423ef76b1bb31c5ee.camel@gmail.com>
 <073ddccc-94fd-47a1-84ad-ae859bfb4463@linux.dev>
 <CAEf4BzZHKr9fT9XZms0TXq-jEHLfhifNDQfj4FvVOxEF21jpog@mail.gmail.com>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <CAEf4BzZHKr9fT9XZms0TXq-jEHLfhifNDQfj4FvVOxEF21jpog@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/9/26 3:02 PM, Andrii Nakryiko wrote:
> On Mon, Dec 7, 2026 at 6:11 PM Yonghong Song <yonghong.song@linux.dev> wrote:
>>
>>
>> On 12/7/26 4:09 PM, Eduard Zingerman wrote:
>>> On Mon, 2026-12-07 at 10:59 -0800, Yonghong Song wrote:
>>>
>>> Hi Yonghong,
>>>
>>> ...
>>>
>>>> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
>>>> index b54227faf670..b2c863294d56 100644
>>>> --- a/tools/lib/bpf/relo_core.c
>>>> +++ b/tools/lib/bpf/relo_core.c
>>>> @@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>>>>       }
>>>>    }
>>>>
>>>> +/*
>>>> + * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has no sign of
>>> I don't think we care about the kernels older than v6.0.
>>> Especially given that this is a safety net feature.
>> This change requires llvm24, but it can still apply to older than
>> v6.0 kernel with llvm24. See https://github.com/libbpf/libbpf/blob/master/README.md.
>>
>>>> + * an enum, so accept both forms when bit 31 of the local value is set.
>>>> + */
>>>> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
>>>> +{
>>>> +    bool zext = val == (__u32)val;
>>>> +    bool sext = (__s64)val == (__s32)val;
>>>> +
>>>> +    if (insn->imm < 0)
>>>> +            return zext || sext;
>>> Could you please elaborate a bit on why exact `insn->imm` value
>>> matters at all?
>> The exact value indeed does not matter. The only care is
>> whether bit 31 is set or not, and this tries to accommodate
>> pre v6.0 kernels.
>>
>> If we only allow >= v6.0 kernel, then this can be simplified.
> with this pre-6.0 workaround we can trigger a false warning about
> value being out of range, so I think I'd rather not have the
> workaround and assume the value fits (and yes, 6.0 is pretty old and
> there is not many enums that would trigger this, so it's low risk,
> IMO)
>
>
> let's drop the imm < 0 check, fix the selftests and this should be ready to go

Okay, will do.

>
> pw-bot: cr
>
>>>> +    return BPF_CLASS(insn->code) == BPF_ALU ? zext : sext;
>>>> +}
>>>> +
>>>>    /*
>>>>     * Patch relocatable BPF instruction.
>>>>     *
>>> ...

