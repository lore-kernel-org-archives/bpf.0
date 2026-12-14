Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797283949;
	b=isB2rpM3hb5vWHmDEArJKdRXh1U6rJ2dzU+9Tb3ch3OUGEP9Shud1GUdhP9z59pVyfGK
	 384Y8wCKsvB/lA6Jfu2npqwmcY6sPzkdmXD8tcnlnJaRGpgOv3ijVztJmT5KRT6XELiJ5
	 V5q70n5ZMeCly63I4dNH+O1NISn+sQDN5bnMh2guTf3s7/bPrBK7DX3FugUOemBQp0psm
	 YZ3kBcQQEtrA7Fa7ywDxXSYBIsZKCta402dmkYc+s7c/JEZFeJ6GxXfGeiVbIpbB9H7Fy
	 eZI/oWBzYzv7vfnRM2I1bXk3HkQOqYBzR52uwXa+TXBhevY51Sm/tZAKGGW5TFVSNFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
	b=gfh7trJA3IzTkbN4n9Z2tKnoKWgqyFKLgK3IP9fKo8i5wYsYGACYGI4bYu5uDjFjYx6D
	 H3hZtzM9VuH8UYA9EZmbHr7n6XTmHa2UW8DNYsKxcz/InYs29Tx+nSRAnIpKnfrVZSbsp
	 oy3T3R9h5UEHhlpChlTUSj95bkWvyW7hkEkgnz8SbApEI3A2eizwR8HCR6npPWa1fj4VI
	 Wmc+YZjgYoFUs62UEinCsWj9KlsgiO82UW46+jxDrF3QXOEn6TSaZGn8v7j4bwpFtWqi6
	 qYtutN7XfRSDOF4gjoGxtnfQQC/CnxrCDoGj77hNDw1fd2g7qFARatzmeGElNhn2Iqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znU5bF0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CEA606A31F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znU5bF0v
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso320709f8f.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 13:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283947; cv=none;
        d=google.com; s=arc-20260327;
        b=BwtOXZu/g357dIYBbo9TTVxXn5sQWOXyUiO9XLxNKVl/xlNa0oqzlz+PDJkVNQVIl1
         XxA9o1A6ljjUpELvBxWzLW/4LFy43jLSHS7/uHKWfTQIxfwk0jOwfByDVI8WrgKcDnZO
         GZGV49LHTvn8aFsHMbjCCmbs8yYya/JtYmYkhO3W+H6cGpS684zvgi6bKfiRrl7Kh/ji
         BmY3riid70ihaQI4XqZ9bXt2X1ybUeTMFle+hLSiRKUXXZR0I/E+Cn8AJ0MnkCnXQ8Ed
         ULx3wttQucReEyRgkUBebuUXi39Q74s9R7cKXSs5wRBhFoeXyDO3zepWAqyRijnP0I2d
         hf2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        fh=fpYwcqy/x2p+xn5yu5W0NLMCX2Sf1PTE2fDR01KAobs=;
        b=FHzqWemzBL7ARhSTlYTXqIVxYpYlkHrLKP3l1Ef7bx8I+6Ny2eCsM1Xc23GsTJh3HH
         BpUSd/ScCo3UIxG6M8W8eV4cqcLbKW8Z4bXGM252M4IAN6IyREvfk9+D8eidrd1fvK4u
         4yO2URTdb3ZDu0a1r+fknfJ0p/NI5dJ1Cc6l5q+q0cmztVM9vbkfGh5ZBDorIN48nSgY
         gIgVpWTnZhUBAvnlqwQ48qER7IW8klJ1zn20FWmZ38YpmsRartdNKlQUw1ZJYvWjMwpw
         PsB0e31TEomPYwVyDzDGpEnybxweUlob2dqpfz7ABjgvxcaNwOzyvedPaQhPB6nZ3sXR
         2hQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283947; x=1797888747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=znU5bF0vGOcw25g8FCQlIEd/EVfomO0dkWm3z2C9bmopIiZKcjImcJcnCHgXtr2y8w
         M5p6R/Ns43oAK/F/fgGo3Ja2WUjxOsJA2sTZMFkH+v2iAXzI2TTVjC4YQLIYHZZvMckT
         kldZb+tDHQ+8j4rhsAgACNiiVBvHhKz6LZ//jlzJ8V7Q2XhWBIWcTpZIP+cM2lEi9Det
         Pa0ZVh7VC3HL0q+lcotRyXAaJAxhqF5PnVqhsdC2hcPm7fljz4AC4PRZdWRNj973u01X
         KKrN5jtwFJGtu0ITFpNjvjmnkzQMd8hRZRiE8xQruC36AiQDi37qUnlUV27tjti6xsl3
         HrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283947; x=1797888747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=EY/b4MtRU7lV+bUNrzLvrFNyR1m983GQwSw/dTQ00YtuUCbxjJfBImsOlBs53CA9cf
         pMcV6bQuWp5NRT4ImfT3hnjZp7gdETdcLqeu+RfwiAaLjrTrhcU6r8yIBtCpCBc/t1Mw
         QjMtZrU+S9INAshdaVXWuoZvSz9hpUmbXxOqi26m+FJJ2VHPjOI+TfxRIKlogobMzK3d
         wiTw/3qzj/0ykVFcYrC6iWNUSPkZYdm4vuPfDCSZcHxFW4wwc+WaB1Piz3d/LVWlEbeX
         LCgy7I+tQNtKftgGNOmulDMjgQ+vzaYu79qYM+GtqCy9IPdRaUkop0UbzUmqLUZUKj0F
         No0g==
