Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330130;
	b=b6XNDMJpq70GGou7y3p6Y4mJBr+FqCtORiGvB2yxqetbmVoBtzGYvPZUnMZnbiEqciZX
	 ZCxwqTFXZBbbMnUO9RG7uDmZlUybk/x4uOjjGPKIQ0nNXKAq1I/NeUyOshCBVW9ZzTE2J
	 0zdipAlXKK2BQsVmd81G6NAgyNb1lIaA/Y8Lfo9PXiRWkbkNMQjZgMifk9dx78C8XJAFB
	 m+ae67lUoRc1tdB8ZO8h06YNXS3nx3JeocCbGIjYnziUsR1yDoTRIifpWMQKbSruVuUDu
	 V51bLvEbEvO6o8xnB+GZzFqutTcRUU/WLub1BtwsL9DJLbrsfyG4pZMMmWxSVgn8BPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mekSJ9H8reHvvQ0qxyhiZuSlOtEmBfYUZ1+E7koVcsw=;
	b=QVm71CscUjISFtUPp1yh3blaVdePco1dSNJIgWkTK7hlDFAfyILW52NclAuy9jcyPZND
	 uZ/JNTVY4doP6ShCfxAlZjz41qI3vRaCYbL2CNClekOM31kI/gOLk2E4HgTGIXOh8Safi
	 UZfF/mfGH6+w+LbJoXMKR5oGCkm6XjTxDaFYOyddKo5xkRCuodqBHaGqmSYUTGJV6NcUU
	 pXphPTCwD8pW+NprrwjnINSOUzZv+yxGXqQVwHL3M/ViLczMURPbmpoWG7zrhMBV+8hYt
	 a8BTEOa3MP9HiK7QK9U9p8EaFZYp0fBcUMKe3yaKJ1jjsTu28Q0skdk4+Ra2dK6/smw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5JlvTFx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417D9606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 417D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5JlvTFx
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be9601f31so532065d50.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 02:22:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330129; cv=none;
        d=google.com; s=arc-20260327;
        b=swpl949YO+lanbbnUNL2ZVd+nU5PJDsSDxmbAcskver4nHQyEAEQYSfTG0nKFWH+vM
         Ub5ClvHPR0HpBF5c+9OmEq7e0IroRDCkD3KWD6HtoNDSEpfBKFYCkE07dODSIhmJTf1P
         okm88l1VbZf3UfakKwcLsWHify9DzZMqSAMrdCfClnrY3DxoStJna04BQj2ROhDS23mS
         nbRxeCkUqSwi2GsASWvfyq6kZGZsGXJh9WnPwm7tpbjKv9Z2aHmKF/bonqbRlDrJ3957
         p5XO2dVgY0IWtfvA9A7vRN55cVs6N8YM0HX7MkAzo2Ya6q43gzxGtQTUSypfFVLMGxhW
         zDrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mekSJ9H8reHvvQ0qxyhiZuSlOtEmBfYUZ1+E7koVcsw=;
        fh=bbCtph4ue6LeroicRgDZ9F2aFqueE5AvPnz7UBzdKYo=;
        b=SFyTxN9p8duc8EkLwFnmNG9p5/uuVI4Nnazh9o8G6w2C/l3OETKlnSYobecnATmymK
         WXODL/R9dMeqQ3A3T/YHjNiXQwgSFPYSxrEo3dysVHoaPuVSEftWrZltgw66Qw23K+EH
         kyyByAHSZHWarhET5ASdW8g+rZCzFgl2o/pfCeboxNCxG4xEwQVe8e4CC8i9jAKwS4BB
         fsubZofsy/csUTOdYj/FIf8KixlGK2x+WPYKgJ5nX1/Sh8KhUpVdVudzHYc+PABxTUR/
         7oYWiJTWYvD5yMSfo/PsCT0jJL4qyX8eClElwAoMbHzOhE+eLD2jreVndhnv1IZckLtk
         vaeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330129; x=1797934929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mekSJ9H8reHvvQ0qxyhiZuSlOtEmBfYUZ1+E7koVcsw=;
        b=d5JlvTFxHH4GHyvEAXlQGuATq0DfLu/iNfyFUtmwqkUtSufNNVxKVxkGdXIQ8GpAhc
         w6K17KkM9r0+isOQ4VQVIJmAC8jfl9fX0cTOnbj5qr3MlO5JbjYmWRh8goonPWUq3+wJ
         Tb4knnqwRGorV9V2tN5g20ftRhywDkB+Dn0rMJU2TQsaOi9+g3I+gsMsFsmyAIQfxgee
         gGTLcrr0zoYiTkSEbz7tAdJCwOFWkcuui00lRccElCw8vqIEfTuk91A2iJwjTx9xFatU
         2LlPVisLa22kBZI9IWWKahrc9dEsRQsNjAoM7fasZHZeQicpaYUMprLWz7S6ILo6RSo2
         LZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330129; x=1797934929;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mekSJ9H8reHvvQ0qxyhiZuSlOtEmBfYUZ1+E7koVcsw=;
        b=tqEgS97oeEYz0JgTyarOHdabU1rQ+k/q70mgQQEaG9+cZ+Uu6BS8WvWwfBwoJaZt2j
         wW1Erycpu/odDDbvnfiI5LhIpaSiTLEC1zC19TJDxcqgYkxzjutk2qrID1ha+RVjzyxu
         yGzhb74u89Pw47VOaXwdmcJWTKIJ18T6DJHu6pDcDja1rmhkuZKpw779YlwpEUrgOkDi
         ID6cpuOdFra5AQeazplCWq0UBoYFFwoaiN/pTopF/e64AVEkvQx0ayXgXnIQUOBtVCeW
         CHUwH3YRyhyIpPfts10xGtMS6SClupHMOrdCs7+DKSG5uOSUzejHxu++2eO6ruBJJArl
         ZSdg==
