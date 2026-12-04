Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397755;
	b=Cvv9eXd5t4UYGtb8zZfIsnKV31jLGWRa4nQQN1os4UDjeMBhj09QfLSquxKvIbUEBLVe
	 E1033wEzfEyVHyesHKQy1LUidEUiMVSaV3d61gpiWVbNMQZ6VHFq6nPSRAMwHkmuiwyBp
	 IHa+l8oaKken19C6yo5WFbwjdVASdUdSlOi+XJqYEK+kAPRDGfghcREuf+qr8ROr6JHQJ
	 IJs9KyN17U+zZKaR1nfhrHOSTf/mSd89h2EECACBEfJ/LbMktjIbM6oMxMnqha0cQqVlp
	 /fM7WZumHieznCuNLiSdK4HOa1hLQ63kPbKhR2TOCXsn6oZbd2VrAd38s111jlh/uEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
	b=nV14X2RHhtsou9dxbFQmtUteRB83EE0KuKavygQVsMHG1xJF9uCrweQ0e1F2a3eOytto
	 k1lcbg84cHg1OvkeVyk0p+ynRI1cG4lXA5f+o6a7EQEHjhkAaMxPErFOjEhiG16Zuwrlw
	 VlxcMautwhNxE7USquo9Q6bbeIOGdoukvQas179gggah9zwaC+5m6pcWsL6TTC5xoBd5B
	 bBbdIadpoL+44JrCqQ/Xixj+E/krKQ1rP5oqYo4X7APOm5kqZ88jXzpDH2SI9E8a+l9FU
	 xY3zIhP/mYii2HUhaPOYDoEztX6+CCiBLMgCNAANmOPSOYiyIXgfu3pKZ5l0GnpS65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gwMOSzOc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qgL3UZ2u;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4D4606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gwMOSzOc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qgL3UZ2u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796397753;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
	b=gwMOSzOcA890CRyJm5vBfgmXkfTd4jQjsn/DBSrxUUiFi1mo0SHBf4hbVYCUmeoVKUXQFv
	ypcqXnyGJqDryIZ3xqwVmF/UN4CztNT1Q/vnMj1wXGA5JpLYNxkIwTXHjDRC7Yg7AedAV3
	yXzS2OnqtJoguW4nnWNkJ6dTjlqWuRM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-T2ohkJatN6SQO_aoznXZwA-1; Fri, 4 Dec 2026 15:22:32 +0000
X-MC-Unique: T2ohkJatN6SQO_aoznXZwA-1
X-Mimecast-MFC-AGG-ID: T2ohkJatN6SQO_aoznXZwA_1796397751
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso8701425e9.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796397751; x=1797002551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
        b=qgL3UZ2uGNyfYNtAuau366AF9Kn8qYXfu4MT7rcXw9XbDH10Kt9+8h/9eT2oZhk5rg
         EocAL/vVeUCDRvN4tH9mCZ5trdCT2HGLHG4yqXMX02s2uAHdGENcvHDmnBFS5MHEtTJy
         AO9+l5R+swtJfHInIVfhUfAV5VZSd0KmQLhBkuPlb1RYCvdiKpM1BPHCyeLQ3BCd/klK
         W3JtYBJ/yqBTC9Lz09qBzK9itOOdCQlUBZndWXj8zMP/hjj2YHUdxL9ddmjVJcyOEzpW
         oEj3GRvpNu7e7GWe/g9CQqP4mwKom2+cwpys3HPiCioVqRIOkKTx81Eh4qqNkwEQH20A
         oXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397751; x=1797002551;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aO+XARrWrai7pv0JBY703wLGSUL2M8wZE0WnZVrJuio=;
        b=hacEMBM0oTtpGvNN6fVGHAlxaxRfyHp2d66bSGD2I5F4JG1S3F+IxzWVycyxMaSxTZ
         YCWIpILZB9MDoM9KUR0ciPkdSML72EFr8jEeA8A43eO/RAQeO2SdDQk80RX8Tg3J2bTX
         Wk/LXVfCdrFUalmlYcq8etjQowAMvmlC7YiUlpAeuTpCa7Kw6wUiV5gZHYYtjx/o2hhm
         RJS7oefk5tDNHzml109ruBsxC6qiganvSW6PurMiHafw48E3mrR0ssRbfQNLGC+4eLA4
         smZO9st16GFSwl9SbJFNGvxwQ9ifcBOiXo+ubkLbijkLT0tn+jL+N+IxX57U1mRj1SJ0
         9vbg==
