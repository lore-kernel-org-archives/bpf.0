Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229679;
	b=oS0+m6okyNxFSfKH51LDnJ57EfWQq/sZDpEIkXmUqQAMYErn6Dy/NuDoJpnnckWqftMk
	 Ls8o3Qzfj0/LmvPRziVZKKSs7nlh4TUkJgfi9vpZU/lY2bURhd9SBpDRTq46u3kPZgx4+
	 wPfFk7o9Z1c2AL2SPxWbHc/g0uz5z3LPZi0FDTvkabn6EvbxYDrPKowuRrUQH7k59S6aW
	 kxJn8dlb4H03Arxh1XbKQY5Rxwqq/PUEYMK7Q99EnODJtoI2NHnOeedptfna71wHZEwyT
	 QsWeyRoLhf8Ldl5m+AhPQJiR4wrAsJLU5H0O3By6r57E1OszzPqsMWttQBBGKqEKplQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=KCVghi8/lfvbo9RaVPe1PD6pKuqRqJ48+36OHDQZNRpKxxY2m6DcMD2Q4DCKoG5A+r0J
	 pyCabFhWploXzx5zmHNdWjln50CN63vMgUvpBBLSitYRrz7yo5ZWsXprLmPh6pNsURZ0B
	 kUjcYspjsw4X8s66TaiCjp0q7rxWRBt7RN2N+/0QdhRtPKXm6Kjy58Y7V59WYVMQjjvUV
	 IE+HXJ3g9hXj8aCi1NkTOs1Mdu9+7qXsWB8zRJ7jaKQDkbldCeQEsaHnPBGV1bwcG0jm1
	 hHS49J/7vShckNMgILvU6P74Fja7yrAxQ7Dd+rdGDHwr2dvLu1+Lx0DG9/hlRq1Qhag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77798606A333
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77798606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4395d31228so2330976766b.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=WqGLGqoKVCxcj4GnEUm8XTDZkB4rBznsJzP8oVzk3wpCIKKxMmvWtkONlwdsQQxUBo
         jTP8ZlLKxH9nuC2JaEM62RjCMf9nFDI6zpSdNXbz5mfQzJRkfDRmJ0TX/Us+AU3V3+lU
         JFKON9vOlyOefz+0YPDYdLGPwMl0yuq2S+aqaQbYnoPMQ57jWVIo6axFBVRDzwaMVb6o
         TUvR/k94P7O6I+6BHt3mZYijxvAgfoqCRA1mFSB5bNbQS2A4JKyxjb5CfcjWG+csCprC
         WlrXq2RiD/KLKn1hi55lC+NXNGrNPTuC7IiXRV/ghFm8kSSlxf3gguMEuKMm7+Eif4YI
         7yUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=sabLPGp4vP5ctAucARlsc5nvpuJjkEDu6xPUCKHPsjI=;
        b=XJU+UmvYrqsO5lKU2PcJJuqORnckOLTQ2zqeIA9+mZyYY9VXeUNP9Pn3QNDIJWT0qu
         QhyYhHudcxQi/CmmiRYJTlrs79I4CGTJs57iJN91kSmw+OBA7bLiQolnxVPmEQ9EPjy8
         Jv7SWZsiOMiZsQi9p0c4EBmaawB1xEKqM/TmttLJPg7a3gzBWNYKjmWzKlxK8aUhK7JP
         MV+O3dNs58id5Y/jL5ot2+t2EmRZ6a/urnTdCuu8OgvoCg3Pag3u8/imODdarYvrrKt/
         m9Jcb5iH2CpPzH5UYhsvCoprYf6a9JrzDaYGg57D29S2eHGwoQqSw9mWv2/S0VZwEefd
         b4BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=SCnjHW9rdRlWj0JGCEyOGovtU7cERwjsOJsjc86NLYtqVrw7iAdYOSOK6T5PKhtFGl
         80zySIjZmAjiZXc3XpvyBR4ZJmFTjnuJxYxe0DJaQYNpp1oQ04H4etbxIcP+FP3j0Zb6
         JnQ3rH7phfV8QBEWsUbv2FvJQ+CkM5MUsNju2WQkheOd623VGAp7cwjkgYHB03eKoLbY
         00urHVehW0v0Ctf/mbS62c4TJMlYxZEX12Ai7ZB1U5QOMwGgfg2zO6dkWJOqm1L3x3su
         ynUJ2v55Ryf+A0VeYFQyaEbmGbtiholl+D5oER32ZeRCi5oGqFbK0b2gs2/keDtSw4vG
         cGkQ==
X-Forwarded-Encrypted: i=1; AL+hErEI2FH41CqF0JbssTfRSHX8GQE8xKTElZcQKoflgVgT6c/eKNIiqWgjQuuzmWSg53CTH/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z93YvoA4kZPkzFBo/rrBfUx4D3bk6gPtisq0u5skeEF0MWiXxhZ
	R9o8lTYlb36m/jfhn1nCY5yu/aPCoAOKC4gOWl5IoCY6O187d9cRp0v7PmW5nB/1prY4ViyyziW
	D0clQ2t/5bEAIRRphppQUeTeKXmBabVbiOZqTSalT
X-Gm-Gg: AZFdTZdjIeqhsxYfRDCBUu2dxEySyF8uFN6x70zi6cLgZhErAb+nHZ3BBnsaW+9nQiu
	Y3Qm9D8SwCTSobwk5Fn3u8AZrljZulXYNbTMHpnTje8nazauDa8jPLjwmqcF9fHR9wy2aHDuiOL
	nXGsoyehv/5hnaTrJ1L6rToKGCfo+VYNndYI2MffS/bpOhQmbKFufbL0GcbND3OgF83KBQsURWm
	GyHUlnPjmQWlqN2H884rkvc5kpncdbIr20sEWwhkDEIt3NAHbsoES+kGzWdZ5W4K03hcEZY2VZq
	QWoxGGSn7QJzGFqv7WWVBPn9E8ZTgxGGbZRBe8VOlpx133Q+6ww0is9jUDbyUpQUU/qZgnGVVkz
	auhRTirt5nVHKy+PNQcWltkbj03m3IATe18/ktEL8zSMvV1/p+hY7lQ6gTHks9fgyjwAVHuUnW9
	BIreDxrxmIZa9ETsfvZ85g4CpWEBFJEIS9x/ZSNCjM+ZC24USHHHjzIXhWd+JdP0D/LejPWdoeo
	howUgBw
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
