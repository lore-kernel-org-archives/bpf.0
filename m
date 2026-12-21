Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879336;
	b=CTPI9z0Z05tr+aAK+RzcH87laebGTnYqttGUCgGRfE/i+GkWK9qT0ByFBEvQ82GeHnAz
	 rj8rskKZlZCPgcDObQ6+Zr5QgvROJJEKNb3hOATnFQ+lxlejUfZx7acW5wEcKL+wZz30B
	 lGLXHbjrUTM32o+FE8ef9H5uwYI/6+ZJFxHhZzLXipIl2VCDflkrJV1Igql+Pwrgvhelb
	 AiQwyNPHwhtnbqNJa8xej2TPXY0+xU0QRw55QtNELZRClr/DGHdJJsJ6uERY69pooYnns
	 6S8fLT+gXHBttpoqW5K9SXCJ71+zqQ4R+X3eNqAh3a5c7E9hnvFNs1OyM2gf61BOiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u7xQaTVPB6aIw+UDLGrkulGVW/rZDCxVTy28/Hq80CE=;
	b=QukB4Z8fTDgvhQYSPzEzik19R0TDrHrqzq1O5R6v4L0G8wYa/UGdqOI+fQr88Oe6GTul
	 6znYcXDVGYFYej2mH7TmUUG25V26NINY8ccq8HhsbcHm2dq72N09pew0V1Q1dK7D/2viO
	 q0gXlMnX0LNeokrElY2SEvq9IYGo+y29oBQ2hND6qA0/okL4QlccJ2lbABdSW8C7sptcX
	 ndnb8vWeQrCaWLwvcFCz0gPc6UYvgbGhMhVzAgXdeilnrd6YB9n//tjfIG9jl4gTTDaQH
	 lEQgtJnhX39DDRUu9sxms9EyvIpiEXJ67FNNfiSrX29NibIWIh+6AzOyXMr0CrQcDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4XynULs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A6B606A33C
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4XynULs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAF91F000D9;
	Mon, 21 Dec 2026 18:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879335;
	bh=u7xQaTVPB6aIw+UDLGrkulGVW/rZDCxVTy28/Hq80CE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U4XynULsH1KanCy/2JuvSIKp0ZyFPYF7Sf+sdmnH+smCuZP1AHokO9wmWB8oHlSTS
	 r6PD2xflsWeBb2cjIcw+tit+NJnlUGe/Pe0tmxPODw3CzwghU1wOeTeOShc01GmZW8
	 7ulGSjrSzMY89sm+opMJIUgmWDrwXLrN0I0YrXdwVPMQm+cKfDWBFRDurx9M0L9D5O
	 c7aRSfSfHv0RpLBmpdGi2V0qvA5agMdxO5LU5Pvsf/F8gH2TND9csmTK6VQOTnta66
	 tk+yW65lcRE+NYjtJxsMrvlsu1BZDKdEl8/IqBkX7LnPDM7YHO7TxgH5DrgyyjYw6N
	 OxiXwZPZhB2cQ==
Message-ID: <sashiko-outbox-282618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] bpf: Keep functions with address taken when
 removing dead code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-554-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-554-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:55:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: JA -1 trap at subprog index 0 causes OOB read in
  sparc64/arm32 JITs
--

commit e5643da4f724da6bff93294119bbdae8804e44ae
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Keep functions with address taken when removing dead code

This commit adds keep_funcs_with_addr_taken() to bpf_opt_remove_dead_code()
so that uncalled subprograms referenced by BPF_PSEUDO_FUNC keep their first
instruction rewritten to a JA -1 trap instead of being removed completely.

Link: https://patch.msgid.link/20260924031042.1690890-4-alexei.starovoitov@=
gmail.com

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index b39e6acfd002f..d35839cd8758c 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c
> @@ -653,12 +653,41 @@ void bpf_opt_hard_wire_dead_code_branches(struct bp=
f_verifier_env *env)
>  	}
>  }
> =20
> +/*
> + * The address of a function might be taken by the code that is not dead,
> + * while the function itself is dead code, since nothing calls it. Keep =
the first
> + * instruction of such function, so that the address remains valid and d=
iffers
> + * from the addresses of other functions. Make it a trap like
> + * sanitize_dead_code() does.
> + */
> +static void keep_funcs_with_addr_taken(struct bpf_verifier_env *env)
> +{
> +	struct bpf_insn_aux_data *aux_data =3D env->insn_aux_data;
> +	struct bpf_insn trap =3D BPF_JMP_IMM(BPF_JA, 0, 0, -1);
> +	struct bpf_insn *insn =3D env->prog->insnsi;
> +	int insn_cnt =3D env->prog->len;
> +	int i, t;
> +
> +	for (i =3D 0; i < insn_cnt; i++) {
> +		if (!aux_data[i].seen || !bpf_pseudo_func(insn + i))
> +			continue;
> +		t =3D i + insn[i].imm + 1;
> +		if (aux_data[t].seen)
> +			continue;
> +		memcpy(insn + t, &trap, sizeof(trap));
> +		aux_data[t].zext_dst =3D false;
> +		aux_data[t].seen =3D env->pass_cnt;

[Severity: High]
Can placing a JA -1 trap at index 0 of a subprogram cause an out-of-bounds
read of ctx->offset[-1] in the sparc64 and arm32 JITs?

After keep_funcs_with_addr_taken() marks the first instruction seen,
bpf_opt_remove_dead_code() removes the rest of the subprogram, leaving a
1-instruction JA -1 subprogram for jit_subprogs().  On sparc64, build_insn()
indexes ctx->offset[i + off] with i =3D=3D 0 and off =3D=3D -1:

arch/sparc/net/bpf_jit_comp_64.c:build_insn() {
	...
	case BPF_JMP | BPF_JA:
		emit_branch(BA, ctx->idx, ctx->offset[i + off], ctx);
		emit_nop(ctx);
		break;
}

This reads 4 bytes before the kmalloc_array() allocation during BPF_PROG_LO=
AD,
and emit_branch() encodes 22 bits of that out-of-bounds slab word into the
emitted BA instruction, leaking adjacent slab memory via
BPF_OBJ_GET_INFO_BY_FD.

The same negative index is read on 32-bit ARM in
arch/arm/net/bpf_jit_32.c:bpf2a32_offset() (ctx->offsets[bpf_to] with
bpf_to =3D=3D -1) when jit_subprogs() compiles the dead subprogram before a=
 later
subprogram holding BPF_PSEUDO_FUNC, such as a BTF-tagged exception callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-554-sashal@kernel.org?part=3D1
