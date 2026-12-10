Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863653;
	b=qIacXZ1XnkdlV7s476zBcIPrmzr48iClM1Sv8nr7B/j6a3OivtaEcFFNy5bPAA2up61G
	 vwZFfSY6mYfsvWWMNxUVsbGu2S3oMBAA9tTHs8gBQ9DzFn7qUVHw+5wGLmWxATvCk+69i
	 TT8jhjJyrYUxXoTs9I/rOda86A8CVm7EEdTLFcn6CWo6yPbV28ycWgGee1DdkWaVtNXSA
	 eWWY7CMMgcbc3brXhs9IWNrIr2yN3O87FFxYiuGY2NG8lrtHazqMK+P4EtpqCW71wCbjn
	 7z8/A8+zkBwKY9re5rYdfoa2gXo1USx6Y/GKshts0Y0hfu/6OTFZmMh1Rv/l6DJyiYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=n1mP9mN+DKlJwMLoz7PqUDaQgWzXKbLS8ybBZnYna7I=;
	b=QSkpbQkwfbqBRB7qnrkQ+E4vejYWzx+aB/ew8zEZC/AKMt1UrI++DO4E+pOLDDOMKO/c
	 VtbEs55042+jYf5GgJMmLvK2rED8T70eVtUp/bEZeaWKQ6m/XyeP7vDSlMzYdF3Q8AMs+
	 2eSw9S33pbOvSAwFp/6B6D1GMdfGeB5yfo/9V3yqerh9T85BspXqs385LBklnkNCGSk84
	 HSrcpJMXOtqZHIhsSxIifCvfZU2aTaUXQ5sTiPDlQpsfC0K4cBQyS3qTNtqxf8m95N5F5
	 X5bNQjUUvfMA+YVFGiJTyXc5AcuFESl6P4vG8OwKiSDua20MRLdzz9owRJnHAoCGHSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErcHLZQB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8AF606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErcHLZQB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso1242895e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 16:47:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796863651; cv=none;
        d=google.com; s=arc-20260327;
        b=Os3yASgwc93P3I6lsg93/LO30kZ0fe1rNm3MEIKngE8l8+0gEDF4AB5mKb4rdYAIwZ
         /I680gxGQf8jib+Hk0iEc2AsZ9yyzrH0W3+603/9fMPpt4O850d5adZ5uzX2njuTYM/h
         YaQHucwxCrny+KRdDkycNY56fru0pMoy+N9AdwKNwNJdFijl60YTMbizd7LVJwx3zdIL
         5WLI/1WcNsjj4832zcXJlmfTUUWh7SGN5n36kM/7gie+4JsAloBdBHKQnrH1sCIjzRFy
         aTIUfPwZlBRy90MWnAyGJSYG//XEAVtK/q+qkGH9Fy4jQj4Zg+tpI+o4Qu8nR7Ph1hTT
         ngjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n1mP9mN+DKlJwMLoz7PqUDaQgWzXKbLS8ybBZnYna7I=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=I9Ms5nmPD5xlK1orpsvfN5hVyW2uqFcLESdzIRXWqSQD9NDU7q4XLwEr+3rvaKItIC
         0MBsClm08SgLp7tEwhO2FYvyqIOksQnA1wEuOD27MHMt7q136W7u7HmZyPopC0+K/g3g
         ebR6ds3TwxMnuKOsdykXYhIJF+dFI2JVFCb++I/VZHoUTBo2T6BY3mBdDYSMu/UudEdD
         QQipnVFTgs4DlYmKn52kfU0vHOpXPZvDhWSFkbor+DBfKZc9VEXNyKYnUY9dlrwf1YzW
         fEczGi0j0Br9YB/J0bwKl+r+IzK5NumjNPi+Ey2ALFOyMtyAbxh/EV618dbkrfLtesny
         oKMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863651; x=1797468451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n1mP9mN+DKlJwMLoz7PqUDaQgWzXKbLS8ybBZnYna7I=;
        b=ErcHLZQBWKMT9BodcLlLxFdt2g6elt3vrvaxqYsrgB7vEAM55vAX1QuCtauhJzFrVF
         dP2hNAjK3w+9dc55XPCsLB5jEWBbzrni1dujeypVQqo+APDp/GSYiKGf3N6qHNtFzZD4
         UgkQgLI3yjMQ/ysMby1ZefF6hr6CH9TbTTA93UtUsBpL3ZZ7rwqRAayYWcI0gKztNpCu
         103Rv7y6PcP30LBRZ+5On/n3AgUCZYgGoTBf8wq35COEkvG78VA0ib+yEI4cpV/cxQ4U
         grX/allBitSr7eaeAB3mZla8E9iD3Yin7fP8q5oB9v3Q9xDHvrz9SaCjLhWY61tJjcHC
         CU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863651; x=1797468451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1mP9mN+DKlJwMLoz7PqUDaQgWzXKbLS8ybBZnYna7I=;
        b=oPt4Hzjcyv4HiSkLemqiz+am+0oXVT9wMEdphPlJ7FTLnSWQMZ09QkS5s7NRQxfaWT
         BgzAb+ctWwO0JOs0+hJdI8pMwlIjIlUE84zWaA/NRq3A7ipbzUDRt2EmIIEqT42+rymo
         uQfJ4SRpaLORr6RhIR7Ws94olVY+hOVhNjXnKQ6L/6PqZSn25N6ov/kGF8vDvJpj1wf5
         M9FA4qusFVOi6C3aI8KjhVzSXLpPaJT/NWTRd4+XgC7ldej1H/+XhYABw2WkeZSfb8QF
         AEcz9Z7dHlXI1Xc/27LXpIO8Zo32TV6hysm2s69UDvnBUotdmHvM9f+S3qpKj+UT2slt
         9gxg==
