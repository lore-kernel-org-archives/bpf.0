Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841944;
	b=p5oOhKrVQErhdU2piP7EqPS1UnAbNQO6Re6w0GE7eVPX3YBk/iuZGk8xiiCFZmcWm3O/
	 dGwPz0OQQBx4mdIuUzId6NKuAlH3aLtvBFOOCwdyyOITMT4lLoOPgnBlDsHHUKHuCnqiT
	 hvM2QZi8m9a+Spq9jg46se1LQcxBu92YvXoWGdzEzPkAmLc+5hN4iHXQqUxGLMPXq+mga
	 xl2Z7uY5fC5YyU+tSXeaPws/QjA4IV+iSrwuKYX7ZwvkXjXeti7dg2ex8aUWINJC2C/Dl
	 ldcGNjNrTnWHbrUITU5cGgihF/PyuPzCjCzC8TtU3AZbs8IHtYM5YyV4oo5fgZyF+2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sPhRJUF+pSod2QtdECR5fWxZW8WQYVnHoMclEN4AuPs=;
	b=tgR9n4ZD6ALen2zcUjpOmSoFJLNP4GA6wlxAjVJ53ZGiY/puKJZ+zsj0SA1gETZqs4WJ
	 4N+H+J+6eCe1ozqFGBTqCz0E0FYkiGZ1GX0g+a1altPWW75ih8QRvNr6fxW1KGAIz4qBP
	 o08J6wYrpFQ2L22nhR0Gr6uNKtQDy+yzmSnnnqhRoK/BCL7V20aUfqjurQx2a9ubCnfXz
	 gWvomhS83dzSEELtXEWkoPHv+rgADAF84nZRAzQ+uPDxgCHuf+XcBbxMdogDOHL5aBDL3
	 6PQORmHvBHw0yRMN7BCYPZNpukdJlx7n/ktkKO1eOCt9J3l5cm3Kqwa2IFr8R1j98IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yR+HKEjW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB938606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB938606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yR+HKEjW
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1128315f8f.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:45:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796841942; cv=none;
        d=google.com; s=arc-20260327;
        b=E+0pRXZ7VPBMBBnLFNw3UZ5AVBnDS7SJ6gvzZF0atvW1xNqQmjlA84qglwJOPrH5E2
         vGf60CICISGgsZtnedlXxsO+8gwHPzbQdBBeJM4ym92uoB5Yvj/P+qnoleWlHSbspkKY
         7AKfTW5WgRYfNY4ljEE5R/zOH/e0ob9/c/gKgsbFWzZdPPg6EX9mnAayDnHuz9jly1Zd
         kFrmoVddA/mZuPwPdhDb0rupcAf+MrX1/5Zkr2rHlH9O479zeE9hQQEwmlI/Nr5jYjjs
         jTQxYj+25mRZsXxpfM/r1RrfCUGkMNwpovXROb9VhGsfaRB4NPrh/2ZiINaunPlSPnWD
         fXMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sPhRJUF+pSod2QtdECR5fWxZW8WQYVnHoMclEN4AuPs=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=O2kWHfIGdDm9k9x2Z9ZeBrEwWlNjX+2/5vbBscl5QpBAriasQ4Qo7EkJYj+hKLwu9J
         sigt76sn3Lm54bZ6gz8E5t20bCWopl7tNBtzoKR/en1BlhWVyc4Qg3pwSQgO4U3f0CYf
         5Rhm/uho5Pj1KbQuBiZxBjYJ9Zch4ciZtYJzEpcBD1Il40KpEjmSCDRb6Ju4/Fm+xxMK
         78ShwSUnzgZqa5uQEfmdwIbBP2d3X+Ff8ZYjsUCa+GiyRKHukL/Gj4rJYWV6xk+ckKZR
         qDDajdt3oMMifgEImb9bVl+L2z/qpw39nGXUM1duMvqrNFQbSL4Sjfeb1WfqSzHC3ctY
         gdFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841942; x=1797446742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sPhRJUF+pSod2QtdECR5fWxZW8WQYVnHoMclEN4AuPs=;
        b=yR+HKEjWn7TjbREeMjoI1cNZK/SMUikvf88WPuUdP3VhqjVZkmbuRwfGSQHbsmJCH1
         Rxry5DQrmY/G0m21lvSUuQEy4XlHhPf95jvMDV/BLJiQwVAr0ZQM0IDuSJyIJo176mVo
         0c/D5VzDglvaDFBFQb7KFgAPfufSP7g1gwrRbgxDchbl1jqNIwebNBtnyNe629tuH4Bh
         kx+vllSZoZvOTLs7az36/ExdAB6qUs1r1oUfJLBHfSF0p8nqZEkfyh1NGFdaPj6Xj0Xp
         Hw7QVygD/GbA/2lt6TlfLzGZdP1Rec+N2BRWzztLo5sGaUzUE9IjoA3sOOkP9t4OieAV
         Rzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841942; x=1797446742;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPhRJUF+pSod2QtdECR5fWxZW8WQYVnHoMclEN4AuPs=;
        b=R9OnI6gdgESDUW4zQKgmglmzDUT4da0VZOeHOtt7wlXKg6PIwtrwTkJER9wqPaXK7O
         mrSJpI+7+bgGuCJS1k2L969pZ8g8VSIV6treNpuuhyye2TR9wGHh8UFBiSboi7kuupiJ
         e1iQVi2UjA4yI2+7C63wyrmqAk77MQ0DFKhJqkaDGxv/3XUFVEeqKLVcn7+tBfofj2no
         QMSv/CGty+Wfc6/yAqHj9qSlu135Xs3BCLVmTDhoPiWojKyRYbnJdM1nFYfh73jIDCMk
         HSUWDf1abAocwLRbPEcGpSyEkhlinyRDXS94gq5Z0kns4vyTmwPvtMokes9NC4L/coey
         GlVg==
