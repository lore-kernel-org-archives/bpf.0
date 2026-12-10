Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872764;
	b=gcRKJvXQtqxW14CPYuqyoW55CQqeo6RMx2tO7puMernQszsAzC8SVtCC9o0eV6cg9RWP
	 EvPzHUP7t7vUGpdrrt+EMwFfGBwcw4tU6g1bFXg/eyrS3ntut1ANePwgzRf+UAelvpMkg
	 KNn0ov8ZVWKlwhHz3S8qXFZB4hbjnXaz93yC0NXvs5oCDAKHw7UqamZxyQ+6BlnKHpVxr
	 32cUWGYXIviLW4CkRZWktsoqEL3TfA95U0OuWnOQKLP33flcmM40RayX1iP9v9T3x7/r8
	 UziWUO2AnaUmR0WrjBmK/Wt1N3pi1qBJtR3itA8aFttSv2+nRlSIh9pfmid2rlFNKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qI1YQ6UIvulL69HHl4xxvK0A3iKtoOzHIHTFIJBpbpo=;
	b=Rm65erOlZ7T1Wxna3QPviId7ULaGY+82t6n+23yYoFcl2joKb74BOlx6Jyp/X2twwPlj
	 tOpRusBFkpXLoRF/YTA390YI0DYP2K4rTUJEFLJ9zgX/4suBNjpopOlKHpZ+yfcfNYSp4
	 BrO7YfVDyHPyfE2GaKIFgERQQo5DcWwsBT5LS6DTP3wOMTE4fuIwXA13EbcDToPZIYIOZ
	 PgjtmDDzv8wkvUsORG2dymy4O1jVZX5gMc3gx3CkTahO74Ay7dQbWnU7GO8qh4YEYqIs9
	 Bxk7SVgfXWYviIjbUcVRCe6liHlPdkfKRoKUbzQLGPAhYCOUK1J7xGUJCC/ZlzwyFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbr++tf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BD9606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbr++tf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5994C1F0092B;
	Thu, 10 Dec 2026 03:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872764;
	bh=qI1YQ6UIvulL69HHl4xxvK0A3iKtoOzHIHTFIJBpbpo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Wbr++tf4omjvkEY2hlRrsjM+c0p9rXymXL4WWY4218wOCArmEOYD5738CDGdemn2r
	 Q1LcyTRnJgC0Cj3quUEDjjeZbE8DAM6sz/f365RggAIAu2PLVz5+tWQmrvjgiOw1D3
	 B5rFWyi1d74yioxyKF3mlksE6MBIrVoOszypbGY/goX/6RyguHh4zCOBXP30EfEK8t
	 T7aFWW/KZF/n/Z4GHMmYmcxr5gcMFxQGvqBAm/vr1M0n5Hsar6+XtvzEGvstSJ/OAf
	 xalBPFp9SGX+uwBCEe0ZUaiKssd9He5fpGBbC/G5lwaXC2iIk/BtXVBJcf37b+hAw8
	 XbVhuL3WXqS8A==
Message-ID: <sashiko-outbox-260057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261210030151.45107-1-yonghong.song@linux.dev>
References: <20261210030132.45016-1-yonghong.song@linux.dev>
 <20261210030151.45107-1-yonghong.song@linux.dev>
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
Date: Thu, 10 Dec 2026 03:19:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: insn_imm_fits() mishandles signed 32-bit SDIV/SMOD
  immediate range
--

commit 8487a327c7dca82f8fbd4c7233fb3e9c06eeb0b2
Author: Yonghong Song <yonghong.song@linux.dev>

libbpf: Poison an ALU relocation whose value does not fit in the imm

This commit adds insn_imm_fits() to check whether a CO-RE relocation value
fits in the 32-bit immediate of an ALU or ALU64 instruction, poisoning the
instruction and warning if it does not.

> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf670f..5ac4cbcfa2ff5 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c
> @@ -1031,6 +1031,14 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>  	}
>  }
> =20
> +/* ALU zero-extends imm, ALU64 sign-extends it */
> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
> +{
> +	if (BPF_CLASS(insn->code) =3D=3D BPF_ALU)
> +		return val =3D=3D (__u32)val;
> +	return (__s64)val =3D=3D (__s32)val;
> +}
> +

[Severity: Medium]
Does insn_imm_fits() handle 32-bit signed division and modulo (BPF_ALU
with BPF_DIV or BPF_MOD and insn->off =3D=3D 1)?

Unlike other BPF_ALU instructions, 32-bit signed division and modulo
interpret imm as a signed 32-bit integer in ___bpf_prog_run() and the
JITs.  Because kernel/bpf/relo_core.c includes this file, BPF_PROG_LOAD
core_relos can reach bpf_core_patch_insn() on arbitrary BPF_ALU insns.

With the unsigned check, a value in [0x80000000, 0xffffffff] bypasses
poisoning and executes as a negative divisor or modulus, while a valid
negative value in [-2^31, -1] is poisoned and regresses programs that
previously loaded.

Checking (__s64)val =3D=3D (__s32)val when BPF_OP(insn->code) is BPF_DIV or
BPF_MOD with insn->off =3D=3D 1 would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210030132.4501=
6-1-yonghong.song@linux.dev?part=3D1
