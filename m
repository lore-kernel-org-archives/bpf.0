Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491320;
	b=3cBu2LtOYH0WrPRfg6GewVrlSm8Osl1knugAhUyjohsLxjUtzTp6xC+k/3drfIH39eZk
	 vmBruYg0e/pU1pnJwx0kGuvrTUJ/RCnFTscHUbrANUIAbv7PS1CE7f+fkjC8vvovr/QHT
	 RcQKrdBS9+DFdcDNEkBZDdUlSJgoL2IUtFcbzOMMN1JTnczHA9geu6au2PEAKjj0oivLG
	 vn2JiC8NQkIhnZR+19BW3RPJKdm+2/EffX79BXtqM01YIKDRbUZmOelD8Vax+O7cCwfiY
	 yOQ/lq/hovgYEta+1CDkKDSj5Uex7sgWaqGFuCcsyjTpvyj39Rnts/3YjWC01X0ZPtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491320;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sQCpLYF9zO+ep93mkKSDNN/F5fQSA0PMQ5Eky2zPYcU=;
	b=0IOFSCU4ecf/wrh6OnIO2AQVjqawLPQN34DiOaTy+G3QMhLR8s9phS0zv2oLlfhyPwv+
	 xOKE3I52QKbbeQ/V7mEBz+OINikkuo0RMz/UV8IQEXWKoR21KPOuDqbBnLPCh4kD9zuem
	 g4xGkuH/yYoriyRfx/oB+UgDb1f+9BHnS2YbjuzSaO6z4GErYgiFCi3UxmhR5Xwh6f6Vz
	 fUXxrFuSKyzvWyJChpguRM51swq6QtmT6Pgi1WO8UsPSFkntSyaMt8iSYTXR6s7WCf1mN
	 MpSOLw0y/39rpUDNYH2moLPqn4vT7inqvuDFBmC/KyJM4CZ4PPEVxtZ6WFy0ZF3MRyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gSMO9fbL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AKZv30NS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EF4606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gSMO9fbL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AKZv30NS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797491318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sQCpLYF9zO+ep93mkKSDNN/F5fQSA0PMQ5Eky2zPYcU=;
	b=gSMO9fbLbWHAjVx6gXuF1jR+QtII0yfKh3mhf1iQ9pOcl5tVBJ7m03m2YZZIGtRIs6z1zg
	SPxUmkjk0rQzIzpKJHeS2S7MHU6kym0rhE1bJWgHcjoQxr9j9fLkv3qTyFy7CKvBBmlPA4
	BLil5mHsjyatGagxQbFygXmMAOrG5lQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-213-XYVfqbOEP5GuWhR4jdOrng-1; Thu, 17 Dec 2026 07:08:37 +0000
X-MC-Unique: XYVfqbOEP5GuWhR4jdOrng-1
X-Mimecast-MFC-AGG-ID: XYVfqbOEP5GuWhR4jdOrng_1797491316
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so3451135e9.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797491316; x=1798096116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQCpLYF9zO+ep93mkKSDNN/F5fQSA0PMQ5Eky2zPYcU=;
        b=AKZv30NSCP19c3FjG6EUJncx9rY/69QLOTaiFhIojmCNDrViwi3h7jXOHrkQlk7g8n
         WZAhQTKTX3gdphxGCQY7N9LNPOgfORJNt2w1AkT+6P7/tiuchwcqr2ilyT4FCNeen6wf
         Cva47LRo0XabIbbbBp4hUwjRHIi2kabSNy3A06mCAtAUq/L9QdOXcPAxBzH4lauWXxlC
         V/fxSWcnV54YpOA7Ep+obd7HJ9mHfzr+qPL17yCXXxBGVrO1uaqdfPE5LW5WZd2KW5vW
         N7mEZC9CDnka4e6uX8uTneokEFe1V9QVHCdFiBsaMmwaa211NHKku6kKuHBSpH4WTmj/
         HRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491316; x=1798096116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQCpLYF9zO+ep93mkKSDNN/F5fQSA0PMQ5Eky2zPYcU=;
        b=HHnWYdo6tcqz7b/dX6Nc+Vluk0GWgyRMdU3M8/gWYFYxjHTirPZNToF7henCXK+HPl
         xW/+PbuJaHSEPp3JIoxg2SVFqa9jCeqOw4ZdWIpBvDmaTG59KuKeVNbBvTWSFKCLagR2
         crGDHnwxHaEkp5MNsn5yJkTDdtURJ1NY7HNI9WxAxt51BCg4xbRm1+SC3cXw9A985wmV
         qxNV3EkCcxesJY4vwrtWUYPyGEP29wta2Nw0txxl6Q2IWGXCCKx1/9geegPx08Ld+5+8
         t5Y16Kv73lgMCMU0JUlPacbBomRs1oF1kBcxtse8AgNQCZXCx9I0MDjgmqIxkMJ+DABq
         RWhQ==
