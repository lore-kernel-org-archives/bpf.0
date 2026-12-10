Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908203;
	b=3ecRJqD838a6vuHmaUlcrVS0voFjQ1y0q9hYCvbKuIQ5kjywDpHeqjuw77PAkCPeqwjI
	 l+NxBUQCwiw6JhPlsHC7C7w7FW7OZsAG2C3EYg7k79fqrDvp+VP8eq30qP+PCrZKgzeLT
	 Ptuw0ooznLgg/i8VfMcQeJ38c1eCpEkuHPmXW5hYmvuvu/k3RnZkHk6aboQE4ZCW6PcIv
	 QspQt4nIHyBNl/i8AY98Zw9sHYUKa0W1jYqlfnawHwvYdRgJMQuJPxh58JdpWIopbtU/g
	 DPj/2aqZhJtplHTz5incUpS1l245qgpB7OfBROrR9IihoZvvifXXv3S0mGAQosJlbeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K79iRoPzewpbiiN+C0+RmM02IQasOb4aU+Q14JnWtbc=;
	b=BV5v/cSzzodk26sov2DIz2vbBLSCS74Ept5eBhly+vzFN1I6sI9bwi2AXZRKzx0VRK0E
	 vYERmOfPKioYcL+YWDK6C3EryLN+Ezb7ziRsDSiMYLirsv4NhkL2+xY0tLETVOWpCTmv+
	 8seuWOduOhyr3UvuZUZ4qbqg0foMeuaZGokKu5zzzVKR3U2q13Is/S1lxUqRIssP1a2wF
	 HPfcsM0gU6sw6h1DR8wINUKxY0pKFytpfSjnVrf9MHcY3P66Wj1swlt5NbVXFI4tKzVJ2
	 s5CyxNaKuXLg/bwnwrMk/ffQ0fmCeFYEeyPVMI9yEgApQoJU8Gg5g1FrhdyauB7R02g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XTbyD8c/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D168606A325
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D168606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTbyD8c/
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5981c4834so18720197b3.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:10:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908201; cv=none;
        d=google.com; s=arc-20260327;
        b=GgpIj6dLWATUNc2vyuO2257j4Wc13JJcZ6eSU+4LaAp/IypZFALrF9rdhpphl0PEz2
         998qMoNatX8YaOoeA97n8O3ox9ULxjY95n/JIUN8G9UPQx9GVpngVUfFcK6feBWkz7G1
         lVEoOi3glIXJULm7MoOkaXg9/3inJGI8QI0USqyQl92CMn2zHEvSTeSKNYQ5vQgp5vBZ
         k1KmorP+fCqon/92Z2LG3rbmilRppRaSoCMXHPtaD1tRQIHEm0zMWmJ825y7ut0ZmDjO
         oB+TjkUHNu7lttkhfcFvgxdoVLi8vJxTN65PZySgusZI7iLl4BoIg8p/PEFIkCQ6ENda
         UByw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K79iRoPzewpbiiN+C0+RmM02IQasOb4aU+Q14JnWtbc=;
        fh=Uw0rPA9jB/qQpi6FaR/ETHfcZS505XZcj3j0r7DcXQE=;
        b=P4srHIFodpOOosnE3hOzNCmU6BFfHMwDXUWCR2iGvdaTnQlWNJGIM2iS29cVfZPajT
         WU8q0cBhh504FckjD3EHXFDWWikE512EJnE0bFI9ax1uXhz1F1GRTbM90yNxaYTZ11kW
         OvU17lTRxrD5ubwvFI4zN+vB/GSNgNSwbeJOiDoDX5OOgSwm8Mg5UBoSfJbMMXryVoKF
         ZObTOzBfOrgjM+WvKIO+u1ygOo4gUgBehAvccjc/+YorRYmd1kQ9EIZX54l35lq8lYeU
         sUQdXzm6xPa/qfGgHrUI/XCNEtW1ycSa70dddN5qb2UUI7+aDiQM5aypT8+I/3bRHusV
         Ar8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908201; x=1797513001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K79iRoPzewpbiiN+C0+RmM02IQasOb4aU+Q14JnWtbc=;
        b=XTbyD8c/nkR/VFW1eslpw6sx7z75cEY5NN1LJN0Z8UISN4ipVkwy1H+EebcBoWRxhZ
         pmWYQS+XvPwQT8u06X+vql2XMLgCw3IW+oEyBHkO63RztGEHamtJAdEakgjf6HMPLc7w
         DuFHuot+TEsiAiTGOeWD39OCeMXJNJ6b/Fo89y+NSpZ9WQzWYJiwtNi5EI4aY2nS4UcS
         oh1jHieP0sQA1SBmi50MZplMqImC9avE5+Xfl+w7R65XbE6Z0u+TRj7IsYV1W479yPMV
         w6LRKrGjxZtBUeE/yPOqwDpTJSb8PSsz2VHkHqLoFwnCvpFhENqOGT2rGTaw4tZr9vsj
         U49A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908201; x=1797513001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K79iRoPzewpbiiN+C0+RmM02IQasOb4aU+Q14JnWtbc=;
        b=HrnJiAzzV2TW/tUXI+ps9d8D+MGPgYCI8aAtITZ/K1tA67yJqWEr4BL+EXxfN6lDOT
         e9XqmgH+DiwaI7uYVol2+A/SNAXwOrMK/2f0qZw+k/9NMGoUw2WrJHm14C2wifZ0VmrU
         0OTM+YSVN8ZL4G1w/uqlR5C5oDmgHQS1uxxlML1Itd20sfY5QkeF0nZ8VY56VCaDybQF
         3z1k+WNKu9BmSlGsFi8m/ZmddCLP5Lq8egu+ickejlVU4cAoMIZspwYrexVjOv1IsFVZ
         RZtIc7C5cJ5IdV/FdsEoaVSDFGiWhKXCzyDcRKdHzkpb4Ka0HJvYosPvn0XwweL/2TLO
         0DjA==
