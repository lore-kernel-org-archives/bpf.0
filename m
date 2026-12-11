Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030435;
	b=s6kgRsZAiO+LRiZgDt9GkQdEoMGWQFfDSGJ1aJWswTpRZV3S1kivAHi8MIHX9D3xdpOU
	 UeCtyYNpm4lLQczSFuCRzCfGCxOEugCHfjhq0Vm0u2ZidePemIhPT8eBd7UdxdhyhwvDm
	 89yEMubAh1bInPdbNx++S8EZ7y02CH1DgnrjEAMiSTgpuYZC83bc55noIBXrOF4R/2RaJ
	 PDVA8NNaa4UNij1vlrwlGgOW7ZuEyMPkiqDpt1HzQKHLH+M/IqqPe/r15zOWE1JFvS1ND
	 zEWufhJjPocqsfdV5ltzxh6315GPu5n6OrKusFwB6mnNN2cxCE4iMosiCX6njNegcTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
	b=ljdls17NxIYZfYTr9E7zgOoWDP9k1C+E9nKEYLdnoLieykRcLXGdxJdZHqFvWIuzivOq
	 iB+6uTAUU4xzF/suO6dIkDtu4Z7HL1D/21FMdn/HQ9LKn8EArhABAEECnV4WoPJMDKAto
	 An4f2k2mGBHWSNhX/mC3NtGv8Cvby9aDRvldjNgy9uDgbPgKhIAEUCysxaqpvqvsw8WkN
	 DB+xfxaBAd2AGuzsaoEtnmTtqZpxxQIkHlx9ZGQ8gAV0fUX0M80H5Q4rTainQrIhDabdQ
	 c9agpl3J9vc9kCDkQCWiSc9nBLnfgMoCOe3KYg6nLBm9jGobCe8/dORg3ZKyoZluDZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkxCOGOd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDD2606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkxCOGOd
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so952266f8f.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030433; cv=none;
        d=google.com; s=arc-20260327;
        b=qA+J8YdVXqh+dJlA/+dQbMFjOuPlUDC7Yy6+gz/5AplnKELdaw49e65vpas44xsgCn
         b0LCCudwgW84+I8AgpdD5qmO60+pw5DLNW0QzOYcYi0wD+PDLo6vL9LAcDUMK5c1xCdg
         6K4ppPi290kE//gKA1vBUhrs/9XIzAztpb8bOhrPVQ13sMirrnMRx0Srg2/owTnRODu6
         s9xda1c6oruI+rbL2nmqcGsiINd8rJF4LZdpGM8wXzQ8v9pMgNwgPokeDSkm+wypjVF3
         C5J6jUcg+N13Lixg1GZQduw/mxkaGypWZimSiSfeMj2BQF0Lrq+3MgHRNVSHDpAoHdq0
         WVhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        fh=pcwb7StdxtC3eAW/QOq7Fl/A+NNn+Wobou4JnqC6qE0=;
        b=FViVetxG+JX/fLRjZwqB95LHzct9xSkrB9RN8Ogx0gsY9DjFo11sjkGTuDiSAi8P1i
         A3jczjPU824y16FThZhGzhNkdkJJ8ESEZtDLhMoTcqhktTvkTkouJS3d6Hz9eGJTFI0N
         K9KdKsLYc75XsZMdopVIFcC+Ot5UHrQHV1o2/KmBJC+uklIye+BWPdukLdldNH9TOe4E
         HUnh8aYB6KZ9vNa/gLnFcoKAtba4fAryACNnhFHtnhkSDIPwkU/Dg4Sg1nbsufHYYngM
         yNs83co5obSLAyWPRZCIZpjxWeTiUhlkpLNAw2vkK5HVSLw63tcZU6aIOp30VFWkY17l
         BiXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030433; x=1797635233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=FkxCOGOd21avqxGkMClvdyo8pjWVtfpkuGiHMN518cgRATaTyOgEbl7fkY9PGx+Q5v
         0hLgO4IJqDUCMBbRcVWOzDluklfoiH61eMuqTRlxUbuTBCVdoHl4Zj+CqthqKdvhOY60
         QxA/2NGu5Od2+xDxigjEiYYXR6jeZzS808RCkysNgkeEWcrJBlbUZh1yJSHQ6U4dp97s
         kSnleT70btv800Q6WFfTRRBAfA1/+ruxih+g1mOxUVWa6/877qogVJ6Q/JdwXm+aVJla
         RZAjHQ1Wb3CxLTlK7eekBspDO9Uko8o0IMwz+a/yFFMPQL3xUVcjfcWMcDiZG9Ue8PP4
         ZRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030433; x=1797635233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=2o0pFLFtTVL5wVjzoKdMV5SVKqtpl/Bxt01O/NqT1U+qDfTOGYTWt6H/4ModF43QnJ
         ugsZ1h4QknMMVBvUWSP/fnU7Ir8GC3OYVQDOvqBSIyk6QEwavSKnA5GX/2J90a+ToW6t
         gS6uWgpO7cKGMQ+t9C8fH60wZ49XQrCzIIZnaGzc9R/fYp3NmBKGC5LjlWgrsM97SuQW
         M8VRajzvRoc8QDBqrKGVHtDHLssVlvbgjRRVJSw0SAuHyNZpl5+ay4YNOXURiM/2dNAi
         88QYWCBFYGbKQ744fON3oZ0nodgX9aEc44xp9fctqVnKWfA7dctWgYNImEp92ZTDFv6g
         snVw==
