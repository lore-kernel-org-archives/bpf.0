Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858902;
	b=TFRIhR2oQFApjfNIi/dXZVgDSc6yUgOgScdXoqdQidJed8me3B9cId+r7aCqdofPkRp0
	 eNKSMR1q4/rqijgnvexLQ3vckbFJvlbNlcdj2I/bjyeg5rZu+2naaLReiCzgRYaLHqYJ9
	 Y9Ieb+sn6Fjzr9P3GhhakcpWCZyO6gDXkd3pP2DcsC//nG2y3Mx70Z6Kw3CJ4NPI1FiXK
	 stxcUxijjpL5cm8wxefP/bC1uaEJHSYp5b0/QgSeq558TThhKfd3e4BKtFskaG036M42D
	 WfHyLiWho8WOBC8MVX43RfQ1Pw4jga6vuptFBAKP2HH9rAwF314tS9XcMdgQfF0t4QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
	b=ynYZXRJhlA3QlzAxkR5BCN7kowpECTEX/WCUWFTztDXGRDR+Hmkf0NoSchAvdPhSAl19
	 BB9zmIMZ5/csS4AJsUqFBYxVwEdVuSYi1cGEPMcLv8bZL0zRkE0B5rOf9PU/b35MzlulH
	 5hDPodshqP2YQPiFV29Tn7ivcTQ4hJbzVcVJ/Go7AzwP2fJuZdPQAvmO+7aeEIpoQJHou
	 A1EMjgc0CpXw7OUGPFAQnTiAtADhBFE3vR4WYwOKkt+4gfEFbhrWAsnm4gTc5C2L6Alkm
	 LhCluw+5P8smYHr5Zkmum/ATJG1UtvEj9MdEaTpz0V5l7Vw77VrUE0a715LQ9WssGrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ZcI9/jq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278B0606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZcI9/jq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso771065e9.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858899; cv=none;
        d=google.com; s=arc-20260327;
        b=nuuAiZRV6tEP64IsIMCJE0iEvoj26jxwd63n2rIZHJX/E2GePPn45L2td7xiDKmqvl
         ug3qyKOjovUrje1pw39BXgufB9xchyark7KoTxuunLka8+sUASI+sFpHxlzoP01jNiq3
         4bU7CSkYBiBUgIVgLPcCh7EQZCdZx5o7MiHLAjdT8eldSbTzrlzQ7GlKd482k2gP5Wfl
         +i/GLf9CnSmdxKGOV62CWvsvt/kOoBosUgFPwDwKkG0zl+joM5zJjUqbY1JaZobAVF3G
         FrnY0MD4pcaRIEVVKf0uobaL1qPTRdv88N5aiAeE1k3KxzGuoDWT7zZb6pCJxW3E40dj
         3OdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        fh=wCH+JL5x4fTk8lpWL1HrwWgrk/Tx9d+EXukm2GexPGU=;
        b=px2X9zmFfHR5JGQ8YUxsMcUKzq5URGBdlaxcI7uUoFgF7w6S+4vfMWS41MwMzVvWpE
         FxziRVmWnZG1bxD3ldL9LdcK/5TVa3FfFkMfz42iJykBv6qYsrkPjP3nY1gQDtZANXNq
         FFiJC9QGGMmK/lz4tfm2rh4cEM0kU71nGDDp/XtBJrPPccvQvONRHh02q1gNPR5YgsWS
         N8IwefpVpP7Xaf+6bQiRqBqyosLEJGZowPQyBd3pvnakJJKwn2jWtD5ZECzmuoM7ue1A
         1xyBFeOSifBYMDAfF2Sh3+XEkDpfkGFY5Lu+OTLHezsdoxg5cDomGRuVngmyNoUIgvZA
         wJ7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858899; x=1797463699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        b=0ZcI9/jqzz3WgPPFKqxZos3v0X7i/ZMEpp0m1DoJgeaEJMamPwPVp7Dt7RSfzG4RkV
         UYLusnsZlFSfpvQPjYWOZTfDNyg83W1VRhndisuFp2bqYhVLUH6ye0za9EmFS8djS40X
         blFqaIMOIMacKfJPh8mFnyON0R7wC2Yxo5vtDc559lci+yk9PUrySmHXUyu176tQlNWV
         9wiYMzOWjLvjdQ4iVabg9WsZChjqA34eygJ0bOnCPFVfY8s2cE8BvbmeW5rv0GEmoIEI
         zx6Xc7AjqYTX9VFOTReTq0lq/pIOrtNYTh6Tsecm9rbIygtWkhZ2XK6871huoW2wypQa
         k34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858899; x=1797463699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        b=s+VuCcBHvyKfQydN8WYQxrppwln4OgvgZllmz761sGkLdmD6subDnunyl+79LNHfyx
         /PzM6wgTl8K/yDQkMQjg9nRTyemF0p+3ZK8IcyPqjH7Q8wLrUh6QVkhpsUvgP0TeZd+G
         XLEGE1bShfJlKWSiMAbLiOGNvQWawHbOCht6xzs9jNpBipOeFpEbrFAaxcpbyNGKL/9C
         ApOcyOmod1sCnZWBV0HF38yS3DKJNOayQD8Z05VInHCgwyezdAIZgYrWUdCHwQ9BxLyB
         wLIxAQSrRombqqXdNPKrvAeHtcd9346Os8YkLGC+pyhectvv9dcyfggbOYVDRl3OhGoo
         1Beg==
