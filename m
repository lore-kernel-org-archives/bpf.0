Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277832;
	b=hfCZCd925Z4Yz23B02nicQ0DhyRm8pNOdKTsfk1nj8/xK+JZitsXhb+/Kiz/o2j6XqQn
	 oLqPalOxyqXat79wLtrpBhuEcCGRfiORrdNhpu32L3HJWPz/9jhvRcJWuOUrasVPJWb7j
	 qr6DUp2hEuQKLrM3ob7rNjhJiVWNJ0Dw0zIqqnFucqsPfHcVIQsxCjPC4+zNQCc+WmfXi
	 V4edoiH1A5AwACaS1j0WuHeDLYt4w7TeIaS8uMcS1AoQ6w9KgsETEA72i8S6aT7WWjX8+
	 a1yaBcDKGt7Lgtj80T8oafMszAuL16sP2/5clH8qZRFm23HzZQV9ACUoku6R3YqSHCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Hn/7mnVrNJS4S1DcQOEfmpnvbqmSgIGwTNQvM9xMSyY=;
	b=s3n+3q9nCMsnFTalDq45gCTa0uVtDTcYU7VTU+4s6R9boa6GQR9RocUbCRKPWRUr51vA
	 KdBscM/5rHdMcgBEWMGYlvX2SjmaKY3gySdjP85uilIxL3HKT9R3N1CL3g6lEeIAo5CY1
	 tCYeTagEuotMI6SUxfdHl9xg3/kSIB6AgVS7pQOXCnU/G2lspMQm8QYZqQQFAl1f1cZIO
	 1U1Sw3x57TOEnVCsotHuhrGQ4zw8S4ttIh1IrUNJ5InsqZgNkI1Hw+RwMwweCznbC+iex
	 +wnr/GmJUoObPvInDQzJddRzHvec0+dUl4U1JJFyrOQs1GThCD1PO0iLzkev/zMIsWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZM50EkW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4E9606A326
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 19:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZM50EkW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso199395e9.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 11:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797277830; cv=none;
        d=google.com; s=arc-20260327;
        b=EHPijh85xj9eK72tlVqCSFsVsd2owfJzu9qhEtJosiD6vsxeRROvkokSfaQuXEL6OQ
         ez6HJgP79voWhg88wsJMyGtu/NJ10YqOeVXg1DnnPXnt85ZfdN1rxqTvj14n5NR9LZlf
         HW/juYXmshcwsWEGGZ+c4gfRxEdnhkBy5QdoLfXq2FztRgPq45VQKq/nvUefsc8d0ix+
         UuZCGPAGnqJOlWOTjrYmqgUDEb0Hh6RacaJ1T2erycBD6vLn70W/GqZOAQrFUa0y65cv
         oPlo8NN8EAfCzvVEbaeuTeLzVvHWrabmimPe5CKp3+AMUkUb4gFab6um/U5oBGb9fo5F
         IT1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hn/7mnVrNJS4S1DcQOEfmpnvbqmSgIGwTNQvM9xMSyY=;
        fh=kC6v4TzIirY9NoNMhTbrBJOIRQErxcVCu2DwdKDG3w8=;
        b=Ubevg+35um+wvhWdhNffrX+n3hzd21aUUrnsBhxB82RpZnO5LtcYu3gRlc/rOexQjw
         XQIgO57LDKRJi7j3UO7+Fmc1seqG6M6GcsydIkhcYhUYpQgP/fa7sxWoC3scUOSQaoVJ
         MiB/hT3miOMCXNCV4almdigAPZwHVqvC/+hlAaUREkdqZBu82HbEUvHpxCSZceI/SMhS
         5tcJ+WZ4AVRIpt1QA22h7QHgr7T44qLhz22YIjyVBUWfQ0fhsKiiUQXiE0dBlii67Jed
         kRUF8N3By0dKZU6gk/6So3dJQjVH34hNXmSTEq4uUuyZBtImKPRcZAQ28mIZ62pxUU3H
         Cg3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277830; x=1797882630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hn/7mnVrNJS4S1DcQOEfmpnvbqmSgIGwTNQvM9xMSyY=;
        b=yZM50EkWbrPC6Oe5Oag7nB+x0uaJMb3s502ucbM9hQqaeOLlFdgH9WzlsdQzk1S/HF
         K+U0bP4Kjm1JohSjy1Lj7+tK2+tzxNg+ZQTT3cUQTzAqT9y5W4g6/Ioq4pKuMlUKonQR
         4MMgHQHPPpYI7gHq7lbzOKGQbuEXrPGl9+q3SGOrt/srMfYvfJ93i03mmD/3agXUPsfD
         AT2MCOPGdZ3Kfnlmdkwg4HpDy0U8NEhlyx/9oJORWUe59ux3CD+vzF+GiKc8hk97skR9
         hX2n6yur3MxHlh8z3C8oImQfKu/9I9e3ymB8PXVQjwuSGV8+N9JkqI1YxVCU5OLZYvLY
         TdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277830; x=1797882630;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hn/7mnVrNJS4S1DcQOEfmpnvbqmSgIGwTNQvM9xMSyY=;
        b=f6Tbd2Z3T+E57Wue0p99ZZ1u9Nwwy2CHucQv/nTHUq8POi1J6IYVDKj9SnUjbMr9d7
         waMz1TqGKHUyTeyToRf82Lj9U8oZcqShwqaEGdPoRA5+2JEp+3PILJYXP/8oXddMILJL
         O14ewyEa0h5ucMQDKK74bozN7glyPTxJaYmruPUqE5gQqFw+8KPSIO2cBa8ayCLkw/S+
         iVDdi/wjAyo7bOviBWTm7Hbm9OUEtoWybsdsmumi/wYlVTqSWl42n4G3BMjc+p24DdfJ
         xRsQxtr6A9QS4Iw42CPh2d8QpcmADk80O4OOE9TTevwX5aZQpEikzbDpLMJdBbDudorv
         VRFg==
