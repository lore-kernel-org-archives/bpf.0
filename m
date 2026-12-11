Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031226;
	b=nmva/YIw1c40Hcuskoacv7d7/45F5D7QUMR3e02t3yBcPKyIrYltN3dwY9wND2jQaOKP
	 A86ylYXB8+03p7e4lg+HHph7TTvWE4Vzfr0QrCkk9Z5viZziJMBmlc35jU1Xj9ytm3rHm
	 7rWKt/fwz2k29ZPkOA5GPahRoj4lklr1ncEyhRm8j8E569c7+KT7QddwCGoqMVW72rj2y
	 nJLPi86D6IwxJsLvKxFEDfOcqFW/CgXsXRkxP63MgNGphoFJfARNLp+4YAIo0zPcAeMrk
	 T/vu/5IXV0Q1D7I1qgzijtvSPgYyGVBBIZE66BJ8lCy+1uLUMtegV1EvzEKC2Qf2Odg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
	b=el+kE9SlQMt9QceDHxmok7nOwUGeXw8EwbigYzcxaMavELzvGm/4631p09mzyvcmpACP
	 NNlkCHvlEvOZvuw7FiKHvKmSo9dMgXlLIepaUMCc/rd0D2J5h/0EwWmpqe5DC9BHCA/TA
	 MLCFm4B3jtsL5vIT/DsgHPNmUgIpDIWUqy2x2DdPxE7CvsA/2x7E97fluBntf+b9Wx1Ue
	 q7sVqiRbJ6sUP+hZvRZJLZ7b8mJEOamXVrjgwR7ZXJa6boMWw5ftlIMrU4nj1izMhxN6b
	 mK6FVcg6K0Ta45LoOWTbwY3P3zYUCy+YSI3vX/siwQdxNLzHuPlKJADiigR5ynRRSDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2Msamrg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B52D606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B52D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2Msamrg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1123496f8f.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797031220; cv=none;
        d=google.com; s=arc-20260327;
        b=hH9KUYGBz0xEauztNc00PQ1fnTu/Lf7D60RChtB4jTsaZ+MIBDCqavFq3XH0QgwwZD
         97nEDf/bH41WOAWxTHxnbsLWFa7pyYViONoqZeT5bOV5Pv6X0DdEM0/pYWV5ui8agoqA
         QXleVE9VTXYpYafjH5LJYhDVuKmcVnJVQqbgdOHGpbuRTynjAOFBAMpQmbMZQxcRMVD4
         7RY/fP+LC5IoOpfZCsSRIZS9OwIRCrG7Vjcrn7gt96YFJYdnCCWd5iYATjH+/9XZe5XA
         5JQayOQeo+ffPk/uoNErKgLorUCVg/4EJt5kLrYfiuIEw24gwDOpv7VwDb5MlOq5mh0I
         lnTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        fh=ykiW4zWgTlcaTmDxIJFVPQGYapK3LEboU6Cn8A78lr8=;
        b=c8rt/crR7UGY5jxcODup6N0KTy8sqq5XZunydsNEteCu5hlFHJOnQlGDghKGjlwwJ+
         6qAtQyEH+AkFvIBjrGVVpZ+DK/J6tPKW5gntcWs7eUVDh7c7UP3+kpNlLkD5vQRF0zDY
         bXLk2zM0eh8SeCz2HrqKHENnkadcvY5S0NoTTVYFmUrK5/icG8tArolSn7Op3Nhz5zyk
         nrApV88gM67kPK5R+lu3GEetLcdXAmAhxfnLBF8tqsZEkUSSpOQ51NTC3e3neb69KqrW
         t9WI2dFZjWwhCgCFs9d0FUvS7C15ucmqTLwHa+0CbuV035U5QWAJP4aN3vZpVFMe9p1k
         /b8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031220; x=1797636020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        b=T2Msamrgd4cwk1rBOoDZt8nJHkVXi4O1rivPMoY4KZIITEZOK7+KVlGMAeEeZhSB9/
         J6cxHeVtVAJsHMmoKShjNcDYO59/DMQFnwkk24Io7+7G06hk8jvY9UAEO/moQz98AG7W
         ck3HaHrubQ9XIt/jZTmIyeWpnADEP9HMYDA2vVCIJyI8DR5J0Igp+xRWbnLZVZwm+VDr
         nlxIIfnHes+WEPTT2b2QkZF2f7WUPoJcIFRgN5H/2Tc6/K+NuMjC4UBY6V6hpzFpN6Hf
         A1yx2zr7O7bx53iP4o8ihk0yx2w59Q5NyByBaacSHx9HI//Dbxz+/idWFlhtyT8RcGls
         NplQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031220; x=1797636020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        b=UxTTmeJoKoq6eOtuh1Nk6o3Q96Eeh+/juMt2Ev4zJHDFdkEkkK+AssGDn/Rj1zMwWa
         CDojO0nvp7tHVXG21lI1LY+CEDa7boznzB47BPnv9ilkEdIPDHyexTuDCY4Faq1swoUl
         4ZSZ96MdGePPgtKTCfc40mwW6w2ebyUY6cZRCJ+9ZUkSppUvZ6mf/8Ojjn/EB+XWJC0G
         pq2dpY7tU//TtkYYW4e2Snlmr83J16JH1d/+7Udm8BaDjt7JuV0333uEcSiXxYvBjVCk
         AfL5EVMG9dwlRUuL1DfTHizoz//zeRY2ESBL6erTF5gcSk01EgMcGK5pzJb2bVIcio1t
         YYbw==
