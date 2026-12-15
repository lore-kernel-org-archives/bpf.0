Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336221;
	b=KtRcZmV1YSIr/632Lq2EbKO4RlWcRhD/Dh+yY1mZSfySQKpdApa8v+jUtukmOOpZLMtD
	 S8oAa57jIjrhTbPFlMRtw+MPHH7sZgnTJjf2/3MvGbod/S8Ozc58FVSs6w9H9JnYmlC2o
	 ENZZUpFC1yERE6In81jYJgnMduXsfV4lBu+oFSN2bM2bmkZ6UZLigpbab7l2wO7EN6wdr
	 BHUswBh6sw2U4JcyfAETSNmvRHDJ5P6pIEmbgQepnZX5VJg7kDHcz8i1tPlslchkNxY9v
	 vlhhP0Zh2AGdqZtaDX4G5uo0f53sQiNe4H2DST6WfkRbxiJtQ2AwZABjhpbpJ5IybPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336221;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LqavwsHxKvTwcJmfB0gyTS0H5lR0NlHwHsVU2xZRahg=;
	b=t7Z6LdoLXzk42iOFSk4UbbhTwLICSrbF5MVHaVonhIkXQ0lJcCL8XERfZ20pNBakI+PT
	 EzddLedDVhBAvKIZl8DrA9O+iFfsoiL38PsNNLfrLYlF2WudAfge3D3Nv/mIaTVFQZKCW
	 zNqiwWOzshpmCGNtuT83n/0dUg+vrOuaMGI5O469XKxmRBm9DtfGeWiBvGb7Q9Kb15Uu3
	 3cKmQEJs/Epw+4RrJD7VPuTT+efjNWfolx85CFAhLVQx4HO8SvoHb/lYkCA6AYWEAErtF
	 yu2wScWWqDAgKyyjFG3KseMD9uZBvgjFf5iyhZ7UQaoltCfXuqiNq7auVv1P3zOTHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QqulNYWU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="eA/IPimL";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DCE606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 12:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QqulNYWU;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eA/IPimL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797336219;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LqavwsHxKvTwcJmfB0gyTS0H5lR0NlHwHsVU2xZRahg=;
	b=QqulNYWU/y2je8sDpkr8begbIuY77K08O2/3vjzdG0YtMjn6Vzviag6p6IGLHRTAjROu4g
	WoejtH79NGnNlI6Q6y1pcagz+/XgorGMMIEz8378O2CmYuoPcdpmwnW5wMqhePTTK06Ep+
	4MFGYXPj+t8Ma1K43l9NTAJCGaQEnsM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-693-oMjeajU3NfyujUzZZQO1XQ-1; Tue, 15 Dec 2026 12:03:35 +0000
X-MC-Unique: oMjeajU3NfyujUzZZQO1XQ-1
X-Mimecast-MFC-AGG-ID: oMjeajU3NfyujUzZZQO1XQ_1797336215
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso454584f8f.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797336215; x=1797941015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LqavwsHxKvTwcJmfB0gyTS0H5lR0NlHwHsVU2xZRahg=;
        b=eA/IPimLpU5m67Ap9vArsBv7gwEJ369g5CwJpwgtftBcnySJS5Bpx1BC+tWECVV4MU
         cZL/yU94mkTN2Scws8YvTc1WSgDQQ6tON8DDs3YsNpRKnCM/dx3GhKDFP9FLyL6PBYCR
         2mMfaobSlzeycg3/Z6IIR4yL+Q4XQ7xqmAZPB/HwsuEubOY1Elb9xWVZzHoiW3KL+3NE
         /7h2y/FuJqtwVqOIJxiYMStyEA6BnN0ZE6TP/Y0s/GhZeKSofNpzJTW5BKbEXFUW0FaJ
         eT9FVX/3NYmhRjFQcDOfgbIVsV4eWA4bl/GhI1rtylSgiJUC8rJ94gQLBMnkj5W5g06F
         e6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336215; x=1797941015;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqavwsHxKvTwcJmfB0gyTS0H5lR0NlHwHsVU2xZRahg=;
        b=lrezv4Wlux4f9yQTcdiOrh3fc7iNVoP7nwQ2rcoQMySaIAdOjMPFdb7JQ5qE+yiuP9
         cBzOYU6JFBVoHHzHJ2IlCXyY3o4uMv6rE/fDLYWscH8EZv4ssSAEGS5wMbwKmXtt4cyo
         YplQWIOk8QPIB2I4gdgtLL/hAP22Au20/4nSn9/n+JcOZz2biivu0Z3wiTQE1m06XDQg
         qi1p3BNNAvoUexOFWi7FeKtp24+cVqDOYkVj/SMnE6odeltEiDuIcKntsU+meSw3H95R
         40oeQCjeL+sWmOwQm3gxYQ1x7nYPOrXqTi+Z8mUcJ6/8NlkYA/X2d/O6j3HcIhDjg1pH
         XniQ==
