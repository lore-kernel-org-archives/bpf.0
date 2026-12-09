Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842042;
	b=FXjxANZ9rxTS4THI8CIWrjzaoBOSULfGi2AlISmi60z21kD9XxMCPNoVOuU0dxTFTNLp
	 KtqGtNvaH/xNo9bmpLibr2GpHh2VtI/fglyoaLKA81rj7LJHr6/7z/6ckhsFiuyeCkdt3
	 M7cXA1S+0MMvoE20iDqUB+gaM0Wuw/wSteXt5YWqNAem2rkBTwXjIEKJXl31ihiRJJG9t
	 LGmJpuYrH7DD5UN4ktVn1H+fJWre/X41k7cmWFakTfTNGgkk1JQqkDm0rFE7gOp/L4m+N
	 SXH0XcTJ7wkmJVuls1YlMHarLthU6n72pOhQdGPE8oVbKtoIuu7aXC7MytOQn3nzpdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYs+7Pz4WcfI9EZlIHCVCf3qX6S+oRFkoXjxd4X+kXc=;
	b=DpX5avJPG6BCPtkp2ux5i/gUL2LhLp/eGuqUF6qLoIUfORNyod8RpUlYi184pDU5n0d2
	 Z0W9cwfIqi8qwzzgbRCVg8Su0j/oOwHynTw0tZJyAK8oJgd8BrqejPbatXbCCCJ48pFtP
	 dcphLMelEZDwcu41ZNMY0BG14s7V28QFpKAL+sQvWUiQg+dFZOcQ93989NcjnjRWbBb4v
	 q5Mc7hIJ2ouZEdKRi4AsWAYZeR/MgkMZYdCJzKRyTIrE3vcrdQXqitOuiG0EUNKcOUq0Y
	 PN4ZOgI9llR/GNtGicuxR8+eroMa1WfHZZr8jxE+Ee7XxVqPya/KjeVhbltQJr9Id5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tl/3V6E1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E4C606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E4C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl/3V6E1
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6560025e9.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:47:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842040; cv=none;
        d=google.com; s=arc-20260327;
        b=cqEokfNcmCP28iLGOOAUTMZOE4lX5JZCb/11ZAN/JMXc1Fno8HrUQ5pulG6aqVfCKU
         +I2y7AuZiF/NNbPabJL0pjCEPb8JL6s171PXpiyc8y8+grOINwUgdiuuRTS08XoG9mSs
         Coh2w65txRM27ZBX1ockSRVliN6ALJNTZGXaKXKVrhrmsUCvgJzTGUYyaS/r3aow3vlt
         +9awXTRSz2QFUzmFbZvHHRNzlRWsF0W/KeHh1bsT1qLdxw8fpHb4EBKvngwVSY6yeSbZ
         SBuVKoMVn7YN0AVOKBRddGQ4eF4Qcvep/sL3rbwEsf6VsTS47+UHVPQdJuaocJzV1TxL
         xPnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYs+7Pz4WcfI9EZlIHCVCf3qX6S+oRFkoXjxd4X+kXc=;
        fh=A1sEO79Uq6dfv9mXFf7qrCpQh5IJd3oN/4KJKS5XnZw=;
        b=lBcrqo3Nk4n4r2z0qI7+gdEnElu1pb9wKaYmloCUKhpgrK2O2EWantSMkAVBBQdRE3
         JvcHJHT78Wa3geMbep7zlGWLhC8jSS0NpngPRvbQ5zwuB1y7OGQankyHvkgr9EjNVpTT
         15PDG7WOzVc+yK1kJwMWbvEZzDwY1/PaOCpXJabQdTOP2uscNOAMjnrX6zFLyKIkq9jR
         0/QTdwYIyJ6tMRDeA7tc3xv76F9Wn2fjHMU7amUdn435fzYiclaY6ksOxCgDKuW4NGFx
         4eWC6PIxINAJum/cN50b93/Gty6CXL5l4zyiTBoeEWVGnwK/k4vy7R3w9X2y4Va55CW8
         6hzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842040; x=1797446840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYs+7Pz4WcfI9EZlIHCVCf3qX6S+oRFkoXjxd4X+kXc=;
        b=Tl/3V6E1Sxo96QJOwGQmTwT/YhyJ8N1Op6meMF09O3Tbghc6RkoVWgIaIYjXbgqJA+
         8Lp+RD2ilu7QH4SGxG3qRELXm4uxkSh1baFrAsAazZ6ZyUzGp/hCS0UCqQnrvYfZtr4S
         u6RPipvBbPWqn597g+/HYR5fEkCdaGysY7VtllbfxkgdPkOnG5a8yLqXhGd5n7bxoQlN
         a/JwslQh7Y4MIMn4dTn/+052UvnUI750bvWHQ6wmlcTIk8EXbxYx9Wuv/N60C4R3h/2e
         nEAvm2bjhtQcdQTdvn9a5oPTJMtiJYNoGS9aS0OlG00nwGKmLI5h/3bSm8DcDKdrFISH
         3/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842040; x=1797446840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYs+7Pz4WcfI9EZlIHCVCf3qX6S+oRFkoXjxd4X+kXc=;
        b=rSCLR7tD/PYWDOTKWgFaYiq7bJkUAj5FXj1q36d9+Hfk0B8thbgFO4uUCy581cZoMW
         PqJCXiSj+QZC/msLU/On5b6uTQPaTAu6XKyjjTeAh+6NuMLVywSlR3cJ0dUMZCQmXkWl
         WwqETdQKt7jOFF/paw4VrIvYTyhLqGXwAYSWtPfCjL/VLCkUZV1T1BkBCnLfjxbY58Rz
         zh9xO/X7/lzyO5YcaInSxfnjsGgAbVXultdLXUwp7CyaHZNgQFkN8AjfhaJ8YFMaoj67
         5br40eyn5/RyPGbJ9vQj9scA2OsiX18a6F9dcVku4JhXBkAmaUQ9yB1rrY/7LfeYXKhI
         E2SA==