X-Gm-Message-State: APuU4Z8yYrNXfl9HNy9ZAgFfFY74QWoyfspRRV98oMOtWoPiGIi6cx5b
	mpqxcY0Jjje0IjyO+5zsUvzLjBMhK6SiurTj5HzpZNcDeBMQ0m3AW8zxh+NwpKWgmMxRrfvtOGv
	MDSmpTEKk1Uy0phl4nqwkk8FBVc/aOOg=
X-Gm-Gg: AZFdTZdAbFJfZkjWT0WCjBUU8R+wJymyntNV4k4cNxTXWkKniZS96I/puHM1284JD48
	F0GxNffZX7ZEmA8PSgZYhDVa55dJiDRn+jvNykgXRdoQLpXuyVDFucEPOYivJHjJ8CsFj9J7pFs
	H5maJnnZhrqtzkL7btBblOdSW6Gw5cch9SOs0yWVAxvKM9EDcsIR5/edCEVO5PCf4sZM+1Q71hO
	NfJ3BHm9aadM2ewsuLPi/UxBYIWFwThRo6D1L8ImzlCwwB5IpLM3zX0hQUdWlRD9+gQDbtAtSvD
	bIx2gKS1EHWomLkTvI/s3gYs3zLlP0p0UyXGwtckEddIY+f7coVpIViAMikjJui1Q8TSz0csBl/
	x99ujLNsAvIH/0O6aYgmeftf93oPQuIais451/n0e0mO9MZHGJHL57VnDZyjfoahJ3u0OLcROOZ
	bjRTKR7KkoHuqTN7KQEzE=
X-Received: by 2002:a05:600c:8107:b0:4bc:1bc5:6d79 with SMTP id
 5b1f17b1804b1-4bc1bc57149mr6114325e9.18.1796863651505; Wed, 09 Dec 2026
 16:47:31 -0800 (PST)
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
 <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com> <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
