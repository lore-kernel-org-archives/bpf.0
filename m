Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426536;
	b=Gb8drmWJkQdB0qWMuHRaeDKBtooZu4KsXM8yGeCm15A7dumhTH/8jsE486VHSAy16JNV
	 oYzMWzd7TRf5a+G02SiM7DV/SjjhPjKiEljLwEvDDFLU5JnhvBTkyYEPaLCHHY+30Jswy
	 Eq7ctgHqDbF/E55snDnb9waWFpEIN3IQ+2NXqKUBpYAA5IqsLpLEWMOvpT6lK+vEoaUPP
	 iYqy4xEudI7b+HjFsDAn8Bq4puTkpRIIr0OKcIl5YxXNysaXG+NWnLGU4ETOEQMk4vcvV
	 I7PWXPx6vXVRhjp3N9uHqjFV5g9yGfazXcQO3XaFdSra1C7FuKKuG5QzgU2mtJHI3Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426536;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1Q/A1yYM4wo0KQIiQAuRoxPsjHho0TpKu/7v/EeZcs8=;
	b=cs0Pt00CmInUDPvxLBXwttdtMNy5sxx+F1KO72pZ78EqILUBiFWPNoYFfoYphK7iGjrB
	 r6oYk8llvgse0cXoRj9jbDwDxxECvxn7J4Je4tydHWVOssd65s5y2PQIcP1D7jRPLIYeV
	 dOvLGxcuDr932EXz0ohRA6PygDMLPt783eNuYzlEFTADRHIAcS8mxKOptsRrPGnkiFSIi
	 stRum9pgcp8/6QtneWvXfvIkLocPfDN3j4JCxBuF/LpIRhqbp0quaaHKwmmNWxXYVAmOA
	 dTlaYIHMNVZ7smQFxixmjBD04Cv1ZvX8GCjvEF+ypC+hwJnCF/jJlMSotTOjXEX020Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiIVhwik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1DF606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiIVhwik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93B71F0156C;
	Wed, 16 Dec 2026 13:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426536;
	bh=1Q/A1yYM4wo0KQIiQAuRoxPsjHho0TpKu/7v/EeZcs8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=JiIVhwikjSf4GMYoMUX7OLBV/NejqFMkXJbfnJmxixu0XPNxnQQxlqp5TCMY3LxRj
	 HFNorR93EaFykuY92lef2PWfBq5msCCU88Z8T+Lb5a1f6FXt/0qq6sfi+JBC/Qmd+e
	 bEFQLPZFN0bqBHlF2BKLBOAlZWKPwlbATVso3Oc4U0eWY5zU0IrmWYllFouOkARpb2
	 2xBPa3Ru+ZqLni5Z2UOniX5uCrs19PLooCL+wuZO5s9p196dkXYQyT3XK4KYfE1Fom
	 DXsDB1uwhDirDtmJ5kmYn1AAwqd5UrW83HXL0EnoEgOEwu+CJJovmUEvTeuH96msKh
	 bdDM+Y/Pw15MA==
Content-Type: multipart/mixed; boundary="===============4965314887006798872=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c3b850abd22a5bc7e29ac8a317165d4b504e41c507e07297fec27167c54eb715@mail.kernel.org>
In-Reply-To: <20261216-token_narrow-v2-3-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-3-fdee7a31c2ae@meta.com>
Subject: Re: [PATCH bpf-next v2 3/4] libbpf: Check enum bpf_features when a feature probe fails with -EPERM
From: bot+bpf-ci@kernel.org
To: mykyta.yatsenko5@gmail.com,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,kernel-team@meta.com,eddyz87@gmail.com
Cc: yatsenko@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 13:08:54 +0000 (UTC)

--===============4965314887006798872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Check enum bpf_features when a feature probe fails with -EPERM

TL;DR: Commit message only: the claim that libbpf reads kernel BTF only once
per process looks inaccurate, since only the new enum lookup is cached.
Suggests rewording.

>     libbpf: Check enum bpf_features when a feature probe fails with -EPERM
>
>     Per-CPU data and the fd_array and arena features are newer than BPF
>     tokens, so libbpf still probes them. If the token does not allow the
>     program type of a probe program, the load fails with -EPERM. Then look
>     for the feature in enum bpf_features of the kernel BTF. The per-CPU
>     data probe still creates its PERCPU_ARRAY map first, so a token that
>     does not allow this map type makes the feature missing. A new column of
>     the feature table gives the name in the enum.
>
>     libbpf reads the kernel BTF only once in a process, except after a
>     temporary error.
>
>     Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>

Is it accurate to say libbpf reads the kernel BTF only once in a process?

The once-per-process cache is the static res[] in feat_in_kern_enum(), so
it only covers the enum bpf_features lookup.  libbpf still loads vmlinux
BTF elsewhere: bpf_object__load_vmlinux_btf() does it for each object, and
libbpf_find_vmlinux_btf_id() does it on every call.  The new lookup also
does not reuse obj->btf_vmlinux, so a token-based load that reaches this
path reads vmlinux BTF a second time.

Could the sentence name the lookup, for example "libbpf reads the kernel
BTF for this lookup only once in a process, except after a temporary
error"?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49798731127
--===============4965314887006798872==--
