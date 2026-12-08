Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761889;
	b=vbbsSpCV+nNkmlWTI62PtMiiHrQAASQAM17B+1CgOgyVAyGngb+f4EzGysMtp1nFHAH6
	 OTstso48Pn8z6QAZVOS3fPIitDc6r6evGuJBoaINreMC9pmNcL0oRLAwIgKQbzYwmV8Yu
	 KfdvF/yLaONOax679l38Mx2uWKj+BvgSV8TDJV/l/BejceAzcEvsslIqZkVy85G4LW8X8
	 jcDMF1Bjp2aoBXBdYoN8mZZwynPmGOTmkG7y6tOFjTIELqX86MOLKMxHbLvW2L/LUq2s3
	 v3uJwvn1lcd1gsJPk8hPP2qsqpwrg3H/lZa0Ju86XFWN/AjlKSXaSpnnzTh9m38wJeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
	b=FkyTuYy5sFq2e7mLXjrks/t4rhgWtUPeT2zEkZQWW0cqLAtHmy8UnmPBOsAgZtO+82+k
	 3ej5oqDq2Vis/RfY8v7w/VrGMmwCUIBG2gTONDThJIDSV4qf9ze60dHqnWSry442yPgCf
	 nMzSWYGDrVdcCRYB4lcB76qY9T7UEe4feyrHiACqYtotxkCYDxvKmbJeDJPm3yMmDyRR3
	 jnGnjVfjDhB2Vu1cjREeiWES6yP8lwmZmTZa9HzDIZZU42RxVfguvDIqQE/qTXQRjoo9t
	 9qUj2WGcKnkkI0AKK1DaEgxrmI3shNJl1pOTlS8iOVwzom/q2O3LB6XrQzKlM8UNqxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BAB606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c7445cf85so62851cf.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 12:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761888; cv=none;
        d=google.com; s=arc-20260327;
        b=su4cordhoTW4YuFKx8BLP4NKVt+FZWIBHImVjZ41kwT84PYxbYPwkr8UFpYp3dBDIU
         Nj4D4o5N52xz9tSrHb7JUV2HOQXEQYXHLNBt8+V0hTwXN9LVdz3bq5mgwTB8r23nWv9d
         AUnCdfKAxkyeKCu9jM692nthfRIouvuQYYquJ0hxzvfpisqjmmXzAdY8x8zWISm+F0Lo
         ESf1vYlsmhykm6NhTXj9bylMnlfSeE/IHrSgsNo2viV0lw5NIrvQYqVSt4TYt7q1aByX
         si07d0CL0siXAh7fJwHPEIxaq0x0dT/h5FWCYI4Z7pWRzbW4WSeWDX1pg41zSUTJvZ7x
         1sCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        fh=alx+WYBqSONR11UGZgGeNJ1ZiOy3SkBNUKKg7XZKcIw=;
        b=MAhSy5n7VSj8NNLYJi519faqYxQrjqr6EmzeWjKH4Eca1kVTmN9swIMBWVJpHG4Q0Q
         engd3M4poy08isNqid6Mphh+q2q1gP9sb3Ot9EYMPMDLtR5vRi6flz68XoXw+di/eZrr
         +5CnffX9kueMtu8CKdjicX32HZ7bm54TDlQLtCaNmyfH8xi5nCCU2jMz3LbrwU+K+Pa4
         bQmaAcad5PtvHqFC8bPpvYk3lWAy8fh3I/RXiYmqgLWSZAMznOwcxw/x1N6QfhNNGKK+
         WMKj6jVkHbp7z7sqt2njMpk/cyJ1mYvgPWHFvKCTwV6ATI46YaSAar58i0yPeQsHdAw3
         qzaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796761888; x=1797366688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=J26Ez0rIRLgMxIpo2AewimdtSsmVG/H8dryih5nvqoNtiAoFpBQ8xQ2F6X3NeOyDdt
         c4fsLl3Bk34AEkwCwG8R31NyaVjheqSSuoU3GDW9eQxBpnqLDhOTW+bZH/4ZXjekXd7j
         F8DBnurBptAK89lNZNZ9rjfvubvstZE0WMutSBL0A9oA6BbtzO0/d7qxEJFZhZrgldiy
         4u9Bwbs4l2N0XABdybSg7E1rI7NdmDKv4fa734m5G+IWmeqUlRAxTd/7TwaFU5/I+HYf
         jgSJ2OlGEZCBO8nd/C6yxBbY88lxM1JoJ83Ntx6W+51olCmyRseOLH+FcgTMA2zMmG5X
         Le0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761888; x=1797366688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=pC10wcpTWqTo4yATQDQX1r2jpg7rUz4i8oG0OR3zUc7TFr3zTNdfkO7hdueOp2Ghc9
         dBWYwI963aknbhFof7Ky4hgppKaHH6n14fQSseCuSjHoQhT1oMIE9JNlzGqdSdY7oc1C
         8tj5pHMZs5fe/7ih1BAgtOjQT2rTraKS4ohHRaSB606mQZBZtKrn8ocCSG/pkBtwoMuK
         57gozb56YfU3x8hA7NWyiMDSK3SNmgl08w1Sl8p4jFTyL5pPOBPPdm7iqNHiQs0OII1e
         FI9RpM4uwZjfLU6za98Y1cEnwllyGkGbgVO5U2fxQPbY4WJY5Ga6Wks87x1QfxmBUDRv
         nb6g==