In-Reply-To: <CAGn_itwA2Z3uVMB3Trq_64mJeuxZ0sHdKUkegLmiAmdPh5X1nw@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:47:20 -0800
X-Gm-Features: Aa3M54qz9a5BuQgV6IdT6SW_Y-0vLVpUK_j4So9lPpqYIQLWaR4IFFyvsJI3MDQ
Message-ID: <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> <andrii.nakryiko@gmail.com> wrote:
> >
> > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > <andrii.nakryiko@gmail.com> wrote:
> > > >
> > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > <a.s.protopopov@gmail.com> wrote:
> > > > >
> > > > > A program can be loaded with the BTF of a module and the ID of a
> > > > > vmlinux function. It then attaches to the function of the same na=
me
> > > > > in the module, but with the prototype of the vmlinux one. When th=
e
> > > > > two prototypes differ the program reads the arguments as wrong
> > > > > types. And if the module function takes more arguments the
> > > > > trampoline doesn't save them, so the BPF programs can clobber the=
m.
> > > > > libbpf passes such an ID for "mod:func" when vmlinux has a functi=
on
> > > > > of that name.
> > > >
> > > > I'm sorry if I'm being slow, but I'm trying to understand why we do
> > > > this workaround in the kernel if it should be userspace specifying
> > > > correct target type? I get the situations with dedup reusing FUNC t=
ype
> > > > from vmlinux BTF, if their protos really match. In that case we sho=
uld
> > > > get module BTF FD + vmlinux type ID, it's still correct, right?
> > >
> > > Right. That case doesn't change. The module has no FUNC of that name,
> > > so the vmlinux ID stays.
> > >
> > > > And if user erroneously specified module BTF FD + vmlinux BTF ID
> > > > *while* module's FUNC is unique and actually is in module BTF itsel=
f,
> > > > isn't that an error? Why are we trying to fix it up for user?
> > >
> > > It is an error, and v1 and v2 refused it. But libbpf itself makes thi=
s
> > > pair for "mod:func" since 8f8a024272f3, because its lookup searches
> > > the types of vmlinux first. So every binary with a libbpf from the
> > > last years passes the vmlinux ID when vmlinux has a function of that
> > > name.
> >
> > We pretty much always had an assumption that updating libbpf to the
> > latest non-buggy version is what people will/should do, so whatever
> > libbpf bugs there are we'd just fix them in libbpf and not try to work
> > around in the kernel. I still think it's a sensible approach.
>
> Yes, but any loader (not only libbpf) can pass a vmlinux ID with the
> BTF of a module, and then the kernel attaches a program with a
> prototype which doesn't match the function. So the kernel has to
> refuse the pair or fix it in any case.

yeah, I'm in the refuse camp, if that wasn't clear...

>
> >
> >
> > >
> > > As Alexei pointed out in v2, refusing breaks programs which work
> > > today. For example, a module FUNC which differs only in parameter
> > > names, or one which takes fewer arguments when the program doesn't
> > > read the extra one. Those would get -EINVAL until they are rebuilt
> > > with a new libbpf.
> > >
> > > At the same time the kernel can't just take the ID as it is. It looks
> > > up the address by name in the module and takes the prototype from the
> > > ID. If they don't match, the program reads arguments as wrong types,
> > > and if the module function takes more arguments the trampoline doesn'=
t
> > > save them. So the kernel either refuses the pair or fixes it. Fixing
> > > it is one lookup in the module BTF, and old loaders then get the righ=
t
> > > prototype.
> >
> > what if there are two FUNCs with the same name in the module, which
> > one kernel picks as the "right one"? right now that's user
> > space/libbpf concern (which is also not great, because if we have two
> > FUNCs with the same name we don't really know right now which one
> > should be used). But with your "fix" we now have this problem in
> > kernel as well. I'm just not sure we want to get into that.
>
> But this is the same now, no? A random function is chosen.

um... not exactly the same, because previously libbpf had a bug and
randomly picked some function. This behavior can be
fixed/tuned/extended. But now you are making the kernel randomly pick
some random FUNC. That's a different UAPI surface, we now have more
random decisions made.

>
> >
> > >
> > > (Patch 3 makes libbpf pass the module's own ID, so new loaders don't
> > > depend on the remap.)
> > >
> > > > I must be missing something, sorry, but please elaborate.
> > > >
> > > > >
> > > > > Take the FUNC of the module instead when the module has one of th=
at
> > > > > name. Otherwise the dedup of BTF merged the module function into =
the
> > > > > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > > > > Loaders which pass the vmlinux ID keep working and get the protot=
ype
> > > > > of the module function.
> > > > >
> > > > > Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/ls=
m to modules")
> > > > > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > > ---
> > > > >  include/linux/btf.h  |  1 +
> > > > >  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--=
------
> > > > >  kernel/bpf/syscall.c |  1 +
> > > > >  3 files changed, 40 insertions(+), 8 deletions(-)
> > > >
> > > > [...]
