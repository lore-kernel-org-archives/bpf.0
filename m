Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145197;
	b=OmUJ+HHoMcFbeWGfSonTtaJCjtp4ZTbzt55ZAHArC4JkMQOXPa2tUWuqV/TyQ2W51NGM
	 l/SLPuRg0MC8ATct2jt4ki2N9p2F10WZnPhmLnDcvzIUdJ7uKVUPgwUsC80e1OcLVHo7A
	 +mmnO5nVEJAm88S+j2fq+8iVGsQzGAXroCekatXw6jlMocDr2f0rwECJDe5VsWtb5vP3F
	 m22NYRR7juI74tT8To3y63SMwGjwQRuL+fBo43x1aYULSbjNnuVl0eaEbr5QqMNtyiOsd
	 obCBWiZzYYHN9K9apQo0YshktwjE2iT/6Rk0P0BPWKimKZKMKMPwY49tuJvV1MVZKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=coBi364KdM5qNldOgKqNj1mdZTVKjHsCljQapLNWIxE=;
	b=RD8c7Vd3Tt7lFCWTbbDpG1wwO0PUkewQnKBlmirA339k7ypmJuCrnK8jiB4/Q/Qg+hXb
	 BmjhKYmJF1gkcxCqnUyESapqObWMEJvARyjgzWhFqbZ6Eoqu4+XmF5EszzbbidE3UK3in
	 2gCxBCrjUSkbR47m+jwTw4xFIMlGst+kF8dQq9Y34IpqiqzwU3s57odTA9ven0ygEd1JY
	 H2q3CDO+nJE2LtxfCDcpipu76YO+SBA+bBvbwM4mQOF6qO7pY2eegwPy/c45bW7Ffr/en
	 zvrKN3DFVT44vZFCmW1nI8OLSa8yyoBDYkhWDLuOZBe6AZOqjbDNNDpV1Z7wuKetGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlVK+kCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C798606A329
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlVK+kCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B8B1F0092A;
	Tue,  1 Dec 2026 17:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145197;
	bh=coBi364KdM5qNldOgKqNj1mdZTVKjHsCljQapLNWIxE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FlVK+kCH6XXBfRZjJn4sgsKf60cF+wTzkpskJroiHNPAQ2xxXXJZYBlIJroBNqdMn
	 lq9QLOpI1svDdYJDdgQKmmaWVo8CcCrGbWC4kO+LFgNdjVKmG4b+7X8Wmpc4ZY1/M7
	 i92deeYuCPy39q6ZJbjVDkpRvO/xJxDxnSAYCNA5OBGidNIbOYpOgViqqn2wIxWLQL
	 NGE7/2xy9Z5+nRrdwl1mq4SuLcyO0R8LI2l4KDm2LiK1qq6YGGrft7Z2cdJd179lT5
	 w+BB8fGAhzG8TTuy1LKE6Klku6n8dOG2dTOkRD+KHVSfptvlQstHMktilLbaMSZE7a
	 0rtFejE78n31Q==
Message-ID: <sashiko-outbox-243799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] powerpc32/bpf: use src2_reg for all ALU
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lukas Stockner" <lukas@lukasstockner.de>, bpf@vger.kernel.org
In-Reply-To: <20261201165313.413960-7-lukas@lukasstockner.de>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
 <20261201165313.413960-7-lukas@lukasstockner.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:13:16 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] powerpc32/bpf: missing high-word move for be64 in
  bpf_jit_build_body()
--

commit 01965c5e00d0935c024d80bbbd1744d93c885dbb
Author: Lukas Stockner <lukas@lukasstockner.de>

powerpc32/bpf: use src2_reg for all ALU operations

This commit updates ALU operations in the PPC32 eBPF JIT to use src2_reg
and src2_reg_h instead of dst_reg and dst_reg_h so that folded MOV
instructions work properly.

> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit=
_comp32.c
> index 2c3d94c94ed78..83457b21d0a8b 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c

[ ... ]

> @@ -901,7 +921,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *imag=
e, u32 *fimage, struct code
>  				break;
>  			case 32:
>  			case 64:
> -				/* nop */
> +				/* nop, just move if needed */
> +				if (dst_reg !=3D src2_reg)
> +					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
>  				break;
>  			}
>  			break;

[Severity: High]
Does case 64 of BPF_ALU | BPF_END | BPF_FROM_BE also need to copy
src2_reg_h into dst_reg_h when dst_reg_h !=3D src2_reg_h?

BPF_END | BPF_FROM_BE uses class BPF_ALU even for 64-bit operands
(imm =3D=3D 64), and the 32-bit zero-extension at the end of
bpf_jit_build_body() explicitly skips (BPF_OP(code) =3D=3D BPF_END && imm =
=3D=3D 64).
When a preceding 64-bit MOV is folded into a be64 instruction, rewinding
ctx->idx discards both the low-word and high-word register moves from the
MOV, leaving dst_reg_h with its previous stale value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201165313.4139=
60-1-lukas@lukasstockner.de?part=3D6