X-Forwarded-Encrypted: i=1; AL+hErFXHb7hAZ8r1btiO8XObrKXuVTS7RJFs7ub4sxh76TJHcO8+fQP+HyRutt5nfL2LuJ1DPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk1CaA4dPdYolh6+7rnLvOh7kboejabeDvCffdhHAYg5jH3gsl
	HgRvX4zB80Ug70919xfJo2ESyWywTUHiksMpyvYc28podOUMAAyftOVPbFP+HNvM4hTalN3XxbM
	shUaAhkzDww0wRCl+3k8t2DLaN7X0s8A=
X-Gm-Gg: AZFdTZfHQd+AbHZq+55D/7pvwVJz4ANaMhfcwDgSP2hOXu/MXKFvSP9VEGJUyMeZFOV
	mXT2+vPfSBZjxMxyAkEr1jP0nncfO0PVKwJ4vwaIBFjJwPoXwstMrtEhtiqbMhNWzGBOb8sZbri
	CCDdcyPvTH776qNnSBVVY654/9jISpIGWVFXoETdO8gHDBXDx56EA2u3K6zla/dMaasK8fkJ9nN
	VeP8NYLXCKfC3+OS0HcVNG/WNXS9CqUzkAv9en4wsy6A6/+wg76q0eBwjWC/pjUgGrSFC8swTa0
	GgbZ3V0WrCiWLw8fRu8/dwn318SdpUpPZxdsju8+lRviTKS/HIE1d/uAygV8/DLz0FfXNE5SQTD
	YFk1vHx86z6LeJMNTtFoW+peIWvfau+NUYbBVbqiuazTFUSQznxMuIbtCxmo=
X-Received: by 2002:a05:690e:168e:b0:67e:dd17:2d3e with SMTP id
 956f58d0204a3-68067e26367mr3205528d50.46.1797330129238; Tue, 15 Dec 2026
 02:22:09 -0800 (PST)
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
 <CAGn_itxUzjnja5WwrJRNs_-G2DqeENcvm0Vu=FU2yC9GzJuruA@mail.gmail.com>
 <CAGn_ity5LgzvbDz3bNB0OJoF7Wn-HKpxvUjSdcVqHSDMKGyqOA@mail.gmail.com> <CAEf4BzbyqCJ5FYrMj+OKbUzbDsTtPHY0uvts5PFT_8xC0oCvgw@mail.gmail.com>
