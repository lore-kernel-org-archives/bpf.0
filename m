Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=a4LXRaeGD3lIYbFu6eInbf92lxcVOmML9Hy6G22uauucv8kSgXjg1aMXe1pTn/JOBh8f
	 6mWWV8byBB4k5lHA6ChAErR4GgaTSDq37YKOh9LX5LDTwE01uPSIltvt5QvB+WyGGyqqZ
	 VbC7IpALkFLhCRQfv5Isu3+88Ot+yVETe1M3tn6/AQWw/PCMbY3z2Tf1neGXjFW4OzSXc
	 rk2YSMia87YFopWyj8j4v9rBEf23ZRsDjMw/2oCOCGhwm0YhYqh9Sj6yW3aSxES326nRl
	 MO+NUkRg/9ncTs9yvDxLaXUdtHkTuXpYLO+mGy/7slrV1cO20A6Kxxt27w1cvgGEEqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=FtfEOJWVw1TFZKK0AKWkfnPzVCSWnRKw4gtzGHDkSvwn3KGofHSNQqguLF5MtNps7eN7
	 f/hEyBWh63ZtSuSElystNqU5tgQ//1wjI1+6bNY1Woq727xqNcpjZ/XPLBHi0PRph7oqM
	 8TaBiXi61yz/lJX85F0DVeBbpRrA8vfaePtTEqkjm1s/GkxZhPH4o+2e7CUq+weXGOF66
	 bl/ts8vLb8erbatxZ4H6CUhFQh/PlrTYpPmRfGCRfH170XmYe939yLq5840fImcZj4GDi
	 Fcvlri8NNHrKu+iSVGD25tt9CPuX2KsnXVMdT7jp9vFFqejqHwv+AOrjjoH7uBCPoAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4E2606A329
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4E2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso154952966b.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=brV0/tPtDzGU3bEEk2bs1O8lP9OTOCJjnCAiauM4jjCInC/j1TNmf4rsdKtVojdGz7
         tYUaDhCUCc4gUl3LZV1O+93G6cdgzWF9EnWsFMNI/zhwQoZ7rpGwsidjbIUK6UTUOBgf
         0ffdkqQFMKAYSq7YO4ZKkHLylg19SpghS1fp+L4icDV2oR8FFiOAiFNCGljsIGv/PBFw
         DSaqzOPnf2ohq68weZj6Bsbqequa4GwvMB4ykX+FMU994eKoav3gpqzgbs9GE2g/cY0a
         1aRSHYFd+1LCG7Gl97lfygixuHRQmRbrvmvouBopGq124RXV7JtVHYauDaa0Sxs95l0j
         lS0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=LZHpOZDQDCoXEpDRl+4bIQIFWs7MDFAyGfVlhmu67HU=;
        b=HHhBZhTU81rZokYHbzhLoRiKPkEIazGcUoSMqlYnHY1zPiZQKX5M9YBDVpgsibTPA1
         4eCM8Vp4rwRm1/WDwtgkcE2JsHx/YQaa4OSbQay+VCkNUv1lovm6iUCrMKz2TNNeIpn3
         dVkdcnQvroCw5cANJMiOc/ofH4X1z2U1ayHcvtPWyDq0noyf9Noi1zjxXqauUs4AsfTV
         vg88JFgC/4uwKGWZ/mPs4UcNl8tXcOIZh+fcwUATspAJRnpPIlCjqn0BMJpkUgEVXrpm
         OARYsa6BDpm0G9En2HWdcOU2VYhTUfJyEf+WVg+E9O892l1znv07Bju2shzDkkVaRp7v
         Si7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=pIraFSdhu7lfcQDWvxRjylg7f3+5e1/1lIs2OfJFZwBm+YrTRoOjuAHUjitJCFveS2
         l5xUwV1iN+kU2USLU18IqrAsZnCUKV6ZEdcxo3VVw9snoWtGi+cSCJ7zJbEykwRwAIbS
         Wk+Sf5R+h8r1z+s+LhDcVevIBKfJbzZloV29s8/zkz5w2HE4x/1Ad9HeGRtksctQ8Hk/
         FvqIvXPSogoouO/7XX+n+9hfvf3yZ/DAJOC6+eKJW1plA8eDUb5zDR9ZIm9QIaYkc755
         u6i59n+CXWTdTzu51SgKcZJQvpkaCEUvUuIiIoV+HI4il0zq1CrSmCqZRXIHQiTpoE8F
         4oGA==
X-Forwarded-Encrypted: i=1; AL+hErHGfHxRitWv1n93q0H0cA49VeMjl/t34lCujfgeDHa8g9iHj5PjOtXO+WwLARnFRImpPDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xjoJNN4DwvXiP6VTJIykQ6iI4TYstamSG2th5si0LptCcW0/p
	4YcCDmorCWn6RCIXOtL4Nbpa98aHH1viGQN2nBvA+1nJrLQoP2XpZ5PHspCSdyaY/0WNKFELwWE
	DxKbxYbxWSc9XstQOiOW0Ewj2e0GXkBDwAjZy9GP5
X-Gm-Gg: AZFdTZeLZiE5LIqMpznK2kf69kXVJ2iQuJBU33fV7PB61+ub30hx+VHdq7nntFntbHI
	2U5WU/CM1uiybljR3YLJsIfSbBWgpvrdIaMLY/rj2z9nfocCBj3LKV6lkPjQB4I75BQH9YrpvoO
	qPqeXtOxdq1vNLckJKTw2mCxVI77sgWpjysk0pvHF23LR1g5OgXMqgDauE0usvheBECvhmN/W/z
	JieKTl3KMqFQhw04rD0x58sEMYaZVBIhRV/CYAA/a8ZiwQkBPRj/0wZEPE+e01QNY/w2RUBD0q2
	HtGMaL02IEWToJUKzp+r+BxmsVy9anxhx18cbHc+bkJFg3HZdLOsgkw9cXB1KKHXSP5rX+dIDjI
	W5jUKJiaBovDRiWvWZg65yWA3rfPLgBRZzfHbDXEEAG18qNHEuz9xjIWI7XU0fu5KD6q77JtbuU
	INGw3liPHNgSJhawkIoIUNklUikQw2lf/HvUkzuuOPcC68CAxcm2NURKiHmYL1e3Tq5vBojHVJZ
	NaWZX6iNWUIt6EG3Dps7Ly9F+qYT3GdRIDx+Jn458S+zMo/TpJ+XsOP
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
