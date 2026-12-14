Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256616;
	b=xHFSTjQfraq5lsnFIQ9gcgXWTrUpXuwvpgeMAIL5FmH92oJvfa3PHYa7BP2lfv7hL/Ak
	 wx/r60v66XWU/JaISxvvHtt5M2hhKyQaKfJcuyGgXGCJjVmjDNhOH5XH/3/HCOkOPvWnQ
	 uJTg4C3cXxLmhwNSCDpsnLbBQkiNxaxoFNKq4nfMl9Tz20cAohBIlp/vipI/RgPb58hP/
	 gd8m1T4IkQMsrDoSuszlBjTU416gOU9ySUwvjhyINJ6E1uswE8QXVuYwDsxXhuZwTrxuw
	 CF1lLFbD+Djcug7AW82WcdXP8Ba1Fr5Bze1Q9pJ9t67dXosL+J1qRbKj6k4+o3PB68Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5Y7PyBhggVPO2NeryDnuosH8Q2beksi1uFJZAXXNRM4=;
	b=IKQ0AKaQvNvUzipYDQ5cEovgqjW2EpYphV49KiRc1vw/V1V1js4vy0CrO3g656FNYY3M
	 jSe/AIbKpjSzx4NAu1kPh+4gzNCZWcW2gl5KthZQlI1uZYYuHsT3LtANDAacN+ZZS+SWT
	 1buhWAcN1vtazJduONEj8i94QeHi97YwwO81I1zbtFVNvX3+IaRWuWkGw5H+X3GdePxSl
	 y2ykb19M61Z/oI0nwxZwdDhLPVarzFuyZq1/FrEPiPbtPI/ojnw3wKPdGejdR7/yWbQZo
	 C/dJ+1KzQHOyvy7z1zFwTL8FWPiYZ5sUdW6If+TDVnLMsLnKv11HWv8wzIOtjLCQ2KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqw7UW8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFC4606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 13:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqw7UW8g
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so31645887b3.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 05:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256615; cv=none;
        d=google.com; s=arc-20260327;
        b=Jnov1fr43889yIiv/hbWdCB1r6iDuJrj5XJLmPN0viJ4dT9C+H3c50DaAOjmfl0moo
         haaCUNZs+FcHMXiU/lq57cZ6Tsz3+2JU2WLVTZVKXGHj5xosy8F4HkPFuE3GQzbAfDOz
         bjz4n8tO7AwPzrBzcAGEW3HmS3MU0BRHTZYAW+qURWovoQMX/p7DbQNJ7M95kk04SSuu
         w4Fv6TpNeV7ohrKUytOHKzOf3E9JXDIQTHv0Zadh/y+oge6FO7qh8GeB7PVD8QUiE1RC
         DPf5xFbNC4+LW9RCLzxaYEaOzBmmble2BLCKUU9UEgbPpbRujcuk/uOO5KbdHZJBLBzq
         dPJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5Y7PyBhggVPO2NeryDnuosH8Q2beksi1uFJZAXXNRM4=;
        fh=R8BU2yF4CrhD2szyM+OdVFJqHyACMniUSKqaOjdXodo=;
        b=BZ6u6sY/g7P3881rLsDeUty4yL5UIgQeb38t3uE1raGm4pF0i0D/evvaGAXqAhcP79
         zKBxmiuI8nSfRCc5pMIRjecopmWagGuYm/1/4KL6ECwh1bWkZO31F8LOz73FewGXeMVQ
         ni2xMAUeXq/PgjsSO8NrmvTEoCkAN0xP9jQ4Lj4q3TzVKx6XTwg+7eYLOoQcuJln8W+0
         mTc3rGYKWTZcFll5ll72qftzFe/zFFxR8BrFD00n/OeL0GVGAk6eVCrvwMr4tx3QsABQ
         MllOtaLu3bmfjGxDoXkg0irwr11puNsCFvEv4G6PseqxNIf1ugBUQUjjeaNjUKOlx6TO
         txDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256615; x=1797861415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Y7PyBhggVPO2NeryDnuosH8Q2beksi1uFJZAXXNRM4=;
        b=Lqw7UW8gJKhqSG38EXhnTMp6NPFbNt7y5paju6jl0tGZC9rCLrtne7tUOhu2PnIFgR
         FjPK9l6Itj5mPQXQZsE+V2kB3KLVzb8Rv7DMgoSnz2QasTPYXLPlFa51c3W0w785RmV/
         wv3vDjo/afauwSdwUq2yrg25PAVJoD0rLhE9/fW2piTkxMEGXUAZ072xhhSXVZdO/fz7
         YcWWGOrHajpZHwDtjV/L6H44zx/rIeY8E2TTfxVwsF5aLg7WWdIM9b1eQ+y+2AVi1EB4
         7hfX4YO66cw1PcoThsJotKJt1iwhNVB3dg4sIe4rGqorxdOQrfZgBmrxclJB60tqAqL8
         7H0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256615; x=1797861415;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y7PyBhggVPO2NeryDnuosH8Q2beksi1uFJZAXXNRM4=;
        b=KNdQ1/b3Mj8Y0idgs5236XsETM+WEabBsHpGltL7En3WhWT4YVX54gVcp/ajVRAOVF
         h0EjICXs/Wnug3rVhreeVOsROcD5iVXtKZxfDlaq23ZzbEk6fsPtUe4Ggxu3e7OQ2Cma
         V01Z0Y26jjNThGWjccURU6i7lLyJWeSxYdoYqP+CDushDQkF4qiSd1MkXEzq78gk7iF0
         L0p5I1FNuXJn3Ecp0DBLrmKIeBFsYZHDJAy/rwdF0alzCvWcetnWmVRMG+ldXiU4G6W1
         aLKow5+3gFjByDXX9ZJRz8CxgV9OsG5BEIL3TDIzbYK2SV0KmylmIsladN8TqItFJhwL
         /K9A==