X-Gm-Message-State: AB4q+uG7Rt4zTeA99tA2f0rhmw3iJ0XBzrW8U9YW6KS+ChBNOz9cKqq4
	SpjQXs+liitJpXPxTVdBOswBSRs0EPmPnOULJ6DVDtpTguQczawyVK3g76P17eYsDCouquqeXY0
	Siv9gBAYpF/k1gjifUQOZbM8HUS+AaKo=
X-Gm-Gg: AZFdTZclOe0CzhRNLyrJYFsFDNP+pnCkOcQFBIWlkdaEs/wKCSgPH5UVt+UhsTP5Wqn
	UUAMfTNmh0zHC4rLTnEpOAz+R5Kzz9eIeMYCtyrfHS/1XTRkLjIJ34FvU6QIyZF8qTutJhuENzE
	cThNNSX9i3NiM/fLXvstRlRJQ7MnqepxIAjS3Wf6+7vai7j3ABMfDRg9zrM3Wg0KRhjnksTM8ja
	z4tPOEtEXDo6snPh37V2NndX43/oZ1lV4lErfpuH8BlOGIi/vxujMMW1XnxaBRS8VgFbH4r0gxU
	QS5o36/qNYfHjTXw5jwD3bwRj4/i43KRrO/DYIie68jcd1OyZOXUVz1ARrfcDB0Y88Sg0Z7XCNZ
	LzZFGv2uO9ehtM1Jsf0D8YV74sj9fvO6HPwt234RGcsudkroNSUr7kp+sLlPowv9aACDkcd8rwT
	BiOUunxwGLfX1DMKugjJ8=
