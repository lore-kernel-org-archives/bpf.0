Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248616;
	b=YDAdg/WFt0A93ez/yTj+C/GAzvxmRmjkIS3PyEh+YZoaKFNCZOTH9OcKswRGOAXK9cpF
	 AAyBLfiNiB4xCKMM4IPbuKuSqx3NIiooDMYpbFVt7pFAMsufdgdP4UckWxOMK7dZMMUhP
	 zVRDbvZytnDjN4Fp/c94IpMea9ZOupiP4n7K2XI267BpWIrKqjmsUy2MO9YRXXPJLAhos
	 06qWWRYkFoIupM1JbBo2TT6tuo6dwgYFyWSKEFDivQWRx0uxZX/6d7PvSmUnzLai2sVPZ
	 ZCBUl6UwwJJouu9AQyKofIHv0btdidQJ+/9wsy6Y/m9eIXHoTKm2Nji0qxNwcuTKxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248616;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Z7aOKnYHyV0BRH+2jpIin1t6JbNUsecuDsvd8QX7z6E=;
	b=P6gKke5kvqNdPDYhaHyLqszdJrlq7N1ZqDsZqV0SaWQQA0Tbi4XpfMEoeGD4IcvZVvap
	 nzZi2t1N3WTrofGTY+2ip6MJcZnsZ+n9eqkaqDZ0Rx05STkdM5e973OM4+IxqVqssdPE/
	 UItHj9EMsCD6g/XDeXmRexFPmLtQgNdWWhQbJJQxKI+YloIyx8C7T3TcF5oVh6oFg5E6U
	 vn0wHIq74JQo+UiPtv1mWpoHx1cfCZdQfm8xgi2CgBKxR5kIvf8u4I104A6FgchzUstQh
	 HsIDIyULNc/RvtKfWyfLdZKbBY9sx9aUFj/9HjegC+oAlk3ObdfX/r57IoObBc6HyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeHxiUFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6671F606A330;
	Wed,  2 Dec 2026 21:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeHxiUFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE75C1F00893;
	Wed,  2 Dec 2026 21:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248616;
	bh=Z7aOKnYHyV0BRH+2jpIin1t6JbNUsecuDsvd8QX7z6E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GeHxiUFjtSu4TelwBhd2uC0D3upULuCmKopx2uY4sKF5hkLSTy1yYcZ0Omw9C5GEd
	 SQAW6es0nl12IV0D4xbsmSu65sFZJiojuGQ/MIOJc0eRYA7vOYFIv15c+rflfCaWOu
	 d8qvnCKLsoZ0wMASgyrsOoM7IoV1SMx8AQHTpVC0U37fqjkARx2PG/HKnTqgU0iwpx
	 ntC3Q3JznNCjS2NCPVyKSIYGA4TID+bLHQFF34NqBAq2ronODry3yUUR6kRiuEkF7c
	 tKR2bYzGdSRLuwMUBHu/1iLpmMaOrJRiVIcybI27xvUvxoMN2meqdH0ALXNRZJ/7WR
	 1sQaxelefOajQ==
Content-Type: multipart/mixed; boundary="===============3952381988109924616=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <20cb5b52d1079c09408fe480246b5047619f4ec871cfc7cc1b7f0ddc3545e8f6@mail.kernel.org>
In-Reply-To: <20261202212151.1288936-2-tweek@google.com>
References: <20261202212151.1288936-2-tweek@google.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
From: bot+bpf-ci@kernel.org
To: tweek@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,shuah@kernel.org,sidnayyar@google.com
Cc: tweek@google.com,alexei.starovoitov@gmail.com,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:56:53 +0000 (UTC)

--===============3952381988109924616==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader

TL;DR: Possible regression in gen_loader: a strong typeless ksym that exists
at address 0 (e.g. __per_cpu_start on pre-6.15 x86-64) may now fail light
skeleton load with -ENOENT, unlike regular libbpf.

> diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
> --- a/tools/lib/bpf/gen_loader.c
> +++ b/tools/lib/bpf/gen_loader.c

[ ... ]

> @@ -817,8 +817,10 @@ static void emit_relo_ksym_typeless(struct bpf_gen *gen,
>  	/* skip typeless ksym_desc in fd closing loop in cleanup_relos */
>  	kdesc->typeless = true;
>  	emit_bpf_kallsyms_lookup_name(gen, relo);
> -	emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
> -	emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
> +	if (relo->is_weak) {
> +		emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
> +		emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
> +	}
>  	emit_check_err(gen);

Can this reject a strong typeless ksym that exists but has address 0?

bpf_kallsyms_lookup_name() returns -ENOENT in that case too:

    *res = kallsyms_lookup_name(name);
    return *res ? 0 : -ENOENT;

On x86-64 SMP kernels before v6.15 the percpu section is linked at address
0, so kallsyms_lookup_name("__per_cpu_start") returns 0.  The selftest
progs/test_ksyms.c declares:

    extern const void __per_cpu_start __ksym;

Before this patch, the BPF_JNE/BPF_MOV64_IMM pair mapped -ENOENT to
R7 = 0 and the loader stored the correct address 0.  With this patch the
pair is emitted only for weak relos, so a strong relo reaches
emit_check_err() with R7 = -ENOENT and the whole light skeleton load fails.

Regular libbpf still resolves the same extern from /proc/kallsyms to 0 and
loads, so the two load paths now disagree for zero-address symbols.  Several
LTS x86-64 kernels (6.1, 6.6, 6.12) are still zero-based.

The commit message says:

> Enforcing -ENOENT for non-weak symbols ensures missing strong typeless
> ksyms fail at load time on the target kernel

Is it accurate that -ENOENT always means a missing symbol?  Should the
commit message at least mention this limitation?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46976797079
--===============3952381988109924616==--
