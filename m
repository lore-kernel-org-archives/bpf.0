Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013634;
	b=I98Y1dgb8WdG+1yOWn+X/CBl9/fygMV1kAWx9assM3W+Vj6ivZyA4yCjpIw6oM4d5+eC
	 +JrzSDm1BVR8p4ZPwRWWxeytpW3LhEJQxWV2rZ4yrnwV0XsKcoY05QWCCesbHIguuCPol
	 9wLR19rHNtBmcqSZQsazvrDeCE82s3zHO8wb57jQLy8wBdWIXJP4nkgmf/gPsSPeFz65I
	 ML9RI91Blv7yKtM5mlB/ga6e2CfAOg0cdoItsU3QE/LN70JSmU9D7yZg6QfRPm3X+sw++
	 uHOnsPXBQ29RlCcKl10bksXG9zJsKOUVvLShpxbU0W+168WS0As/3nuW13Gk5XQFjew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WqJFANYl9QvwNOjkx41IGYlz29qB5lKeAuVxkbvHIQw=;
	b=xo6MSfRkiWcFp98GT+4m6KWQRZpqcdfD8Kf4v1J+SrTAT4tlV089YCBXGO0l+bs/YWSn
	 zV2kmU4rWRtpnnBw2YPFgciI23RiGQOS8sJw98Ork++DpEWgO7s9146rzA26ZUN0SuaKW
	 xzbJ1sA56Ahx36M/XzFMe0Awn/yV2gGIr+mzRGdyo4ATGnVWHUUiRxjXAcmpQfnLwNcu2
	 qFRTw63lGGZNjMJGAln996oamknlionv306L0SAwJYGNSO243TM6ibrwVvtJXiD6+JUSV
	 kWZpcGZGT+0mGAO0/Qv9JvGzXCeuN0j3oLiFLEg1X+h2rduWwmHp3EfMawSn0y8/zuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBwV3Zds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D21606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBwV3Zds
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7017195e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013632; cv=none;
        d=google.com; s=arc-20260327;
        b=ohlEwhIIxfTcVzeQZ+1ZsxfV+nx/Cw87JQqEs5ORISAdAwgvqjnjg2fPq8ritU8dF/
         7npeWl7FKUFMaret4yRUZE6N2vP+cO+My1f4jC+4nuvjVS/HJYKEHB67Ad3aLSEliFTU
         8NeqXt7RPQa6SZmDHQ+cqlwHROLihGIeUPjNFxE09eTxJeMUqENgTMkvIG2Z0VQPV4mK
         Z4zipPtiAk7p5IJOKizNtXEnVFilJGDxNhyKjPXbAbhPO/bzjk90aCPfnory+OAeXysk
         h66ww80d9XyMcDLgZ0ZNYCb1mWrhjH23zuhq49Wl9t9bzeNpsAzGLDNGCSmRfpMXk95T
         ZuwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WqJFANYl9QvwNOjkx41IGYlz29qB5lKeAuVxkbvHIQw=;
        fh=ozF5ln0xZG9MEaYb8ERD+bt4xY6TxqSHBQvWQriRFnA=;
        b=BtsUrcxUkFNdoD3OqEYDmGjR3HJpGX1IfwXyo997goKLpYjXhrt27VNHI5bFbObxRV
         DtnyrnldymxZdDiAvTqGXLJEsoAsDFy0Iq6jpVIoISrtl/ADgBB7HiMXTgqHqN8UmW2F
         8haP8yoZx3M24SmOP5uBE6owxVli4u23E3EKQbhMd0M6CaxqyA8vmhZLRheG8M31egpu
         NAl6C8AFqUx/boDJW9sa2e416SFK/F+v1WDYaaP0lOf2H5sHljt4BPM+e2YP1uoFBG42
         68b7FnSxwjRyaB6mQQZycA50hZpVAgPYmUwteQ3buLHJhYA6G7NCUUGuhkH2lxkEjdI8
         H7nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013632; x=1797618432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WqJFANYl9QvwNOjkx41IGYlz29qB5lKeAuVxkbvHIQw=;
        b=WBwV3ZdshOo9HzYNgjT/WgmN9Sj20HWiGRLjOc+UpJ5yMiWXB6CuFwUPnlMBizW5yS
         uESEkHAgFgYmY83h79ObuATI9d00qvFa5dZCOHWfANVA4oEgZCm2GSCpQxX3pOaIR0h1
         4tz5j6zhvRrH8ZJsyjQw1N3B4O2YblSnSIw7SG1qHrLSgsNQ/7mPPNAE4gby5AQtlSjC
         3R5GgB2QSy1D3CpPkRqDBWNKX7BlECGI9xF3ZJ11Z4l0f9UTVBmMJryGrFw1JS/zd0Zc
         mcmm6QTHncESBk4kxm0+F+NbNAWG6NOZAlFzELCJ7i5l6V0RLi9+pNsbNF6XBgcq1uKz
         14JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013632; x=1797618432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WqJFANYl9QvwNOjkx41IGYlz29qB5lKeAuVxkbvHIQw=;
        b=hs6E3GOQtSINTVrYiWf88cPG84ndig4Ba+8df8LD7X8mrJDTSJs9sLDty8UvyYoGND
         UiJYa3DgKXz2NDCdDLFEaNT4A71qW6R6WqjiQEh2BqL2NErIA7yjiiQlasWmIrnCzJpi
         j6CFbYJ+G+idzB0ikBlHIGeCbNaobo6ncWOHOVJMd7B7pT04Q6dzhiLUrv0P5OWfzVq2
         Qd6q+SPmmpfptRg3vBYqKug51658y9h6inkRBt0SeJ9chGQBy4n725634PoiMVNwWpXD
         zE+e/X+VDqogj5MidjHIMrmhBUsrmHIuA08tT/BOT0HJ0fMACMJjOcuXFDy85K00pWy8
         PRTg==
