Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003582;
	b=go23KwxMiXJso2Sf0wqCXF7ZAWB29Ux+au/DRBMgSfyt0CwpXBcJfKvUwWZg4Efd92Vu
	 N5G4y6g+u7hhBcMKzveQxCbaKxFq3FaoOCvUsBxNMYJG0NVL/bBkdfQgtIXSl+m87PC/Q
	 oo3iakC01RNU5Ok4OHczX3Ypns+8P4hQrLwOGH6S63+hj+u9t60rRAGx+wgTo90sjibmg
	 /4TRq9XKLJTSSp4wTpN/KI6xA0s/pR01dRmlRfFoUaaD7kzqu+NWuHAWsA05Fbn/SL7Xh
	 sU0aXXb/nOupugUVmUJIXfrx+HHtjcFoeu3p04nwiES/kys327RlMS9y7c5M/gPIavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dhyc3vDGKICrPJ9RU9SXC6rncxNm6nzS6ylqBMEzXW8=;
	b=IGS57ZMD++YCVpifyCkPSRZkiH+8iReox9xX42JWNJyUdRY5Hb3p+SFZGxNAzQaMx83V
	 MwmRUecUI5xbbCaDYx12iLryNUuJWbP7EstXtQiDAjD+L4cwfsv+N264k5nzpPbJTavQ7
	 fCzjdSHtfDK+odWRNoaVhcgoI8kC/DDZhbT7fbs+aagb8z6qVbaW/ZJUV0YzHUjukcsuv
	 3+9W2hcigX2lp+Wn46dgnqANtP7WLN4Sqkh7od6Ei4W+z0vO8QVIwiz55Gk/cshaDmEO1
	 j8DFlJe2tiXZnqnfrI1HFhnI3OONUoIL+eUv0zRBB4AyRIU/f5UJY2ZhLwo0OuLh7/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXarucSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CA8606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXarucSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F271F000D9;
	Wed, 23 Dec 2026 05:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003582;
	bh=Dhyc3vDGKICrPJ9RU9SXC6rncxNm6nzS6ylqBMEzXW8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OXarucSqlXfutgjcDRDOvIyakxvglgMexVC0UQAeAFZjLMJkM/eEKWxEGLD6KcAcW
	 c/V88vrl/V9RfT3b4RI1/4EB6loxkLh+1EkwRI0x7fu32eBUj2xfCcbK4GFXFFoJwe
	 J1UjSh/wdUDLBTl5ZKrPEjY8ax4B0xU/bLnj5jGksQo6jo0nuoS1C/C02wlpOpQK6P
	 rbN9JWFhDSTHorNz0BRV574NrSEhv/qp4ercQo8KvOJ4gdTQv7t4mkLbp4ShYWlWiH
	 vXMqAd3LN21u7IlOvmt2DBTGt10rslF4FL6EJ4x09JDlKBFV+IEFZf4lnlqMgNbOvD
	 CJ+8n/p7w5rCw==
Message-ID: <sashiko-outbox-285567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v2 3/6] bpf: Finish instruction fixups
 before queuing edits
Reply-To: sashiko-reviews@lists.linux.dev
To: nullKratos <jorgeekratos@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <62ae0aa42ae478d4bfa0eda5c60ba012092c746e.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
 <62ae0aa42ae478d4bfa0eda5c60ba012092c746e.1798001241.git.jorgeekratos@gmail.com>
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
Date: Wed, 23 Dec 2026 05:26:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: unbatched single-insn text pokes in bpf_patch_list_add()
  fast path
- [Medium] bpf: unbatched bpf_prog_replace_insn() in forward verifier
  fixup loops
--

commit d245cf075ce39dbe51282192ac204e9008f98c8f
Author: nullKratos <jorgeekratos@gmail.com>

bpf: Finish instruction fixups before queuing edits

This commit updates verifier instruction fixup passes to edit local copies
and write them back through bpf_prog_replace_insn() or struct
bpf_insn_batch, and returns a const pointer from the patch list helpers.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 58c8cd02eb504..9d914929dd12f 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -186,8 +186,11 @@ struct bpf_insn *bpf_patch_list_add(struct bpf_verif=
ier_env *env, u32 off,
> =20
>  	if (len =3D=3D 1 && (!p || off !=3D p->off)) {
>  		struct bpf_insn *insn =3D &env->prog->insnsi[off];
> +		int err;
> =20
> -		*insn =3D *patch;
> +		err =3D bpf_prog_replace_insn(env->prog, off, *patch);
> +		if (err)
> +			return ERR_PTR(err);
>  		env->insn_aux_data[off].zext_dst =3D bpf_insn_def32(env->prog, insn) >=
=3D 0;

[Severity: Medium]
Does the len =3D=3D 1 shortcut here defeat the batching in
bpf_convert_ctx_accesses() and bpf_do_misc_fixups() under
CONFIG_BPF_PROG_INSN_RO?

Common single-instruction rewrites, such as xdp_md field loads in
bpf_convert_ctx_accesses(), take this path and issue an unbatched 8-byte
bpf_prog_replace_insn() per instruction.  On x86_64 each write acquires the
global text_mutex with CR3 switching and a TLB flush (and patch_lock with
icache flushing on arm64), increasing BPF_PROG_LOAD latency on large progra=
ms
and serializing concurrent loads against ftrace, kprobes, and jump_label
patching.

When bpf_prog_headroom(env->prog) is non-zero, len =3D=3D 1 edits could ins=
tead
queue into env->patch_list or coalesce in a batch flushed before
bpf_patch_list_commit().

[ ... ]

> @@ -1277,7 +1292,9 @@ void bpf_opt_hard_wire_dead_code_branches(struct bp=
f_verifier_env *env)
>  		 * Don't let the removal of dead code put something else there.
>  		 */
>  		if ((unwinds || (calls && !env->bypass_spec_v1)) && !aux_data[i + 1].s=
een) {
> -			memcpy(insn + 1, &trap, sizeof(trap));
> +			err =3D bpf_prog_replace_insn(env->prog, i + 1, trap);
> +			if (err)
> +				return err;
>  			aux_data[i + 1].zext_dst =3D false;
>  			aux_data[i + 1].seen =3D env->check_cnt;
>  		}
> @@ -1298,8 +1315,11 @@ void bpf_opt_hard_wire_dead_code_branches(struct b=
pf_verifier_env *env)
>  		/* If both edges are dead, no run gets here. The driver keeps the old =
target. */
>  		if (!aux_data[i + 1 + ja.off].seen)
>  			ja.off =3D -1;
> -		memcpy(insn, &ja, sizeof(ja));
> +		err =3D bpf_prog_replace_insn(env->prog, i, ja);
> +		if (err)
> +			return err;
>  	}
> +	return 0;
>  }

[Severity: Medium]
Should bpf_opt_hard_wire_dead_code_branches() coalesce its edits with
struct bpf_insn_batch instead of calling bpf_prog_replace_insn() per branch?

With CONFIG_BPF_PROG_INSN_RO enabled, every dead conditional branch and trap
triggers an individual text poke under the global text_mutex (x86_64 and
riscv64) or IRQ-disabling patch_lock (arm64), turning O(prog->len / 2048)
batched writes into O(N) global-lock text-patching calls on privileged
program loads.

The same unbatched forward-loop pattern also remains in bpf_insert_sites(),
bpf_insert_arena_stack(), and inline_bpf_loop().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798001241.gi=
t.jorgeekratos@gmail.com?part=3D3