X-Gm-Message-State: APuU4Z9cKb875oz1q9SSdo4gd6KzCfFaHxQOCLHOsPQVlC4os719xxGd
	zm4R55BQMnzu2jDW2V0TCZt6GhJxWgc+S6CGX4TcOQceeOe4Qr1CMZIRgXUUNfazA+jZPZIooyB
	l8ey6wDI4ITmmamMztcPSHfuj2e/ZehU=
X-Gm-Gg: AZFdTZeTt+EF5FFkF2/EgSUAcAgKXgewd33TDo2t2A6VRp2EZs3NZkqYRPcf6GTzzGZ
	ZYM/qE0fJqC/mFacQgAmL9I8GNXkb/citm+0UvXzE9PcMhiwHVd/PeCyTG/1nT2nB4uXn/rkA8F
	414rk9tuiloZvZEyJRGO49CrRZZ1aObUbR/FFU8Etr7SUnN1BjBgYVua12Ga5MGbwlx9L7w/dMs
	Zz0LXBaVYIybjCIBelRpWls+PDzgOku/72D8NgjdtXG6gyxYBy0izyjMpqqsRO7i1b1ulqZUy9F
	SZpqSY4a/bJ8W6p4iWYeq4689gVHKStSaGz+7unE0eimAOv86FEuUpTdbS1anDiLeaH4d3cMO96
	iTXS292ZmL2YwrF2D2uImPbJ9rUE/iR2fVWLxE/y12O7mL5GF2vELeAuOTCKsvW5kOSdEP16Zrf
	b9GkI3kbmeX/DRCUrp9w==
X-Received: by 2002:a05:600c:46c8:b0:4bc:1d21:f1ce with SMTP id
 5b1f17b1804b1-4bc1d21f302mr310915e9.10.1796858899570; Wed, 09 Dec 2026
 15:28:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205211943.859833-1-mehmetozkal12@gmail.com> <20261205211943.859833-2-mehmetozkal12@gmail.com>
In-Reply-To: <20261205211943.859833-2-mehmetozkal12@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:28:08 -0800
X-Gm-Features: Aa3M54rwD7s-rwvCsucniEtt56Yxv3oOm3m4BY1rDNowcCG_hJ-iVIFfYKpOi-8
Message-ID: <CAEf4Bza6voiziD9syeyKKxGztXtZ3bk263ROVP1WuxjFj4fAxw@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] libbpf: Fix elf_resolve_syms_offsets() for
 binaries without .symtab
To: =?UTF-8?B?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:19=E2=80=AFPM Mehmet R=C4=B1fat =C3=96zkal
<mehmetozkal12@gmail.com> wrote:
>
> elf_resolve_syms_offsets() looks up the symbols in .dynsym and then in
> .symtab, and skips a table the binary does not have. When .symtab is
> missing, as in stripped binaries and in the shared libraries most
> distributions ship, the -ENOENT that elf_sym_iter_new() returns for it is
> left in err. If every symbol was already found in .dynsym, the function
> then frees the offsets and returns -ENOENT anyway.
>
> As a result, bpf_program__attach_uprobe_multi() with opts->syms fails on
> such binaries, while attaching the same functions one at a time with
> bpf_program__attach_uprobe_opts() works. For example, attaching to
> getppid() in Ubuntu 24.04's libc.so.6, which has no .symtab, fails with
> -ENOENT.
>
> Clear err when a table is missing; the cnt_done check after the loop
> already reports symbols that were not found.
>
> The fix was written with the help of Claude Code, an AI coding
> assistant, and reviewed and tested by the author: attaching a
> uprobe_multi to getppid() in libc.so.6 by symbol fails with -ENOENT
> before this patch and works after it, and the selftest in the next
> patch fails before it and passes after it.
>
> Fixes: 7ace84c68929 ("libbpf: Add elf_resolve_syms_offsets function")
> Closes: https://github.com/libbpf/libbpf/issues/953
> Signed-off-by: Mehmet R=C4=B1fat =C3=96zkal <mehmetozkal12@gmail.com>
> ---
>  tools/lib/bpf/elf.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
> index 700c3911a..a1fb64e7c 100644
> --- a/tools/lib/bpf/elf.c
> +++ b/tools/lib/bpf/elf.c
> @@ -438,8 +438,11 @@ int elf_resolve_syms_offsets(const char *binary_path=
, int cnt,
>                 struct elf_sym *sym;
>
>                 err =3D elf_sym_iter_new(&iter, elf_fd.elf, binary_path, =
sh_types[i], st_type);
> -               if (err =3D=3D -ENOENT)
> +               if (err =3D=3D -ENOENT) {
> +                       /* a missing table is fine, cnt_done decides belo=
w */
> +                       err =3D 0;


applied just this patch to bpf-next (not bpf), dropped selftests,
thanks for the fix!

>                         continue;
> +               }
>                 if (err)
>                         goto out;
>
> --
> 2.43.0
>