In-Reply-To: <CAEf4BzbyqCJ5FYrMj+OKbUzbDsTtPHY0uvts5PFT_8xC0oCvgw@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 15 Dec 2026 11:21:57 +0100
X-Gm-Features: Aa3M54rvYbN_KgxovrOy2-vBCYxHxUhzHjlmHWaREkUbMWsmCKjYabaMwuzOwsw
Message-ID: <CAGn_itxvx4TW-Ztsb8HwOh32oWFtCCGRVYZ7630-aSym+rXnXA@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 8:50=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Mon, Dec 14, 2026 at 10:04=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 9:26=E2=80=AFPM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > On Fri, Dec 11, 2026 at 7:27=E2=80=AFPM Andrii Nakryiko
> > > <andrii.nakryiko@gmail.com> wrote:
> > > >
> > > > On Thu, Dec 10, 2026 at 5:10=E2=80=AFAM Anton Protopopov
> > > > <a.s.protopopov@gmail.com> wrote:
> > > > >
> > > > > On Thu, Dec 10, 2026 at 10:55=E2=80=AFAM Jiri Olsa <olsajiri@gmai=
l.com> wrote:
> > > > > >
> > > > > > On Wed, Dec 09, 2026 at 04:47:20PM -0800, Andrii Nakryiko wrote=
:
> > > > > > > On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Anton Protopopov
> > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > >
> > > > > > > > On Wed, Dec 9, 2026 at 7:45=E2=80=AFPM Andrii Nakryiko
> > > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > > >
> > > > > > > > > On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
> > > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > > >
> > > > > > > > > > On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> > > > > > > > > > <andrii.nakryiko@gmail.com> wrote:
> > > > > > > > > > >
> > > > > > > > > > > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopop=
ov
> > > > > > > > > > > <a.s.protopopov@gmail.com> wrote:
> > > > > > > > > > > >
> > > > > > > > > > > > A program can be loaded with the BTF of a module an=
d the ID of a
> > > > > > > > > > > > vmlinux function. It then attaches to the function =
of the same name
> > > > > > > > > > > > in the module, but with the prototype of the vmlinu=
x one. When the
> > > > > > > > > > > > two prototypes differ the program reads the argumen=
ts as wrong
> > > > > > > > > > > > types. And if the module function takes more argume=
nts the
> > > > > > > > > > > > trampoline doesn't save them, so the BPF programs c=
an clobber them.
> > > > > > > > > > > > libbpf passes such an ID for "mod:func" when vmlinu=
x has a function
> > > > > > > > > > > > of that name.
> > > > > > > > > > >
> > > > > > > > > > > I'm sorry if I'm being slow, but I'm trying to unders=
tand why we do
> > > > > > > > > > > this workaround in the kernel if it should be userspa=
ce specifying
> > > > > > > > > > > correct target type? I get the situations with dedup =
reusing FUNC type
> > > > > > > > > > > from vmlinux BTF, if their protos really match. In th=
at case we should
> > > > > > > > > > > get module BTF FD + vmlinux type ID, it's still corre=
ct, right?
> > > > > > > > > >
> > > > > > > > > > Right. That case doesn't change. The module has no FUNC=
 of that name,
> > > > > > > > > > so the vmlinux ID stays.
> > > > > > > > > >
> > > > > > > > > > > And if user erroneously specified module BTF FD + vml=
inux BTF ID
> > > > > > > > > > > *while* module's FUNC is unique and actually is in mo=
dule BTF itself,
> > > > > > > > > > > isn't that an error? Why are we trying to fix it up f=
or user?
> > > > > > > > > >
> > > > > > > > > > It is an error, and v1 and v2 refused it. But libbpf it=
self makes this
> > > > > > > > > > pair for "mod:func" since 8f8a024272f3, because its loo=
kup searches
> > > > > > > > > > the types of vmlinux first. So every binary with a libb=
pf from the
> > > > > > > > > > last years passes the vmlinux ID when vmlinux has a fun=
ction of that
> > > > > > > > > > name.
> > > > > > > > >
> > > > > > > > > We pretty much always had an assumption that updating lib=
bpf to the
> > > > > > > > > latest non-buggy version is what people will/should do, s=
o whatever
> > > > > > > > > libbpf bugs there are we'd just fix them in libbpf and no=
t try to work
> > > > > > > > > around in the kernel. I still think it's a sensible appro=
ach.
> > > > > > > >
> > > > > > > > Yes, but any loader (not only libbpf) can pass a vmlinux ID=
 with the
> > > > > > > > BTF of a module, and then the kernel attaches a program wit=
h a
> > > > > > > > prototype which doesn't match the function. So the kernel h=
as to
> > > > > > > > refuse the pair or fix it in any case.
> > > > > > >
> > > > > > > yeah, I'm in the refuse camp, if that wasn't clear...
> > > > > >
> > > > > > so only users that attach with "mod:func" to a module function =
which
> > > > > > has a vmlinux function of the same name would break, right? and=
 only