X-Gm-Message-State: AB4q+uExjR2mJxIioVS9awDFJupBmTfalD9ysKcy6LsloFbZTKV/Ssyf
	9O0+jO5d71vGZUyRnu8vVq3+zqs+iG4X/XRgiJg/IHm3hhid5+6ANIAsOLYRg4N1vRJxezyX/qY
	sfzhwZaBXIRDl04La4YHkXyV6nWvUUV1FqfhY8OiMGBkLRPIkpMwu
X-Gm-Gg: AZFdTZfVyIFeI0Odhca7HtuBRtF8O+iEGDiB1EBXFQg5PDBBD3mHENiznXB22YYD7ff
	uq1UNI9Lcjn+aPOmq/tFdrrVO7Ufs3Fo7TSM2U2Pu5CUm35v9OpRm2Dy2dbpzks8sThHnnGLIvf
	MgEfmPqWwGopZlJMI4q6pYU/bAd3ojyzkWkd7uHjFoO6NUmSdDZhn2r3WpoPCD0lGNNcTtxhCWO
	K5RnPoEtBVlamhAjzgGlDcdcIYe33ihq0+mKjNQRAe6XVZkQrUTnVpb9sAniKuKdPaZyE1zYmJp
	W5VDtQd7PdFCjuKJXg3PqniV2PeOEtv0iFlQ8j9lpbYWtOqbq6AmLTxCsztFlGwnujRbldBNX+g
	YNDhnM+XHiOKILWeS/Zpdy0SsVyYATCPb1Ez36MItQFcoygRkunHGlVgybb54w16FJ9tzy3mTgw
	G8c5g=
X-Received: by 2002:a05:600c:19cb:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bd9e126f56mr15586755e9.30.1797491315913;
        Wed, 16 Dec 2026 23:08:35 -0800 (PST)
X-Received: by 2002:a05:600c:19cb:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bd9e126f56mr15586105e9.30.1797491315469;
        Wed, 16 Dec 2026 23:08:35 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm185261795e9.0.2026.12.16.23.08.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:08:35 -0800 (PST)
Message-ID: <ced10bd1-13a7-44e3-b3d6-4fba169b0409@redhat.com>
Date: Thu, 17 Dec 2026 08:08:32 +0100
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
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
To: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Valentin Schneider <vschneid@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>,
 Anna-Maria Behnsen <anna-maria@linutronix.de>,
 Frederic Weisbecker <frederic@kernel.org>
References: <cover.1796999810.git.vmalik@redhat.com>
 <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
 <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
 <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 09:56, Pawan Gupta wrote:
> On Fri, Dec 11, 2026 at 09:26:43PM -0800, Alexei Starovoitov wrote:
>> On Fri, Dec 11, 2026 at 06:42 AM Viktor Malik <vmalik@redhat.com> wrote:
>>> To address the issue, introduce an alternative mechanism on nohz_full
>>> CPUs - flushing before each unprivileged cBPF program execution in
>>> __bpf_prog_run(). This will allow to omit nohz_full CPUs from broadcast
>>
>> This still penalizes eBPF.
>> bpf_pred_flush_enabled is on by default with eIBRS, even without
>> nohz_full. Every run of XDP, tc, cgroup prog now does:
>>
>>       jmp   1f                // bpf_pred_flush_enabled
>>   2:  <call the prog>
>>
>>   1:  testb $0x4,0x4(%rdx)    // prog->unpriv_cbpf
>>       je    2b
>>
>> A check in __bpf_prog_run() is not an option.
>>
>>> flushes while keeping the mitigation in place, since unprivileged cBPF
>>> programs reusing stale branch predictors are the real attack space. For
>>
>> IBPB before the run is not enough, it seems. The prediction from
>> the last run stays. Say A and B are unprivileged filters:
>>
>>   nohz_full CPU                        HK CPU
>>   IBPB
>>   sk_filter() calls A
>>                                        free A
>>                                        B reuses the chunks of A
>>                                        IBPB on HK CPUs only
>>   sk_filter() calls root's filter
>>     unpriv_cbpf == 0, no IBPB
>>     predicts A, speculates into B
>>
>>> +static void bpf_flush_pred_local(const struct bpf_prog *prog);
>>
>> x86 defconfig doesn't build. The CONFIG_BPF_JIT=n stub is still missing.
>>
>>>  	cant_migrate();
>>> +	bpf_flush_pred_local(prog);
>>
>> In the v1 thread you said it's more efficient than separate packs.
>> I don't think so. A socket filter does IBPB for every packet.
>> A seccomp filter does it for every syscall that misses seccomp cache.
>>
>> Let's give unprivileged cBPF its own packs. eBPF never gets into them.
>> Then it's enough to mark the CPU in the epilogue of unprivileged cBPF.
>>
>> What a nohz_full CPU pays:
>>
>>                             today       v2       diff below
>>   ------------------------  ----------  -------  --------------------
>>   eBPF run                  -           3 insns  -
>>   unprivileged cBPF run     -           IBPB     1 store
>>   cBPF reuses dirty chunks  IPI + IBPB  -        IPI + IBPB if marked
>>   cBPF needs a new pack     IPI + IBPB  -        IPI + IBPB
>>
>> A new pack does flush_tlb_all() in set_memory_rox() anyway.
>> bpf_mt() can migrate when nft_compat calls it, so the diff pins it.
>>
>> No need for unpriv_cbpf, the 2nd static call and the exports.
>>
>> There are no numbers in v1 or v2.
>> Pls add max latency on the nohz_full CPU, before and after.
>>
>> Pls respin with this instead of patches 1-4.
>>
>> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
>> index 4ced10c..c6ed7f7 100644
>> --- a/arch/x86/kernel/cpu/bugs.c
>> +++ b/arch/x86/kernel/cpu/bugs.c
>> @@ -13,6 +13,7 @@
>>  #include <linux/module.h>
>>  #include <linux/nospec.h>
>>  #include <linux/prctl.h>
>> +#include <linux/sched/isolation.h>
>>  #include <linux/sched/smt.h>
>>  #include <linux/pgtable.h>
>>  #include <linux/bpf.h>
>> @@ -2253,12 +2254,19 @@ static void __init spectre_v2_update_mitigation(void)
>>  #ifdef CONFIG_BPF_JIT
>>  static void __bpf_arch_ibpb(void *unused)
>>  {
>> +	this_cpu_write(bpf_pred_dirty, false);
>>  	write_ibpb();
>>  }
>>  
>> +static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
>> +{
>> +	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
>> +	       READ_ONCE(per_cpu(bpf_pred_dirty, cpu));
> 
> Since now we are already tracking which CPUs ran cBPF, why not just send
> IPIs to only the CPUs that set bpf_pred_dirty?
> 
>> +}
>> +
>>  void bpf_arch_ibpb(void)
>>  {
>> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
>> +	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
>>  }
>>  
>>  static bool __init cpu_wants_ibpb_bpf(void)
>> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
>> index 85bae9e..c8d0bc0 100644
>> --- a/arch/x86/net/bpf_jit_comp.c
>> +++ b/arch/x86/net/bpf_jit_comp.c
>> @@ -13,6 +13,7 @@
>>  #include <linux/bpf_unwind.h>
>>  #include <linux/bpf_verifier.h>
>>  #include <linux/memory.h>
>> +#include <linux/sched/isolation.h>
>>  #include <linux/sort.h>
>>  #include <linux/extable.h>
>>  #include <asm/extable.h>
>> @@ -4403,6 +4404,13 @@ emit_jmp:
>>  			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
>>  				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
>>  					return -EINVAL;
>> +				if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
>> +				    housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {
> 
> This(and other) housekeeping conditions can then go away. If a CPU
> (isolated or not) ran a cBPF program, it gets an IBPB, otherwise not?

In such a case, we would separate unprivileged cBPF programs into their
own packs every time the mitigation is armed. That should allow to
further clean up bpf_prog_pack_alloc() because we can unify the code
paths for clean pack selection and pack separation.

As a consequence, every time the mitigation is armed (with eIBRS), this
is going to introduce small overheads:
- one extra instruction in each unprivileged cBPF program
- one extra 2MB pack to hold unprivileged cBPF programs

Since eBPF are not affected at all, I hope this is deemed as acceptable.

Viktor

> 
> This should help fix the other regression report (without nohz_full):
> 
> https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/
> 
>> +					/* mov byte ptr gs:[bpf_pred_dirty], 1 */
>> +					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
>> +						    (u32)(unsigned long)&bpf_pred_dirty);
>> +					EMIT1(1);
>> +				}
> 