X-Forwarded-Encrypted: i=1; AL+hErH2OtBmVesUp/xaiXhfpHRmEhre2BvP5lcuLnTTagXdXXR4meKJs//j3LJLFgFYDUlcfWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z/yqhvlEy7nxRk5xFTRSUfeJcWq56nRqbepiS+mUjXNRWy2yY
	aDZuFmOnWvWk4hxcVLggzsa1i0CQB5Wb50xLWhpSn4tl8L4eIwXFmWfD5ecLNoooDVYTClYFbOQ
	1ghAFhwAaYbUNpJ7rjRA331bZpjFpUkE=
X-Gm-Gg: AZFdTZdI4qFv4tftbvx4trRyEbst3mnXcutULzbqudSWdV5X7uVwdDzICUWTsxAhUTV
	R93zNQ6xwST2szBg4XzUGSLC2SQtPXIzaAEXG3yElNCxf1KUaaVzWxtThjQDdfZL5eW+z8maf/C
	pTvI2qgwOXkwu4vq6WBbCRRSU+MHD59IcITIG1fln/n4NNdoXax2j3pS/ddojQAtiUDGsPRNWTw
	qg/1fZsKI3yERR2E5MfGGm698XUw3vx8+/aDmCug3CmB8F/4dGDAcdqkm57TepnuHT1AtaJnkgU
	sFjoBtxptfrojZ7D4T/kIImaj+9x5rxj1kSj8Cf+zV511wgGXK6fbaRYK25E7xiqYJW/ScYYfD8
	LEkRquIj6IopfQn/mlw8jY3SPPtTKg5Rk9j/hd045SCnGfhVzkOhLbhnMfTAzlItnWD6Z45ENZ/
	g2D7wZ81dCd50scavrQfUZue35ODLANjob9NZ/GQWWXW5Go56cjXklohE=
