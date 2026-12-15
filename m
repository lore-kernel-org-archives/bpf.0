Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797328756;
	b=h/OWsMGhdTGHPJ2En8d4SBwDwTcKyizmBYYK8pOGXmkHRn7Uoq0HoQuvEGw6WSNOy2Jv
	 Ov4Epo3khDJOA7hUY4n9Tavu/zXYfbhrRElDdS8FhV3KFRpE1a0GodPRsfVUh5hxiDBv+
	 NKKcD9KyX+rtnHWFRWVO+6AnHCvfxZ18yWD4+E0RfjOHDQU5QReQqyOJl5f6Sjw6sEtua
	 ZPJqVYKc+RHjvux3f3+BBxLheyahcEQkua1i8RPOHtF4C9CcVKrq+6la+aeHaM4dXrCqu
	 ByBTPSBo6iiTDikL3INos0ielWgIGvFp1ywlVqDvTn1+6wUekyn6esFIl2gp0gbnsAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=pyg0Fq7dTO9+SF0otvLvebt9Xe7ZzF5gfiPRAZPx8Xs=;
	b=GILyDsPqMKKNTKgYJLwhavPrQGZLhc/ppiRWTSSgASOwueCTWG7ZoYiKL/QnW3zcQg3m
	 8tz5IhEWn3Tvg6s6XmSw2wdWKvsTauNrikUxXOlQB5cHWBD17XnUpDpYg4kthFlDe6ar7
	 4ICD0FlhuiVhg4rFKyfXX/MBE3Q7PgWjdpTHtayAdaeYBe/Vxc89DLRajcQ/HSFBT1eLa
	 Xas1AHTPJhaxz06NW3E+c1VDfezS1lH3z3Qj8Tfi19vaV28qlAX7vK+ITVgujLcwWa5Gp
	 iObkBZri5AZiAWVgjXniR3zguwqpYXs39pykUiJZ2+5hfIbdXOJx40EF9AOJBOvf9gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KtUFKojd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J3zm+u6S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AF6606A33D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AF6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KtUFKojd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J3zm+u6S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pyg0Fq7dTO9+SF0otvLvebt9Xe7ZzF5gfiPRAZPx8Xs=;
	b=KtUFKojdpkU5oxxAwssqWo1ZyMqKO6F6vWq4oC37K3DBA76fhcebggbbNKDmqal5Lp6pZq
	srJ7E3yYW2iZzJbiw480nvUtJ6K4CNfPfXSMOMZ0dzvLMnzn0y2T2INgGjwvOhuS4xeDdE
	WhUi7jPP4SanH/qa8Jc9eX55adqeuOs=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-376-PVBC4AgQPK-m3XOL_nPaHg-1; Tue, 15 Dec 2026 09:59:13 +0000
