Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680067;
	b=A738VnLDpf/Uu04NOsWuLi39Tp+VODbRHMf9VjtfFcgRTlpmhXdw40RoLpCVxTwfD2dC
	 RV037yuxcULIOmvf0nINogx4AJDQOWzQnHtgEQY+0ow2FLd9wH361xODo9YCcp5tlt9eu
	 VPAap2oX/BZesSJdHSiFBWCDicM5Dz4NYY20njArtyTkR/j/Dcw8YxkmHOJodaJoZB5Oz
	 +WuCfEBsxrnyziWBI5Ubx/LlxBOBtCTn0Q2SIVPSD+CfdQG5ck4T/xX9k95MGPpKnYhma
	 uTl/moa0dR+RCUjyoJAccPs0J4SoPG6YOc/TWkyBOMaE7B5ytfpMX8/CLY94PvxOCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680067;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=G+aalf1kOTz9HKMrVrCvEuOeRcQlbQ9MewD5X4kYblE=;
	b=4ZIeIKxu4rDolbzaWbu0tfT2G+Afzg65N4d0AKaWoahtKJYfNQLKNlZ3uRJsV4EEMYab
	 kMpDKTiXDTamWCGgMkfvLYPySkkcywx48pJbFku1TOj1bms/tvTbrpRhFLzOOzuaPLhF8
	 VGsicp6lm2dkg2rsIlbcCvdoebC3C2fdsjCaYRq0XPqOIJXqXjEkC1Mgd9Rczx9I8Xk9x
	 UDx/TZNGSucT4LYKZY7zsbQSoBe4GZwc+0XmdD35/xjnq1gt5fLf8DhNygdfXDRLWkdVQ
	 OCouO4HrYhBusJ1gBnYH2SQrqw1HIFybABrWtsIEvvP5GswT1z5+GUURXl9PGfwKamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPY9hD5Q;
	arc=none smtp.remote-ip=95.215.58.121
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C20B606A31C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C20B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WPY9hD5Q
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CiTYk3KHl1QJifOh0Qbph2dZLa8fBCarZpQ1h7pgMiU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796680064; v=1; x=1797284864;
 b=WPY9hD5Q2W904wrlZOiI0ZSRoT3D2O364cUstHXb0bRpHk4YnaOuQ4NcOMgmpAP9HeF0V/W+
 OzESm1o1UQASdnwFSmh77JP6cNXVKNcF3DV4q4IntorfzRH5kn90k1W8UHpyw+l4b2NHJoyvlg6
 JUw3JJ2WwlbOQIt3KIbFi49k=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f5c2678c9b68755;
	Mon, 07 Dec 2026 21:47:44 +0000
X-Mizu-Trace-ID: 7f5c2678c9b68755
X-Migadu-Flow: FLOW_OUT
Message-ID: <18dd786c-87c9-407c-88f5-51b6e6303cbf@linux.dev>
Date: Mon, 7 Dec 2026 13:47:39 -0800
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
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
To: sashiko-reviews@lists.linux.dev, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, bpf@vger.kernel.org
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org,
 akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <sashiko-outbox-254975@kernel.org>
Content-Language: en-US
From: Vineet Gupta <vineet.gupta@linux.dev>
In-Reply-To: <sashiko-outbox-254975@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 12:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] percpu: missing Fixes trailer for commit 9216c9162378
> --
>
> commit 2d0a97d09df486ff2765c2d9c7dd9d96617fe41c
> Author: Vineet Gupta <vineet.gupta@linux.dev>
>
>> percpu: do not put btf_type_tag on per-cpu variable declarations
>>
>> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
>> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
>> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
>> declaration specifier position on the variable's own type.
>>
>> arch/x86/include/asm/processor.h has
>>
>>          DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>>
>> which an x86 defconfig preprocesses to
>>
>>          extern __seg_gs __attribute__((btf_type_tag("percpu")))
>>          __attribute__((section(".data..percpu" "..read_mostly")))
>>          __typeof__(struct cpuinfo_x86) cpu_info;
>>
>> and GCC warns:
>>
>>          processor.h:232:36: warning: ignoring attributes applied to
>>          'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.
>>
>> The compiler is right to object to a type tag on the aggregate, and the
>> issue is fundamental: every variant of an aggregate shares one DIE, so
>> there is nowhere to put it. clang drops it silently and GCC warns.
>>
>> The tag is meant to record that a pointer points to per-cpu memory, and
>> cpu_info is not a pointer.
>>
>> And this gets worse: for a pointer-typed per-cpu variable GCC attaches
>> the tag to the pointee, so
>>
>>          static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
>>
>> comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
>> is the other way round: hrtimer_running lives in per-cpu memory and
>> points at ordinary memory, while that record says it is an ordinary
>> pointer to per-cpu memory. clang emits no tag there at all.
>>
>> Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
>> use it in __PCPU_ATTRS(). The cpu_info declaration above becomes
>>
>>          extern __seg_gs
>>          __attribute__((section(".data..percpu" "..read_mostly")))
>>          __typeof__(struct cpuinfo_x86) cpu_info;
>>
>> The pointer spelling, T __percpu *p, is unchanged and keeps its tag.
>>
>> A side effect is that an x86 defconfig built with clang (not GCC) loses
>> 140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
>> 3360 bytes. The reason is that before the patch, the tag on the
>> declaration also tagged the type of the explicit cast in
>> __verify_pcpu_ptr():
>>
>>          const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;
>>
>> clang records the type of each explicit cast in DWARF, and pahole
>> converted these types to additional "orphan" BTF records, not referenced
>> by any other BTF record. The verifier uses the percpu tag only on attach
>> function arguments and struct members. So the loss of these tags is
>> actually a net improvement.
>>
>> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
> [Severity: Low]
> This fixes a GCC -Wattributes build failure and wrong BTF type tags on
> per-CPU variable declarations introduced when __percpu gained
> btf_type_tag("percpu").  Should this include:
>
>    Fixes: 9216c9162378 ("compiler_types: Define __percpu as __attribute__((btf_type_tag("percpu")))")

This is more of a side-effect thing and not really in fixes territory.

-Vineet
