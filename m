Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796441;
	b=GJERX2howI/D/fLKaHdmrnJ6ud+qFEH81zbdrHTWbh6uKO3Qu/lUeyFC5TBn8MRwEhXE
	 Si49XRez0uZgiset9/Ppm7T/W/KJHehg3Qsdb1zFMF3sIGQ5B/VVl5wAkYlB/9IR4GZGI
	 GvdBWryZ6VSZJ8y7BltOVmvjgsM7ulw4WDwvqFtU4LoLieyWWhPET2+kHn459Y4mnHW1G
	 eUSyczguDFKKd2+G7nPSyTGv1QZMVEwAD7gn6rQ3TrW8GMeD9oPDPcU2ybhQZQpDLvLfH
	 jEo3yywanypVHEJ+bDwGiGQvIGEnmRcw0YDzcxohSrpY1AOTwJ2jIoKGdOVL3Y3DTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dlf58lyWIGS/yJPxgrJWHN2qDWDk0RKzg7q4rsvyLx4=;
	b=FzUhClJAKYyVG/CukQ8UAk+qD68uhiMeVCxk8O6xOOkjUiQs5aIMAOG1rWV7qEVXQeNB
	 HuUNsMRp4Kiomrf35IytowW6RRixMtfeOGdJKWa7wp4s41gd5OYDBoRTUBgkNvADpbGLQ
	 i4GnFl1rNg1lrypShNF9g9K5ZgyxyOU60NmDatY+hDk7bqAGyOC6Vw4pOJGEL/qN9wt9r
	 2kcQflM7yUZfMc6CHuicxSkoiG+wtuAbeuuYngeP0z6EP/Olc8PLtEtpFzEGjrLahDbAB
	 6UzrhB9iEUP9pjPpHc1vbeC4FQ1xU9uCVjq6Glj6tH6AICk36lxFgXOgR7ZCwVCvm3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXmuHAKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709D5606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 19:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXmuHAKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7371F000D9;
	Sun, 20 Dec 2026 19:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796441;
	bh=Dlf58lyWIGS/yJPxgrJWHN2qDWDk0RKzg7q4rsvyLx4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DXmuHAKXNMlxvd4Y03nAxWJP3LqF4YZQSOCxI1nZ21e3lzSP5L83VWXVkXiKotczW
	 PWuvsSxLhyh00JfRwlArIRJkmwLz9KyKcyOnsfs6ym1D0+Bm9ymqxMWoXTUsrhfChB
	 H8N3Q+dwma8rSgVd9+WVdcQM+qzs/WXSa7q5nLoxGwCsLSgVXJF60ibqF39Ivu5h9I
	 J3iEM9xPwXStJSJyTkFC9cZVQ667BXCp5WV+E0saC7+nkQR+lJg3x9J2s3M0ntF92R
	 Qe8PAR7W9drMlS7IXrJRyXtduZ59xaMMa7UFritxKnlg3e+DKPbYH3qM/FUpiH+lPH
	 LS961vLjRfOyw==
Message-ID: <sashiko-outbox-280651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 2/2] selftests/bpf: Test narrow reads from
 inside an 8-byte scalar spill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261220193845.4016153-3-priya13swarn@gmail.com>
References: <20261220193845.4016153-1-priya13swarn@gmail.com>
 <20261220193845.4016153-3-priya13swarn@gmail.com>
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
Date: Sun, 20 Dec 2026 19:54:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: dead bpf_ktime_get_ns() call in
  fill_2nd_u32_of_const()
--

commit 1c046ef5fe6605c4278dc82aa2e5d037913fb79f
Author: Swarn Priya <priya13swarn@gmail.com>

selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

This commit adds three BPF verifier selftests in verifier_spill_fill.c
covering narrow reads from inside an 8-byte scalar spill: the high u32 of a
constant spill and the third byte of a spilled range.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/to=
ols/testing/selftests/bpf/progs/verifier_spill_fill.c
> index 5f185ba1a4111..87bfd96cc63c0 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
> @@ -1512,6 +1512,77 @@ __naked void fill_32_bits_spill_16_bits_bad(void)
>  }
>  #endif
> =20
> +/* struct { u32 off, len; } c =3D { 7, 1 }; c.off is dead after the jump=
 */
> +SEC("raw_tp")
> +__success
> +__naked void fill_2nd_u32_of_const(void)
> +{
> +	asm volatile (
> +	"call %[bpf_ktime_get_ns];"
> +	"r0 =3D 0x100000007 ll;"

[Severity: Low]
Is this bpf_ktime_get_ns() call needed in fill_2nd_u32_of_const()?  The next
instruction immediately overwrites r0 with 0x100000007, so both the call and
its __imm(bpf_ktime_get_ns) operand look like dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193845.4016=
153-1-priya13swarn@gmail.com?part=3D2
