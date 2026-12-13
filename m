Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202404;
	b=qGe8OfB8NicqQjUbQ0SkQd7ZzJThXd3oX29XiG93+MbQx0d7/54QSQE1giRbFtTOrrJP
	 H9tZ7cp4aZ+eFi4B9GVnziv889SgQCmit9xSlOpk31ViaTfOvakRTFS5h+qBzRuZt7cPK
	 7HimYGlKGSYCyYT/hUsAbbyPlqGo4fKwItEadeM6QgA9g0R82fb+96DTsnUQ2Rt6+901W
	 fdlgstioYaR4uMc5xG3qbspA3zrZk5Raaah73eXfI3qvZ/LyXoJqluXJqujWkC6CjHYHm
	 g0uvorn0UKJZoTFcAUl88MqhCScl7uQqH6L6BTumyJFByascmNJraAC+pQYgu5WWfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=omFB4mcxdimA6j67Qla0fGEHebbrhlJm7oA58digYdE=;
	b=sAg1rhjq3lscCphb+4+1PlcsZlhUuNPvXVi1/T+z4dwjhSnMwnM9bgbDgPyN61gEjUix
	 RpVQIn1xNzFRfV8gBs/794Jx66sVOiJIc2XHGRP8kpa/EIr9dzn8cwb1JxbJkpWLhePgo
	 5OCKxmrRPTFflunKQa9SzbZZo6XvTe7nGxqaRRTsKr4XoaE0VOlhBOF+MwooDHOomyM+B
	 LlpJS//Sc9ejdnWnGt+XWcD9xvDg5VOMF/h/aReFo3HqXLH4bJZ8ra/rH1P18lO8ivUmn
	 bvmQQui2InKlWPlQWIJwwAi3hKvSe4iS050atFOKjJb05hmm9dl23l06yqWqjwU9Suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOf1gSXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D368F606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOf1gSXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524CA1F00936;
	Sun, 13 Dec 2026 22:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202404;
	bh=omFB4mcxdimA6j67Qla0fGEHebbrhlJm7oA58digYdE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AOf1gSXI0iKMKamUlFYgcO+Wwgd8LXJqEqqYjasU/IcUZLLgfdqvypqV43zlDYwIZ
	 TT7Q9AJ5kdORNwrtGDblzQBxEE4167ofWIlZVvm83GP8aRDidpssC7Syr3xlQolehq
	 mV31CLoUO53TzblYc1rnWZS3KJsgYvVwB7erOW+cD917HCCXhZge/FNVE5oEtMcYXh
	 rN3f6C3ig1l5KnCIiu9t9yrxfMSXLq7yw+P+mqsoV3gtFANgRG3mrTTFHVXf3BfWoh
	 uiR32CbM2WXXZ6acFAK74na4ZWP5TrpTs3agQubplW29fCy/YkbiToPGYi97dXV35A
	 GYLW6bBV3+Aqg==
Message-ID: <sashiko-outbox-267385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 14/22] selftests/bpf: Test the rules that
 remove errnos from fmod_ret tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-15-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-15-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:53:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing __no_sanitize_address breaks
  fmodret_retval
--

commit f798c92a66e533c93f79d7ba8015776d26b346a5
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test the rules that remove errnos from fmod_ret tags

This commit adds test functions to bpf_testmod and expectations to
fmodret_retval and fmodret_untagged to cover the new resolve_btfids rules
that filter errnos from fmod_ret BTF tags.

> diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c =
b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
> index 7765a05275d65..0abfc30fe1667 100644
> --- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
> +++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c

[ ... ]

> @@ -94,8 +113,8 @@ static __used noinline int bpf_testmod_retval_effect_t=
wo_regs(sockptr_t ptr, str
>  }
> =20
>  /* The callee can fail, the pointer is loaded, a path goes around the un=
lock */
> -static __used noinline int bpf_testmod_retval_no_effect(struct mutex *lo=
ck, struct mutex **other,
> -							int value)
> +static __used noinline __no_sanitize_thread
> +int bpf_testmod_retval_no_effect(struct mutex *lock, struct mutex **othe=
r, int value)
>  {
>  	if (!mutex_trylock(lock))
>  		return -EBUSY;

[ ... ]

> +/* Their callers decide which errors are left. __LINE__ keeps GCC from m=
erging them */
> +#define RETVAL_CALLEE(name)							\
> +static __used noinline __no_sanitize_thread					\
> +int bpf_testmod_retval_##name(struct retval_obj *obj)				\
> +{										\
> +	int value =3D obj->value;							\
> +										\
> +	if (value < 0)								\
> +		return -EINVAL;							\
> +	return value > __LINE__ ? -ENOENT : value;				\
> +}

[Severity: Low]
Do RETVAL_CALLEE() and bpf_testmod_retval_no_effect() also need
__no_sanitize_address?

With CONFIG_KASAN_OUTLINE=3Dy, the compiler emits an out-of-line
void (void *) load check (such as __asan_load4_noabort()) before reading
obj->value in RETVAL_CALLEE() and *other in bpf_testmod_retval_no_effect().

In tools/bpf/resolve_btfids/fmodret_scan.c, decode() treats any
void-returning callee taking a parameter-derived pointer as a side effect,
so text_flow_solve() discards every error returned after the load.

As a result, test_fmodret_retval fails under CONFIG_KASAN_OUTLINE=3Dy:
bpf_testmod_retval_checked, bpf_testmod_retval_compared, and
bpf_testmod_retval_open lose all errnos, and bpf_testmod_retval_no_effect
loses -EINVAL and -ENOSPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D14