X-MC-Unique: PVBC4AgQPK-m3XOL_nPaHg-1
X-Mimecast-MFC-AGG-ID: PVBC4AgQPK-m3XOL_nPaHg_1797328752
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so576344b3a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:59:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797328752; cv=none;
        d=google.com; s=arc-20260327;
        b=MKWz8Ncuy16WzAFkKEF279lSYPSwQ51PaXKdnqq1bAeJ8FpTh4q/AorXpr7cNrYp73
         QesniIkt94DuX24eQrXHtcH7E9lExrcfQlZTLDflrQXukyc0DJSjYKRgFLxJnynDSv+9
         Ow/p33gc/snreJS+333C/mVn5KhtX2zcIxw5PpBcF/tJm8iQFeTt9FKY9ivVHOHYEJDR
         /BMtbn3iDUBfzVYbnLgGjHG8FLm2WR9Hw+UyKvq+QQ5AMEWAfSS7d/Hl0+naVb39VRjm
         fXhP4NHM0dX2UhHP0QP5HDTUXJDVnqu+rl/YpOpBoeR0p8wcCn7yq/6cWp+3w7iL9WPD
         YDjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pyg0Fq7dTO9+SF0otvLvebt9Xe7ZzF5gfiPRAZPx8Xs=;
        fh=4AKoToVcoxbjOJkUsdx+WVvFHHvn/n04muOdWMjBb7Q=;
        b=Ct5TGRUnoDTdSA3Ue/DB4eoofmkmzphB1F4r2YpxFa8jimP3G6TDseFTJXu6QNyDdm
         rgJtvCJATlaRcu/4924Liz+OmBVG0gwtCe9rEJdCDS0Pu9xJkirnz9cfp3y1Le1f6Nwp
         1ZpAYJzvoDy+q2pjomCaU/N8WmgzDe5p29JsfAxoCOKAdv9kmu9XevEa6l/QM6PulmH2
         WhBs1qhmXg3WHtoBojuImuOS4rVAKvHPZqE5rRT8RR7/RlMMx/pG9Fo54BKmdpJRUppG
         3oBH+yUM/baTlD58jO7nrvxpu/ubfeSlD8A/JLFB+UVeLunF/7XL2A+FbnOJPsWLGWkl
         oLPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797328752; x=1797933552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pyg0Fq7dTO9+SF0otvLvebt9Xe7ZzF5gfiPRAZPx8Xs=;
        b=J3zm+u6SZ/Syg2b2Q5MWAGA22MskqEoFm/GZLPTx+uVnERJ+KyPUuCGeyM7BegyzWC
         vfzBJ0IBRAYWHc5exl/o+WCO2W4cm08VAfC+0Kl6XjAN8lRGSrv+T4e4UAYjAwqOOnl5
         Hpt475t/cL0CwS80vmRsTHWDyk1HhyzXbXdp6FZ7DGAXksWawVvCFBeX25D243DC/RUL
         f3A8Yz2PQDpIamIrrvWAmy7trst7mt8N1F5+W/F5ZY9PmuGk1zpMoFtNUz+0du/7nAUE
         qrxMO/LrdT3/W4AeLXWzrDmMJmkrwILZg2CJ9x/tuXjXYBTB0xd23JZQAgQVhe8HQGaP
         XnVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328752; x=1797933552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyg0Fq7dTO9+SF0otvLvebt9Xe7ZzF5gfiPRAZPx8Xs=;
        b=GhNzee8nR5UVeQoPjxjJYROUag2rDd3cvvyqY5dhAqVzOk0zEAfFbpL0a1xPTsWklI
         DiwwT+djoKW+06Y4LWtd7WI9VTS/qQXuLpxFKQxGIvTtSxtep1nxYoYyyPsMQzN+7Re4
         7PJ9XqX61xTUycnSmPV8EgYZ3xI1iZzmw6MG6Mc6rw2EMP1SaKGxNiRETJkVm9oG5/LT
         9uykq77Ql3ZWUegE8hiNMpk+nCuCJbgDoB9uxDSc1qw3tSlsKGNGuHMKNr3OAnzo9F0M
         W57BQ/x2dAdOdNJpCQ+MbDMlzIxZEPSqZbqCyHxw9hZ0Z9jYSG1nBM2iYZuz90gsKyWT
         kelQ==
X-Forwarded-Encrypted: i=1; AL+hErHMvOjJYb4lbfpY4uH8Z6tRlzIsHetPzr6p9D3HRE3x2YQ0YRH8RC7NGwROmDMXTvel0Ro=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwdORAjdZAeFI8o3NW6nJHP7+TSGDcPOtfmJnhQH14ZhnNQaAY
	e0EUMjqV5RiGiODtZw5ViiXFdUAtQsi2ahrOiMk6mK5ATfdazN/G+WpINsZ1IAy6hLLDC1jdtfS
	ikQy+DuXFZxtw5WKOQJU2xB+gDVn4EvsTKsltmM63Je6nViH0w1K13TnqOHDb6uT9bvk+OJXRfx
	pKAOjl+NSSIVkeDhsqWj8PbbdJKEYG
X-Gm-Gg: AZFdTZdSLsgWw5Vj4ktsZz4e4Nb/aLC0wJLAG2O0VCI57tcJDNSptzRmF5AB3ydO840
	y2oaXpV74rIbUDvbNuytwVL5nKGef1qF0pS/7miI/2ld/ipcC+lo+ohHUMou66NcuulQVuTM6hi
	etwM6WwuEdDZpuiGuiD17LbLFjOKEicxgznDZ3vTdPlv0Fb+nRkRAtsSUWEfp0eBaNaWI=
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id d2e1a72fcca58-8e9ea6cd7admr7064433b3a.31.1797328751968;
        Tue, 15 Dec 2026 01:59:11 -0800 (PST)
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id
 d2e1a72fcca58-8e9ea6cd7admr7064392b3a.31.1797328751257; Tue, 15 Dec 2026
 01:59:11 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796999810.git.vmalik@redhat.com> <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
 <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com> <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
