Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756993;
	b=rUIEannTuof/6aoZG9w/e20f4b2MPZdYYs4u0TqYyVzjYT1+wHSJt9YoroYAfIluV/85
	 aQ4nrWoIXL7RQGbjtk2rrthTiHdKYEfKvdIDxZTzCIMXmhAiLJ/AFyFM+/HQhjeGhdfqZ
	 qBrpe9tyADeSp5ZMWG1sqw82vtYZKWRPO6PMmKhiOQEKrzQELJ2iTDE4fbOjFfvT4QEJS
	 LrIh945FdKwHjHKPh7D3uGNYUJZARGzr2LpAM8+euAB2n9kUMWFEcx7uGAZN5PEJwyi3Z
	 4E2tLG7vIHFBdhnxPFzZVDaxSlBuCvujZYCYKswwox9m13a135XppDI4OZXAZmQoa1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756993;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=JP65buqODwyanPKSqqr8sEMD7uQAgno/KA7JAPxoPB0=;
	b=npVW1/J6+ORXyopBgabMYhHtHDdjQR6Aa8DqzXVt5oHuen7Wk9mZoy2blHFw+FDLRpgn
	 cWOimYV+1OlOh9aNKq65RV/IeeT0tR6Ue/1oi0UtWUH7/6kBNlhDbEVQhxyJhP+i5PXK/
	 T7kYRbH7U0/KX6+Ga3w+rrmwUtTVt01BwWiR00UBNYRsadvadlK6Sif1dLhPxRvx1aVRq
	 0aD0/PVPgHM/PGgqCpC573n+26nmweTKjVJunravoCGXlRkTd0L8mkeL7CckhylqidfZ+
	 KNEj/Njoc2Q+VpL5AS9aY5pKR7yFBH0KVjsMOUd81kJnU1XhJdm085wAHVpWXxLDSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2d000PT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8D3606A31A;
	Sun, 20 Dec 2026 08:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2d000PT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E771F000D9;
	Sun, 20 Dec 2026 08:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756993;
	bh=JP65buqODwyanPKSqqr8sEMD7uQAgno/KA7JAPxoPB0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=R2d000PTHF5gq9tB2dHS7+5Pn+ScCjAXMsIT5DVTsf0YAyzMCEK/0Dt6UpTgwyHYH
	 ptHuAnIaay0egmaZWd3vNTMfFup7E8bu1R7Q4GuPgSF3yqSeWPkgXcz2hsXon+DYbY
	 OXOsaJDVb3jTO1jTfsxEfO5R8yxWA3BerAJoASi2YQH8RdbP83TOIMqxmJieR0Pgs9
	 UujvwgVtEEs5LGyQgWMNumuL+YShicQc0BPZw5G8Fr2EInqpJ4FRzBoISujJfFa8ze
	 5Fai3V+a9GhSRHwxWYZHU62MpZp9G/H+iE36Zx5gqMeynn2zgFasim783G9NkxRn8A
	 hRzXWDUvsgYpg==
Content-Type: multipart/mixed; boundary="===============1113162289776427385=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <3dfd6fa4df1ec8e270b3dc5b25e54f54bbdf33c394b1662a6ed8877705f8b4a3@mail.kernel.org>
In-Reply-To: <20261220081215.3950615-3-priya13swarn@gmail.com>
References: <20261220081215.3950615-3-priya13swarn@gmail.com>
Subject: Re: [PATCH bpf-next v2 2/2] selftests/bpf: Test narrow reads from inside an 8-byte scalar spill
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 20 Dec 2026 08:56:30 +0000 (UTC)

--===============1113162289776427385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

TL;DR: Test issue: the imprecise_scalar_spill_half_dead fix is in this patch,
so the previous patch breaks ./test_progs -t verifier_spill_fill and the
series isn't bisectable. Fold it into the earlier patch.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
> --- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
> @@ -1432,7 +1432,7 @@ __naked void imprecise_scalar_spill_half_dead(void)
>  	"goto 2f;"
>  "1:"
>  	/* causes out of bounds access on a second path. */
> -	"r6 = 100500;"
> +	"r6 = 0x1889400018894 ll;" /* 100500 in both halves */
>  "2:"
>  	/* Force a checkpoint before the spill. */
>  	"goto +0;"

Does this adjustment belong in the previous patch, 267da06af72c ("bpf: Fill
a narrow read from inside an 8-byte scalar spill")?

At 267da06af72c this test still has "r6 = 100500;".  On the second path the
upper 32 bits of r6 are 0, and the dead fp-8..fp-5 half is kept by the new
clause in __clean_func_state():

    if (bpf_spill_size(slot) == BPF_REG_SIZE &&
        tnum_is_const(spill->var_off))
            continue;

check_stack_read_fixed_off() then fills "r7 = *(u32 *)(r10 - 4)" through
scalar_rsh_const(..., 32), giving r7 = 0, which is in bounds for
single_byte_buf.  The program is accepted and the __failure / __msg("access
may be outside object bounds") expectation fails.

As a result, ./test_progs -t verifier_spill_fill fails at 267da06af72c and
only passes again with this commit, so the series is not bisectable for
test_progs.  The commit message says as much: "With the previous patch that
half of 100500 is known to be 0, and the read would no longer go out of
bounds on the second path."

Could this one-line change be folded into the kernel patch that changes the
behaviour, leaving the three new tests here?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50601664291
--===============1113162289776427385==--
