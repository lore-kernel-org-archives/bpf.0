Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398412;
	b=HnhiDbVC0XoXiZWSB2vv7aK7qTKq5GYzKG8nouxiU1uKZs1xJdinX7LDEUyrC+tBngK0
	 qHD76kVNoBFdksziQkwT9HQ+bQg+PghpPGeicri2NlkydzJoCyiIPxTZLjAutdJHC5+Oh
	 XdqqvwCW05rJr/bjERA5b7wnLteb6vOuA3TcOPuw0xVA5MNxCDSqJCMXjt6H9W2PsQN1y
	 RrzHU5Blpkx1fuvBUHY9cLgP4/oZvXFOWWTxXfILzaIzrh9IGQLtelIykdOckrEycDyg4
	 bpE7gPIRMu9cLFp0gi6w7b/nzvoQRfyqJOLSy13RgEE2aPZrTVifpFjDOzHDnDgMFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398412;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
	b=P4TraAE3FUuQn4YtD1c/ygJClJiZNDAuIQq5wo5VB5sktYMezskQcL/a97Gg1TEUTunD
	 kM/ebWgLQ8YpfKlpKETaJp9dNbIL8Es4cQOkoI65fKKowuBvKUPJZq4OXx/U71WTXDXXH
	 9fcZBds76K0t9KOhkN+n1j2Vu79wKRvaF25iW1HkOfgWmqkFOgUUX3QR1AOsD3xsf4GK+
	 l5ysQ7sgSHOkTdJxmFLCj//QzCO5wcmaulQTYE/+LmK6gSQ3orEEWs+kHWIG7qYTGVELY
	 VHSzAG4Hf0H7CKDaJf0ExCb7ngSchsos2+AsxHYKyudgc8GYok3gNVmmOFHWX39RRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YJpXUwbY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CN+VfrR5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71E9606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YJpXUwbY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CN+VfrR5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796398410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
	b=YJpXUwbYCxHC2sITo9eDkXSgjw8oKmYHzwJGsJPScKOfD0nYEmGAwyk/6GhwPOTpgpePsb
	gXGZtE05zvtuOrzwm2Bqom95dfmXE7QEEVS9PvFtl9CP/mh3iUYUhjNmjbNw+sc7aplT6e
	ma/nACUroHgfLnl7TxbY32aZOL9VVE0=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-ZQGS-XFtPJesdG9n-XHTgg-1; Fri, 4 Dec 2026 15:33:29 +0000
X-MC-Unique: ZQGS-XFtPJesdG9n-XHTgg-1
X-Mimecast-MFC-AGG-ID: ZQGS-XFtPJesdG9n-XHTgg_1796398407
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so828941f8f.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796398407; x=1797003207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
        b=CN+VfrR5PonOsJ8TCZeEnxzR7MBEHumqe+tH1+J4jBvAU1EUHgQacw4N/R9v+BaMpk
         /ok8ykeBkBFB1Vg/Kd4il8EKq5gKrt/kkp9vlXCdWveab5Z30BbDnestUcIFUl34ju3T
         d0029kz3B7atzXUnxAV9vaw9qmWFopnh69SgkzZHDE2UDxQBoyqsRclgqqn8gZJtMX4n
         9nynzI+j08ZwEf9lI8seZDLY9huhFCjvT0NrdMfyQeV2Biwan8MJ+dRh9LWPGqSX4kRc
         hNzrvVbEYFTaWuTClx7Y/V2mTI295Wr2xnb5Jvgf9Iw2X+DSRbiMns59I+BuD/ewNte3
         sVrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398407; x=1797003207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n0dpDNH78KTirVlJsCK9o0agu5FEIyOSiZ4VG8w1wII=;
        b=BN5THJJ6ailxjbd/bNJJODFC4FZIjfp0COjdrV1/IxUPDhb16yd+CDy9N0H/j0z6lS
         J8WHvh/s0aDE7V70vp1QtOtSpU2haL//2PH7f3KvXDHP481jL32V8L0ZxA06gMVOYhvh
         8I8S0xcpFREIX08nmowNl9OjZXp+FEEh7OzVu1seacktCZqmoZgmE8xICTVaJ2JnnAc2
         8q2nRXxKdgPhshMy55zoejaKpzEEqAJaNWUhFkI/QzFcJn2j4bMOIuXRSxWGxfUEfmky
         k5IOVb+mRlhKgVIZWFF1stkjkmcym/0zq4RhCp7EoefdDtagk7o7uxBDAbmX5nI/IGAF
         LjWA==