X-Received: by 2002:a05:600c:348c:b0:4bd:8175:c4ee with SMTP id
 5b1f17b1804b1-4bd8175c644mr79482455e9.8.1797277829836; Mon, 14 Dec 2026
 11:50:29 -0800 (PST)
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
 <CAEf4BzbsqhL2Mz5v+hWuyZpQCPSd03+hARfPH+F8BxoN9qtpYQ@mail.gmail.com>
 <CAGn_itxUzjnja5WwrJRNs_-G2DqeENcvm0Vu=FU2yC9GzJuruA@mail.gmail.com> <CAGn_ity5LgzvbDz3bNB0OJoF7Wn-HKpxvUjSdcVqHSDMKGyqOA@mail.gmail.com>
In-Reply-To: <CAGn_ity5LgzvbDz3bNB0OJoF7Wn-HKpxvUjSdcVqHSDMKGyqOA@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 14 Dec 2026 11:50:17 -0800
X-Gm-Features: Aa3M54ptYPBlYl_npt67lZR97KdUlJgwWvGoh0G7qxin0sSC3CoRxZzyOROzmdo
Message-ID: <CAEf4BzbyqCJ5FYrMj+OKbUzbDsTtPHY0uvts5PFT_8xC0oCvgw@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 10:04=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 9:26=E2=80=AFPM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 7:27=E2=80=AFPM Andrii Nakryiko
> > <andrii.nakryiko@gmail.com> wrote:
> > >
> > > On Thu, Dec 10, 2026 at 5:10=E2=80=AFAM Anton Protopopov
> > > <a.s.protopopov@gmail.com> wrote:
> > > >
> > > > On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.=
com> wrote:
> > > > >
> > > > > On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote:
> > > > > > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > >
> > > > > > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > >
> > > > > > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > >
> > > > > > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > > > >
> > > > > > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > > > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > > > >
> > > > > > > > > > > A program can be loaded with the BTF of a module and =
the ID of a
> > > > > > > > > > > vmlinux function. It then attaches to the function of=
 the same name
> > > > > > > > > > > in the module, but with the prototype of the vmlinux =
one. When the
> > > > > > > > > > > two prototypes differ the program reads the arguments=
 as wrong
> > > > > > > > > > > types. And if the module function takes more argument=
s the
> > > > > > > > > > > trampoline doesn't save them, so the BPF programs can=
 clobber them.
> > > > > > > > > > > libbpf passes such an ID for "mod:func" when vmlinux =
has a function
> > > > > > > > > > > of that name.
> > > > > > > > > >
> > > > > > > > > > I'm sorry if I'm being slow, but I'm trying to understa=
nd why we do
> > > > > > > > > > this workaround in the kernel if it should be userspace=
 specifying
> > > > > > > > > > correct target type? I get the situations with dedup re=
using FUNC type
> > > > > > > > > > from vmlinux BTF, if their protos really match. In that=
 case we should
> > > > > > > > > > get module BTF FD + vmlinux type ID, it's still correct=
, right?
> > > > > > > > >
> > > > > > > > > Right. That case doesn't change. The module has no FUNC o=
f that name,
> > > > > > > > > so the vmlinux ID stays.
> > > > > > > > >
> > > > > > > > > > And if user erroneously specified module BTF FD + vmlin=
ux BTF ID
> > > > > > > > > > *while* module's FUNC is unique and actually is in modu=
le BTF itself,
> > > > > > > > > > isn't that an error? Why are we trying to fix it up for=
 user?
> > > > > > > > >
> > > > > > > > > It is an error, and v1 and v2 refused it. But libbpf itse=
lf makes this
> > > > > > > > > pair for "mod:func" since 8f8a024272f3, because its looku=
p searches
> > > > > > > > > the types of vmlinux first. So every binary with a libbpf=
 from the