X-Gm-Message-State: AB4q+uGQtGf2AUG4StyL+iqnWMWDkfvXfYjt34jDZRCgqhJM06pH6Cyy
	sDUXdaPWiQvZEisUqlvGlRrbKYyNEb+dpzdMvvq9Af5AbVOO5zDRHArw9dRxLEnehcllqRJxaP0
	rBbYx8sqAgrgky+DgBoghbrcLVHeF7VI=
X-Gm-Gg: AZFdTZdn8nkShXVz8MhenFBVarzKfoAwqlmgI5WJCEhUPcUtS3Szb7TscH1D1bR3FrO
	UUvhPrhGv6HjJi/R5QlycfeStDSF9LV/BcAYfDRIXfXftq0z5weJTHTvPt9ye4gQ9V6PfT0yTQk
	vgYgn+WaK4juSSy6iJvhrC8dCDXfoHIIM8hjH9ew0BmomhEVXzLZAxuCfmgpLmRLXwCqjHQbxAe
	+DOwk4AgXPtLPbNC37Z8NxKjN6X1KaPj8BTj+e4Q95aQu9kOnsIG9bk7DzuW6bObKpaC9wZdiyo
	zQuPs5E5AWhFeCjv6YdwTrSJa2hGZZe8XBDYgvAAVTz27ggV68jsc2ptK5NMK1Vc6Oy77c8lxTA
	uQ7AljP0Za7B5AcKRpW2GkwB7OSrlFJho7FJRyaub6eDuZjYsqWHb36Qxs2o=
X-Received: by 2002:a05:690c:4392:b0:8b3:4b5d:b27e with SMTP id
 00721157ae682-8b7777afdcemr19011537b3.97.1797256615038; Mon, 14 Dec 2026
 05:56:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com> <20261213223126.3689016-19-alexei.starovoitov@gmail.com>
