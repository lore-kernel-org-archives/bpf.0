Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013564;
	b=ywnHbM8/IMTkS9irFXXVs4+df4ayuN61CWYQyolN0Z7RgfuxOs9l5+IBgs7iBq2Z9c0z
	 IguZi82g9DEfjS2/ayH2tUWbyPsRLWTfDOkBGtAeUcanBkrJ2ZwU/IXBIuWVR6dZegfwQ
	 E/TwIitXDq2G6Q3xz4e5K4pbm/O/R6tdNMGbCjo9dfKV95yBqTtDDkaLEyDUKQasdAldu
	 X73jOrYdrOZtzERIDvNziWxnJBBKucGoolYUGtPZoCCQoeu7CSotGJYwKL96CJMgUujGU
	 whI7zKw3lfQgEeroKiwzQoj5Urw9NvF9tbd2zw59BP4WXsYB8e8DSdT4I1AKjmu99bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6hW1GBZEUFnkUskIaGziX8cy8qc7jQYiuExovPECdFI=;
	b=V1XChVdHX+q6TOfkSnf6/r0EWajyf4R2X9DzVMwenvGu1OBcWcczyIDWouAhF6/4WYuz
	 ZVew0LkE1AuJL8PajmjTdzulXvHCRwauwlVSDEWeCNY6ZO0Fk5yaVqwhd+CTF6xv/Qtpk
	 9yYM31blmao6qgTPw9SJnbIa1EBlTDbJguDULhuOFLiD+amZ/2et1qM5jhNjdT3/izXMM
	 k2Ul+PWxvI33VbJBH8FxyoFSm/bXjA0DTVqd4sqD6CGzmqOaMUPw9tTXxp5Q0escNDgcd
	 jn1g3j+2JDXrzKWfZNzvHp4AAHp9dl1NpBlOKiBOa5fgJMxaDex2ZLC6KtM4+02EKCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwMF8VK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBCC606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwMF8VK5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so12095595e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:26:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013563; cv=none;
        d=google.com; s=arc-20260327;
        b=HR9V/a7P+/fo9Tt04O4G5tMWItKW2Nr817TvcNDInhfkNngP4Dt1TUKNLO9UCELyNT
         p8ZxY1ulsrTEfdNcWG7oMAUOZWu9VydavZ50vxf8jj0tI6tESzR+uNVN4oWqM2Q0sVW3
         pRCrFlVPIpz3BA2c4//yXvM3NDf687uTLwWsmg0cBBPmJWXAnsTVwbBshDh78yIADSIt
         d/1WPSUvZwhAkImqBk5HdjteomlIi8Q9KBpgSDtZvakGp4cN6Csoap8ylA/zclL0WQvM
         C3ZKfNYzGDcEKboPRTBJugR2kTofHbNDCRkyPJgAsNghCpzcHqhCcmtx8KrC1OU6IB7z
         JBbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6hW1GBZEUFnkUskIaGziX8cy8qc7jQYiuExovPECdFI=;
        fh=51udCXvP3OH0+6pD7LtM8RrJNSPz0Fw64hGPaAqGHdM=;
        b=lYP3IdeUN7sXVax7b7O0TAlYTgVAgrQv9s3pRTYeR71bApMo2AMio8wlxhWmVb+nES
         OT2sJlCduH8984YyrkqfO/qKmxAVs3PDT8VOGRJb/g+N48eu7ftUlPG8Enl9llZLdOvW
         clof4Osew11iHlpmRJmuwtnMShEmKZW3lmjFXnN4pSyQRn0qQTihMY4IiWPbTu4CMMID
         w/P3P9r3dtN9C2hCCh2KiKS8EZdTNGzQYCLW5tEF5rIux3v/dqrL1FUst6f+IQYeaFlQ
         06ISLVufHkOQXbR/QnYZuA0mpL3W1u9DsSDRjr9TTjsDUe828MFL4uqfz2cPW6ZoYkMJ
         wnHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013563; x=1797618363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hW1GBZEUFnkUskIaGziX8cy8qc7jQYiuExovPECdFI=;
        b=nwMF8VK5qrHkFHNa+ah1ngtsix0P6zv1YTKUvhXNsbELgurfS2tSQj/olCkjKmgxRb
         bR5imS8uVXILhmUP9jhLYelXr7N7P40+zOuu0YkA5t88kyslI1EKJK6ms+RBxtMQBrLV
         7JiGyaJFcxiEkSk8HpskYw5I9Pul6zXekIBMcglrELGBu9Ck1Y+Nafaxl4fPIqq+qzHM
         ml8tHTh3RzOdW9gMiRt2HAvbeUoPqLB4a62rxDwXr/qad6dZHoYk7XZYBIIeu2+fmBSf
         cBuNmTbSgKIPHNFUVU1AK5HZG3zOaMnkX3LnNfr5MNin2NPGt3I/WsxC5ZrKm32cH7ah
         PQKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013563; x=1797618363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hW1GBZEUFnkUskIaGziX8cy8qc7jQYiuExovPECdFI=;
        b=lsfvymblBL6Z3xWxkIgANDP5WDSkK9m6Woqa3vqf9Yao07wtnSCDsZowwlHRX9q89f
         fsvRJje7IWCXjf+nTpVj1awDcQJAoVSrTDyuE7n9WjpYHhWtB0SX+GMeMmaaaVOdKQsO
         4/k6smCyiid7MHVNlalSiTRcXqyW0eutg5jAactAo8rNGg9VbpiIaglhrah1jc+fNR67
         n61SF9SlTSb5R2FWjdEEY2I1ulfI4O5BtMRYPnv1B9kd8ZJqM8RdBvhtFPNtPOptJg35
         KxHtMkK1toYPrRRzPTQ4zj3y7FOZ+PbAAmnv9cW04wiwmUcfJvqslgHkosq4LCeEY7pU
         FxUw==