X-Forwarded-Encrypted: i=1; AL+hErGRjUoeSAFxNyT8gw8B63f8tbWGq4RRddyz9uCSoHZfwm1UUHi7CroBnuuotLnMT6qp5+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX6cUPV5IL5IrDsSdvuNMIyq2wvikLfz+61cNYUiVYHsVq5QKu
	I+Q8sgNOCqmlU5L+x/+JB618tqCk2PFmFRR87rr9dPWhxEC7HZzZGR5XwudA8VkFaqfRYrPe20y
	AFz5DV/A5R7Iva1Kn8htFFdjXKJdpnCg=
X-Gm-Gg: AZFdTZdKFDQnGUXom6VgTyrE9eoYqWK6z8VwJvpJ2RUNIkDSp3stA6y8GqeYeVzPa8n
	pK94r5qoigwvwepMZ38Zb0LvtCxrzIrU/LbWJw3vmrF87g2x96yEVUsNJMHO+zgx2TAMW36BcE3
	roOTUm2yXP2M/Ow2gMfhAzsKDF6fPUa1DYzf8CQ7NhN6S61HEgQImnJ+1ozDlG8QAEnI6XpHcOx
	dNxOY5eXwYFpLwRsxJywJrUSHlgnyFNDRk+eEntU6vX9HQ5NZswKv+B/2fEP1jTQYnugY9OSfMP
	7Bnc7G0zJsCnZTadIGIy0PTbHivUnTQluhzCTgQrLTNX8VhPLM8sSbG+LqtBcnfsCv06i9WC1jc
	5et5MIINJoGN/rNEuOgprNbNhySGe9TB04uNdQf9I15ygBAH0ece66kT8HY755HwSv56KcBp9Ym
	kCAiswOpp1BORQjvdkOeilbrAv+heM/ZVdTU+AJoRE
X-Received: by 2002:a05:6000:490e:b0:4ce:31be:15d with SMTP id
 ffacd0b85a97d-4e33ddecd6fmr8539038f8f.11.1797030432413; Fri, 11 Dec 2026
 15:07:12 -0800 (PST)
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
 <20261203141343.GA3019743@e132581.arm.com>
In-Reply-To: <20261203141343.GA3019743@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 15:07:00 -0800
X-Gm-Features: Aa3M54oUAUgHIKX3mIZauGS0XHYedFJkPloUwbXWThFMRhXPjyIWduAxZaoVxhA
Message-ID: <CAEf4BzZw_j6eMiU57ORewuEYcyA=BSgzQM_8_t2hwg+TsBcPfg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-perf-users@vger.kernel.org, 
	peterz@infradead.org, jolsa@kernel.org, rostedt@goodmis.org, 
	Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:13=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address.
>
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
>
> I tested this patch and confirmed it fixes the issue.
>
> ...
>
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
> It seems to me that the issue comes from a mismatch between the IP and
> the frame pointer. Could we update the interface to pass them as a pair?
>
>   perf_arch_fetch_caller_regs(regs, caller_ip, caller_fp)
>
> I've read Will's comment on v1, so I'll wait to hear which approach he
> prefers. If go with this version, please feel free to add my test tag:
>
> Tested-by: Leo Yan <leo.yan@arm.com>
>

Thanks, Leo! Also a gentle ping to arm64 maintainers, does this look good?

> Thanks,
> Leo