X-Forwarded-Encrypted: i=1; AL+hErHXb3r64Ftl5Uxa8d855aIVXk59EPZkgN4ZaQQpQR4x5sepxvEf+SqU3YPxgNh6DT7B+aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtU1SwFV707uVGjF0JUztnLo6/lcTdVv34UqpnsJRUKdnle6LT
	cWs3kYET1jd+zq+xx7p2Aum8jAe52nDXL2ZrBKIVGgF3Vg+TeUHfjVzsqStcgESQb53nkvFR8gd
	6jQjlwyoXLpTXfl8wXNS/XzktKKkiy8E=
X-Gm-Gg: AZFdTZcKSiUE7TVfFY9GHryPr1gWvhF+nSwizkvsoLSST5BzStHI4lJ94mynYudjNoJ
	2xklEefKdYJhiT9089uspXJ8/2fw8rIMb0EbjaAL5Xq5558JJN0aTuJZgRkmcsOiDNg0F08D5lF
	Qz7JZjJr9emIbN39NQJNIJ9P/S+UrFkdGQc+8JAcR+VGKQ1sX7B4MO00XP7T13tOe1U/MmuKg4n
	uKHSBl9Eo2x9VPhVOAINS9PHUQxQp9TtSLiNAJMwK2+hWB/smYCy+X2csFL3+uot14syv4KhtWo
	hE78pBra5qhZN7b+wsqBNvCOKhDTVsClN23gi4lmLihL87YpcbB4b/WF1N+wv+DDfUyOm/9XAvX
	Ourku6VOQ88DuwfON/W8l0YUADLENm7+c1/3ENXzcIUJMgK2OD/mdQqq/EPfpTyltYnxZ8licaJ
	sdvL9/reIQBD7OxSr46pBnPotAPiUnfO6xPSXAKRIqhQfE7s08TMVzx2K1U6vh
X-Received: by 2002:a05:6000:1ace:b0:4d7:a608:379e with SMTP id
 ffacd0b85a97d-4e33e88010dmr8491021f8f.25.1797031219596; Fri, 11 Dec 2026
 15:20:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com> <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>
 <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
In-Reply-To: <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 15:20:07 -0800
X-Gm-Features: Aa3M54pCFk8EEqYaj7h7XHNmt4fwA3YqleGYSA5L6GtIurdFiwy2PSg6MUaZU3c
Message-ID: <CAEf4Bzb6U7op2t4Z3h=VgkQry-z1iF3vWFrdEzWpS8MZDmmmbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: =?UTF-8?B?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:32=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu Dec 10, 2026 at 11:51 AM PST, Mehmet R=C4=B1fat =C3=96zkal wrote:
> > Understood, I'll drop the series.
> >
> > Andrii, one question before I let it go: btf_validate_type() already ch=
ecks
> > the type ID of FUNC and of every FUNC_PROTO parameter, but not the
> > FUNC_PROTO return type. Patch 1 only closes that gap in the check added=
 by
> > 3903802bb99a ("libbpf: Add basic BTF sanity validation"). If you would =
take
> > those 3 lines on their own, I'll resend just that patch; if not, no pro=
blem.
>
> No. You'll get banned very soon if you don't stop this spam.

We do have *parameter* validation for FUNC_PROTO and it seems like I
missed validating return type, sigh... So at least for consistency we
probably should add a return type ID check there. It's simple and it
fits, so I did apply patch #1 as a stand-alone fix.

But the more general point Alexei is making stands: libbpf doesn't
guarantee to survive any specially-crafted BTF (or ELF, or any other
input) and you shouldn't expect it to. But also in practice you'd
never do that, because you are dealing with root-like permissions and
loading BPF programs with custom logic into the kernel.
