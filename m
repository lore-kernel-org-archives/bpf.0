Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=liHLdHjitJaKhf9Z03r3Oyn3Z7J6RpCWSkf5l9H0oRudxGCyDQsvLDUOzgb3Od4S+UzS
	 G7FWyTb5xj8RBONSfIywWAUjS5HZGqkJ5Fie3zHCJLkz5tfIr8JKQEAiP2x2j2T1fdhBL
	 XYakpp1xXwbzFBCYWSwC5gUXuPyVh09ILb48vF5WLWepDgfsShUTmtXABAZzSzpOElPOp
	 szwiWHn+iqtZoImv773cVD1LPzaKiAjQSYAAJnzV/Ahj9RLN8gmYveINvjpAHWeW5UsXn
	 NwKxbZqfLCoxsqJsgxqNmVHDG/1u5Dj3pfExqiPH0aWceWF62K5KscffdQ6LLajHz2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=Q3u/u3/fi1KtElJKt9+/E5N1dT63/h7Zdp8Jf4ikqPnXP2ohCUi8ABFni5uuqdoiLw5R
	 QdnaKJnme57pz4eAXg6DMcbQjllkBUJKeOOR6u8qHD4dyh77MCOLuCXJ6hUY+2lMEWa3A
	 FaZ1cFLUxhuIAwNqlzZeqAXln7lW3MQij7bSOlq7lxNDE7pafazMDyD8mj991JY4HWguG
	 95KzHtTX/urmiWtsAnXkIHf/A3QKu36OmaAX3xvjNCKhqOMFh8AQRClB5zEOTCfqjuFMq
	 R4wc/sjUb/QaAaPaE2ux8jfGvkKDpLP0a9zgtz6Tktq1ufcBjhS6pPqAy5UZ6LNFHWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D030B606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D030B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso11412735e9.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=qFXxgCq07pQ3GJ48/4UFdCPFINqhfLED88sgBoAwpQMjeOw/WYYAHjW4upf2XITej4
         47BqEJ3gisRwxv7Fm2AnXLHgoeVB9Xkuvya29HCwxvhx5snbadA6rXgWdZ5fNkoP78ag
         EUeajYJ4zDkzOjTIdRk8/7SfhOKHGHyurgWRn/CTXaZI4Tj0PmlxrqAo6VsRJyUc8bqP
         Z8wAiiAR1TucaDzKBUto54YXUAyKQOrfJjvhheiAcYTy/R2fimaTU1w3qv/vPC01dmtP
         eFUWB11/IVrXxf6Uv3zDPGETKiFs1BgeUcIytCW9XNKqzJdOgfmSFiGigClFztn86ARb
         Dr1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=G382ohPtrFCc/QTlOVEy0wX9+1hoZuHem0QL/4XA38E=;
        b=mt8z/VMgFihcUuReolpN9ce1Hdanjudpp5FYpMq9ghBkM84tFEJWemPZZgLx5XVOhC
         Brw1JayRwF33pMXEh/rD+ouBEKHBounpKKmBCqrhWsY5NPT362RIE/kaf7//ML72J/bR
         JPhfwJlMZF4fslNeNnRkUdu6W+n+enu4DkijEUzIH3XNJWbOx2Eo2TAcNTXBo0kcMoFi
         YLkgLuUnEhFrJ2yrCaoyjDhlb7jiGdrlPvk+zjexq5SxFguwMS00fshoaSxgJsLreAED
         3HtiUTMBwahELr01HkeFXiHjnXZtOQMebhkGMvGPEMB5JBHcZqgavdfMA9YapsWwh848
         OU4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=VgKSx7U4D7cmmhc+Gohyv3fMGJupU4D/f908zZ0A9V1fhYCPFJM7SXowbzZECj3gQL
         evfjpicuEb1L8hbFi5NzNJ9PBkC2gVWCuaZteKAA5gIdBG56kNmOUpA2vBCAEeIFkl6o
         awuGsQBQ3quWoKFeq/NOPbYe1669NBG3i6N0KWJ/pIiXrrDShxGMvI0tBnjB41m5c4YU
         mK7N7Jv8JRB5DQDPPF9FaB1oYoahoJ01uXP64IjI0KGjqslvnEYPsylRChjmEIYgbkVw
         cMbjLaYfOZ7vpYrEsKYRyxo0prmQLh3/9XLmlDzl/RPSk5WKyR+AVVSnFrIz7bo7HiTC
         kifQ==
X-Forwarded-Encrypted: i=1; AL+hErEihloB2FSV7zvtyQPfUR8d4A36gCWLfuPJViWKiZuF5/bAOKote9GrKcXWlxXJlR3tcz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x+Z0SlvIPrt19RhkUM56Sy2pgQq6mykCzzRs+sqRcYPuyek/q
	ibWVPFEmxf7M9DbVtj1OfE7O1YUo80Lg9ZW6T3dPwZawmYFRKto27Xo0OAZF3kBHLW68Mh9pFl2
	8UlygB+6WAd65Y7iVrcCcgPa7JqHgGu4=
X-Gm-Gg: AZFdTZeSZQnj2dNb0TIkKbpQvw9x3+2pHSukmoPhibcemoUuzLY8g5NqJLmk47zO0TS
	qKIARMBmhKTfCEmrc7Qoleb6GZHUkw4r+39Imb13MboCXcSeVoiNqSRaEWX2LZMLvs41Zg4tB5c
	S9TRN6tOLXDolO+zC5tm9XZux16XvhkbQg6MSxyK7ZJvspdgh895JChOzIURhlTcg3G6oMVcVHy
	NBK++RRLKnMOW/3cMvG87s0Dt8fwuAO8HddV4FPKalBoyKJso+hyUgPwXcGm+5PF11k+q6Zs1bp
	ZM50uLXRuOm1BdfERPs1JbydzN+vEbOcIRZDcQKszrHQWW5Z2PgekOr9ikk2VYO0V0e71sNs4NB
	FHuFvLDIXtfTgQFelCi0OhbESW3rH/E/7rPwwZIwXwW3KGXJWRU7ihkc0T5XCUpr0S0CODt+0ZP
	RBVIkxVKzYmFzgAM7tKPdfrdmpx6CgEwKhhHXX0Rc=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
