Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797271482;
	b=gqWr9WXsu291IzpLfuf2KIoiFSXAS3Z5/CqLNS8UVOaYlIFLydQDDMJ6LNyVLbCzk4tm
	 6QrN6up8/EJfi+3k6LvSKSjZgvrq8MW+XKX3BradQriAjSigHGbcowS10c8xHwkNAOUe8
	 KKLYjvri3EZoleEVubzNXaNNyh2fGBR/TsVgMCe5lanp5yx9cEFOyfwiNSsPARpyJzznS
	 41b4qodsiQWhZf8JFnVBH8ujO9DoFxefWsAp/OHrLD27vCs5CJY8lPY8oyfdG/oql6vjB
	 zNcUsMQf8zXn5zFH+uzlXonc0BYGwwQfSeyk4ZbVO3ofO4zOHWpsDLfF4jQBsq8boxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QHWBF+XpGYdKAuvQxrKHygkgNTHqsiwf+y0hY6l2+R8=;
	b=tFGYwAIBFeXSWyuOZ4AqOHgUxtCnQtLmAA6Vwz+9b9Fnz8bhOW3CVhkPieeQFhkQgDG6
	 RHgBEMqrr5oE+tMTv0lc1DobhBwpaMcK/nWYM6i2dFSN4GjnYvLAqld7BXyhLsvXE2D4B
	 4IIUtUg4lW+xGed5S9w9p4MpJ+nzlzv5LSh7sFau+AY97GsSajaZO5++7m1Ng6xyYR3V4
	 xBUzU5UCXsI9NVyAQ7Z3ePEoyoyeNRtlIBrlvk3Z5jQP/0jlUzgdY8jSSEN796g76J+8w
	 rMAVZS6cMQ6dLL8N5kd89aHLwT0lVkRqYN4edsArMMdSYmdDpDrfob+znaT0Eg65hgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuBZaR50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5F9606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuBZaR50
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b595601695so33975867b3.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:04:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797271481; cv=none;
        d=google.com; s=arc-20260327;
        b=K+p6L01UxYmJVGCnYxZ/xyftsWWBsw/GUN9LgIshqch3SweLAH6qWCc79Ag20PAFDK
         HgZGHBPb69FpF4YZCS4jSyhQ1SjdzDMwNGN2mjfnf3fUcU/ZD8AdfGcmhM8Vfu+YWoVx
         e0i5BiG5wOdRp0GbK+PuqWI2KfEsc5Pyg6hXBmsXVBAwu8acazX0Z2xTI1c4rPLaM6pg
         XkmHBtGAGuKaCKaZF9mP5zboW5JDXZbF1gC4Qm79fnAXZqZWstQmCIZ1EE7pyzFBK4+N
         EIRxAVp/PCIyWCsPdypm4MRrZVrFou5B1AK2q7vOsGNYJ598As2LBNFFXVFSNAGBWLY2
         tkWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QHWBF+XpGYdKAuvQxrKHygkgNTHqsiwf+y0hY6l2+R8=;
        fh=BsKRZ7lIyzxG1B21xc29MTszQI9CObcnhgb2IXWD8Lc=;
        b=bEgXfuUaS9/AqjbFBhA3EF31HUUpkc5yURI7epwxqWOtOQYI2qb4lneGUsTv8A+U1O
         iYAWOA3ECil/bcbUgCrhzy1tSB2Mh989DJtGfbk+wgCYy/Ke/TQdjiTVmEeve3m3LKp5
         2TWyX//UHnGyGUOo49rzebrwb+e7McZZEZFkXBR37HR63zusatyonoTypuWht+sVMHXT
         B3uM+LLR/VBC8Ws8ZBSxTW3zdQdOK9SvQj+q09oUDpebn0SzqnhEpDs1mkLXTkgAT7lR
         RQazjW5+0r2MYpRMQd1Ng0r6Tp3aT4PjAPvQzdnduouZr1JsUm7OeEoO3rA+gMJ0jmpb
         GJKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797271481; x=1797876281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QHWBF+XpGYdKAuvQxrKHygkgNTHqsiwf+y0hY6l2+R8=;
        b=PuBZaR50OPQZf135z1hWljBsjxvSSDFmA96PivkYO2ojz8qFlM+Rmaq24yhIowwbIP
         nvVxukNCK0DXFtAOoS9PX7GN6rgItYsto1JleMhIqJg4zQQSlI9IqrrJ82W33e1DECPz
         3aO+TeQ9Z3HXGWeQGGZ3D7lvWaeD3PolvG+Xh0AHXKpnUp9C4DRF+lmUc+IIQ16y31JB
         FT/OK1qHYhDtiWyeE840QAYWTK++uG8cfrxh0lq+GnCfuP46XKRSmWPe7nz9UcOnsv2M
         EJZtdN5fpkYv7plkQdR3a8vrjSamqMIBwrzvJlTonYA+zRyA/DY9ENBbMIhRm61zsU6q
         /dMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271481; x=1797876281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHWBF+XpGYdKAuvQxrKHygkgNTHqsiwf+y0hY6l2+R8=;
        b=AkP2/hZjf/DuJ8hrmfUBGmZnbzHZy527P1EZ5vU6ibpjYw32JYZwujh8X3x4LnWEnl
         8zzi0nNjmw+h0Kk2nT4n7iODPFS9r2T3nte/gmkKeKjaBN7au6HE4hfGtgSEpq6BUHks
         0ogX1+Ks9lHNYqzHvMHFHEhaC4o95Uc+lJY2Z2pSfAde04EpR/sIe2XC152dcn895QJ9
         Hr0k/9ZhoSczc26Dy4EPuYNuuWQugW/dF6yvOGd/jcpcCqvhhDnCq+xBlBElYHqi0NjT
         durGkL3X2B85o8Eu+/D7dz555KnSqsRSLdZqUUhF6uL1/81sZtUWvuONIKTfBJTmMeTv
         2+9Q==