> > > > > > > > > last years passes the vmlinux ID when vmlinux has a funct=
ion of that
> > > > > > > > > name.
> > > > > > > >
> > > > > > > > We pretty much always had an assumption that updating libbp=
f to the
> > > > > > > > latest non-buggy version is what people will/should do, so =
whatever
> > > > > > > > libbpf bugs there are we'd just fix them in libbpf and not =
try to work
> > > > > > > > around in the kernel. I still think it's a sensible approac=
h.
> > > > > > >
> > > > > > > Yes, but any loader (not only libbpf) can pass a vmlinux ID w=
ith the
> > > > > > > BTF of a module, and then the kernel attaches a program with =
a
> > > > > > > prototype which doesn't match the function. So the kernel has=
 to
> > > > > > > refuse the pair or fix it in any case.
> > > > > >
> > > > > > yeah, I'm in the refuse camp, if that wasn't clear...
> > > > >
> > > > > so only users that attach with "mod:func" to a module function wh=
ich
> > > > > has a vmlinux function of the same name would break, right? and o=
nly
> > > > > when the module has its own FUNC for it, the deduped ones keep wo=
rking..
> > > > > are there many of those?
> > > > >
> > > > > maybe we could ease it up and check the prototype of the vmlinux =
func
> > > > > ID against the module one first, instead of just refusing it, so:
> > > > >
> > > > >   - accept if the module has no FUNC of its own of that name
> > > > >   - accept if the module has its own FUNC and its prototype is th=
e
> > > > >     same as the vmlinux one apart from parameter names.. either I=
D
> > > > >     then gives the same verifier types and the same trampoline
> > > > >   - refuse otherwise
> > > > >
> > > > >
> > > > > fwiw it seems like refusing wouldn't break cilium/ebpf because it
> > > > > never passes a vmlinux id together with module BTF
> > > > >
> > > > > iiuc it looks the function up in vmlinux BTF first and if it's th=
ere,
> > > > > it loads the program against vmlinux, with no module BTF fd.. mod=
ules
> > > > > are searched only when vmlinux has no function of that name, and =
then
> > > > > it passes the module BTF fd with the module's own ID
> > > > >
> > > > > the downside is it can't attach to a module function that has the=
 same
> > > > > name as a vmlinux one, but that's a separate problem
> > > >
> > > > Is this safe to assume that everyone is agree that pahole/libbpf ne=
eds
> > > > to be patched to not dedup module functions against vmlinux? Then t=
he
> > > > decision becomes "(foo, foo_id) can be attached iff they belong to =
the
> > > > same object". If yes, then I can first do this, wait until it settl=
es,
> > > > then respin this series with more restrictions and without
> > > > transformation.
> > >
> > > It would be good to quickly prototype this and see what does it take
> > > in terms of API changes throughout libbpf (dedup API) and pahole, and
> > > how many modules and functions are we talking about. I presume not
> > > that much, but having some data points to go off of would be a better
> > > conversation starter...
> >
> > I will do this next week. I haven't actually looked at how many
> > functions are deduplicated... What I recall is that for my build there
> > were 6 or 7 functions which had different prototypes with same names
> > (and 2 or 3 of them were different only by parameter name).
>
> On arm64 (defconfig + selftests configs), 4453 of 168871 module
> functions (2.6%) in 1721 modules are merged into vmlinux FUNCs.
> Namely,
>
>   * 991 modules have at least one, usually a handful (most: btrfs 57,
> mlx5_core 56, msm 41, bridge 39)
>
>   * 281 distinct names: ~200 header inlines (_kzalloc_noprof,
> clk_prepare_enable, refcount_inc), ~60 unrelated functions which share
> a name (name_show, xts_encrypt, rockchip_pcie_probe)
>
> Keeping them in the module costs ~53 KB over all modules.
>
> Good things we get from this (besides proper "namespacing"):
>
>   * Merged module functions become fmod_ret targets, each copy keeps
> its own tags.
>
>   * A module's BTF lists all of its functions.

ok, cool, 53KB is nothing, right? so what's the right next move, try
to patch pahole (with possibly some libbpf changes to support this?)
or do you still want to "fix" kernel first, in which case Jiri's
proposed behavior seemed to be sane
>
> > >
> > > >
> > > > > jirka