> > > > > > when the module has its own FUNC for it, the deduped ones keep =
working..
> > > > > > are there many of those?
> > > > > >
> > > > > > maybe we could ease it up and check the prototype of the vmlinu=
x func
> > > > > > ID against the module one first, instead of just refusing it, s=
o:
> > > > > >
> > > > > >   - accept if the module has no FUNC of its own of that name
> > > > > >   - accept if the module has its own FUNC and its prototype is =
the
> > > > > >     same as the vmlinux one apart from parameter names.. either=
 ID
> > > > > >     then gives the same verifier types and the same trampoline
> > > > > >   - refuse otherwise
> > > > > >
> > > > > >
> > > > > > fwiw it seems like refusing wouldn't break cilium/ebpf because =
it
> > > > > > never passes a vmlinux id together with module BTF
> > > > > >
> > > > > > iiuc it looks the function up in vmlinux BTF first and if it's =
there,
> > > > > > it loads the program against vmlinux, with no module BTF fd.. m=
odules
> > > > > > are searched only when vmlinux has no function of that name, an=
d then
> > > > > > it passes the module BTF fd with the module's own ID
> > > > > >
> > > > > > the downside is it can't attach to a module function that has t=
he same
> > > > > > name as a vmlinux one, but that's a separate problem
> > > > >
> > > > > Is this safe to assume that everyone is agree that pahole/libbpf =
needs
> > > > > to be patched to not dedup module functions against vmlinux? Then=
 the
> > > > > decision becomes "(foo, foo_id) can be attached iff they belong t=
o the
> > > > > same object". If yes, then I can first do this, wait until it set=
tles,
> > > > > then respin this series with more restrictions and without
> > > > > transformation.
> > > >
> > > > It would be good to quickly prototype this and see what does it tak=
e
> > > > in terms of API changes throughout libbpf (dedup API) and pahole, a=
nd
> > > > how many modules and functions are we talking about. I presume not
> > > > that much, but having some data points to go off of would be a bett=
er
> > > > conversation starter...
> > >
> > > I will do this next week. I haven't actually looked at how many
> > > functions are deduplicated... What I recall is that for my build ther=
e
> > > were 6 or 7 functions which had different prototypes with same names
> > > (and 2 or 3 of them were different only by parameter name).
> >
> > On arm64 (defconfig + selftests configs), 4453 of 168871 module
> > functions (2.6%) in 1721 modules are merged into vmlinux FUNCs.
> > Namely,
> >
> >   * 991 modules have at least one, usually a handful (most: btrfs 57,
> > mlx5_core 56, msm 41, bridge 39)
> >
> >   * 281 distinct names: ~200 header inlines (_kzalloc_noprof,
> > clk_prepare_enable, refcount_inc), ~60 unrelated functions which share
> > a name (name_show, xts_encrypt, rockchip_pcie_probe)
> >
> > Keeping them in the module costs ~53 KB over all modules.
> >
> > Good things we get from this (besides proper "namespacing"):
> >
> >   * Merged module functions become fmod_ret targets, each copy keeps
> > its own tags.
> >
> >   * A module's BTF lists all of its functions.
>
> ok, cool, 53KB is nothing, right? so what's the right next move, try
> to patch pahole (with possibly some libbpf changes to support this?)
> or do you still want to "fix" kernel first, in which case Jiri's
> proposed behavior seemed to be sane

More or less. This thread is in v3, I've sent v4 some time ago
(https://lore.kernel.org/bpf/20261208093209.291091-1-a.s.protopopov@gmail.c=
om/)
it was marked as 'changes requested' in patchwork by someone, so I can
resend it as v5.

Comparing to what Jiri proposed, v4 never refuses: if the module has
its own FUNC of that name it takes that one, otherwise it keeps the
vmlinux ID. So it accepts all cases Jiri's version accepts, and also
the one Jiri's would refuse (own FUNC with a different prototype),
with the prototype of the module. [On arm64 defconfig that's 80
functions in 36 modules.] It also needs only a lookup by name and no
comparison of prototypes across two BTFs.

For dedup/pahole/resolve_btfids my plan is: add a new "opt-out"
option, so false by default: merge_base_funcs. Once it is added and
released in libbpf, pahole can be bumped to use it. (resolve_btfids
will pick it up automatically, but only will have the effect when
pahole is rebuilt.) Please tell me if this is bad thinking, and you
prefer opt-in (do_not_merge_base_funcs, true by default, then pahole
and resolve_btfids will have corresponding patches to opt-in). (My
current version is here:
https://github.com/aspsk/bpf-next/commit/240c7c4d62cda0a7b89914e2dfbc4ab09d=
3774c9)

> > > >
> > > > >
> > > > > > jirka