X-Forwarded-Encrypted: i=1; AL+hErEM4nMooQqjxfouGmQmYd8P51t0EPv9Uu1gF/7qhSPzA46UZU4AIiiPeqa1hrO4ru2LrDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l5HlBDXPu+xrjxSLYO8wntsL3p2NYRlbYNF++Fx8w8vz58pGM
	P069Sr0X7L2LAnh3t+1oZ61oMNKT62Es4G2Bso3i4vO9TOE9ztONIra3DZWUAZPVdVz8Su7fIML
	f9DaHN7PiIG/azoBWy7zAQYcYjTR+3zxlCd83S9A5
X-Gm-Gg: AZFdTZeVAL9qezZWi6DS8kseJxPlToeFQ0Wm9WFZmnyxvUaTWOUdYY2UahaNF5Fyd4Q
	YoTnvq7EHvcKGoANJvgIZ6659euaT2/7t+F06B5uQQHGp8W9Nmir0nQB5JFJvlEmf2gQCEsOAoG
	H10cDAp7hI7YgBFhDSdx+nAfGGuun0kh6yxpZuviddahFz+sqahX0fqGZNtrn/QKO93C2/0mBsw
	0ajeguhYOxRWdGeEQBLDbV70I+3f5h3+1sVkIGtp+A2cNYwoMjn1zbKsmFcvseC4fkIWx1+jdUW
	J/uTNUKkWaiIINkYV5G54IBIcbfhLUPtTWM/syiefvwIyIN7FXQ/dFh/71A3MR+pgRq/02ddzVT
	b9+0atgmtciLFHmRtPxbKy9JYr1ozoXfpQL+a9Y0A1mxFsxPT7O6k96hho8NpHGMFDg9qXNd1cJ
	XIkPcPF80nK2Oh
X-Received: by 2002:ac8:610d:0:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e6a0b0559mr13904161cf.31.1796761887427; Tue, 08 Dec 2026
 12:31:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201071653.827828-1-irogers@google.com>
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 12:31:16 -0800
X-Gm-Features: Aa3M54pkRrCr9jMrysDuN1u_5072qGPEEts_F9pDe63W_4B-iHsNuBzFDO-FgnA
Message-ID: <CAP-5=fU6guHtGCvhoKiFUCwBAHbUW6WXa-VHWCx+f5xxXSaQcA@mail.gmail.com>
Subject: Re: [PATCH v1 0/2] perf/bpf: Fix BPF program inheritance and overflow races
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:17=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> This two-patch series fixes pre-existing races, cookie handling, and a
> reference leak in how perf_event handles BPF programs attached to
> non-tracing and tracing events:

Ping.

Thanks,
Ian

> 1. perf_event_alloc() / perf_event_set_bpf_handler() /
>    perf_event_free_bpf_handler():
>    - Skip inheriting parent_event->prog on tracing events (tracepoints,
>      kprobes, uprobes), where copying event->prog without attaching to
>      tp_event->prog_array caused child teardown to detach the parent's
>      program.
>    - Protect lockless inheritance of parent_event->prog with
>      rcu_tasks_trace + rcu read locks, smp_load_acquire()/
>      smp_store_release(), xchg(), synchronize_rcu() for sleepable
>      programs, and bpf_prog_inc_not_zero().
>    - Preserve parent_event->bpf_cookie across event inheritance.
>    - Move perf_event_free_bpf_prog() into __free_event() so
>      perf_event_alloc() error paths cannot leak the inherited bpf_prog
>      reference.
>
> 2. __perf_event_overflow() / bpf_overflow_handler():
>    - Avoid dereferencing event->prog->type outside an RCU read-side
>      critical section in __perf_event_overflow().
>    - Check prog->type =3D=3D BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock=
()
>      using smp_load_acquire(), returning 1 if event->prog was
>      concurrently cleared so samples are not dropped.
>
> These issues were identified via code audit and Sashiko automated
> review while developing perf/BPF changes; the fixes, regression tests,
> and changelogs were drafted with an AI coding assistant.
>
> Testing:
> - Build-tested kernel/events/core.o across x86_64, arm64, riscv,
>   loongarch, CONFIG_BPF_SYSCALL=3Dn (W=3D1 clean), and
>   CONFIG_BPF_SYSCALL=3Dy + CONFIG_EVENT_TRACING=3Dy + CONFIG_BPF_EVENTS=
=3Dn.
> - Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=3Dy and
>   CONFIG_PROVE_RCU=3Dy using targeted C regression tests covering:
>   (1) inherited tracepoint BPF program continuing to fire after an
>       inherited child exits,
>   (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
>       inherited child event, and
>   (3) concurrent sampling overflow and bpf_perf_link_release() detach
>       stress loops (40 iterations, zero lockdep/RCU splats).
>
> Both patches are based on torvalds/master (and apply cleanly to
> tip/perf/urgent).
>
> Ian Rogers (2):
>   perf/bpf: Fix BPF program inheritance races, cookie, and leak in
>     perf_event_alloc()
>   perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()
>
>  kernel/events/core.c | 84 ++++++++++++++++++++++++++++++++++----------
>  1 file changed, 65 insertions(+), 19 deletions(-)
>
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.56.1.839.g22a8290db9-goog
>
