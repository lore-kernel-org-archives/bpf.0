Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855052;
	b=sP9+c6hkP6G1kyd8Fg8IdgO+daqnBXVxdZFpzkbZp9g3dZ+5veL+VyK4EtAZoJMYCjt1
	 yPGbKTQ/GCV9ZR0oQyYzN3uoQkkeLXXrvkQJ4con0B5VlFMUoBOSCrXVxZEZQj/dTy7w2
	 DBwwYItU27JRkjxI6fft2IN6bMw6RshAlAv4hrUEPBZn3cQijkS2U/HnxaT026PY05t3c
	 vAxqEvjxsjtyHiaR093gB5FYWlyebJ7B7lMfEkloeTGTkaPEH4VycY6Bqy40QN2Rfywdc
	 +ppEqdGTwdEn4YfvUFkloCCWV6moNxWsiuqCkwm5VDoGyAU6Cc716KMfM/HLBn42Srw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855052;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v8AaStusg1i9eGp1EAcLSextn8EBrfnGe8gp4JU/rDY=;
	b=YhyLCFHegGW+hcUrp9KYQq+3FF3YSdl670YsxUCIsX1+xDeikUbZN8RQvnKtJKRWyLbS
	 G5XxlICiOpkuJeKI8S1swnkGZtiCpNEeSYfpuXABQHWFgJZqz3I5R5skpUiW9SBB8baCG
	 pBldFCbOdgzNBKcfstYfrugIcNcYA3GRFiERm+jCheH4XI63H65uffpmwqQAyRt5wFkcD
	 qGHMzoqprY8QV5y73wDpghISlmUZJArlRGEi1AJ0u+FqwB70Z6knxSYrVDvSKAAf1boR9
	 Y1oe/F/jziZJ9oSwQSuoNEV83ovbCLsnN8a4zMr0Jh3eFRkEWgIPwDQQ5yZjDUoqc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a1VGxFEN;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927C7606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a1VGxFEN
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pA/8HVBmGSymZruQiFKD7PS82+E7ORVI9YsZjd3nCKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855048; v=1; x=1797459848;
 b=a1VGxFENgbEtjCgZcB8QQAeGzDD7b7so0QU/1GeVm2LZGc2I5kFrRK7t62W6kF+QIFoIRkCb
 fClKg1lV2MjvKOa5TUnwN779p5EVovYgD4twFpatQRx+TMXdlvLrAgZYqHiPIeXLq8F8B6JEdur
 ohJc903BwZzZxXtflWVoSpRo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c4ee4322aa04eee7;
	Wed, 09 Dec 2026 22:24:07 +0000
X-Mizu-Trace-ID: c4ee4322aa04eee7
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2e82b2e-96ba-4d0f-9c89-ac3405034d9a@linux.dev>
Date: Wed, 9 Dec 2026 14:23:53 -0800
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
Subject: Re: [PATCH bpf-next 0/3] bpf: Use GCC's __arena keyword for the BPF
 arena
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev, "Jose E . Marchesi" <jose.marchesi@oracle.com>,
 David Faust <david.faust@oracle.com>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
 <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:49 PM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 10:49 AM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>>   23 files changed, 110 insertions(+), 45 deletions(-)
> Instead of touching every test, let's handle it the headers:

Yes good idea, although there's a corner case or two, see below...


> diff --git a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> index 0eba529..67c99e1 100644
> --- a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> +++ b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> @@ -44,6 +44,11 @@
>   #define cast_user(ptr) bpf_addr_space_cast(ptr, 1, 0)
>   #endif
>   
> +/* Once __arena is defined, GCC and clang are the same to the progs. */
> +#ifdef __BPF_FEATURE_ARENA
> +#define __BPF_FEATURE_ADDR_SPACE_CAST 1
> +#endif
> +
>   void __arena* bpf_arena_alloc_pages(void *map, void __arena *addr, __u32 page_cnt,
>   				    int node_id, __u64 flags) __ksym __weak;
>   int bpf_arena_reserve_pages(void *map, void __arena *addr, __u32 page_cnt) __ksym __weak;
> diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
> index ab9ded6..e0f7623 100644
> --- a/tools/testing/selftests/bpf/progs/bpf_misc.h
> +++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
> @@ -166,7 +166,7 @@
>   #define __success		__test_tag("test_expect_success")
>   #define __description(desc)	__test_tag("test_description=" desc)
>   #define __skip(reason)		__test_tag("test_skip=" reason)
> -#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
> +#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
>   #define __skip_without_arena
>   #else
>   #define __skip_without_arena	__skip("compiler does not support the arena address space")
> diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> index b871dc8..a9e36f8 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> @@ -188,7 +188,6 @@ __naked void constant_argument(void)
>   	     "if r0 == 0 goto +3; r1 = r0; r2 = 0; call %[bpf_ringbuf_discard];");
>   }
>   
> -#ifdef __BPF_FEATURE_ADDR_SPACE_CAST

+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)

because older GNU assembler will fail here.
But agree with the direction. I'll send a v2.

Thx,
-Vineet

>   /* Nothing checks where a pointer to arena points to */
>   OK("an address in arena is not followed")
>   NOT_WALKED
> @@ -198,7 +197,7 @@ __naked void arena_address(void)
>   	"r1 = %[arena] ll;"
>   	"r6 = 1;"
>   	"r7 = 0;"
> -"1:	r1 = addr_space_cast(r6, 0x0, 0x1);"
> +"1:	r1 = addr_space_cast(r6, 0, 1);"
>   	"r0 = *(u64 *)(r1 + 0);"
>   	"r6 *= 3;"
>   	"r7 += 1;"
> @@ -207,7 +206,6 @@ __naked void arena_address(void)
>   	"exit;"
>   	:: __imm_addr(arena) : __clobber_all);
>   }
> -#endif
>   
>   /*
>    *	p = NULL; for (i = 0; i < 3; i++) { if (have) n += *p; p = &val; have = 1; }
>
> pw-bot: cr