X-Forwarded-Encrypted: i=1; AL+hErHwvTgDZ7N0NxlYDQNPbmSCKlWsk4DELR1MiZsGQIsdkopI50K1NXvtoVSfT5/Q2VjtqiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cs+jErncmhvhHz5BdAwgiNdNaE33zMzr3Wv3r5fctELBns/cE
	FIHkqo3v00rC0MePz6aHkd6X7D/qU3ljyHu+lgcmP34ygeYo+VQqE0xUdMKn9fLfp/UaU3RNht4
	SUPAb58JzkM8ikkJ69xJQ4LYYmG/HrGQ=
X-Gm-Gg: AZFdTZdg3wgCbNYGg8eBhFtRKl9rPu5FUiVt+NVdj9ZfJCBTCBC6eG6kQ05Y3OX22T8
	n/is3zPp970m/1DjjOQGsbYNJ5yRqL6B7I6EtdxCYjn8Q2RAx715u1q+Grp2kFLrRVYtljDkq9d
	TAAv53qtcMiEOd11jiD4FrjMGrDnzmv+JXyEj6E+T5BJVB3AQRADeJBVi+1SdrGPf1ONK5vxjWS
	avdg7pnRZIzJDn6xGvsx2sumGqqOV7Xzh/KpJZvO7dEavIRuVx08MneAE/cff46siLtDbywkM9v
	n0QYY8TyRTxGHq5dCaWO8fxQ6s8fQQ/x+K2lrw+9PkH9KV9xksIqvlpcPoIRP/PYFaoWmMVr5EA
	MXV7nuUvWN5ytkT1S/KOF6Zkn9GngKxot2GZH0tJ56iQuHw2hCYCHqgwH1jwwziSM3wqR2tGzh0
	9vli0CIaZOeoNIDPJnX5X82zrnG1Wzoh9BRn9/Vi4=
X-Received: by 2002:a05:600c:8710:b0:4bb:6b6b:fbaa with SMTP id
 5b1f17b1804b1-4bc27a176f9mr69553985e9.16.1797013562708; Fri, 11 Dec 2026
 10:26:02 -0800 (PST)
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
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:25:49 -0800
X-Gm-Features: Aa3M54ooBws4wt5zB7D7seFhRlWIKoKA7O1kwzX4xaTbytNXdP4TrUBYmw3KgzA
Message-ID: <CAEf4BzaHXWAsPmeUdfgh1ky3P5=4t4d+iD5n4J9xR-Ufq0Vd0g@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Jiri Olsa <olsajiri@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:55=E2=80=AFAM Jiri Olsa <olsajiri@gmail.com> wrot=
e:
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

that's a decent solution, IMO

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
>
> jirka