X-Forwarded-Encrypted: i=1; AL+hErHphzJ7tg7JMNWtwVVY+9ComGs9E6XVHhMcZCohqdeLmZmacldu1JQyP5Mog2r5ZSVe6NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsbV5yIyVP943IS6zE1+GZuU88twGn3+HtKuglUqxzPt+MqH/b
	wnq3zDIZklQ0SCDN+Z0qP/rD6xQttLs18p9rUopbuGSUDkaH09swo/y4Hfg/FBMUbxy76GODsT9
	g1XerrAeuQGETPi8m67tFwSn3yHilJHzd+1daHnPFL+wspAm9J1Nf
X-Gm-Gg: AZFdTZfNvUlFk5X9C6XHdJqYbYS09y3oDTC0CVgOvfzGgyZEpyntZAsYcmFihWJxtKZ
	5DEUZzQ0psAXMOjY0gbqxF+JQKpNzH1Q0v3+l34xKgrIvWPhHKtArcfhIC3Kscnnfe8X48uK6vw
	BzWBNiaN3yG2QiD/FyxGcNUoNxiejwV7vw9dNp2rxduokVL7CIpeSoklbAA3wrQ1EE+UDOpReBF
	KmCmI8WkFHr+OYWHsR0cuHjsv6RLLInfDVCW69IokSquM/IhtlE2h+0h5d17xd7G/DQWmG9WVLk
	J0ahAo4zUuhBTGaicHGdjVA42Hy49pp5NJiHgpjdj3ZXua+8inVtM9wAg2IfE1fQvKqnYD2a6og
	3PA4yPZly9nHppJ7uZxN30s7RbQTygXvMtaLU/MKUrXTtcI+k606bxDtyiSGzHgDiIdTKJBPS3B
	BZjNJ8xjQ=
X-Received: by 2002:adf:e011:0:20b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e55aca4c01mr12030166f8f.47.1797336214594;
        Tue, 15 Dec 2026 04:03:34 -0800 (PST)
X-Received: by 2002:adf:e011:0:20b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4e55aca4c01mr12030115f8f.47.1797336214008;
        Tue, 15 Dec 2026 04:03:34 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm2989296f8f.46.2026.12.15.04.03.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:03:33 -0800 (PST)
Message-ID: <8e52e304-fef1-4806-b629-6ba16f91766d@redhat.com>
Date: Tue, 15 Dec 2026 13:03:31 +0100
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
To: Tomas Glozar <tglozar@redhat.com>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>,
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
 Anna-Maria Behnsen <anna-maria@linutronix.de>,
 Frederic Weisbecker <frederic@kernel.org>
References: <cover.1796999810.git.vmalik@redhat.com>
 <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
 <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
 <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
 <CAP4=nvS4DhV29X85Qo+NMTqtpUtxMiikwnT-Z04GdAPVXbUCeg@mail.gmail.com>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <CAP4=nvS4DhV29X85Qo+NMTqtpUtxMiikwnT-Z04GdAPVXbUCeg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/15/26 10:58, Tomas Glozar wrote:
> On Tue, Dec 15, 2026 at 9:56 AM Pawan Gupta
> <pawan.kumar.gupta@linux.intel.com> wrote:
>>>
>>> +static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
>>> +{
>>> +     return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
>>> +            READ_ONCE(per_cpu(bpf_pred_dirty, cpu));
>>
>> Since now we are already tracking which CPUs ran cBPF, why not just send
>> IPIs to only the CPUs that set bpf_pred_dirty?
>>
> 
> Indeed, the dirty flag approach does not rely on nohz_full
> assumptions, unlike the unconditional flush one, and its original
> implementation [1] did not contain any housekeeping checks (only the
> motivation in the cover letter mentions isolation). The reason why it
> is used in this version is that the flag is not checked at all unless
> nohz_full= is on (see the diff chunk below) which saves instructions
> in the BPF program.
> 
> The question is whether the instruction count optimization is worth it
> or whether the benefits of fewer IPIs (likely by a lot) also on
> non-nohz_full deployments outweighs it.

Note that it's not just the few extra instructions but also a small
memory overhead because of the cBPF/eBPF chunk separation, which is
necessary to keep the mitigation sound. IIUC, it's just a one 2MB chunk
overhead in the worst case so it's IMHO a reasonable trade-off.

Also the eBPF runtime path stays untouched in any case.

Viktor

> 
> [1] https://lore.kernel.org/all/cover.1796391323.git.vmalik@redhat.com/T/#u
> 
>>> [..]
>>> --- a/arch/x86/net/bpf_jit_comp.c
>>> +++ b/arch/x86/net/bpf_jit_comp.c
>>> @@ -13,6 +13,7 @@
>>>  #include <linux/bpf_unwind.h>
>>>  #include <linux/bpf_verifier.h>
>>>  #include <linux/memory.h>
>>> +#include <linux/sched/isolation.h>
>>>  #include <linux/sort.h>
>>>  #include <linux/extable.h>
>>>  #include <asm/extable.h>
>>> @@ -4403,6 +4404,13 @@ emit_jmp:
>>>                           !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
>>>                               if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
>>>                                       return -EINVAL;
>>> +                             if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
>>> +                                 housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {
>>
>> This(and other) housekeeping conditions can then go away. If a CPU
>> (isolated or not) ran a cBPF program, it gets an IBPB, otherwise not?
>>
>> This should help fix the other regression report (without nohz_full):
>>
>> https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/
>>
>> [...]
> 
> The original motivation (see above) is, in my understanding, the other
> way: the unconditional IPI to housekeeping CPUs is the consequence of
> the housekeeping check here, whose purpose is to reduce the BPF
> program instruction size on systems without nohz_full enabled.
> 
> However, IMHO, the regression you mention argues that the extra
> instructions are worth it. Also consider that systemd services
> commonly use unprivileged seccomp filters, which cause a BPF IBPB
> flush IPI storm every time a service using them starts. Measured on a
> 7.3.8-200.fc44.x86_64 kernel with the IBPB mitigations on:
> 
> localhost# echo __bpf_arch_ibpb > set_ftrace_filter
> localhost# echo function > current_tracer
> localhost# systemctl restart irqbalance
> localhost# cat trace
> ...
>     (irqbalance)-182347  [002] d..1. 93533.193561: __bpf_arch_ibpb
> <-smp_call_function_many_cond
>           <idle>-0       [003] d.h1. 93533.193561: __bpf_arch_ibpb
> <-__flush_smp_call_function_queue
>           ...all the other CPUs
>           <idle>-0       [013] d.h1. 93533.193716: __bpf_arch_ibpb
> <-__flush_smp_call_function_queue
> 
> Depending on the system's exact setup (for example, regular systemd
> timer tasks) this might occur rather frequently. A global flush will
> disturb not only only nohz_full CPUs, but also CPUs where a busy
> workload is running and that would otherwise not need the flush,
> because the load kept tasks using cBPF programs from running on them.
> 
> Tomas