X-Received: by 2002:adf:e00f:0:20b0:4a6:4ac6:d952 with SMTP id
 ffacd0b85a97d-4e04ba5fc59mr5141257f8f.31.1796841942178; Wed, 09 Dec 2026
 10:45:42 -0800 (PST)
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
In-Reply-To: <CAGn_itywDOF=Tvfjg_5sb7JkmFPgpRtbrUaW1ShJZDqO5g_EuA@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 10:45:30 -0800
X-Gm-Features: Aa3M54piril7weGk0cuWEWyda8fkWhgK2gCQvn8gnTps5zpNBJwVr6DPBBNFxM4
Message-ID: <CAEf4Bzb9fxHw5r+Kb+zwnfQscs=vOAERaEgk91E_+C4dHNJ8_Q@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:56=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Tue, Dec 8, 2026 at 12:20=E2=80=AFAM Andrii Nakryiko
> <andrii.nakryiko@gmail.com> wrote:
> >
> > On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > A program can be loaded with the BTF of a module and the ID of a
> > > vmlinux function. It then attaches to the function of the same name
> > > in the module, but with the prototype of the vmlinux one. When the
> > > two prototypes differ the program reads the arguments as wrong
> > > types. And if the module function takes more arguments the
> > > trampoline doesn't save them, so the BPF programs can clobber them.
> > > libbpf passes such an ID for "mod:func" when vmlinux has a function
> > > of that name.
> >
> > I'm sorry if I'm being slow, but I'm trying to understand why we do
> > this workaround in the kernel if it should be userspace specifying
> > correct target type? I get the situations with dedup reusing FUNC type
> > from vmlinux BTF, if their protos really match. In that case we should
> > get module BTF FD + vmlinux type ID, it's still correct, right?
>
> Right. That case doesn't change. The module has no FUNC of that name,
> so the vmlinux ID stays.
>
> > And if user erroneously specified module BTF FD + vmlinux BTF ID
> > *while* module's FUNC is unique and actually is in module BTF itself,
> > isn't that an error? Why are we trying to fix it up for user?
>
> It is an error, and v1 and v2 refused it. But libbpf itself makes this
> pair for "mod:func" since 8f8a024272f3, because its lookup searches
> the types of vmlinux first. So every binary with a libbpf from the
> last years passes the vmlinux ID when vmlinux has a function of that
> name.

We pretty much always had an assumption that updating libbpf to the
latest non-buggy version is what people will/should do, so whatever
libbpf bugs there are we'd just fix them in libbpf and not try to work
around in the kernel. I still think it's a sensible approach.


>
> As Alexei pointed out in v2, refusing breaks programs which work
> today. For example, a module FUNC which differs only in parameter
> names, or one which takes fewer arguments when the program doesn't
> read the extra one. Those would get -EINVAL until they are rebuilt
> with a new libbpf.
>
> At the same time the kernel can't just take the ID as it is. It looks
> up the address by name in the module and takes the prototype from the
> ID. If they don't match, the program reads arguments as wrong types,
> and if the module function takes more arguments the trampoline doesn't
> save them. So the kernel either refuses the pair or fixes it. Fixing
> it is one lookup in the module BTF, and old loaders then get the right
> prototype.

what if there are two FUNCs with the same name in the module, which
one kernel picks as the "right one"? right now that's user
space/libbpf concern (which is also not great, because if we have two
FUNCs with the same name we don't really know right now which one
should be used). But with your "fix" we now have this problem in
kernel as well. I'm just not sure we want to get into that.

>
> (Patch 3 makes libbpf pass the module's own ID, so new loaders don't
> depend on the remap.)
>
> > I must be missing something, sorry, but please elaborate.
> >
> > >
> > > Take the FUNC of the module instead when the module has one of that
> > > name. Otherwise the dedup of BTF merged the module function into the
> > > vmlinux FUNC of the same prototype and the vmlinux ID is right.
> > > Loaders which pass the vmlinux ID keep working and get the prototype
> > > of the module function.
> > >
> > > Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to=
 modules")
> > > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >  include/linux/btf.h  |  1 +
> > >  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++------=
--
> > >  kernel/bpf/syscall.c |  1 +
> > >  3 files changed, 40 insertions(+), 8 deletions(-)
> >
> > [...]