X-Forwarded-Encrypted: i=1; AL+hErHo7CVyh5D6mniX/ysokrC91WMglY7FYjFZvIVaRTufR3tCCXAnRDl8v3FAVXMe2KZlN3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH97EBt7I9RbOpYw4vUKiZ9va/am/mBGUlnbVu513jwFC0wLi5Q
	HOjl0rRBkezf0WP9+jOWPlU4wtzwl3Ss7YuJfC1x+g2suDuHEZMAB5FALJCg55odU8uMOni3rJC
	GiN/IK8/cWxz4Ibdw5v6awcNhw9XLIQA=
X-Gm-Gg: AZFdTZdxPotqJUAmhkoAW8JBSPWbRvpo3fYWpAK1OpX9PHF9NUxuIUl1VclKzvyVDcC
	5KDV5B/f6faM0Ltps1KCSrSdRl6YyHJKlZ0rw4YZfGFZyvfATmjKE/bbA2JaQ5i+8b8ek0gSHbS
	GByz72dehRQ1QzcY/fmRMkAQEptgSU41x0yz/+SrFQNCXd8ugetxaj8UURuzU1AAAUC9x9z2vhU
	y3j7EyKlJiKifBQgE0f3gGuv4BjV5TdWYLDdbmDuOxm9B1BwQZQwpYJRIJk8RVLFIUGnZMVn3vD
	Hci1kpl1Xo60B5SllRV/MLulSK8ikJu6H8KxUJtu+DzP7zVh41UOHGrgwe0j+YydYr4x0deYWzJ
	q26yU+EhqfCV359gL38JyRlntCEwC/KLChvwU6c8bTatkEKMcjhYjSeV45Pygygo0MYreYgcE1X
	ay/cDNxTkApYC/NLSJTNPQqd8C6Zp7vP5ES+eDccV2NYuIE9S1LlnO8fCalD6mvjxKv8id9+B99
	EXf
X-Received: by 2002:adf:e98a:0:b0:4e9:211:4f3e with SMTP id
 ffacd0b85a97d-4e90946cde2mr287019f8f.5.1797283947169; Mon, 14 Dec 2026
 13:32:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230247.73877-1-andrii@kernel.org> <20261201230247.73877-2-andrii@kernel.org>
 <ax7K9P47YsNEPQaO@willie-the-truck>
In-Reply-To: <ax7K9P47YsNEPQaO@willie-the-truck>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 14 Dec 2026 13:32:15 -0800
X-Gm-Features: Aa3M54qgRx3x5jxbPKH7iZA31EETa1mY7EnUPx2tsvIlu601u1-6a88zc7Zq3PQ
Message-ID: <CAEf4BzYKO7VrOWs1r5EW0qqxaaThBihhK+9-KZ9Ge_itRJyosw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Will Deacon <will@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	mark.rutland@arm.com, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org, Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 8:42=E2=80=AFAM Will Deacon <will@kernel.org> wrote=
:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address. The arm64 unwinder reports regs->pc and then unwinds from the
> > frame record at x29, so the caller shows up twice at the top of every
> > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > events, software events emitted by __perf_sw_event_sched()
> > (context-switches, cgroup-switches, cpu-migrations), and
> > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > attached to sched_process_fork:
> >
> >   __traceiter_sched_process_fork+0x44
> >   __traceiter_sched_process_fork+0x44
> >   kernel_clone+0x250
> >   ...
> >
> > x86 tells such regs apart in perf_callchain_kernel() with
> > perf_hw_regs(): perf_arch_fetch_caller_regs() sets regs->flags to 0,
> > while hardware-saved RFLAGS always has X86_EFLAGS_FIXED set, and
> > regs->ip is not reported for regs that fail the check.
> >
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
> >
> > regs->pstate of software events emitted by __perf_sw_event_sched(),
> > which BPF perf_event programs see in bpf_perf_event_data::regs, changes
> > from PSR_MODE_EL1h to PSR_MODE_EL1t.
> >
> > x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> > ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"")=
.
> >
> > Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kerne=
l tracepoint events")
> > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> > ---
> >  arch/arm64/include/asm/perf_event.h | 3 ++-
> >  arch/arm64/kernel/stacktrace.c      | 6 ++++++
> >  2 files changed, 8 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/a=
sm/perf_event.h
> > index ee45b4e77347..7c5ab65d0590 100644
> > --- a/arch/arm64/include/asm/perf_event.h
> > +++ b/arch/arm64/include/asm/perf_event.h
> > @@ -13,11 +13,12 @@
> >  #define perf_arch_bpf_user_pt_regs(regs) &regs->user_regs
> >  #endif
> >
> > +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
> >  #define perf_arch_fetch_caller_regs(regs, __ip) { \
> >       (regs)->pc =3D (__ip);    \
> >       (regs)->regs[29] =3D (unsigned long) __builtin_frame_address(0); =
\
> >       (regs)->sp =3D current_stack_pointer; \
> > -     (regs)->pstate =3D PSR_MODE_EL1h; \
> > +     (regs)->pstate =3D PSR_MODE_EL1t; \
> >  }
>
> Sorry, but I strongly oppose this hack. There is architectural significan=
ce
> to EL1h vs EL1t and it's likely to matter soon:
>
> https://lore.kernel.org/linux-arm-kernel/20260918161407.2300-21-will@kern=
el.org/
>
> As I said before [1], the unwinder is fine here. Fix perf.

ok, sent v4, let's see what perf folks think

>
> Will
>
> [1] https://lore.kernel.org/linux-arm-kernel/avxJjTWOp250aDYC@willie-the-=
truck/
