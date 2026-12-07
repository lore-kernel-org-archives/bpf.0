Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614124;
	b=F2mK0PffhfThPrjp/XuPN5bWz52vthYXD30mcM0fIwW0QGmWBWWuttGb76YbMBlA45U2
	 z3et3yABJwFO9HnbDreg/tnRvT4J3EHbNix7TX2t9nIs3ciqJTLkTEnl8Iyelc1XG40Nh
	 wagYtrWcplI749MuhAhWhg0RiBgd3fpjUNFL20ujuI/t2qTaBrR1WylEFJDOGU3k7v4qJ
	 C5JQ50Pb8Kd3sy4jDu1Sl0VkNY+LX+CW3lryld6wpcEtd1Fy65O5+LuqI+XmdRwLpMtaw
	 wisSjpVW5Fw22PZfp5CzyFkv/w6+qYZ89d1YEO0TJlzoLH3mUDLDFhOdq0Yy67c9Rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2lB00aULmKu9hvKEyfsCQrh7+GxwstPr3X5nWELKycY=;
	b=eh1EXcHPZ7lTjYjVqcannyqxuaGLAHcLRE8I4KvLcEPO2HKr8IQ3jztMExSmw6ekSeFX
	 Jk3sqYAittkbjL7dWeBdAiv25Cu+lNZgIiZZekQQZ/FeBynneFLT+/5a+tBX4A8W5FDwn
	 z4uZXL9tDp06f+5kkXgjruwZNkE55/bgkexYKFhIpr0Nmg/bpG44sSXUrJxFknVePzDGV
	 z+pVk4WbUF94L5hQPyavkgs7vXE6G0jFDEBht+AVAp0WOktpJwfEC7UDLCJHyTCwn3Dvu
	 24bHdz1V/Ta4cm6LfsYidwDiCZlk5ysXz0gNfO6joDIUk4/v3i7rfBU5I7MizG2HeSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQsnUj+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9A6606A338
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQsnUj+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0071F00A13;
	Mon,  7 Dec 2026 03:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614124;
	bh=2lB00aULmKu9hvKEyfsCQrh7+GxwstPr3X5nWELKycY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nQsnUj+XE3sNJAWxPfWO1Mnv763Ykmzkn0AEks7ZehP6YM+xCdu8NbUejjzsY9RUR
	 1qTVrZIbDwsNj6ZgZDU9ALO4hEWbnBTmj6W+LN/QABdCIGAJqe2nCORX1YCJPfTrwc
	 wrhB/Dm/OX/VwiQJ5op1QJjjUCxAWathtVor2amtZ0xHYLnsIBwjLr6yOYlV7fwVZR
	 7YvEyqSL67gv7zReLN0j+Mqc+JHXDQZ0G2Wr0QY21Xx23sLA4WIwGYoU6qhQ8xZM/3
	 l+Y8QPYXZ6Hz9RJOksTOGgyOY5rmakcjVCluAwJjks7dQ8U+gLd8DDkt/0s2He+U7V
	 xPp2rl3q1xE3Q==
Message-ID: <sashiko-outbox-253216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 5/7] bpf, x86: Combine pairs of insns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207030454.1522917-6-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
 <20261207030454.1522917-6-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:28:43 +0000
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
- [Medium] bpf: narrowing BPF_PROBE_MEM32 DW load in do_jit() suppresses
  arena faults
--

commit 66f27f086c74b545f14da941691236291a5344e0
Author: Alexei Starovoitov <ast@kernel.org>

bpf, x86: Combine pairs of insns

This patch teaches the x86-64 BPF JIT to fuse common instruction pairs
and triples, including move-plus-add into lea, per-CPU loads into a
single %gs-relative load, and 64-bit arena loads followed by 32-bit
zero-extension into a 32-bit load.

> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> index 3c492c055f806..bbe9c0b8f751a 100644
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c

[ ... ]

> @@ -3390,6 +3566,10 @@ static int do_jit(struct bpf_verifier_env *env, st=
ruct bpf_prog *bpf_prog, int *
>  			if (BPF_CLASS(insn->code) =3D=3D BPF_LDX) {
>  				if (BPF_MODE(insn->code) =3D=3D BPF_PROBE_MEM32SX)
>  					emit_ldsx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->=
off);
> +				else if (BPF_SIZE(insn->code) =3D=3D BPF_DW &&
> +					 !test_bit(i, ctx->jmp_target) &&
> +					 is_zext(insn + 1, dst_reg))
> +					emit_ldx_r12(&prog, BPF_W, dst_reg, src_reg, insn->off);
>  				else
>  					emit_ldx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->o=
ff);
>  			} else {

[Severity: Medium]
Can narrowing a 64-bit BPF_PROBE_MEM32 load to BPF_W silently suppress
arena page faults on unaligned accesses?

check_ptr_alignment() returns 0 for PTR_TO_ARENA, so an unaligned 8-byte
arena load at PAGE_SIZE - 4 before an unmapped page is allowed.  An
8-byte load faults into ex_handler_bpf() -> bpf_arena_fault(), reporting
the violation and zeroing dst_reg or unwinding.

With a 4-byte load, only the mapped page is touched, so the fault is
never raised and the program silently continues with the low 32 bits.
Restricting this narrowing to loads known to be 8-byte aligned would
preserve the fault semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207030454.1522=
917-1-alexei.starovoitov@gmail.com?part=3D5
