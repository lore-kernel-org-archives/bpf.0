Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584242;
	b=VcOzzAp/Ns533qP3X9q9tM1So9nRT4bsBHxcUjRZNLTqaen2ZRtrp1LOvJJvcP+972C9
	 SBWoVoK58GJS+WN5Fy8cpDddrL6cj1B7S7cRF1f0CEC9IheYxQZgz5v76Bfa6YwdGuVem
	 ZK+Alm5W+nRajQ9mFVhShGd+66MOkiW+ERDW83XYy87xPg5sm16vRmz/CbyQwBWwkHSNy
	 LVbiyht2eag/h7rYVPyZJI3tlt0qSfmI+XULssmznmcXgnGoKtV1XWmY1pl3FvJLg1VdQ
	 K4vhVR6H/3EdsGQNeoTH5yRfMr5061nFx8dMLzW/ezYTeTdldFjr77J/IGMSnCVRu6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YIiFpdWSfciKx/PLcvgGJNwrbTAfMwNgib1NQ3QVIkM=;
	b=OO4fSGT1t5Wrnqh5iiMXI8EagE/uQJ2HOkc1ewCbX9w9a1KKWVRCzuWl/M3Pm85jKQeg
	 QLH9Ry4DoSJ0zNqrro24/WZatnSNZgixijaxk+U0s3z5HKlNz18c18969gqB+1BekD4rS
	 pFPZMbmqfpfAsr1stYR55G7+aTlxjidql2TrH4oijs0rpmDO1Wpo7jgduixLYbquXZCfu
	 KLKKIB3kw6Ehf3q9gHn2135bnLGl90GyVlRWZnXDCOEBoQN/PNlsWArS+W93eGfk+m8Q8
	 FnAZFaNEzGtSPWnrCDpGWzW0VbR3BqllMZGlONvjTbVsteM+HhMyxlQc5EF+pT/w72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNRAZEiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762EE606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNRAZEiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF301F000D9;
	Tue, 29 Dec 2026 22:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584242;
	bh=YIiFpdWSfciKx/PLcvgGJNwrbTAfMwNgib1NQ3QVIkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNRAZEiyhF7LdBxLhJwcuGii7Ahh14w7MXpac/aMBrrorGy0AA9QTAvfmikZMhMRF
	 oPqVs4ru3lIj9CGhAaXd8rotp1Nah/2R3ON95kvB4+ZlrF2fr9Q9AB5JrQoLhgImKE
	 f3H9CyabigPzNxe+iaIUawb2q2Ty/bCFarH7lC/vdtg/D1nwWfz9L0oOQ1fXEsSAm2
	 DTJ+Fd1BkNrqWqb3eyF8n9Xw6CIVNdLgukKm8GHr5Ef4yFXlYvwWUAWM2GJU7xWE7E
	 /AWI/UoLchywlOHtyPcakFvyYYKv3wFGaacpf8hKrcWAw49a3iz4eO2PomLu3+Hy2e
	 d+WZcsaw/8ZfQ==
Message-ID: <sashiko-outbox-292141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same
 register on MIPS32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229223714.1655609-2-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
 <20261229223714.1655609-2-utkuerol71@gmail.com>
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
Date: Tue, 29 Dec 2026 22:44:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: emit_shift_r64() adds avoidable move instead of reordering
  shifts
--

commit 757ba302db645a24d1db2215a9b20a134c174202
Author: Utku Erol <utkuerol71@gmail.com>

bpf, mips: Fix 64-bit shifts by the same register on MIPS32

This commit copies the shift count to MIPS_R_T6 in emit_shift_r64() when
src aliases lo(dst), preventing the low-word shift from overwriting the
shift count before the high-word shift reads it.

> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 01f1fec7d9b7b..49b74c28b93ac 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
>  	u8 t1 =3D MIPS_R_T8;
>  	u8 t2 =3D MIPS_R_T9;
> =20
> +	/* lo(dst) is written before the last use of src */
> +	if (src =3D=3D lo(dst)) {
> +		emit(ctx, move, MIPS_R_T6, src);
> +		src =3D MIPS_R_T6;
> +	}
> +
>  	emit(ctx, andi, t1, src, 32);              /* t1 =3D src & 32          =
*/
>  	emit(ctx, beqz, t1, 16);                   /* PC +=3D 16 if t1 =3D=3D 0=
    */
>  	emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 =3D ~src (delay slot) =
*/

[Severity: Low]
Can emit_shift_r64() avoid this extra move and scratch register by
shifting hi(dst) before lo(dst) in the shift < 32 paths?

In BPF_LSH, BPF_RSH, and BPF_ARSH, the cross-word bits are already in t1
before the word shifts run, and the shift >=3D 32 paths read src only once.
Shifting hi(dst) before lo(dst) makes lo(dst) the last use of src without
an extra move, MIPS_R_T6, or any change to the branch offsets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229223714.1655=
609-1-utkuerol71@gmail.com?part=3D1