X-Forwarded-Encrypted: i=1; AL+hErFQXApD0S/3h3FPDrhlBrTRfMZaicfvWcakpO7phd++tn7SpR4N87U8RS02iTLHAexDIr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ioAoRiAT4iMQGS8/T1t3yYQ2BNkRREVafdkB0z3gXOnTe4zxm
	eJVSWBXajyjtu7r7YVZvqjTEiEsg6LxN82Z/WHh/F0yJNVJ6vdtEfOOvcxVwt/VNervZP+AsLfi
	a9SpldH2rlZjVS3ncihFq+iBH6iAteXIYgy+Sf0g0SLAAwZFlbfAB
X-Gm-Gg: AZFdTZdImqYOj8QC9AkGLt59gTx4FNHBPAKUFcsPYM1Mbz+nj/7xEqiaQ1bJNVDgatQ
	N/OIe30hlfyL/9GIMn0OOzT0Il03m8T+Aeoxihom+RviZIBrvPOZrwPiJ3jw9MAVnQXZ0IOiHQZ
	5RS995HjlPjWt72V1sLYMCc+P/AxcI2TwMOss2fqw8yW/f7B+0AkGK85PIjUUyYxMUmaAYmE2YD
	ROMAjmHtz/FIuvdqLZlPXsJdAkS788GoGYhlioyygH+n/KKEXKaM5uReXBuRtFgo7iJ9/tQoO31
	YIN0rfREiwklct5xpxEuSb+qDMWcdpA8dxH0Bpd5Xwvm4EzycXFdnjZLnchFmLKWSRuRtAAM/Ix
	DdrgErVPWBg/PBfPmVfLwOFARWInfch1/Xjn3xWIKO2RArdh60iIvteujCCdP+p/v9w7IrGjqWV
	jwCt4MLQ==
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr90019205e9.14.1796397751355;
        Fri, 04 Dec 2026 07:22:31 -0800 (PST)
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr90018875e9.14.1796397750885;
        Fri, 04 Dec 2026 07:22:30 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm6506596f8f.57.2026.12.04.07.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:22:30 -0800 (PST)
Message-ID: <1566750f-ccb4-48b2-b934-a7b5c3b581d4@redhat.com>
Date: Fri, 4 Dec 2026 16:22:29 +0100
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
Subject: Re: [PATCH bpf-next 1/2] bpf: Track CPUs that have executed a BPF
 program
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796391323.git.vmalik@redhat.com>
 <5cf89312e3fea4409dc1fc9da6aa37b1e7a7f3b5.1796391323.git.vmalik@redhat.com>
 <sashiko-outbox-249924@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-249924@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 15:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] bpf: link failure under CONFIG_BPF_JIT=n in bpf_prog_mark_ran()
> - [Medium] bpf: missing bpf_prog_mark_ran() in bpf_run_async_cb()
> - [Low] bpf: untracked bpf_prog_pack trampoline execution bypassing
>   __bpf_prog_exit*()
> --
> 
> commit a794f32a47f5dda2a5c528bf869f1bd4c8182a6e
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf: Track CPUs that have executed a BPF program
> 
> This commit introduces a per-CPU bpf_prog_ran flag, gated behind the
> bpf_pred_flush_enabled static key, and sets it in __bpf_prog_run() and
> the trampoline exit helpers so arch code can restrict indirect branch
> predictor flushes to CPUs that have executed BPF code.
> 
>> diff --git a/include/linux/filter.h b/include/linux/filter.h
>> index 275c89ed7574a..cb408ddbca2f0 100644
>> --- a/include/linux/filter.h
>> +++ b/include/linux/filter.h
>> @@ -873,6 +873,31 @@ typedef unsigned int (*bpf_dispatcher_fn)(const void *ctx,
>>  					  unsigned int (*bpf_func)(const void *,
>>  								   const struct bpf_insn *));
>>  
>> +DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
>> +DECLARE_PER_CPU(bool, bpf_prog_ran);
>> +
>> +/*
>> + * When BPF JIT-spraying mitigation is in place, record, on the current CPU,
>> + * that a JITed BPF program has just executed.
>> + *
>> + * The mitigation flushes the indirect branch predictors (IBPB on x86) when cBPF
>> + * JIT memory is reused, to drop stale predictions from the code that previously
>> + * occupied that memory. That flush is only ever needed on CPUs that have
>> + * actually executed BPF since the last flush, so arch code consults this flag
>> + * to target those CPUs.
>> + */
>> +static __always_inline void bpf_prog_mark_ran(void)
>> +{
>> +	bool *ran;
>> +
>> +	if (!static_branch_unlikely(&bpf_pred_flush_enabled))
>> +		return;
>> +
>> +	ran = raw_cpu_ptr(&bpf_prog_ran);
>> +	if (!READ_ONCE(*ran))
>> +		WRITE_ONCE(*ran, true);
>> +}
> 
> [Severity: High]
> Does this break linking when CONFIG_BPF=y and CONFIG_BPF_JIT=n?
> 
> bpf_pred_flush_enabled and bpf_prog_ran are declared and referenced
> unconditionally here, but both definitions and exports in kernel/bpf/core.c
> sit inside #ifdef CONFIG_BPF_JIT.  Any interpreter-only build with callers
> of __bpf_prog_run(), such as seccomp_run_filters(), will fail vmlinux link
> and module modpost with undefined references to both symbols.
> 
> Guarding the declarations and bpf_prog_mark_ran() with #ifdef CONFIG_BPF_JIT
> and providing an empty stub otherwise fixes the build and avoids emitting a
> dead static branch when JIT is disabled.