X-Forwarded-Encrypted: i=1; AL+hErGgw0FQVmC6SispmBmASFTgL8ouRwybLaUw69LzMlcthOiwqTXsiIZpsFu+g4xC42q8TlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QY4Y9CielFi1gskvjAaGii2iQHxfqxzNYMxVIzDBLYmH9K5Xc
	/Wr9/0uTxSy5ODvO837zrjJFLe7NYexi6sc6a/KaCxmBILsYu/yt33owC0wweEon2cW1wWuUPax
	twcwptTH+yBIGg6bJXIi3cMaQjnhD8YY=
X-Gm-Gg: AZFdTZdG04erjgVM0tkZH8IWCiqPo++iWA37xYLJezn8mtxoN0Wb8X2xgmnMvO/R7Uq
	9tYJuNrGeqHkkiuG/Lf6rvNwHyXonL214DIaZFffCJ4Efs8d7XGX0LB9b3xQCcAUk2H3GsZ1gqY
	vQUvxDEH1DMJirXnLz46mBZ1RDKsEZqCTluZ+43IiotonvjXa8YbHIaCESwyAiqOjTZwck8L2ar
	eYD7IBDe1V9cY6PvnCQg7WbzgmsbgStKF3E+gE7N2r+9uoDw4M/UsbXqNEj6TgDjaWse0GHcKdJ
	s/3NIpgJTNfilFyJa1bRYRzt5AHhf9iC/S6m9yyD0zNedVYJ3VUcHv8UisW3cjNroIC/ufH6+eJ
	0hdfhpb6JjYXbjJZ2gLdSaP1kBirtUgcC4RS+8mE1kjF7cFk4hDfjoWf6dlojPLW4gUT6MMWJga
	sWmREyZ6luM+xnibtgUCADTR7/18l89HpwStZQYnI=
X-Received: by 2002:a05:600c:c176:b0:4bc:2f03:544 with SMTP id
 5b1f17b1804b1-4bc2f0308b0mr43864495e9.2.1797013631883; Fri, 11 Dec 2026
 10:27:11 -0800 (PST)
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
In-Reply-To: <CAGn_ityMVyePDcazRaFctjCtA-X2pWwqOhq1AVk4KGu_UuVnKA@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:00 -0800
X-Gm-Features: Aa3M54qYkVh0syyU12nt8tD87zJ4VnrKmiPG2pR7l4Syp4rZs9DkAlfHShUcISQ
Message-ID: <CAEf4BzbsqhL2Mz5v+hWuyZpQCPSd03+hARfPH+F8BxoN9qtpYQ@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Jiri Olsa <olsajiri@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:10=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.com> w=
rote:
> >
> > On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> > > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > > <a.s.protopopov@gmail.com> wrote:
> > > >
> > > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > > <andrii.nakryiko@gmail.com> wrote:
> > > > >
> > > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > >
> > > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > >
> > > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > >
> > > > > > > > A program can be loaded with the BTF of a module and the ID=
 of a
