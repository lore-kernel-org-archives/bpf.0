Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849082;
	b=UbJ8EY3afr+N7KAC7SvWiPQq3ZKbH9aurXlglBBN/BvmJrE4EAutU4CW5X9cOucLt/ZV
	 HPb7tXwNacLRFGCzD7tPmHFlD7YMNmLiFOtFsOhg/nsqDcZdn7HfsSK7kNWVHpJ75E0i2
	 MKpu1q1RbN2gm/ID1yD+p26gHwQmymnYGNCXSRY34aj4IXYxUymUFutN9ysRQgASVL6As
	 rkZFU2wChItX/f3XwV6kJrNcFnzG2Sip4d/TWc4ApZgnMsEne9NAYfcM6SQu8CTe0678j
	 Zer/MzDZhLcfrtaSX1XwStwKQub26ht0tm3+cXUr6VRwoftAuDA+E+zF/1sFujml6Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qy7hyoqRl4gZAR/Ir+64AnAMLq2nRigl0FD7KpQJo8g=;
	b=fFYPhyK9HjDwoI1WpZQKgbhDMyAZxk242PYZyvuqUctMG6Ci/cQEBHE9X0XV8DOKCa2t
	 EUKAxHsyuPmW77mYEHr4nAFItfhwghDN8To7SiTLz44f8SQlnyrPanmEUECoxxCcBaZ1g
	 X5OovlS5UHMeZ9l/BSkixHnQP85VvAXlF0CZCB+IotAW6V6AJLp1tNlXTKJ0K2y3cEV4C
	 gkzDeyQYVL4QDlIFbOlecJUWxtFU90xpg4xep5CpmoaNOxPuSR6TsyRylJTuCrbw0lG+y
	 LDSal/8jbzwO8xCXc0vxUFo5LH9NStojjeWZuYT/pYbnx9JDcMvxPE7apRDmG5Eayjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oe5Ssllh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C61D606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C61D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oe5Ssllh
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d86f5328so13010957b3.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849080; cv=none;
        d=google.com; s=arc-20260327;
        b=l3UeFssW7vHHN0do7D+0FckapQ2d66r0Qjc3SV0nzgCIvjh5jXQ4aUtBR7UFbTsyQ4
         cFjoEXDnfELZqQ7h9VfQnKGNB/WTklE1QyEwQb+Pz2bnfYzAEZbaffOh3TuCRhY8BPr1
         66jslMHz7r2A8OcuG34JEl90qtmVCQkYQbm9rwi9/VyEeohta718mDJ2q3KKWHExTGka
         HfmfyQt4PlSueBgDdozBvp4+QI7zYFSoXvh8TfFhMavfx5GbHu+Zf8j/qAwP1cIBqYYQ
         0VMKS3ybkrJ/3daXeqcPCafQ8LkZH33u4c2MCr5jMiaIglGzoQnsY9XlX4aTtNqU3MbZ
         F1Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qy7hyoqRl4gZAR/Ir+64AnAMLq2nRigl0FD7KpQJo8g=;
        fh=Pmc9U/sZ99MO6RuNDqcgcXepoFtd4og09sZpl4n7Tuo=;
        b=CV9TJgWn/J0A58XIehbXawqrfb3TIlRiwxKlbyviRHwkV1EWaE1UapwknIyZA6Sy0r
         SLm73j+HxoT6Lr3CVrVAh/FqXPjTK8TnOEet+NRM4slejFvi/9jyudXFMQYzlpohCE+C
         mtOGqPAGc3pOq9ME3TmmZqzqTSoMDwZcKbERZHcfiEOg+CGQQe5igzv/xfViY4/F4pCn
         uKPVoHPXLKGYU2hBuh0aje2G59eSo2YOUjf3yWyb1ibb7MzgyUOuCgMgNz0J04xqK5pj
         EOFx/yVX2Yj6hAbbrJPA3nIdEcauo+tdvG+x6NfXD/uu3Cxt6Cu59aQZMLhuvmsvguCj
         vb8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849080; x=1797453880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qy7hyoqRl4gZAR/Ir+64AnAMLq2nRigl0FD7KpQJo8g=;
        b=oe5SsllhYHslfqlS1+PJFWsUYU3IX2UyNWaF9UV1IrIVkEenSmBB7Aep+ua+aKXaGS
         IrsU05TgIL+yoezCnDsrjiDyz9BkB5AdrkCFeoaSNIN8ctDMwiK6ZvTHIZTv5bJglQsD
         Hod7C5SEdMqVBuerqWFDrVdbGW0rQ5HAPT8uC8YTaR0EAMIx0r/MNAkmYpYYvbhkBJCR
         GpGmBRTptI1O2vFWvP/g7NW9YR39+kaQ437ZZfxB5sllIQHbWikr57Xo3WEP1rvbw/R/
         c6OH1v7MR4R+kOjKk+OyZ1Tn8VxI24hcii04tZXD2uJmST0CHAlsGh3aUjz4CQy26HMU
         SwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849080; x=1797453880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qy7hyoqRl4gZAR/Ir+64AnAMLq2nRigl0FD7KpQJo8g=;
        b=b+eMsyAhSlBDdA2SPWpbbI24dQ+EytHE35zsDEPhlSSJysjLZvhP+RTcw0lTF2dpJ/
         y9ye0EUCr1Z6Nw/h65HmzEVia29ojQJ85W6o0pNh8a+htkhqiYOkaC5HhA7bQnrUbCHB
         piebz+CckPOydqnIIQswCmKRk/nK6ACsdRY003cFCIvXscfyhvdlfHALCF9VT14oqSSN
         5fy0mIUMFaRmVvryPktfcyE4viFlnaJFwrHZd0KxxVhrqA+NkA0RPSptgKuybywkH/Me
         0H995LpTC3ifpYJV0gVFeWW+5T4fT/z8LmiR/teKhHNroHh+pNPoz1dLuQRgtFrMQopm
         RH/Q==