X-Forwarded-Encrypted: i=1; AL+hErHcPwg9dw6hXK3hGf+AoSlvJXQqHt8RGOGlQM0PDetHeXs2r8j3womn97y0UsfGl3XUjx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OOp856n/lou0cXgKAvEvob7gWWFnbmboIab7o/uO9dbArngVK
	qW8oy6B56P6FwcM7+YQU01tPWyHVkHRlt7GegYbNhz1j5ADcAsGlPtaejaSpE4U1oIOqxU1J+Sh
	jluZikAUgwH0D8RmO8qHwvgktXv2j60g=
X-Gm-Gg: AZFdTZcmOYwYFgW8HCKzn2YVbEWMSFGOZiD1q6mWJTC3l82lkIxIMb4TA/hWTecOXgJ
	f6J4DcOsMroM4sIwD5k3/n4LNTKCoB5BKbt0O8iGy37Sdo4AJVzVTkMpjAOJBLdAxTgRVS9nuxI
	TswZMdubRCtqIPcUGI7utJOQw6uh0sN+dCM+3v+ns076BOHWrkpGcu6LY4jHXjpRcj4Y3PQdXdr
	iquVBaBCQqTJHjmXVQq1geaeJqrfOnCPukVbWM94ugy0UX0OVEvuopeNUHNHLQQjWiqoybh82Yb
	uEXN1RyAmoD0p+SdEMD7OhLusbD7PX1Hr45sGNHm1drG6yK98XzHutCy6OLNozMvOP7IBNzsJlm
	AFFYJXL/BHeFXTxWC9ZsruFWM364SBQ1TedVNGg==
X-Received: by 2002:a05:690c:a1c1:b0:8b2:e0c3:1f4d with SMTP id
 00721157ae682-8b735a97433mr24571367b3.37.1796908201585; Thu, 10 Dec 2026
 05:10:01 -0800 (PST)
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
 <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com>
 <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
 <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
 <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com> <axp3GQQnzpJ4FOcK@krava>
