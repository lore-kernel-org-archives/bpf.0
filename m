Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652548;
	b=BEPHndNEAJo/qKzX/d0zMqyHwyRa6oE0jgFTUBxXYMcvscT6DA7mRD96qjwB8fYlXF5J
	 584q+zuDG8PF+gTNDqe27KX58XI/vw/4NqBWjXwkckSPoO0wzdHUudtpR3HX0X00JrxP0
	 pD8dfysyKpLQuq8M34TsQd05xozlMK3UqCfyuggIAFe+bF5eySyMps78xlCD8OTnj04vu
	 UJjrfvZtTUUOqDdcqXgbT8rqHzwuGi6QVcBMrSd8tpY7cZGUMHVMD2YUIrMZtkdPyA531
	 HQjrbLec08xuOC9PfLHeN7DQ14Q8vDEOMPzLupjaK7S75n2i6GNGDf7Jfc0wzuvY4yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652548;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HC2RH02EXAlDLTxMDdgwW0091PI8cc5Qv7Rg7VVohk=;
	b=VxdCyIkJuFKY1t3KYH1MOCK2tizRme7pMKFbdp2VSSY2fQDYVVh0Sakt3FM5EmF0mlG2
	 SRSCQix72q0zv9jhvSNy107EGgvbwcbIfzGC3aBJ8DCFt0wWC/T8GPPhVfljnxvtcYVCu
	 hCOYGJrAjsZui1+PacUMPty1bClc7e2jrv0dWcoBynd0wjzr4Syk8LGoIqGlYQdh8oDo1
	 V6sZHW7GZOuJRQqP40AfKf5eAFO8k4V8UAt1ouXkgGKcPYdHLZ0lsXOp9HYE4F8SVriqI
	 ZqtFXOGwE7sTye/ZMI7qqjZGlo12S5XMNIw2Jtv6xO24ku/lX4HYph6qEBg5U4hXLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=clH9Xcbi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aL+KplCI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79EF606A337
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 14:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79EF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=clH9Xcbi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aL+KplCI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796652545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+HC2RH02EXAlDLTxMDdgwW0091PI8cc5Qv7Rg7VVohk=;
	b=clH9XcbiVXe3pb0Z1XVYmOoGBQCnjhFiwW5PVoFXp03zQnbKFH8F9CQh30lN/uy2OHXpfw
	+PL5Gd0q3yd55s5jJCEV0vlTfZdBNOLuFCbqBxcaGUG6dtBjeOBCLHa1cTN8aAvAWToPqz
	fwSf6rXfRybh5ST+3Nl6B231x5Kx7bk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-388-Qcg8noH7Ntm9c55QJ0a6Zw-1; Mon, 7 Dec 2026 14:09:02 +0000
X-MC-Unique: Qcg8noH7Ntm9c55QJ0a6Zw-1
X-Mimecast-MFC-AGG-ID: Qcg8noH7Ntm9c55QJ0a6Zw_1796652542
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so19078875e9.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 06:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796652541; x=1797257341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HC2RH02EXAlDLTxMDdgwW0091PI8cc5Qv7Rg7VVohk=;
        b=aL+KplCIATvmye3x02f8nFRl4VyC50omh2C+QgkMwljz4YcWR6Tu+QGbJQI7O+pRy2
         HvPAcTWbFUYrEErXrq9wyRdpBHRkaPRQ2Ib6iGIC+A54Pbc//QTZcUUCe6uZ4Oo02cij
         Ev1FJ81GWDP25TeX8I50dbvUK1dYQvNPFUMK5jwuN+dqqayBWzpMW+K+gSFGrhzoQP44
         wVFByVOJ1TSg5439DS2b8DvFN0xvXmyNKzIUBKmSPHXwn72JzshKMCN3JbY1I1/qpAjS
         smtdqi6R8mhHG70aU5aSpmvx+GH68RADiIyTE64pJgTcxs4Bv6obN+Als+bVcDg93jTq
         D36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652541; x=1797257341;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HC2RH02EXAlDLTxMDdgwW0091PI8cc5Qv7Rg7VVohk=;
        b=P8mwBruVOGTi66BAm6eZMVIkYv6kViOXv+yuOuIv9yINs6HfnFHGbhxBNpPAZrCfQR
         vyvXzu+SdYVklzAUyyWXqrsOBQtjiagLNBrKY1LhmBSJt+SRm3AlsUO41Dg0icVSfrj6
         p1mxhlWGaDLLLk2uThXqI3eLOrExFMD7B9dVFy6cT1VIBl8KhTvzsPFttlpwKfhF7770
         qAc73/KqI92R2xCMjJv5+GwXLWcdPuYRa49cEj/oRHYM9RTQvc4vQD2ZzN+jFq+oWMXG
         AHLGQCQr1/P5h+8pLVa8AX/GtoEuCp/GEju4ICZVmudSfMjvawMzto2gj78UaxMPfpFg
         cJZA==