X-Forwarded-Encrypted: i=1; AL+hErHiNLygYyixNmq5Df0zqfi8P71aCGuXw2qVEdzXbgcF8v2rhMtETz0Qq6CRXVfEDPt7Y/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8MyvjxpVF5BgqAEABgmvWwyG5kGR2QZyamKuLyJ5gOZ/+VE9p
	T0tjPKl+O8V0AHLF1WvwQqcGN1EBdLD+BJo4Vy+KG/XcCNiVFx8r4ZOJ4pc+MHV+9FLYHo+r4zF
	FR5r6ZNnScBMYomvuNvaTZ0r8KOPC/5Q=
X-Gm-Gg: AZFdTZe1tibiF0ePTEdRb/XJcMdH+A9RL9TMziP/vwxTuVxFhqjCy8jg30QeCbRTPXn
	v7MNRfRrZ+/010VcyGE8dHeJ0qwiIh6prs0Mdji5rULmWWcWpn/sWoOvrSI6CSySW9QndBII3iZ
	7CthW0vlUrifoLsa/sbMJVrHFRbLjipTktC5KEqA3KPnOV4TqL9DQ4G9x26PjT4j3CtCOBIf6Iz
	jZNoCM708IJ3fGhbJy+hN8zGDnpvwLJQeSx3G/VafGHrmCLW40YxJvnE4o2gvtxjjLRjrtCiTKH
	Hrp0Y//mIJ/y3iSYDrBty3i42DsP5UthdkEfwbRi1XkVMC0cacqL/Zowi5899x0d5sKJGg4Vy/M
	sPqMU3sGob+skfeb7WHUXV2CauWhJYCn0SXaI1PYY9PqDBuicEuJLvWHk/KY=
X-Received: by 2002:a05:690c:a20e:10b0:8b0:b1dd:c096 with SMTP id
 00721157ae682-8b77761b3f3mr15172967b3.45.1797271481072; Mon, 14 Dec 2026
 10:04:41 -0800 (PST)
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
 <CAEf4Bzae_Gu2FdJ0c9ExPN_Ef-D3Vp7aeaGJd_KPeQ06SrGtXA@mail.gmail.com>
 <axp3GQQnzpJ4FOcK@krava> <CAGn_ityMVyePDcazRaFctjCtA-X2pWwqOhq1AVk4KGu_UuVnKA@mail.gmail.com>
 <CAEf4BzbsqhL2Mz5v+hWuyZpQCPSd03+hARfPH+F8BxoN9qtpYQ@mail.gmail.com> <CAGn_itxUzjnja5WwrJRNs_-G2DqeENcvm0Vu=FU2yC9GzJuruA@mail.gmail.com>
In-Reply-To: <CAGn_itxUzjnja5WwrJRNs_-G2DqeENcvm0Vu=FU2yC9GzJuruA@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 14 Dec 2026 19:04:29 +0100
X-Gm-Features: Aa3M54r_9Mvk9OArd4MiKZTPavO2HZRKY-gOfcitDnoNvq696x98XM_5isoGCJg
Message-ID: <CAGn_ity5LgzvbDz3bNB0OJoF7Wn-HKpxvUjSdcVqHSDMKGyqOA@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Jiri Olsa <olsajiri@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:26=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 7:27=E2=80=AFPM Andrii Nakryiko
> <andrii.nakryiko@gmail.com> wrote:
> >
> > On Thu, Dec 10, 2026 at 5:10=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.co=
m> wrote:
> > > >
> > > > On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> > > > > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > >
> > > > > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > >
> > > > > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > >
> > > > > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > > >
> > > > > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > > >
> > > > > > > > > > A program can be loaded with the BTF of a module and th=
e ID of a
> > > > > > > > > > vmlinux function. It then attaches to the function of t=
he same name
> > > > > > > > > > in the module, but with the prototype of the vmlinux on=
e. When the
> > > > > > > > > > two prototypes differ the program reads the arguments a=
s wrong
> > > > > > > > > > types. And if the module function takes more arguments =
the
> > > > > > > > > > trampoline doesn't save them, so the BPF programs can c=
lobber them.
> > > > > > > > > > libbpf passes such an ID for "mod:func" when vmlinux ha=
s a function
> > > > > > > > > > of that name.
> > > > > > > > >
> > > > > > > > > I'm sorry if I'm being slow, but I'm trying to understand=
 why we do
