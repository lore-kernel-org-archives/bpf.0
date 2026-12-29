Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546629;
	b=p4Ejb3ABTQa20G+ipkEABi5r3Osw8qdZn3qScZPAqxz5wJWe1aTHmpNyhsXqiOid+KGc
	 JB2QHGnma/SRr1ECv4kr0K5OwGG+poePxpFQGpU6G74oRMikL/e0SXATz3HLWLp1gTTAQ
	 MF7rs8q2ub6aI7Z8QH7r//Bt+7cNZGbH32mGOFwryjhxLiqg3TPgzxSmyVYYaiLDLic7F
	 a+jhFZytpjbdZr9Wl1aiY/MpmUFHaT6sVk24CQgxXFRQ2u9ZDk2C16e5pCWjSjPY6R3IE
	 UExMwn6qm5BQd6AOi3ttlT4zyoTdjHV69VPNLEUzLZEp3TC5U1sZRstG6BxS/djug+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o3M1fYHnCqSAevsinsuCcI0sMo2Jvb9+VW3HMepQF6Y=;
	b=QlVX5UpRmQG3g5HXis0f2ifobkNZFPGM8gXakHtIJWkwoFbg+0AMpsvuNb1l7W+k0qi7
	 gCtcjZMiy8dPv1lzO/wbETNmsapuFpI322KZW66zfrKTY2b/oTBUZWfo1tMAyzzc9fHBL
	 MnLk99d3WyyIkvETBDyc9p1WfsOFj6aQ2pwW//AlQHKM1G23Eoy8B6hBMjKdRSR5AqcLk
	 PMDvRDwqugTS3Kj1uOKh2EY3w4HGeZb953FteyrPV6pu20JHZxezjOfZou3ue+4eFQhv+
	 6eA35oMbpY1K2zgLoYgfrGTZ4V5E/1gYi2mnnjyoHw5Ac8nctCzT9dwlHMA8XNIP/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQvX6LnV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D259A606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 12:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQvX6LnV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7BA1F000D9;
	Tue, 29 Dec 2026 12:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546629;
	bh=o3M1fYHnCqSAevsinsuCcI0sMo2Jvb9+VW3HMepQF6Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eQvX6LnVuVZyDbwruGxTK5ks0Ulcgd/jOahK2zTUFi3f2y/fC8a7SOjsuvEfAo5rv
	 iEbffAajoXfuyg9RAwaMf3WROo82Krox1WcSyvTuaRxONdIU1rXS88vDGq3SMpSDiz
	 voo0r5Y4BzDABsy/AS8cMfPJa9E+UEEnAGmAvkUsn5rRBDiothR4egGR54jbcJr+wM
	 uz28exRea7MJQmzNZu7E/t0G0p1A8jSoClGrWgnQ4CBz0+mapy/sdr4nyqap/pQA/6
	 ERWgVLexhsHf/m6tBLot/L/Lqm/r+tmPTs8a/ptnSibYh0pyp4fEw7cfjoJ+4TfPU2
	 WPfgLDepu8UKw==
Message-ID: <sashiko-outbox-291491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, arm32: Mask the shift count for register
 shifts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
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
Date: Tue, 29 Dec 2026 12:17:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: redundant ARM_MOV_R before ARM_AND_I in ARM32 64-bit shift
  helpers
--

commit 4cbb9cbc16498b32b160d995cd104f699f8af1d4
Author: Utku Erol <utkuerol71@gmail.com>

bpf, arm32: Mask the shift count for register shifts

This commit masks the register shift count with 0x1f for 32-bit shifts in
emit_a32_alu_r64() and with 0x3f for 64-bit shifts in emit_a32_lsh_r64(),
emit_a32_arsh_r64(), and emit_a32_rsh_r64() to match BPF semantics.

> diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> index 16ae9c435c619..72bf82fa9ab10 100644
> --- a/arch/arm/net/bpf_jit_32.c
> +++ b/arch/arm/net/bpf_jit_32.c

[ ... ]

> @@ -984,6 +991,12 @@ static inline void emit_a32_lsh_r64(const s8 dst[], =
const s8 src[],
>  	rt =3D arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
>  	rd =3D arm_bpf_get_reg64(dst, tmp, ctx);
> =20
> +	/* Rs[7:0] is the shift count, BPF requires count & 63 */
> +	if (rt !=3D tmp2[1])
> +		emit(ARM_MOV_R(tmp2[1], rt), ctx);
> +	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
> +	rt =3D tmp2[1];

[Severity: Low]
Is the ARM_MOV_R() needed before ARM_AND_I()?

ARM_AND_I(rd, rn, imm) takes separate destination and source registers, just
as emit_a32_alu_r64() already uses it, so emit(ARM_AND_I(tmp2[1], rt, 0x3f),
ctx) followed by rt =3D tmp2[1] works whether rt is stacked or mapped to an
ARM register.  As written, register-mapped shift counts emit an extra mov
instruction in emit_a32_lsh_r64(), emit_a32_arsh_r64(), and
emit_a32_rsh_r64().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229120758.8549=
73-1-utkuerol71@gmail.com?part=3D1
