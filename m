Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=EN07VgwYPMfqWzfQhfDcI/0IkgN3gyqMZjJedBckbEYsV7v0TsNO0DTvH48D0xz7k6LM
	 L3gntay3WDotUXrTzyecK360IHh6koFpN6T0Q5o68M4Ks6QB1w4ZATdYBo4IdbzQL5tUx
	 NO44wz5VVUikhO1dIBvWOxqmS3xUWr2BY1TMw9tsI/HkYGgQpVo4/a2D0zI1d7aYAuRNI
	 9tw06VODmMn4UOlF6tHVQKTkHq6MqIVzd+G0bE2ZumrBMLF9m6wiNWuhdY69SB06nHAfC
	 hyISTCiwOGPx8dKXrmjoAvSx5U1Y2JONHjp+m6a32Be22Y8MdIID5H8oApb9cIZHhEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=NVT0ZUL9lgzpD1JR2kRYxMUe83CIKPpupUnzCmf8YRHt1OAdmidRgG4gZFcDecpgzSBj
	 vfnjdQ8/LXUGlOZ0BEb43HaJ8aEszKJB/uIJtKpBNTq40HDk1JetCIx74HBR/mCpTtsrn
	 OCXfEab1Gz+EUvaH+mU8Adr6UcxwW0dmLLb9koaS+RwHkhIlnzzNtCnTLp/FXA8o8tKek
	 pC8WY5j0bD3PmlZuZNtVtZdPL3XtGnloZOhMomWSEozyBwJY+tQHiSf+1bElmvqEq/pbY
	 d0uTDmy2/LTutWXCGV+BY5ogBrYz4E5dzbIXO+SNbnlHIjlna7pXp5l9Fr9Cda4QYuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A83606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so42151cf.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=joe9CvZlG2OGoQv3XDIUjoxmp7cvqMh7ZHIYHmx6HJ/rAFYYTFxQv6T+ckT+gkfP+E
         XFBli1Ale+PmYe2mHSFzlb3JJ/8bFWDpU+h+OnNcdcO8ZximTxLecRTO29YQ2RKijqLd
         l3WRGFzVTERxxzra7cxdgAnMjRJR3wzbH4ccdc7xU47DshHs6cQ6jTjXpw6g7wWb5pat
         uczrX4SvqhEiPp9oQCwVTbqWmVrxZLnb5EAOOuvS4TXwGtouLEy/lo2mKmPHGQwFZpMy
         8GXFH6Wp4X2MyHznPHE9q2tjxf3HkBztFJNDblUCOIiQSbtbXKlOOQOkCnuik68+o8iS
         7IOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=Va+zfjJxxzGr35QFXQrBaBD/7H0J8gnEtvvAHrwbEAc=;
        b=Z4ENsO41HPA0gCv+CR4dcBWSUXVanKcJGZJjTKQ6iSKR1ZYNvxfEuXQ3VRlGKjhr9u
         Kk7tc9KGTRT1OvH0ApPBm4CIQkzNWeA+SlJYBsdhmISzabX/ndTnuVYEBLg7yhcHQsRC
         yV8zDfScyPHoiEIJ7Bt+WqDEqeI3Qgf/Z4IpYdDWEipzSoxuc2XqloXnnrsxJPDp0SEK
         vmHsq9BCwGl48kd0yszFvKUk5jiKZUSM8OPdULItBsjvLIw/S43H4lKhtmwUJW1o2K/e
         qi2su1dF+iQEloZDKzPWAysUIR1xN2aaOEKVe6xi3bwk1Iv2ylgqSfX/N/ewx5sBoYLe
         4a3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=W1OK9KzMIlqY4aogFJhHXj81XxYFmiptE6oNocjpcFajjgF9zM0ZxYaViVtboyvgnS
         rTtvsX4gjpdZHKg2rAYCpLPi9itABAlMxKfGG+904urohkw/Wgr0NeOYl/GxE6ywWduH
         hXq24hLFSnMcpwYTHREFuDM7/ApeGUnG3GCMqGzuYPTpycgT16domjsQqVR62pOw/3ms
         tDWGTyFrVjmo40Mg98jBdF8LB2TvjGkdu2lb7+KGNqVlt/OpcjiUbZ4Zg9n+Qya2VF4C
         cVeqhz5ELAKg5NIXv5xLCzuNps6AVkrm1wLn1dmEFUpM59mdOAlKzcGfiFSHxRRM0+m6
         s/OA==
X-Forwarded-Encrypted: i=1; AL+hErEImzVTMgcEFC6aVcAujq1nDtOCeixKEl0pBgysaIWgjFAXKX5+sV9CJQHssWr1CQ6/Ybk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PZQ9LCHJtn5akIP1G/OU8puDm7jM+McQICPk0F9XuR3RpQacK
	fNyvXSGIGO96jd+pwjkbBQ4XvTdMYCIM1mGGxB0hSMA67d8IKfuDzGBXMj2AKSrRCgpNsamfJxz
	qnux6+Dx2/JxWiyWlhvxVfEkxy6xo56r9Y3TNki2r
X-Gm-Gg: AZFdTZfWsJTVkyBINaggxTbZ6O0EfvplrZO3ipGxBX+W2VrSnv2QZ6I3dcXxSd6uTgJ
	EeEM+zcPP83ToKykq+wNoui+XxablXCzfkNriTNK9Wkb8NF9Q+fsnYzVqn4UrbAYfKpX4RCG1SE
	+PdDVQTwBo8GXIsLluGMe88+COrw6dbNH/aPel5ZAWfuBVkEg6BfD7Jw3ouUXk3lMi48WJ3WwRU
	1oUV08KGcDFFogCNf2BhIxic9WF4U8L1uOrJZfI//1u1FTZ0FJje+qmEonINfVkPQMk/DuIbtKS
	t9zHl6RXLIOjMX+dyuIKaEWpmZDOPDpmVd7crZOklm4Yovu0OxeLkVKXujZwrTJoOiT86G7E4us
	CY/n0rDU529vk5/c3qD+BQYca4IPOa9NcZnow6S1kUhsJHiYomIV89u0WycIBDvUZqss=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