> > > > > > > > > this workaround in the kernel if it should be userspace s=
pecifying
> > > > > > > > > correct target type? I get the situations with dedup reus=
ing FUNC type
> > > > > > > > > from vmlinux BTF, if their protos really match. In that c=
ase we should
> > > > > > > > > get module BTF FD + vmlinux type ID, it's still correct, =
right?
> > > > > > > >
> > > > > > > > Right. That case doesn't change. The module has no FUNC of =
that name,
> > > > > > > > so the vmlinux ID stays.
> > > > > > > >
> > > > > > > > > And if user erroneously specified module BTF FD + vmlinux=
 BTF ID
> > > > > > > > > *while* module's FUNC is unique and actually is in module=
 BTF itself,
> > > > > > > > > isn't that an error? Why are we trying to fix it up for u=
ser?
> > > > > > > >
> > > > > > > > It is an error, and v1 and v2 refused it. But libbpf itself=
 makes this
> > > > > > > > pair for "mod:func" since 8f8a024272f3, because its lookup =
searches
> > > > > > > > the types of vmlinux first. So every binary with a libbpf f=
rom the
> > > > > > > > last years passes the vmlinux ID when vmlinux has a functio=
n of that
> > > > > > > > name.
> > > > > > >
> > > > > > > We pretty much always had an assumption that updating libbpf =
to the
> > > > > > > latest non-buggy version is what people will/should do, so wh=
atever
> > > > > > > libbpf bugs there are we'd just fix them in libbpf and not tr=
y to work
> > > > > > > around in the kernel. I still think it's a sensible approach.
> > > > > >
> > > > > > Yes, but any loader (not only libbpf) can pass a vmlinux ID wit=
h the
> > > > > > BTF of a module, and then the kernel attaches a program with a
> > > > > > prototype which doesn't match the function. So the kernel has t=
o
> > > > > > refuse the pair or fix it in any case.
> > > > >
> > > > > yeah, I'm in the refuse camp, if that wasn't clear...
> > > >
> > > > so only users that attach with "mod:func" to a module function whic=
h
> > > > has a vmlinux function of the same name would break, right? and onl=
y
> > > > when the module has its own FUNC for it, the deduped ones keep work=
ing..
> > > > are there many of those?
> > > >
> > > > maybe we could ease it up and check the prototype of the vmlinux fu=
nc
> > > > ID against the module one first, instead of just refusing it, so:
> > > >
> > > >   - accept if the module has no FUNC of its own of that name
> > > >   - accept if the module has its own FUNC and its prototype is the
> > > >     same as the vmlinux one apart from parameter names.. either ID
> > > >     then gives the same verifier types and the same trampoline
> > > >   - refuse otherwise
> > > >
> > > >
> > > > fwiw it seems like refusing wouldn't break cilium/ebpf because it
> > > > never passes a vmlinux id together with module BTF
> > > >
> > > > iiuc it looks the function up in vmlinux BTF first and if it's ther=
e,
> > > > it loads the program against vmlinux, with no module BTF fd.. modul=
es
> > > > are searched only when vmlinux has no function of that name, and th=
en
> > > > it passes the module BTF fd with the module's own ID
> > > >
> > > > the downside is it can't attach to a module function that has the s=
ame
> > > > name as a vmlinux one, but that's a separate problem
> > >
> > > Is this safe to assume that everyone is agree that pahole/libbpf need=
s
> > > to be patched to not dedup module functions against vmlinux? Then the
> > > decision becomes "(foo, foo_id) can be attached iff they belong to th=
e
> > > same object". If yes, then I can first do this, wait until it settles=
,
> > > then respin this series with more restrictions and without
> > > transformation.
> >
> > It would be good to quickly prototype this and see what does it take
> > in terms of API changes throughout libbpf (dedup API) and pahole, and
> > how many modules and functions are we talking about. I presume not
> > that much, but having some data points to go off of would be a better
> > conversation starter...
>
> I will do this next week. I haven't actually looked at how many
> functions are deduplicated... What I recall is that for my build there
> were 6 or 7 functions which had different prototypes with same names
> (and 2 or 3 of them were different only by parameter name).

On arm64 (defconfig + selftests configs), 4453 of 168871 module
functions (2.6%) in 1721 modules are merged into vmlinux FUNCs.
Namely,

  * 991 modules have at least one, usually a handful (most: btrfs 57,
mlx5_core 56, msm 41, bridge 39)

  * 281 distinct names: ~200 header inlines (_kzalloc_noprof,
clk_prepare_enable, refcount_inc), ~60 unrelated functions which share
a name (name_show, xts_encrypt, rockchip_pcie_probe)

Keeping them in the module costs ~53 KB over all modules.

Good things we get from this (besides proper "namespacing"):

  * Merged module functions become fmod_ret targets, each copy keeps
its own tags.

  * A module's BTF lists all of its functions.

> >
> > >
> > > > jirka