> > > > > > > > vmlinux function. It then attaches to the function of the s=
ame name
> > > > > > > > in the module, but with the prototype of the vmlinux one. W=
hen the
> > > > > > > > two prototypes differ the program reads the arguments as wr=
ong
> > > > > > > > types. And if the module function takes more arguments the
> > > > > > > > trampoline doesn't save them, so the BPF programs can clobb=
er them.
> > > > > > > > libbpf passes such an ID for "mod:func" when vmlinux has a =
function
> > > > > > > > of that name.
> > > > > > >
> > > > > > > I'm sorry if I'm being slow, but I'm trying to understand why=
 we do
> > > > > > > this workaround in the kernel if it should be userspace speci=
fying
> > > > > > > correct target type? I get the situations with dedup reusing =
FUNC type
> > > > > > > from vmlinux BTF, if their protos really match. In that case =
we should
> > > > > > > get module BTF FD + vmlinux type ID, it's still correct, righ=
t?
> > > > > >
> > > > > > Right. That case doesn't change. The module has no FUNC of that=
 name,
> > > > > > so the vmlinux ID stays.
> > > > > >
> > > > > > > And if user erroneously specified module BTF FD + vmlinux BTF=
 ID
> > > > > > > *while* module's FUNC is unique and actually is in module BTF=
 itself,
> > > > > > > isn't that an error? Why are we trying to fix it up for user?
> > > > > >
> > > > > > It is an error, and v1 and v2 refused it. But libbpf itself mak=
es this
> > > > > > pair for "mod:func" since 8f8a024272f3, because its lookup sear=
ches
> > > > > > the types of vmlinux first. So every binary with a libbpf from =
the
> > > > > > last years passes the vmlinux ID when vmlinux has a function of=
 that
> > > > > > name.
> > > > >
> > > > > We pretty much always had an assumption that updating libbpf to t=
he
> > > > > latest non-buggy version is what people will/should do, so whatev=
er
> > > > > libbpf bugs there are we'd just fix them in libbpf and not try to=
 work
> > > > > around in the kernel. I still think it's a sensible approach.
> > > >
> > > > Yes, but any loader (not only libbpf) can pass a vmlinux ID with th=
e
> > > > BTF of a module, and then the kernel attaches a program with a
> > > > prototype which doesn't match the function. So the kernel has to
> > > > refuse the pair or fix it in any case.
> > >
> > > yeah, I'm in the refuse camp, if that wasn't clear...
> >
> > so only users that attach with "mod:func" to a module function which
> > has a vmlinux function of the same name would break, right? and only
> > when the module has its own FUNC for it, the deduped ones keep working.=
.
> > are there many of those?
> >
> > maybe we could ease it up and check the prototype of the vmlinux func
> > ID against the module one first, instead of just refusing it, so:
> >
> >   - accept if the module has no FUNC of its own of that name
> >   - accept if the module has its own FUNC and its prototype is the
> >     same as the vmlinux one apart from parameter names.. either ID
> >     then gives the same verifier types and the same trampoline
> >   - refuse otherwise
> >
> >
> > fwiw it seems like refusing wouldn't break cilium/ebpf because it
> > never passes a vmlinux id together with module BTF
> >
> > iiuc it looks the function up in vmlinux BTF first and if it's there,
> > it loads the program against vmlinux, with no module BTF fd.. modules
> > are searched only when vmlinux has no function of that name, and then
> > it passes the module BTF fd with the module's own ID
> >
> > the downside is it can't attach to a module function that has the same
> > name as a vmlinux one, but that's a separate problem
>
> Is this safe to assume that everyone is agree that pahole/libbpf needs
> to be patched to not dedup module functions against vmlinux? Then the
> decision becomes "(foo, foo_id) can be attached iff they belong to the
> same object". If yes, then I can first do this, wait until it settles,
> then respin this series with more restrictions and without
> transformation.

It would be good to quickly prototype this and see what does it take
in terms of API changes throughout libbpf (dedup API) and pahole, and
how many modules and functions are we talking about. I presume not
that much, but having some data points to go off of would be a better
conversation starter...

>
> > jirka
