Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=hL0eeJNRSTbcGeuMSkmpUsBOxiZ+1DSE6zq+i6qy76Jmz8YhJrNJyDksLI8YJueEkk/X
	 sThwWnjWTX3Rqeuot7d+L/O/hcMgM5ljQIFVuTB//Ogqo79jHPQuzSm0EdtNPc4FFXlEk
	 kj0K/YwwMRi/5B8nLPpOY4UrJNsShnJ7KGwRL1ZtzwbP4wi69c7cf8WtTEyKQ7sFGFW/N
	 pLb+JhFPltPXW/mmgjV6thjNY5zy0S1+A1wMjGU0wBc5O5K+IHAJDkYjqBDTW7xgfJ0qR
	 SXGKXX6c5f60xJ7ltwS4nL9TttrsPeMtRgS/x7UYtpO9vhaTC0bB4V1OxDXBIXNjRXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=TRJsE48+tgiPRzLyzQ4QSeegBnLBVNSu50HtSSl2i44Waa+uir+bB7QY6loMrEb8Rpf4
	 SMSUUpZePSj8JSvc1suPG3xkSJg94EeLBOJfTmZx+kkJv0HTcgEM0al5ZJhZEv6wZtXd1
	 PdTxkK5vSLUxwGosOV8Dh8mbchWdM4XysijJ0JVHVep6Hoh87LQN3HBhL6Xxp7c+6AmgH
	 tu2FU9/bd8NIxFfUgtUIGHwdyucrZML9J4pSU+Hu7u5HI2ANmwtvghvIgeLKI9AWBjSmP
	 DtO4BnJ4o+AKwVSmu0Kruub7XhtPzS4gFe0cMSnympQ+fbhkali/NM5fOSq0oiGUA0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5182606A323
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5182606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51d158acc6so911416766b.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=h2isqm/xBvlc5zyD6ScjeDL764Vp3mGlP2pchmcf88n1DcQG5iKH3LIMAOpmXyjrol
         ooBatab0hbuPDuptlrebTod8xylEy4XsQMUtUWsh4u4FjDTw6xlCH2rk2RlTyD1TlKUp
         VosM96MV3rj9oAxeaxiRSDw7TdFdJiP9Pt4i4M2Xne51HEfjtPKCPNskqenWZtLmaxuN
         qWN1TADSx/ZUOe0gzJOQ3rwP2do5+HzbG2n7wz6g4sdtPVJXvAEZ7EDviXAmW2qBRUBy
         bqrs3Zy0AlajCuCHUHLR+WXXb73xHVoi33+Us/htCNzeDIfDQbFHmB1CxzjRF35HzT2N
         qGNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=nInAjW29fED/EPo57D3f4KCPyeIpUj1l+YCN9m6uD0E=;
        b=BJJYKK333IMPofoVCBHf+xDuwgok+zu0EM9k7cManYF0eGT2aNe8ki5pzJ19ynn4e2
         uQfzl12xsFpHlTNJRx3Uu2USPEWUdlHu25H/LpAg0Pq4cR9M+6jYjSV6DV8npsXv7vdx
         J0a9cGZMukGC1Bd4Q9Bi06pQDjvyL3F3ARJ8wWcL+z/l2+NOVsEyC0Ej0FfEhWWzYFtY
         X9RKZrDX9U1U+rL5cIN0r0oWmH6VO+Z8RzhqK+3Kbm8LcP6i/YrUVuHs063mE/6qXf9m
         B6zI7tBf9rRRzipc0mgasfk9don/PMA1ul1T4oPsp37gL8x5ef8QJKmYTLM3RRBILW3I
         RJfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=cZS0HUGljJ4J37h77biK4g3oNB2WjX+HsSuJQL6oA2ZFYknh0Z8+7dQSNwtQtlSvSa
         4F9REj2nXeddh24Iw9bhEJRixgd/jS+Wg+UlKTfLbDMjl/RPchm+3XuNUYerlyLZy226
         JCWa56uWbBW1ZaaOIOZzSj0d90q4IIA/wfCo/Amgx5hUWyvDxBdRD8r1icpI65inwz6N
         N4e3CPE94cUBrqPwa7La+ep1GLjFpWPa6v4prlACSOQWlFxLa8FQa8rO82QszqEU0HaW
         njVOCz2lI4DWlttiLcbF57OD4szQM3zhBgYBO5GcwOgGdrQ5mcubyiAgOIKZcmOebpbA
         Rn6g==
X-Forwarded-Encrypted: i=1; AL+hErGl4ypsa5LkVtg1n9roawA8IlN59ScCInfk80jm6QD+kL/r8EO0vgedh+y5lqjnYx335k8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mOtzu1+LCTcmaETtRmpM8delEV3Lc/X1vcWvJb1Ht97RAW1/m
	gYXlGVW7JEYrztiMK+vM6UFtI0apHFn2qw6qDtyKOVjpaFDKjt3td182AnjmVkdcZbPzZ/JdiG5
	IeGYeg0MgmRk71ejl+2LG67aIV/KHPKJfuwVHLFiw
X-Gm-Gg: AZFdTZc7wG4LSbP3OLxHvM7c6yx3Ntc2HgXMRRcjFSGELZLTFZjsq6Nf782Y5wOCs0m
	Ckt5kbTAnenFP+123s6PKqdM1uCv+bOSZaOFQlNGUCwcAI2p1d5WUikBqyBY1WRbl6H9Dr57TUV
	j3Lad+V1C9TSU1WyxFsiRROU3O2Oe4FAgxtq1Mvd8H0xvJ/nNhAVYbLcu7/hFqH4u64GJDFKpgD
	poJsc2zckWR8Z9hb6ZvYK3WgVKbIZ5FxoIKZFntNrn9mx898w1U3DtufHiGlCKaWe4TlC2QBu3c
	5TRswqyVWXZ18Xw7p94xj5fSCmvj8SXQ471hDVXMjXVRPxezHkpRkYNCZXPq+YcVWlHOpd1rkQt
	Uhw5jNp7/h5lVcbbqJy3tLGGWYc+bbaemeC8E+qwSiS40ye+sruL1LyvEgJ+E1UuoJwHvd2+6bT
	gXTRNundggY7GiXJEPOnEavksLXRsaADOvyza6fjajvTCHBN6w438+A8THsGwuRcxQ6yBzheX1y
	HQnTfY4
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
