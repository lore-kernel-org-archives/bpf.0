Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836794;
	b=2UoEg10f0+ccqZVhxyfXt+ZolTL2iVE0fCkRK8BAzRZ8NNW+Fc+5+gjS3wu7gj+9UMxd
	 6aHEifaMtvgMqT0i2HPeWc3aVluWsf5c2VWLfBxrz8RYBfjoZrXfBOy87HVSJ8wqGv8jG
	 4akubajOZEm0bnJbsZQt7Vcu3tsDkExZIv6kEfFmJLElARekFMtO6FJGGhUmJ096iCzgY
	 B/pCJP2/Kjg3o9FKhoXlV7YYlBiK0z+718nYSlmJ6qzyg4oZOkrVyTFce9B1/bM319j49
	 IU4mwPwYnyEgjmqCKvLT9c0uSSy7iioPknEb9fENebAXjGL33tyMA6Avw3mlHzdFY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=he+jO1ZHe2+zz6S81uTrTfaLnl2nrKs01a0YcWb7MUg=;
	b=a014jbrPXBj2H+P4BeVrca05n9LhN6yYLESPmbsTTJRpr8bb3o5ZRrrBEDSSeNH64JKs
	 39VeZoBu7R1qXdYndOh4BTBec6SzQSN13hubvfSrCFz0vNbJHQYqGwFtXsr2je62bG9DB
	 Z2fqtzpMOdWmwmLw7XWDvEfbbyiE/y5BSrM7QBLf5RS2miHSyBZWPWJv8PPD0CWLJrRGi
	 6zQf5wEImhPhcodq6JC6P/2n1Mm7DNr+IJP0NeJLlUkITv3nyhd3looTKEaDAb+KqZQ7w
	 6rTPEnoYEg+Vb1UlJV2Skm1xj1+uTnA5nuuITRN+YB+z/1+CW0Zi7NyyPCg+ukqRXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdfTb91z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50BE606A692
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 07:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdfTb91z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304131F000DA;
	Mon, 21 Dec 2026 07:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836794;
	bh=he+jO1ZHe2+zz6S81uTrTfaLnl2nrKs01a0YcWb7MUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fdfTb91zQrn5pLQn6Hfb6WREkpGIYATCW1Z09iViWyHbybKoSkBA9XLBL6/1XrT/v
	 0HEUePJoH8fc71l2hh9aQ0Dw5RrXhNv0GuUQGQybA/r9onmrciOTsDT5ZLznmNxai+
	 4dWpNewcOoeLRlXYDRT459rdyDc252N+F7+o/CFmrsaXBadM7xzxQiWWNEn0sMj4S2
	 1UL+jcRSmCFNVWfuIO4ObIkX97gK/6++JtRokv0e1ORVdm0lFlXeM+kDdTi47AIl3e
	 9F260vNBUjVTVdClM403JGL+yJ7QUg5XWRE0e2aTLre83Dqcn8ULUZDZFYuwv+0Vcp
	 6WKP9YSJc05bw==
Message-ID: <sashiko-outbox-281059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: Take a char in bpf_strrchr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Ruijian" <li.richking@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221065554.10647-1-li.richking@gmail.com>
References: <20261221065554.10647-1-li.richking@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:06:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: bpf_strrchr() char fix still fails on RV64 and
  LoongArch64 JITs
--

commit 9efecce85deab7a436b72ed9940959984c550e16
Author: Li Ruijian <li.richking@gmail.com>

bpf: Take a char in bpf_strrchr()

This commit changes the character parameter of bpf_strrchr() from int to
char to match the other string kfuncs, and adds a selftest case for a
byte with the high bit set.

> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index b35b37ca09f0a..1ee410de90f81 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c
> @@ -4228,7 +4228,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, c=
har c)
>   * * %-E2BIG  - @s__ign is too large
>   * * %-ERANGE - @s__ign is outside of kernel address space
>   */
> -__bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
> +__bpf_kfunc int bpf_strrchr(const char *s__ign, char c)
>  {
>  	char sc;
>  	int i, last =3D -ENOENT;

[Severity: Medium]
Does changing c to char still fail for bytes >=3D 0x80 on RV64 and
LoongArch64?

Because the kernel builds with -funsigned-char, BTF encodes char as an
unsigned 1-byte integer (BTF_FMODEL_SIGNED_ARG is unset).  Clang builds
BPF programs with signed char, so test_strrchr_highbit passes '\xe9'
sign-extended in r2 with non-zero upper bits, which the verifier allows.

Both LP64 ABIs require callers to zero-extend unsigned 1-byte and 2-byte
arguments, so bpf_strrchr() compares sc directly against the register
without masking.  Both BPF JITs skip this zero-extension:

arch/riscv/net/bpf_jit_comp64.c:bpf_jit_emit_insn() {
    ...
			for (idx =3D 0; idx < fm->nr_args; idx++) {
				bool sign =3D fm->arg_flags[idx] & BTF_FMODEL_SIGNED_ARG;
				u8 arg_sz =3D fm->arg_size[idx];

				if (arg_sz =3D=3D 8 || (arg_sz !=3D 4 && !sign))
					continue;
    ...
}

arch/loongarch/net/bpf_jit.h:emit_abi_ext() {
	/* ABI requires unsigned char/short to be zero-extended */
	if (!sign && (size =3D=3D 1 || size =3D=3D 2))
		return;
    ...
}

As a result, bpf_strrchr() sees dirty upper bits in c, returns -ENOENT
instead of 5, and the new test_strrchr_highbit selftest fails on RV64
and LoongArch64.  Zero-extending unsigned 1-byte and 2-byte kfunc
arguments in both JITs would fix this for all char, u8, and u16 kfuncs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221065554.1064=
7-1-li.richking@gmail.com?part=3D1