In-Reply-To: <20261213223126.3689016-19-alexei.starovoitov@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 14 Dec 2026 14:56:43 +0100
X-Gm-Features: Aa3M54phvVGlAoPezDT7MyhvgK1iMGSclkOEH0NjaidkGGEg7tfJxVEPf5iiIO0
Message-ID: <CAGn_itx3wZ_37WihCPy0vO=LDyw-DNSp7LdsiXFymx0ax-90ug@mail.gmail.com>
Subject: Re: [PATCH bpf-next 18/22] resolve_btfids: Prefer generic errnos
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 11:33=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> From: Alexei Starovoitov <ast@kernel.org>
>
> Some errnos have a special meaning for a caller. A generic errno usually
> means only "the call failed":
>
>   viommu_probe_device()
>     -ENODEV  ->  "the device has no IOMMU", the caller continues
>     -ENOMEM  ->  the probe fails
>
> A program needs only one errno to fail a call. So prefer the generic
> errnos, which are -ENOMEM, -EACCES, -EFAULT and -EINVAL:
>
>   the tag has a generic errno   ->  keep only generic errnos and -EPERM
>   the tag has no generic errno  ->  keep all errnos
>
> This removes no tag. On x86-64 with clang, 4262 of 16567 tags lose some
> errnos. A program that returns a removed errno no longer loads.

What do you think about auto-transforming errors returned by a
program? Say, for foo F we have tag
bpf_fmodret_retval:-EINVAL,-EFAULT. If a prog returns one of them or
zero, we propagate, if smth else, we return the first one listed in
the tag or so? Then no further change like in this patch will break
any progs. (In most cases policy doesn't care which error to return,
so we can advise all the progs which want to just inject any error to
return -EPERM, which will be either propagated or transformed to smth
acceptable.)

> The scan can find different errnos with each compiler. For example, in
> __sys_connect():
>
>           tag before                            tag after
>   GCC     -EBADF                                -EBADF
>   clang   -EBADF, -ENOTSOCK, -EFAULT, -EINVAL   -EFAULT, -EINVAL
>
> Then a program cannot use the same errno on both kernels. The number of
> functions with this problem goes from 8 to 164.
>
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
> ---
>  tools/bpf/resolve_btfids/fmodret.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
>
> diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfid=
s/fmodret.c
> index 17c74a65e12c..a6794394f3b5 100644
> --- a/tools/bpf/resolve_btfids/fmodret.c
> +++ b/tools/bpf/resolve_btfids/fmodret.c
> @@ -171,6 +171,29 @@ static bool means_failure(int error, bool async)
>                error !=3D -4 && error !=3D -17;
>  }
>
> +/*
> + * -ENOMEM, -EACCES, -EFAULT and -EINVAL are generic failures. A caller =
may treat another
> + * errno, such as -ENOENT, -EBUSY or -EOPNOTSUPP, as a status code.
> + */
> +static bool is_generic_errno(int error)
> +{
> +       return error =3D=3D -12 || error =3D=3D -13 || error =3D=3D -14 |=
| error =3D=3D -22;
> +}
> +
> +/* If one of the NR ERRORS is generic, keep only those and -EPERM. Retur=
n how many are left */
> +static size_t prefer_generic_errnos(int *errors, size_t nr)
> +{
> +       bool has_generic =3D false;
> +       size_t i, n =3D 0;
> +
> +       for (i =3D 0; i < nr; i++)
> +               has_generic |=3D is_generic_errno(errors[i]);
> +       for (i =3D 0; i < nr; i++)
> +               if (!has_generic || is_generic_errno(errors[i]) || errors=
[i] =3D=3D -1)
> +                       errors[n++] =3D errors[i];
> +       return n;
> +}
> +
>  static int cmp_error(const void *va, const void *vb)
>  {
>         return *(const int *)va - *(const int *)vb;
> @@ -197,6 +220,7 @@ static bool format_tag(char *tag, const int64_t *valu=
es, size_t nr, __u32 size,
>                 if ((size =3D=3D 4 || values[i] =3D=3D error) && means_fa=
ilure(error, async))
>                         errors[n++] =3D error;
>         }
> +       n =3D prefer_generic_errnos(errors, n);
>         qsort(errors, n, sizeof(*errors), cmp_error);
>         tag +=3D sprintf(tag, TAG);
>         for (i =3D 0; i < n; i++)
> --
> 2.55.0
>
