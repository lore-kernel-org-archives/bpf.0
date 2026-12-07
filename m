Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685813;
	b=ySovjAtTw6h+UWuCIa/P840XW4F719SAmc97MRBHeeuXC1+PH8ZW8xvcNLc1v4SXG64G
	 IJrXoM5os24ZrVfbjW81Kva3k1p8ucCZkHb/z3jYBGHAcz5xruXyzTWKoJfNQqXVAP/V4
	 ZV1vkqHVegW/tA1Eh0vvT2RjPnSFoO09FoFWr+NeJi4qoSfJ9/uXS43SlaQxlehZBHyhF
	 g9zn0TPA6g3VGGm6GI31lziOxzKfaTyf8BtrAwF9tM9BtVitkR/VAJsVad7J2G6RKUzoI
	 W/mCnu54vXaZWMI0QcSU7w4lRXZDH0H3tsUeoe1GPZNAf//ISfaKrneSRMp2c8ncFug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Pp8o4cA+qEzk28eieDszU531+tBP+N90VJ9j4FE9glE=;
	b=Sst1ANct45rGDF0u7yQpT3sepV2JdJZzfSoK+2yuTTPiAccfxO6P8FvPm1u1GK2pk58D
	 mSGuQbgF3BXcKMMWaeqtddZYxuJPCJi+cKaHMCOTmf106ajc+Agehrcs04iYfFw/MGCb/
	 I4+JbdzDgv8BOwFF7v+z4PsiqoGNOFIQNLJ7lMdnmFuz6cNsnaHXB3/U8J8/8J/kkG6vT
	 Cv47Qv+19S/rE9BI6FR0cWWBc4cxFq5qOVGut3qJZkp0qqh5n/Rh9HVn5yhWUf8nFOEbV
	 HU1J3SIBr26FbPUZcnnZS+9g/CEiO0RDAqLwQbptgWLNRVKZ8rcHu46Hj0meCDWR7vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvK0e3uA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278CC606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvK0e3uA
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso2771535e9.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:23:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685811; cv=none;
        d=google.com; s=arc-20260327;
        b=UqBmYzHOD+oPY0QwtQheXM0kTbvz0g9wDwxvGegY7SjOsrO6iGx+a4BTvnbMihRT+I
         oEtPfTHJvKnXme/xpTzqmrQNKVWK5bs1uaRNt7za91p2ZFUwY9T4MCT8eNbLxpeJnjeK
         IgdI1LGvEikYKI3wa0qZuiMe1UBfvs0JJ6ugckdMGlzJ/+WcWBJPNHXrjMNZHHfd62hI
         r/v6w0xcdSYgdGWaK2BIc9wPzUrZt0pVkUCzmW/xKj83VjDtOXbbXzRslqjjPPGmrnqJ
         aojfaWxa4k2T/BEtcCRbCR7Bqsn1rL6Mf4UumCV+7WA0SuB0eSibAQikOPkcExPS6q5i
         bijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pp8o4cA+qEzk28eieDszU531+tBP+N90VJ9j4FE9glE=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=XmNLgE4wjeP1u1LhZ1TrbSpk5tvL9+CxSn7bRJdLG3ooS4Jzz12ELVcrcICIsvKQRo
         9sMmHw8lHj0KyBRwXO/ipH9Z8tuwfP+c/toDqAIfOBuxF1W61VfzN6rym/GFmJcbFnFf
         /BGrFET2cJFL3TZRagJykGmAbKoBY/WGoeAIVdAJ5t4VqB8aLMQmzWjSewN+Ph0LY+kU
         cG77iV6KNDgyadKQhtkSxz/dzulbO+8wDmoHADT9FBku8IVeWw0PvZP/rxaJqNr0j7OH
         dWAyh6axSwcTC+todAbahk6xeg9OvbUbAwdKqnmWgvVtaB4fbBc0sOvlEPxjsdL3xC8l
         cxyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685811; x=1797290611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pp8o4cA+qEzk28eieDszU531+tBP+N90VJ9j4FE9glE=;
        b=tvK0e3uAUcydAlP503IwJdQ6ilcVZMtF+Hlmz6+j+x4RqI80TyABKtu1r2pDDeluSs
         9kYe4ySyBKXR/6vQEGah2PcCYbKTv0dU2JDOAo6vTd3z57OL1UF/SRI8om174WcpQAlU
         kVSqeK27IB/V8XYhDpQH/rifaMEdKPu3s+lKdnPf1yAuvuyaZDYokM6F8cxf7/qM24UL
         6S5Sh10X9twEx0SCvkhn/adZX/UFgNfU0wEj7mGRJIcUYBV873EclHCH5jSOS68pwkZz
         zBTXGb1Vrm9eGsPxjRSmgUcvhp6Awhs4Nugo+dQ3/tu5DTIWGKVwprIz8tup9LCoX4zY
         YaHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685811; x=1797290611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pp8o4cA+qEzk28eieDszU531+tBP+N90VJ9j4FE9glE=;
        b=AkzFSw4bDB4UToJJyc6mORwCVkEDJjKiTciJ+GWlSPXus1Ryin2Nd5OutaWt5toAnP
         tBDQmA8YqJTw29nDfvNmwiKiS2MhZAkCNIM4JHdjtAvqmklLXkX/pJEGKAFzEhI6TxGI
         Ua+r4qEepNBpBGqUQ98AVCutg3ebxUlE3anlaZ6x2Gzaki0doGEXKLCv/XUBQaJBdZ4i
         H6aJgrM8S4e2G6OELk14bQnPMvhrptg37UZRAF0nxiI8WVn7TaFccqndABAizlw4Dhb1
         ltdpedeqYLZI6IGXsO16Kt5NR+5usOQ4zEclP3QwbIr+N4eIkLlwmiVl2xIO4/hele0B
         c2UA==