In-Reply-To: <axp3GQQnzpJ4FOcK@krava>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 14:09:48 +0100
X-Gm-Features: Aa3M54pm43St8oW-P50pUjfcN0ka436b-6pEwhoQ8tR290jGVnofgbkmt4TcUl0
Message-ID: <CAGn_ityMVyePDcazRaFctjCtA-X2pWwqOhq1AVk4KGu_UuVnKA@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Jiri Olsa <olsajiri@gmail.com>
Cc: Andrii Nakryiko <andrii.nakryiko@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.com> wro=
te:
>
> On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > <andrii.nakryiko@gmail.com> wrote:
> > > >
> > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > <a.s.protopopov@gmail.com> wrote:
> > > > >
> > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > >
> > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > >
> > > > > > > A program can be loaded with the BTF of a module and the ID o=
f a
> > > > > > > vmlinux function. It then attaches to the function of the sam=
e name
> > > > > > > in the module, but with the prototype of the vmlinux one. Whe=
n the
> > > > > > > two prototypes differ the program reads the arguments as wron=
g
> > > > > > > types. And if the module function takes more arguments the
> > > > > > > trampoline doesn't save them, so the BPF programs can clobber=
 them.
> > > > > > > libbpf passes such an ID for "mod:func" when vmlinux has a fu=
nction
> > > > > > > of that name.
> > > > > >
> > > > > > I'm sorry if I'm being slow, but I'm trying to understand why w=
e do
> > > > > > this workaround in the kernel if it should be userspace specify=
ing
> > > > > > correct target type? I get the situations with dedup reusing FU=
NC type
> > > > > > from vmlinux BTF, if their protos really match. In that case we=
 should
> > > > > > get module BTF FD + vmlinux type ID, it's still correct, right?
> > > > >
> > > > > Right. That case doesn't change. The module has no FUNC of that n=
ame,
> > > > > so the vmlinux ID stays.
> > > > >
> > > > > > And if user erroneously specified module BTF FD + vmlinux BTF I=
D
> > > > > > *while* module's FUNC is unique and actually is in module BTF i=
tself,
> > > > > > isn't that an error? Why are we trying to fix it up for user?
> > > > >
> > > > > It is an error, and v1 and v2 refused it. But libbpf itself makes=
 this
> > > > > pair for "mod:func" since 8f8a024272f3, because its lookup search=
es
> > > > > the types of vmlinux first. So every binary with a libbpf from th=
e
> > > > > last years passes the vmlinux ID when vmlinux has a function of t=
hat
> > > > > name.
> > > >
> > > > We pretty much always had an assumption that updating libbpf to the
> > > > latest non-buggy version is what people will/should do, so whatever
> > > > libbpf bugs there are we'd just fix them in libbpf and not try to w=
ork
> > > > around in the kernel. I still think it's a sensible approach.
> > >
> > > Yes, but any loader (not only libbpf) can pass a vmlinux ID with the
> > > BTF of a module, and then the kernel attaches a program with a
> > > prototype which doesn't match the function. So the kernel has to
> > > refuse the pair or fix it in any case.
> >
> > yeah, I'm in the refuse camp, if that wasn't clear...
>
> so only users that attach with "mod:func" to a module function which
> has a vmlinux function of the same name would break, right? and only
> when the module has its own FUNC for it, the deduped ones keep working..
> are there many of those?
>
> maybe we could ease it up and check the prototype of the vmlinux func
> ID against the module one first, instead of just refusing it, so:
>
>   - accept if the module has no FUNC of its own of that name
>   - accept if the module has its own FUNC and its prototype is the
>     same as the vmlinux one apart from parameter names.. either ID
>     then gives the same verifier types and the same trampoline
>   - refuse otherwise
>
>
> fwiw it seems like refusing wouldn't break cilium/ebpf because it
> never passes a vmlinux id together with module BTF
>
> iiuc it looks the function up in vmlinux BTF first and if it's there,
> it loads the program against vmlinux, with no module BTF fd.. modules
> are searched only when vmlinux has no function of that name, and then
> it passes the module BTF fd with the module's own ID
>
> the downside is it can't attach to a module function that has the same
> name as a vmlinux one, but that's a separate problem

Is this safe to assume that everyone is agree that pahole/libbpf needs
to be patched to not dedup module functions against vmlinux? Then the
decision becomes "(foo, foo_id) can be attached iff they belong to the
same object". If yes, then I can first do this, wait until it settles,
then respin this series with more restrictions and without
transformation.

> jirka