Good catch, will add guards and an empty stub for the !CONFIG_BPF_JIT case.

> 
> [ ... ]
> 
>> @@ -898,6 +923,7 @@ static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
>>  	} else {
>>  		ret = dfunc(ctx, prog->insnsi, prog->bpf_func);
>>  	}
>> +	bpf_prog_mark_ran();
>>  	return ret;
>>  }
> 
> [Severity: Medium]
> Should bpf_run_async_cb() in kernel/bpf/helpers.c also call
> bpf_prog_mark_ran()?
> 
> Async BPF callbacks (such as bpf_timer_cb() and bpf_wq_work()) invoke JITed
> subprograms allocated from bpf_prog_pack directly via callback_fn(),
> bypassing __bpf_prog_run() and the trampoline exit helpers.
> 
> A CPU that runs one while bpf_prog_ran is false is skipped by a later
> targeted flush when those bpf_prog_pack chunks are reused by cBPF, leaving
> stale indirect branch predictions live.
> 
> All callers of bpf_run_async_cb() already run with migration disabled, so
> calling bpf_prog_mark_ran() after callback_fn() there closes this gap.

Good suggestion, will apply.

> 
> [ ... ]
> 
>> diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
>> index 619297eae8c15..43c1b2fb88399 100644
>> --- a/kernel/bpf/trampoline.c
>> +++ b/kernel/bpf/trampoline.c
>> @@ -1382,6 +1382,7 @@ static void notrace __bpf_prog_exit_recur(struct bpf_prog *prog, u64 start,
>>  					  struct bpf_tramp_run_ctx *run_ctx)
>>  	__releases(RCU)
>>  {
>> +	bpf_prog_mark_ran();
>>  	/* Before the exit, which can enable preemption: time off the CPU is not run time */
>>  	update_prog_stats(prog, start);
>>  	bpf_prog_exit_run_ctx(prog, &run_ctx->run_ctx);
> 
> [Severity: Low]
> Can a CPU execute JITed trampoline code from bpf_prog_pack without setting
> bpf_prog_ran?
> 
> On x86-64, arch_alloc_bpf_trampoline() allocates trampolines from
> bpf_prog_pack, and under BPF_TRAMP_F_ORIG_STACK the trampoline runs an
> indirect call *rbx there with migration enabled.
> 
> In an fexit-only trampoline, a task can run call *rbx on CPU0, sleep in the
> original function, and migrate to CPU1 where __bpf_prog_exit*() runs,
> leaving bpf_prog_ran false on CPU0.  The same happens through
> __bpf_tramp_exit() or during skip patching in __bpf_trampoline_unlink_prog().
> 
> If the trampoline image is later freed and reused by a cBPF allocation, a
> targeted predictor flush would skip that CPU.


IIUC, this should be resolvable by adding bpf_prog_mark_ran() to both
__bpf_tramp_enter() (to cover CPU0) and __bpf_tramp_exit() (to cover CPU1).