X-Forwarded-Encrypted: i=1; AL+hErEvw7xeuHTqqgPn25D4ckEXGWgqI6vcWl1r3mqVuQxbrnrJMS1XfwxZ9KV9tgQPPlD/Zw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z84g4Im/1wIB/eEon1rpBQZyiXy1eRYATAD9oyKAAyttDjNNKaL
	9cqZ0k/J/QkfKFNx1fg3GfnPNYTtBxD1S88rDKGrBYYFyG5+jxXLx7YIrToO3Nhg0WdhCVksV1w
	zjtkDV+eOQW7OFxHlYH1oh/10HjJJVv0=
X-Gm-Gg: AZFdTZf5hvUKsYkXMqd08Hhskqs/8Kb8PLj1Rie8qHG9w4lqXvGQd7Alq+/fcuM8ck1
	hQlnxm3e/lFavXPRFGevBP+vemLkXRK1dx/Rxepcdaomx1aMrMONh3fTms/HAjb0kBp4K5uLRmU
	IJpnx8yNzrh9XG7KubvUAB+Rl9+gOSJi1fKwdgY+0k1pi/TFy2L/pfhHPE/31Ekcve5DN9nx9RY
	+lfAQettQFUnx2S5T1WGflRgmB1ZtSl5N72GfePG9WpHpRadcBwu6hSGzI+BVmGXQcRypoWOmAY
	5jO7QwA6ea3Js5dwcCwZ+C5J2hkwSnEAegTJ+b7NN3pqXhClawdqGm1fSo5tVhwH0Pk1IrYPDUa
	0KeS8bALTQt9QMGwZBpRIZ4HX9Bw/JsVtovGnC4wp3PaLVAjOtSgx2/GdJoICTY3Ye4NGrQpfuX
	CSd/x5pnGEhTxSj/p22A==
