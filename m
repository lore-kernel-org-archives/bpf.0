Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396514;
	b=gofKMXRZ4/quXqE25whGT4ujjFz10hGI+PmJaLdlV2XhzG/DAJvXJwaXcX/IvEvIZQ00
	 54ibR+1i4db1a+B/j4ECbwbZ1nYT0RrF58bpi+k9Vq24+RNjJNYnkfcr6lsLhny8NdR1A
	 2maUOTrhoFYx21dKCz4ekHDPsR1ZQ69fGxmec+La/f9xg2AAvtOAbXC8panhIBpqutcVs
	 F58IAb4AV5orohgmgf+nziA93VnKH4NFJpLC0jNVuxu8YFAuxfInTVpBf/ROxFUwNc8hq
	 hVMuxcyZhimdmPoVPJcg4sG4hIUjTyVulNLKBLeIy52bWPasmOFw4GycR66SSZJAqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396514;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=wFd7b+fAsLHxBnbWS/qWMUGAofd/xTJHf2Wv2sgvacw=;
	b=kgQk9TQhJL/SQ0N2t2abWZ8iVPSvP2fPhco+mSVcMXwHX9aYUh5Ub9dugFvQM/cWXL3l
	 0DJ9dhzPPDB67AvJKUmgjMGIWZ4Z+cE0TGrDF1f/ILbn1iHML2VyO7zZ99c+14WheLHsd
	 0qRiwd1GkuiaPaY+UgWD8nOf4UKHhLjvYYBpz0K1XXWs6SSR8nlSsBIg79JQTgOJa1EBH
	 0IXNHQOZieRGuw2fBToVTBxSWbet0KadWMHcWYZe28XyGfGxQAL2Fe34owRb9yENxygeQ
	 4SIDucnn5mR4n96obo4ekZoTyMs0QRpPJrw2VYvEuiLHDwNsWUfq8Zo82pb9PatOlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GWmEFLB5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbGp8BIn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF9D606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF9D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GWmEFLB5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fbGp8BIn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796396512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wFd7b+fAsLHxBnbWS/qWMUGAofd/xTJHf2Wv2sgvacw=;
	b=GWmEFLB5omVNvIw+bYcxAhJjAnaLEFJLFV162E1ZJLcg9uBnOESxFcOYCSpbe+FydcYPea
	m28t7VemS5q5wmGQupx+rjldKUWFZEG3JTgorlqWSHHr6PWEzwPJZuxKKnPSNursSnCTDE
	AJEvKW3oCbQVQfL40FuDB2ounNINQX0=
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-OKSSlDZzN1qWrAF41Ves9A-1; Fri, 4 Dec 2026 15:01:50 +0000
X-MC-Unique: OKSSlDZzN1qWrAF41Ves9A-1
X-Mimecast-MFC-AGG-ID: OKSSlDZzN1qWrAF41Ves9A_1796396509
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b6fb975053so1070140a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796396509; x=1797001309; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFd7b+fAsLHxBnbWS/qWMUGAofd/xTJHf2Wv2sgvacw=;
        b=fbGp8BInFVOtvWU7Rt1Gd+DuBloGJbvGE2rPh2lahhdDfKNVuVN3xRmZqv+vxPIBDV
         6gL82m3nrYcF4MgsXlj9dD1EZvM8ZNbr1GO2mN3d6e06t0097zXO6LEf7xpDmOwSTHvW
         BqpxQJ4yTp+UxgcEyJugIdpAMKPNQAYpe9mNV5aQE/mjwcgxPXWJYoZFAjob8QZxFpa4
         RgKUCbvjiJWkKZlOXc0GPY7/1+ge2JQC/IGuzrmUE2ugdd7BdKuBGeIBbhBcbzivhquf
         mp0/A+K6z6obsbJW+5n/yZhJRa+R1uxAgRDdPstCVPhMgb/wLyWKpdSOjevEL9GGkURA
         ByQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396509; x=1797001309;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFd7b+fAsLHxBnbWS/qWMUGAofd/xTJHf2Wv2sgvacw=;
        b=TODcoaFv8mPrx5SL0FOI4f3OolgfbPtdUWJNPPHkxOP1QN09GCPsuJhTyY8EUlKlt4
         UgicSf/wQPWPnlPVxfM97J0glhbX6TQrsgIB/1oemiMXWK5M6fkhQkMILji9oQ1gfoL4
         pxO62742gg5YJgPITDaS5530CDjru0wUQvzDtezAThJk/NkMGo399Avnh5qBRKN3O3xv
         gXc0nXfurMYRjM81CE1BJRt1zMSmJHn35kD+0n8dmeD5I9bf3a4KJjR4zqSnsPQ0C5Gj
         MUiIB+6Q2AWc5AWAYiA3VZuJogDGA9PX4ZWGYrDZ7j2lpoTL6PEhgatBSEtj78D9EwIE
         GZgA==
X-Forwarded-Encrypted: i=1; AL+hErFjDiB8umnJ1p5Ypax6+ffu8FhJKDI6HsE/dToNgRsBtNaUrrZfmK6tOTTtObWKVdsXdss=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DCY+DI13E7RIwk5bbO4u5niPaarDjmnyeGdht/U8M8CXfsG6v
	PPxwV5UMNezighBFA0MQsM7aPcsHnzJXGzKdGMswOGDEx5l+adB2Ft9+26pTz5fk9f6s3aebG5s
	TofGLI06EIA/QaJv5xnTt4qzwKYX/MwCQzqW2qzYzY+U5AvynvCU1Cg==
