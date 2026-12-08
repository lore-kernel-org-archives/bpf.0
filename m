Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694288;
	b=HS47uB+oTRbdso1wsqy7PbPNIL5gJJQa+i97hbwd4MU2TTqR88s+X4uOdxufn9kUZfAT
	 voar6CzN3dJiEitYxGCPLYCHuwPNMAUNQoG6nV77mJfXqcoSo+fvgySZUKPDqAsvV8h+D
	 S/LhfgUk2BIh2TjWElfp2ocdGHw1aSzA6H+WKgXk4MMl1CckeDeHyQt9SAL5IGwtyPA2o
	 A33MOGrsDAYQPM/6Wu8sUA+gfYD4cRV+EDlFQ+6MeVjqWytWAeZfKX1dJZkx9RyQgB7OZ
	 LJK+fP1DCOyzT2BScrWIdsuZk9or/GR/n01xiOcDTLG7Z3mYr7SN04JjpSJznb0l9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694288;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0k7hYxHdp0XXRtROgMvlo4oLcSX8/o6IbjqqJ5HKS+0=;
	b=jUmU3R60MSaXHWRrR4nOoMWta5k4px8A8KMbNyexaMwHCammSVSUHgdgGze0TVxygKuu
	 S7p4kJxJOV7SDeKB4ugdWbhzOEcxzBH67TjlTXGQqQ92Oo64pE1jKLtBZ/ejxLdlyhOVg
	 zPdwZd4TarjvnDaBn9eOeFDDktKEvEj5z0omtt6qsEh4vPDwybMjJh3VmvXLJuDUtdw7T
	 dhhVMka2c9k6g495IKGjG6xC1QKXGfmaN1IVyZqIbeGH5mIt6tN0c7yo4Gkvb4/QKxDrV
	 4ya2VQb4FusEHrt7acT0UBAX0+6ZOjpuP/RV8zwoFLBmXU9JVHSMfS+C2P7LAjSmfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nMQHR7Rm;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C6C606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 01:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nMQHR7Rm
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZddAMbRaF04HmT9dqaj+83gBQiiEpKhtwBIg+slgaLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796694285; v=1; x=1797299085;
 b=nMQHR7RmSpBvxWBHX4TuNuMmkddBxobOKV/0ULyNpHqOtjrHRQWGBvpOwYW/ggb9nHE3Mv0k
 ClxJEMGyD+FHG9qCssfrrFAQivT+XuTQwkRndntfjA66bboVCZ0jERxpW0JADR1elvHWEvv9uhL
 +MAfXChZmOOlWtJVFz/TbVMM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 616b75c6d467ae85;
	Tue, 08 Dec 2026 01:44:45 +0000
X-Mizu-Trace-ID: 616b75c6d467ae85
X-Migadu-Flow: FLOW_OUT
Message-ID: <a136a50c-c54c-41a0-9655-7082cc15d300@linux.dev>
Date: Mon, 7 Dec 2026 17:44:42 -0800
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
Subject: Re: [PATCH bpf-next v3 2/2] selftests/bpf: Test enum value
 relocations of an ALU imm
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261207185912.26513-1-yonghong.song@linux.dev>
 <20261207185940.26668-1-yonghong.song@linux.dev>
 <sashiko-outbox-254971@kernel.org>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <sashiko-outbox-254971@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 12:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: test_enumval_imm() ignores prog_fd and poisoning
>    checks
> --
>
> commit 1a92d823638941ac24df919e7c3956239ea66ddf
> Author: Yonghong Song <yonghong.song@linux.dev>
>
> selftests/bpf: Test enum value relocations of an ALU imm
>
> This commit adds the enumval_imm subtest to core_reloc_raw to exercise
> CO-RE enum value relocations of 32-bit and 64-bit mov immediates against
> vmlinux BTF enumerators.
>
>> diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> index 51f42b02a267f..aad90e9dff0f0 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
>> @@ -309,9 +309,52 @@ static void test_bad_local_id(void)
> [ ... ]
>
>> +static void test_enumval_imm(void)
>> +{
> [ ... ]
>
>> +		prog_fd = load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns), NULL, 0,
>> +					       enum_id, str_off, 0, true);
>> +		ASSERT_HAS_SUBSTR(log, tests[i].fits ? "patched insn #0" : "value out of range",
>> +				  tests[i].name);
>> +		close(prog_fd);
> [Severity: Low]
> Should test_enumval_imm() also check prog_fd and instruction poisoning,
> as test_early_core_relo() does in the same file?
>
> For out-of-range cases, bpf_core_patch_insn() logs "value out of range"
> and calls bpf_core_poison_insn() so the program fails verification.
> Without checking prog_fd < 0 and "substituting insn #0", a regression
> that skips poisoning or returns a hard error instead would still pass.
>
> Similarly, without checking prog_fd >= 0 when tests[i].fits is true, a
> fitting case that fails to load after patching insn #0 would go
> unnoticed.

OKay, I will checking prog_fd as well.