X-Forwarded-Encrypted: i=1; AL+hErFst/rCLndmmwPVZQY4GgXlc98Fo1KkdqB2E4zCnG1880BM+E/6G3VzUO1OtDYU7tDCrm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnY5wUeBysrdNHEgNwvK1c3j9BkB4Wz6Mf6Bpw2onQVhaDRsJQ
	SdoYhIjQZH9cCFQW0UmvqecGQYqZZ8Tpf7TCUsmmOeGAbole63GHUKgaIdnjJgIDAPrt/Nvn6I1
	4kWdN6Efhpsssk9M5krWRTSGw96f3JHcDgpDMK5A5rNbBVoHlUnPJ2WQX41Bf
X-Gm-Gg: AZFdTZei2VvMAayn97NgG8xMyNbyuSDf8tYv5W9JDm9D2QB8+lISEYNFArdOQ3sI+wE
	5VCBoj88m6G8B+G93UgR5wyp0XYHNWbXOjEnYlM1SzYfiUzOXYL0AJZYv2B+SnKlXS0z6XuzkeE
	w1grHeCM1sk8oFxUWk0d30Yx+jtX7HQkW+VA42jMD5mBVYCFiNkWmXFh0Wcit2ZdzJ0Na9M9Pd9
	KIg1NSNFU9YNC2pO+oEvSdcgl+AWysv2JAQwWscdc/P1Se5sz1f1vSFBJEFhJ9iO+Sg1LJp97Cx
	ctIA3QyKeP9hPhgyQA12BO8qgyL0X/v/nbEvFKznyLs/40yPqu8Yp6CscK7ygh3DoEU21uQKThQ
	G5I3FP9Z03yEaTz1lw9PnCfIFmBOEZF/hMKBaN54tnEsNZZaGx/kqwGeg6CBSn+uKPGL2omjEqA
	fg35D34Q==
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4d1e974df54mr3822460f8f.25.1796398407279;
        Fri, 04 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4d1e974df54mr3822425f8f.25.1796398406885;
        Fri, 04 Dec 2026 07:33:26 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm6133838f8f.53.2026.12.04.07.33.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:33:26 -0800 (PST)
Message-ID: <05f3cb4e-de0b-45c0-a844-b1f9f78c6f01@redhat.com>
Date: Fri, 4 Dec 2026 16:33:25 +0100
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
Subject: Re: [PATCH bpf-next 2/2] x86/bugs: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1796391323.git.vmalik@redhat.com>
 <7ac95882a7218a0494304189d4f500fa589a651d.1796391323.git.vmalik@redhat.com>
 <sashiko-outbox-249954@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-249954@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 15:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] bpf: link failure on CONFIG_BPF_JIT=n from bpf_prog_mark_ran()
> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs that ran
>   bpf_run_async_cb()
> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs that ran BPF trampolines

These 3 were already flagged in the review of the first patch, I'll
update my patches accordingly.