X-Received: by 2002:a05:600c:4e8b:b0:4bb:6a5a:782d with SMTP id
 5b1f17b1804b1-4bc0ed1e1c4mr77216335e9.17.1796842040512; Wed, 09 Dec 2026
 10:47:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
 <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk>
 <CAEf4BzbWe3=JUd2+ykuDuUHmMynGRPfegsWdMc4tH+oDS8J8bA@mail.gmail.com> <874icot11e.fsf@toke.dk>
In-Reply-To: <874icot11e.fsf@toke.dk>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 10:47:08 -0800
X-Gm-Features: Aa3M54ru6pNren2K9ZzwlddGN59PboyhMp6OP8Pm3j2wme97G6XQVSVswVJrgPU
Message-ID: <CAEf4Bza9HJDr4HBDU2FKLqmWRQcPh8-V5RSNPn1f+vZhBhuwKA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:22=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <to=
ke@toke.dk> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
>
> > On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgense=
n <toke@toke.dk> wrote:
> >>
> >> When loading module BTF, libbpf will iterate through the available BTF
> >> IDs in the kernel and try to load them. This fails inside a user
> >> namespace because of missing permissions. The kernel now supports
> >> passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration =
to
> >> pass in a token if it exists.
> >>
> >> Passing in the token doesn't work on older kernels, so if we get an
> >> EINVAL back when trying to iterate, we treat this as a permission erro=
r
> >> and abort with a success return code, the same as on an EPERM return.
> >>
> >> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> >> ---
> >>  tools/lib/bpf/libbpf.c | 13 ++++++++++---
> >>  1 file changed, 10 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> >> index 3967572ed75c..b2cadb23dced 100644
> >> --- a/tools/lib/bpf/libbpf.c
> >> +++ b/tools/lib/bpf/libbpf.c
> >> @@ -6017,6 +6017,9 @@ static bool is_btf_mod_allowed(const struct bpf_=
object *obj, const char *name)
> >>
> >>  static int load_module_btfs(struct bpf_object *obj)
> >>  {
> >> +       DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
> >
> > use short LIBBPF_OPTS() macro please
> >
> >> +                           .open_flags =3D obj->token_fd ? BPF_F_TOKE=
N_FD : 0,
> >> +                           .token_fd =3D obj->token_fd);
> >>         struct bpf_btf_info info;
> >>         struct module_btf *mod_btf;
> >>         struct btf *btf;
> >> @@ -6041,10 +6044,10 @@ static int load_module_btfs(struct bpf_object =
*obj)
> >>                 return 0;
> >>
> >>         while (true) {
> >> -               err =3D bpf_btf_get_next_id(id, &id);
> >> +               err =3D bpf_btf_get_next_id_opts(id, &id, &opts);
> >>                 if (err && errno =3D=3D ENOENT)
> >>                         return 0;
> >> -               if (err && errno =3D=3D EPERM) {
> >> +               if (err && (errno =3D=3D EPERM || (errno =3D=3D EINVAL=
 && opts.token_fd))) {
> >
> > nit: obj->token_fd, why go through opts, but also let's make this a
> > separate `if (err && errno =3D=3D EINVAL && obj->token_fd)` check
> >
> > and hm, it feels like we should unset token_fd if we get EINVAL
> > (kernel doesn't support token fd for GET_NEXT_ID) and retry again.
> > I.e., we should get -EPERM to exit early anyways.
>
> I had that in v3, but removed it at Alexei's suggestion[0]. The logic
> being that if we have a token we are inside a userns, in which case the
> check will fail with EPERM if we retry anyway. So why bother? Which I
> think is correct?

"token only inside a userns" is a current restriction, it can
eventually be lifted, why depend on such details?

>
> -Toke
>
> [0] https://lore.kernel.org/r/DN6IAUGCNHGW.1C7HQ1O3S82Q8@gmail.com