X-Gm-Message-State: APuU4Z9n1qwRKlRnxU8gHFxrbEk3uZUtmDEgenoK16s9R3UbkI4YpBLD
	l8FUHhrJXHMSPVCCYTRGl2pIXiBBOP7n+AlSQbvf9Z7k+YvXXPvFvBzi0Bof6BkzrbEAQcAdRAR
	eFHj6vXgV/V3t1r6JJAyKZQheqD292F4=
X-Gm-Gg: AZFdTZdtDqNJS8+eJzoMToXvMbl3wUxY+lBFg2vZYnyXQUY9Uy1iIXC1DT8CIIDmx1p
	eBagnx2igSoJGBkPHyzCEiYJW0uU2TyqWoQn6r03P8qygV4gGdiYD4iB5/dTkiddoBU942u/ecd
	+cFROw+jM55rqr4Tr5ZJpvemEUfjGfUPq8U0hUU4VLZfUH8IQgPStKMAdF1RSA0HcCHXjpUu0F2
	Zo6atr1KBF8EFvpOHzc0FVyAX8E62LJez62omWuJ6Ka+cDADfPES4gXUa+knAK9CK1mYH+l5j9S
	07ts9TkCpfymi24VlfkyOFDvoetvGdPz9BKTwfhwfWAOsY/p70ZgkWhg4ScJcGS4jWZo3BIikux
	UFzKMRqnirlvcPpl4xFXaZ9A8gdqsNE5VBp5jig==
X-Received: by 2002:a05:690c:10:b0:8a8:7e5a:dc2f with SMTP id
 00721157ae682-8b735afd97emr19966227b3.12.1796849080409; Wed, 09 Dec 2026
 12:44:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-2-a.s.protopopov@gmail.com> <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
 <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com> <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