> - [Medium] x86/bugs: bpf_arch_ibpb() skips CPUs for reused non-BPF
>   execmem VAs
> --
> 
> commit 781f81166f8975129aeee336798a4632f98a3a71
> Author: Viktor Malik <vmalik@redhat.com>
> 
> x86/bugs: Restrict BPF JIT IBPB flush to CPUs that ran BPF
> 
> This commit changes bpf_arch_ibpb() to use on_each_cpu_cond() with the
> per-CPU bpf_prog_ran flag so that only CPUs that have executed a BPF
> program since the last flush receive an IPI and IBPB, clearing the flag
> before issuing write_ibpb().
> 
>> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
>> index 4ced10c6ba0db..08eac5cf2c32d 100644
>> --- a/arch/x86/kernel/cpu/bugs.c
>> +++ b/arch/x86/kernel/cpu/bugs.c
>> @@ -2253,12 +2253,18 @@ static void __init spectre_v2_update_mitigation(void)
>>  #ifdef CONFIG_BPF_JIT
>>  static void __bpf_arch_ibpb(void *unused)
>>  {
>> +	WRITE_ONCE(*raw_cpu_ptr(&bpf_prog_ran), false);
>>  	write_ibpb();
>>  }
> 
> [Severity: High]
> Does commit "bpf: Track CPUs that have executed a BPF program" break
> linking when CONFIG_BPF_JIT=n?
> 
> kernel/bpf/core.c defines bpf_pred_flush_enabled and bpf_prog_ran inside
> #ifdef CONFIG_BPF_JIT, while include/linux/filter.h defines
> bpf_prog_mark_ran() outside that guard and calls it unconditionally from
> __bpf_prog_run().
> 
> Any build with CONFIG_BPF_JIT=n that compiles a caller such as
> __seccomp_filter() in kernel/seccomp.c fails to link with undefined
> references to both symbols.  Guarding bpf_prog_mark_ran() with #ifdef
> CONFIG_BPF_JIT and providing an empty stub otherwise would avoid this.
> 
>>  
>> +static bool bpf_ibpb_needed(int cpu, void *unused)
>> +{
>> +	return READ_ONCE(per_cpu(bpf_prog_ran, cpu));
>> +}
>> +
>>  void bpf_arch_ibpb(void)
>>  {
>> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
>> +	on_each_cpu_cond(bpf_ibpb_needed, __bpf_arch_ibpb, NULL, 1);
>>  }
> 
> [Severity: Medium]
> Can bpf_arch_ibpb() skip a CPU that executed a JITed async BPF callback?
> 
> Async callbacks (such as bpf_timer_cb() and bpf_wq_work()) are JITed as
> subprograms into bpf_prog_pack chunks and invoked directly through
> bpf_run_async_cb() in kernel/bpf/helpers.c, bypassing __bpf_prog_run()
> and the trampoline exit helpers.
> 
> Because bpf_run_async_cb() does not call bpf_prog_mark_ran(),
> bpf_prog_ran remains false on that CPU.  When a freed chunk is later
> reused for an unprivileged cBPF program, bpf_arch_ibpb() skips flushing
> that CPU and leaves stale branch predictions intact.
> 
> Calling bpf_prog_mark_ran() after callback_fn() returns in
> bpf_run_async_cb() would close this gap.
> 
> [Severity: Medium]
> Will bpf_arch_ibpb() also skip CPUs that executed a JITed BPF trampoline
> image?
> 
> On x86_64, arch_alloc_bpf_trampoline() allocates trampoline images from
> bpf_prog_pack, while bpf_prog_mark_ran() is only called in the
> per-program __bpf_prog_exit*() helpers and not in __bpf_tramp_exit().
> 
> During __bpf_trampoline_unlink_prog(), bpf_trampoline_skip_prog() patches
> the skip target past bpf_trampoline_exit(), so a CPU running the
> trampoline before detach executes JITed trampoline branches (including
> call *rbx under BPF_TRAMP_F_ORIG_STACK) with bpf_prog_ran left false.
> 
> A task running a BPF_TRAMP_F_CALL_ORIG trampoline without fexit can also
> migrate or take a clearing IPI during orig_call before executing the
> trampoline epilogue.  When the trampoline chunk is later reused for cBPF,
> bpf_arch_ibpb() skips flushing that CPU and leaves stale predictions.
> 
> [Severity: Medium]
> Does restricting bpf_arch_ibpb() to CPUs with bpf_prog_ran set miss stale
> predictions from non-BPF code when a new pack reuses virtual addresses?
> 
> On x86, execmem_arch_setup() places EXECMEM_BPF in the same virtual
> address range and shared EXECMEM_ROX_CACHE pool as EXECMEM_MODULE_TEXT,
> EXECMEM_KPROBES, and EXECMEM_FTRACE, and execmem_free() does not issue an
> IBPB.
> 
> When alloc_new_pack() reuses addresses freed by an unloaded module or
> module .init.text, the first cBPF allocation calls bpf_arch_ibpb() and
> clears pack->dirty_map.  CPUs that executed that unloaded code without
> running BPF have bpf_prog_ran false and are skipped without being flushed.

This one is a bit unfortunate. I'm not aware of any way to detect that a
module or .init.text code was allocated at a given VA range at the time
alloc_new_pack() runs and just conservatively flushing IBPB on all CPUs
is not a viable option for NOHZ_FULL / isolcpus.