In-Reply-To: <rzcxk5ds6es4axxyc6tzdtjhffywo2owmwww322bpjdo52nt4l@usfapve3khih>
From: Tomas Glozar <tglozar@redhat.com>
Date: Tue, 15 Dec 2026 10:58:59 +0100
X-Gm-Features: Aa3M54q-LR8w4fuO3hybxsSwr3OnUfrc8tK1NpL25tp9EmrFWvVf_Iy4N272WQ8
Message-ID: <CAP4=nvS4DhV29X85Qo+NMTqtpUtxMiikwnT-Z04GdAPVXbUCeg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
To: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Valentin Schneider <vschneid@redhat.com>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:56=E2=80=AFAM Pawan Gupta
<pawan.kumar.gupta@linux.intel.com> wrote:
> >
> > +static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
> > +{
> > +     return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
> > +            READ_ONCE(per_cpu(bpf_pred_dirty, cpu));
>
> Since now we are already tracking which CPUs ran cBPF, why not just send
> IPIs to only the CPUs that set bpf_pred_dirty?
>

Indeed, the dirty flag approach does not rely on nohz_full
assumptions, unlike the unconditional flush one, and its original
implementation [1] did not contain any housekeeping checks (only the
motivation in the cover letter mentions isolation). The reason why it
is used in this version is that the flag is not checked at all unless
nohz_full=3D is on (see the diff chunk below) which saves instructions
in the BPF program.

The question is whether the instruction count optimization is worth it
or whether the benefits of fewer IPIs (likely by a lot) also on
non-nohz_full deployments outweighs it.

[1] https://lore.kernel.org/all/cover.1796391323.git.vmalik@redhat.com/T/#u

> > [..]
> > --- a/arch/x86/net/bpf_jit_comp.c
> > +++ b/arch/x86/net/bpf_jit_comp.c
> > @@ -13,6 +13,7 @@
> >  #include <linux/bpf_unwind.h>
> >  #include <linux/bpf_verifier.h>
> >  #include <linux/memory.h>
> > +#include <linux/sched/isolation.h>
> >  #include <linux/sort.h>
> >  #include <linux/extable.h>
> >  #include <asm/extable.h>
> > @@ -4403,6 +4404,13 @@ emit_jmp:
> >                           !ns_capable_noaudit(&init_user_ns, CAP_SYS_AD=
MIN)) {
> >                               if (emit_spectre_bhb_barrier(&prog, ip, b=
pf_prog))
> >                                       return -EINVAL;
> > +                             if (static_branch_unlikely(&bpf_pred_flus=
h_enabled) &&
> > +                                 housekeeping_enabled(HK_TYPE_KERNEL_N=
OISE)) {
>
> This(and other) housekeeping conditions can then go away. If a CPU
> (isolated or not) ran a cBPF program, it gets an IBPB, otherwise not?
>
> This should help fix the other regression report (without nohz_full):
>
> https://lore.kernel.org/all/202608191340.98574fe2-lkp@intel.com/
>
> [...]

The original motivation (see above) is, in my understanding, the other
way: the unconditional IPI to housekeeping CPUs is the consequence of
the housekeeping check here, whose purpose is to reduce the BPF
program instruction size on systems without nohz_full enabled.

However, IMHO, the regression you mention argues that the extra
instructions are worth it. Also consider that systemd services
commonly use unprivileged seccomp filters, which cause a BPF IBPB
flush IPI storm every time a service using them starts. Measured on a
7.3.8-200.fc44.x86_64 kernel with the IBPB mitigations on:

localhost# echo __bpf_arch_ibpb > set_ftrace_filter
localhost# echo function > current_tracer
localhost# systemctl restart irqbalance
localhost# cat trace
...
    (irqbalance)-182347  [002] d..1. 93533.193561: __bpf_arch_ibpb
<-smp_call_function_many_cond
          <idle>-0       [003] d.h1. 93533.193561: __bpf_arch_ibpb
<-__flush_smp_call_function_queue
          ...all the other CPUs
          <idle>-0       [013] d.h1. 93533.193716: __bpf_arch_ibpb
<-__flush_smp_call_function_queue

Depending on the system's exact setup (for example, regular systemd
timer tasks) this might occur rather frequently. A global flush will
disturb not only only nohz_full CPUs, but also CPUs where a busy
workload is running and that would otherwise not need the flush,
because the load kept tasks using cBPF programs from running on them.

Tomas