X-Gm-Gg: AZFdTZdyqweJm4y4z63wXlTI79xGh0n1Lm2q6L3wfgzxQA/P5FSkc6B7jzju/eHmuyA
	C+K0sHh0uWeHHpaDiYS6f+amfMZtRjerDH/ban4ZZs3dhs1rxcAElnC3cSN9nrNUTY8pXWCt1JI
	amErCpd6KKciHFMf372VaDSNqHoYhbYw+E3sUZAJ1/5mZg6fICJd4LGtcZ0uCgr7MCAUrLi7GmA
	+bmTZcrf4BZwo8MzlnkYwNM2lOOi0EHKtwWJh/C2tRxpLhLh/YtJ/lygF5XL1aKOtM2dMXrI5rf
	I7ajEd3cQgxvjgc2Fd+kOLC4Wa8TKxHX5ZazzYAHxIMkh+BV940l+NE7oKBNiAskWUVXcNiaiU5
	5yMxNkOJrOdWf4ST2PoDdGh/AHYw2oou+ofyudxPyhVFQ3mIQBykdjF73P+yMn7GBM5yt4Et7FK
	ZTutGv3P2v8r0kylGJ0bx9dwQ05fCCHOK3Rg==
X-Received: by 2002:a05:6402:11d0:b0:6ba:95c2:7512 with SMTP id 4fb4d7f45d1cf-6bcc1c15715mr1432018a12.12.1796396509195;
        Fri, 04 Dec 2026 07:01:49 -0800 (PST)
X-Received: by 2002:a05:6402:11d0:b0:6ba:95c2:7512 with SMTP id 4fb4d7f45d1cf-6bcc1c15715mr1431974a12.12.1796396508667;
        Fri, 04 Dec 2026 07:01:48 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm5734986f8f.49.2026.12.04.07.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:01:48 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Peter
 Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Tomas Glozar
 <tglozar@redhat.com>, Viktor Malik <vmalik@redhat.com>, Greg KH
 <gregkh@kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
In-Reply-To: <cover.1796391323.git.vmalik@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
Date: Fri, 04 Dec 2026 16:01:46 +0100
Message-ID: <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

+ Greg

On 04/12/26 14:44, Viktor Malik wrote:
> Hi,
>
> we have recently started observing latency spikes on systems with
> isolated CPUs when classic BPF programs were running in the background
> (e.g. executed by NetworkManager or seccomp). The latencies are caused
> by the BPF JIT-spraying mitigation introduced by commit 96cce16e26dd
> ("bpf: Support for hardening against JIT spraying") and its follow-ups.
> The reason is that the IBPB flush is currently broadcast to every online
> CPU, including the isolated ones that never run BPF programs.
>
> While recent changes [1] have significantly decreased the frequency of
> the IBPB flushes, they haven't eliminated them completely, which still
> poses a serious problem for latency-sensitive workloads.
>
> This patch series implement one of the ideas from a9b1f19a6a67 ("bpf:
> Prefer packs that won't trigger an IBPB flush on allocation") and
> introduce a mechanism to completely avoid the IBPB flushes on CPUs that
> have not run any BPF program since the last flush. This is sound because
> the original Spectre-v2 vulnerability is only exploitable if a cBPF
> program runs on a CPU that previously ran any BPF program (and therefore
> can reuse the branch predictors trained on the previous program).
>
> Patch #1 introduces a new per-cpu flag bpf_prog_ran, which records that
> a CPU executed any BPF program, and patch #2 restricts the IBPB flushes
> on x86 to CPUs that have the flag set. This way, the isolated CPUs that
> never run any BPF programs do not receive the unnecessary flushes.
>
> [1] https://lore.kernel.org/bpf/cover.1796304466.git.xukuohai@huawei.com/
>

So AFAICT the original mitigation made it through via the CVE/embargo
process, and the addition of an on_each_cpu() flew under the radar.

This is quite unfortunate for NOHZ_FULL / isolcpus, it's the equivalent of
allowing a priority inversion under PREEMPT_RT, or slapping on a huge
preempt_disable() section. Luckily for us at Red Hat this got caught before
it ended in production, but that's still not ideal.

The sashiko run on the 7.1 backports [1] did pick up on the on_each_cpu(), but
only warned about a potential DoS, not about the isolation implications.

I'm trying to think of how to improve the tooling so that even in the case
of an embargo'd release, at least one alarm would be raised.
Is there some private sashiko instance that is used for embargo'd patch
review ? If so we could teach it to be picky about on_each_cpu()
additions. Otherwise the only other thing I can think of is to teach
checkpatch about it too.

[1]: https://lore.kernel.org/all/20260709223715.93C851F00A3E@smtp.kernel.org/

> Viktor Malik (2):
>   bpf: Track CPUs that have executed a BPF program
>   x86/bugs: Restrict BPF JIT IBPB flush to CPUs that ran BPF
>
>  arch/x86/kernel/cpu/bugs.c |  8 +++++++-
>  include/linux/filter.h     | 27 ++++++++++++++++++++++++++-
>  kernel/bpf/core.c          |  8 ++++++++
>  kernel/bpf/trampoline.c    |  5 +++++
>  4 files changed, 46 insertions(+), 2 deletions(-)
>
> --
> 2.56.1