In-Reply-To: <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Wed, 9 Dec 2026 21:44:28 +0100
X-Gm-Features: Aa3M54rEusd4olZLsHv9lytiYVU2tIXWpDDYnOzNEYOrgiomt6KEAqbQkywspsg
Message-ID: <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > <andrii.nakryiko@gmail.com> wrote:
> > >
> > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > <a.s.protopopov@gmail.com> wrote:
> > > >
> > > > A program can be loaded with the BTF of a module and the ID of a
> > > > vmlinux function. It then attaches to the function of the same name
> > > > in the module, but with the prototype of the vmlinux one. When the
> > > > two prototypes differ the program reads the arguments as wrong
> > > > types. And if the module function takes more arguments the
> > > > trampoline doesn't save them, so the BPF programs can clobber them.
> > > > libbpf passes such an ID for "mod:func" when vmlinux has a function
> > > > of that name.
> > >
> > > I'm sorry if I'm being slow, but I'm trying to understand why we do
> > > this workaround in the kernel if it should be userspace specifying
> > > correct target type? I get the situations with dedup reusing FUNC typ=
e
> > > from vmlinux BTF, if their protos really match. In that case we shoul=
d
> > > get module BTF FD + vmlinux type ID, it's still correct, right?
> >
> > Right. That case doesn't change. The module has no FUNC of that name,
> > so the vmlinux ID stays.
> >
> > > And if user erroneously specified module BTF FD + vmlinux BTF ID
> > > *while* module's FUNC is unique and actually is in module BTF itself,
> > > isn't that an error? Why are we trying to fix it up for user?
> >
> > It is an error, and v1 and v2 refused it. But libbpf itself makes this
> > pair for "mod:func" since 8f8a024272f3, because its lookup searches
> > the types of vmlinux first. So every binary with a libbpf from the
> > last years passes the vmlinux ID when vmlinux has a function of that
> > name.
>
> We pretty much always had an assumption that updating libbpf to the
> latest non-buggy version is what people will/should do, so whatever
> libbpf bugs there are we'd just fix them in libbpf and not try to work
> around in the kernel. I still think it's a sensible approach.

Yes, but any loader (not only libbpf) can pass a vmlinux ID with the
BTF of a module, and then the kernel attaches a program with a
prototype which doesn't match the function. So the kernel has to
refuse the pair or fix it in any case.

>
>
> >
> > As Alexei pointed out in v2, refusing breaks programs which work
> > today. For example, a module FUNC which differs only in parameter
> > names, or one which takes fewer arguments when the program doesn't
> > read the extra one. Those would get -EINVAL until they are rebuilt
> > with a new libbpf.
> >
> > At the same time the kernel can't just take the ID as it is. It looks
> > up the address by name in the module and takes the prototype from the
> > ID. If they don't match, the program reads arguments as wrong types,
> > and if the module function takes more arguments the trampoline doesn't
> > save them. So the kernel either refuses the pair or fixes it. Fixing
> > it is one lookup in the module BTF, and old loaders then get the right
> > prototype.
>
> what if there are two FUNCs with the same name in the module, which
> one kernel picks as the "right one"? right now that's user
> space/libbpf concern (which is also not great, because if we have two
> FUNCs with the same name we don't really know right now which one
> should be used). But with your "fix" we now have this problem in
> kernel as well. I'm just not sure we want to get into that.

But this is the same now, no? A random function is chosen.

>
> >
> > (Patch 3 makes libbpf pass the module's own ID, so new loaders don't
> > depend on the remap.)
> >
> > > I must be missing something, sorry, but please elaborate.
> > >
> > > >
> > > > Take the FUNC of the module instead when the module has one of that
> > > > name. Otherwise the dedup of BTF merged the module function into th=
e
> > > > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > > > Loaders which pass the vmlinux ID keep working and get the prototyp=
e
> > > > of the module function.
> > > >
> > > > Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm =
to modules")
> > > > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > ---
> > > >  include/linux/btf.h  |  1 +
> > > >  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++----=
----
> > > >  kernel/bpf/syscall.c |  1 +
> > > >  3 files changed, 40 insertions(+), 8 deletions(-)
> > >
> > > [...]