X-Forwarded-Encrypted: i=1; AL+hErFMMlAmABMSwk1Nb81TrDaOzaYXcAxXEOvS7BAAePABq1VwjUd3m4fJ+oStKNCBTxJKvK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z96KUWrbqi4Vs6E0dkQspkD1Yq6nXHNThSU8creEILTtbywLqcU
	gixwhJL1CLTaRNQR9MLJtonMNPT0/HiCrIv6cyYtH4DKSX4JG3P8ktuIKn0p3IcUi2aCFpwUbxc
	n9TUUp2Gzg08eXg0N+/LmQhR5JWPCkWYHPWSRUvvNJdwjeYO5/RiZ
X-Gm-Gg: AZFdTZenULs2+K2zDq5dcmznoGTDBKK5kRsxTsJfoDMv33mjQ9IK9DpLicbEgz3NHOf
	z9F7jNzIWr7eYumxDNjpen7GnqcDvBbLLj7i0Xi0WC2r7FsLY7zoNSUQ6YrpJE6S94WJwsOO53l
	TqeEqFmzLfWxaJZ4aV5xn0AJ5qeySc5K33FIIJGpxi350c+RLqe3l1xqTF4+TwMpB84qV6/Rpyy
	kMS63uwsykgzi1ksvx7yaZDFrjeSFGvOpedd69uqWIRZIqZ04b9ItjUu01i1IDGTvNZoly2QEiM
	OVAEqxfG8UDZVgz7p3grallKlj0cuymS97ONTM/nEbZrsu4QHdQfT6zA2I+YtwuZZnBMMTfpmTS
	RafQY9NedRN9CZRppzJZxBlozI5y3WPrfJcr/xTf4PrLKQ0E8TvVjUoKtmNjMtONRZLi0648o0E
	YRD77lUQ==
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr190955675e9.25.1796652541620;
        Mon, 07 Dec 2026 06:09:01 -0800 (PST)
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr190955025e9.25.1796652541139;
        Mon, 07 Dec 2026 06:09:01 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm157872145e9.0.2026.12.07.06.08.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:09:00 -0800 (PST)
Message-ID: <36f9fc67-dd79-413f-b9e9-aa48ed788aa7@redhat.com>
Date: Mon, 7 Dec 2026 15:08:58 +0100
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
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Valentin Schneider <vschneid@redhat.com>, Dave Hansen
 <dave.hansen@intel.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
 Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Tomas Glozar <tglozar@redhat.com>, Greg KH <gregkh@kernel.org>
References: <cover.1796391323.git.vmalik@redhat.com>
 <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com>
 <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <DNC7DS9HOMRB.2BZDDXJNMKFT2@gmail.com>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <DNC7DS9HOMRB.2BZDDXJNMKFT2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 20:42, Alexei Starovoitov wrote:
> On Fri, Dec 04, 2026 at 09:46 AM Valentin Schneider <vschneid@redhat.com> wrote:
>> On 04/12/26 08:37, Dave Hansen wrote:
>>> The NOHZ_FULL people aren't running untrusted code anyway. So I'm not
>>> sure why they care in the first place other than being confused.
>>>
>>> Shouldn't you be getting them all running mitigations=off in the first
>>> place?
>>
>> That would make our lives so much easier :-) Unfortunately, no... AIUI with
>> Openshift we can have all sorts of things running on the HK CPUs, it's all
>> containerized but that doesn't really count anymore.
> 
> if untrusted tasks stay on HK CPUs there is no need to track every prog.
> Lets flush HK CPUs as today and track nohz_full CPUs only.
> 
> So JIT marks the CPU in the epilogue of unprivileged cBPF only.
> 
> I'm strongly against penalizing eBPF.
> 
> Instead of patches 1 and 2:

The problem is that, IIUC, this leaves the "train branch predictor on
privileged eBPF -> abuse with unprivileged cBPF" exploit open on
nohz_full CPUs (yes, both privileged eBPF and unprivileged cBPF may run
on nohz_full CPUs in production).

To properly close that, we'd need to write to x86_cbpf_ran after *any*
BPF program execution (i.e. my original patch, just limited to nohz_full
CPUs).

Alternatively, we could directly flush IBPB on nohz_full CPUs after any
BPF program execution and do the pre-allocation flush on HK CPUs only.

Viktor

> 
> diff --git a/arch/x86/include/asm/nospec-branch.h b/arch/x86/include/asm/nospec-branch.h
> index 1abeb9a..8ad4a94 100644
> --- a/arch/x86/include/asm/nospec-branch.h
> +++ b/arch/x86/include/asm/nospec-branch.h
> @@ -444,6 +444,7 @@ extern void write_ibpb(void);
>  
>  #ifdef CONFIG_BPF_JIT
>  extern void bpf_arch_ibpb(void);
> +DECLARE_PER_CPU(bool, x86_cbpf_ran);
>  #endif
>  
>  #ifdef CONFIG_X86_64
> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
> index 4ced10c..baefb8f 100644
> --- a/arch/x86/kernel/cpu/bugs.c
> +++ b/arch/x86/kernel/cpu/bugs.c
> @@ -13,6 +13,7 @@
>  #include <linux/module.h>
>  #include <linux/nospec.h>
>  #include <linux/prctl.h>
> +#include <linux/sched/isolation.h>
>  #include <linux/sched/smt.h>
>  #include <linux/pgtable.h>
>  #include <linux/bpf.h>
> @@ -2251,14 +2252,24 @@ static void __init spectre_v2_update_mitigation(void)
>  }
>  
>  #ifdef CONFIG_BPF_JIT
> +/* Set by JITed unprivileged cBPF on exit, with nohz_full= only */
> +DEFINE_PER_CPU(bool, x86_cbpf_ran);
> +
>  static void __bpf_arch_ibpb(void *unused)
>  {
> +	this_cpu_write(x86_cbpf_ran, false);
>  	write_ibpb();
>  }
>  
> +static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
> +{
> +	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
> +	       READ_ONCE(per_cpu(x86_cbpf_ran, cpu));
> +}
> +
>  void bpf_arch_ibpb(void)
>  {
> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
> +	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
>  }
>  
>  static bool __init cpu_wants_ibpb_bpf(void)
> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> index c3edda0..4edf578 100644
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c
> @@ -13,6 +13,7 @@
>  #include <linux/bpf_unwind.h>
>  #include <linux/bpf_verifier.h>
>  #include <linux/memory.h>
> +#include <linux/sched/isolation.h>
>  #include <linux/sort.h>
>  #include <linux/extable.h>
>  #include <asm/extable.h>
> @@ -3913,6 +3914,13 @@ emit_jmp:
>  			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
>  				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
>  					return -EINVAL;
> +				if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
> +				    housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {
> +					/* mov byte ptr gs:[x86_cbpf_ran], 1 */
> +					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
> +						    (u32)(unsigned long)&x86_cbpf_ran);
> +					EMIT1(1);
> +				}
>  			}
>  			/* Deallocate outgoing args 7+ area and the slot of BPF_REG_ARENA_SP. */
>  			emit_add_rsp(&prog, outgoing_rsp + (arena_sp_save ? 8 : 0));
> 
> pw-bot: cr