X-Gm-Message-State: APuU4Z93FC9x8TadL0oCj1IVV53HSnQvAeN2uyQ2q2bFO3FpOex/3s1G
	Skhv8bTyjGE0OQw5UHhoAJTdoshoZvdmlRnJGIw8eyqcksHLAAgxZ0B414M1wV84HrG0bGt+i3T
	ChJnGbqcnWxdgSFl57401JTIWT23uTPjbxB+H
X-Gm-Gg: AZFdTZcdMRm6mKXHDhW2VzQLMtWk2RvUBewr3CQQhpt4IFTc1yqdgHSNEESUQCXU+IQ
	IUUy1fwkT/CcRSp+HuUD0aevVJcvmn1A/QxHHZehqAizHI3rcHITiLsidCSfwK2Owr9nySgu/D6
	rBgT1bNBE6nlveUkDL/rPtubDoeOf1g/ldA+HNh8ExKxu1yja5LG2W8EFhtT0KgROGRXiMVHHJ6
	Y7cXo29iPrXE6Bpk0T7+2hi/kxxNpJQm/4zjCwadmjFmdAEAMBnDDBq9LjO1jTniucF8D+L05+Y
	6XWqGoXe6dLRoXtuU5tXcfOpwtSWE9wLN766pDnRT+uIgds0pZtJu2ZhLjDZ9okBuxYplCgTyPK
	SvCvZGKTHEjthrRvOogfG4P95DaA9NDksfPvQsncbRyW2UMMprpt9MJMlEJ3lDUox/BaDNlHd8y
	Wi8Wszna5vd+JnWm0K5ZljrgVWvhJssfQyX6c=
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id
 5b1f17b1804b1-4bc06ba0276mr21346515e9.1.1796685811108; Mon, 07 Dec 2026
 15:23:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com> <20261207162225.83915-5-a.s.protopopov@gmail.com>
In-Reply-To: <20261207162225.83915-5-a.s.protopopov@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:23:19 -0800
X-Gm-Features: Aa3M54qjkkTy9rExvCRtw4oqezvLcGRvXK9vm6xfW2BFBbYHggs9DAUM_Cemr7g
Message-ID: <CAEf4BzamGS2SRgJN-cGH7O2Ki5dC_et6rYxBXRt+CBRLCM8xFg@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 4/5] libbpf: Take only functions of a module
 for a module glob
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

On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> A glob of a tracing multi program for a module walks the functions of
> vmlinux too, as the dedup of BTF merges a module function into the
> vmlinux FUNC of the same prototype. But it also takes the vmlinux
> functions which the module doesn't have. For example
> "bpf_testmod:bpf_fentry_*" takes bpf_fentry_test1() of vmlinux. The
> kernel looks the address of each function up by name in the module,
> doesn't find it and refuses the whole link.
>
> Take the FUNC of vmlinux only if the module has a symbol of that
> name in /proc/kallsyms. The program is still attached to the
> function of the module and the vmlinux FUNC only gives its
> prototype. The BTF can't tell a merged function from a missing one,
> but the symbols of the module can.
>
> Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  tools/lib/bpf/libbpf.c | 91 ++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 83 insertions(+), 8 deletions(-)
>
> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 0384057b54dc..eca9b22f625b 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -13924,8 +13924,67 @@ bool btf_type_is_traceable_func(const struct btf=
 *btf, const struct btf_type *t)
>         return true;
>  }
>
> +/* The names of the symbols of a module, sorted */
> +struct module_syms {
> +       char **names;
> +       size_t cnt;
> +};
> +
> +static void free_module_syms(struct module_syms *syms)
> +{
> +       size_t i;
> +
> +       for (i =3D 0; i < syms->cnt; i++)
> +               free(syms->names[i]);
> +       free(syms->names);
> +}
> +
> +static int load_module_syms(const char *mod_name, struct module_syms *sy=
ms)
> +{

we didn't like libbpf_kallsyms_parse() and so we decided to re-implement it=
?

> +       char line[1024], sym_name[500], sym_mod[64];
> +       size_t cap =3D 0;
> +       int err =3D 0;
> +       FILE *f;
> +
> +       f =3D fopen("/proc/kallsyms", "re");
> +       if (!f) {
> +               err =3D -errno;
> +               pr_warn("failed to open /proc/kallsyms: %s\n", errstr(err=
));
> +               return err;
> +       }
> +

[...]
