Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003824;
	b=wbmDOCCqUzi/tjnLt/7RGsK1v9l8WQ4sAmwlOKqyu885xDWrW7lByGKv38T/Dm07z1xM
	 BHweIBmgZce9fK+qs5Btfa5MFdjzBMRfdiLKXqagKwrQdgRw1rMTCbrz+/HcAOFl7uupv
	 cHVwVELImPXUSTurWk7dj/N6kVvMxM9dfyUtp3BeILI+9lkrm5wdxLqcOcy0S0ysqhhcR
	 8gluaPvK2AAw7r95oc/Zj4BJ6kH89mO9tdL+9RP4myGMfxAZDQSyZdTWPFysC9AcFcrh9
	 A4gVWyrRa0mWl/osn99NK0JXW9YdeYa0oPQOLzmWWEomzkJL1pS9dA9MWDTrJF/ti/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=74okf1nSkl2HzxBSYqrGbOeoJuIE/5Dmb0Jaleequi8=;
	b=swlIpDhG4Bdd4AomYnqTKLDZg1C9AHNFZCrJONFQVJp07hFmhVpeAVY1qNXa+hrN1gi+
	 udieG3JLsRWEeZMIEAPvJv7lsL9L1DsfNvWLcfySmnH44TuQc/dBAP8CIJqsn/ZiRbYOj
	 o1m5fKh0/UlZ2Nky6JOAvpLIDTgIq/hyrXTqLGLh3SvQ9ZMoOUYXZzLtYrS2uvwFaevdt
	 mZPEZoJa9t6MAnN8ikLJrTgf7ngVdor6DYsiF95xpBkZ2Z79VO2zhOZiSf+NjAw9dMCeZ
	 GV6qF+ALyC0XEsO77KkKke7dR4NuJG3QPv0CUf5lYp89PYoCuX52buShmtrV5JRZRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofekL6kr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B52F606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofekL6kr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8616C1F000D9;
	Wed, 23 Dec 2026 05:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003823;
	bh=74okf1nSkl2HzxBSYqrGbOeoJuIE/5Dmb0Jaleequi8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ofekL6krsTcmJlpmvkuxNCNoHYghz8w97b/rqUx6g87Yzs1bKPCAlxYbfSu5NrtID
	 epW+Kl7SLC9udGc8EHXl8fvky62xEah/KCdbQIdgfQS0AD/46vsIY5X8/0qufaB0pg
	 5O2jdOUI9PhWrrM4XZ0rVwJmxi1cBetkYTXBfEQ8wrDHfJ8djqaFg9gkfX02CYzFW6
	 jWYhTQ4TOTUG4DByncjmM3bvPe2XwzHMIXZ2k8uu2oj405CmWwcvfXhDJChQpd6HRu
	 t8yewrhe7R1FiaqR+RJdqQMR96xw9odDKDcNHagyFN7JnsMMyPhiMN+95jT5lTtyNd
	 6y4Aajjk0Vr4g==
Message-ID: <sashiko-outbox-285576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v2 2/6] bpf: Reuse sealed images across
 verifier rewrites
Reply-To: sashiko-reviews@lists.linux.dev
To: nullKratos <jorgeekratos@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
 <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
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
Date: Wed, 23 Dec 2026 05:30:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: patch_image_emit() causes per-16 KiB IPI storms and text
  lock contention
- [Low] bpf: bpf_patch_list_commit() misreports copy -EFAULT as bad jump
--

commit 1a5baa9af0c791b229902d5b159eb849d75c1fc1
Author: nullKratos <jorgeekratos@gmail.com>

bpf: Reuse sealed images across verifier rewrites

This commit reworks bpf_patch_list_build() to compute jump targets and
layout before allocating a replacement image and emitting instructions
into it, while retaining the previous sealed allocation as a spare for
subsequent rewrite passes of the same size.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index d9282998eb879..1f3a9f503f327 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -940,6 +942,111 @@ static int patch_image_relax(struct bpf_patch_image=
 *img, u32 *tgt)
>  	return 0;
>  }
> =20
> +static int patch_image_alloc(const struct bpf_prog *prog, struct bpf_pat=
ch_image *img,
> +			     struct bpf_patch_list *pl)
> +{

[ ... ]

> +	if (!new) {
> +		gfp_t flags =3D bpf_memcg_flags(GFP_USER | BPF_GFP_MAYFAIL);
> +
> +		new =3D bpf_prog_new_image(prog, pages, flags);
> +		if (IS_ERR(new))
> +			return PTR_ERR(new);
> +	}

[ ... ]

> +static int patch_image_emit(const struct bpf_patch_list *pl, const struc=
t bpf_prog *prog,
> +			    struct bpf_patch_image *img, const struct patch_jump *jmp)
> +{

[ ... ]

> +			if (scratch && used + (j->far && !j->is_ja ? 3 : 1) > batch) {
> +				err =3D bpf_prog_replace_insns(img->replacement, written, buf, used);
> +				if (err)
> +					return err;
> +				written +=3D used;
> +				used =3D 0;
> +			}

[Severity: Medium]
Can emitting the entire replacement image through bpf_prog_replace_insns()
in 16 KiB batches cause IPI storms on arm64 and text_mutex contention on
x86_64 during large program loads?

With CONFIG_BPF_PROG_INSN_RO enabled, patch_image_alloc() seals even a
newly allocated unpublished image read-only via bpf_prog_new_image()
before populating it, so patch_image_emit() writes all instructions
through bpf_prog_replace_insns() -> bpf_arch_copy_insns() on every
verifier rewrite pass.

On arm64, weak bpf_arch_copy_insns() falls back to bpf_arch_text_copy()
-> aarch64_insn_copy() -> __text_poke(), holding the global IRQ-disabled
patch_lock and calling flush_icache_range() -> kick_all_cpus_sync() on
every 16 KiB batch even though BPF bytecode pages are non-executable.
On x86_64, each batch acquires global text_mutex via text_poke_copy(),
serializing concurrent BPF loads against kprobes, ftrace, jump_labels,
and JIT text copies.

For freshly allocated unpublished images, populating the instructions
before calling bpf_prog_seal_insns() would avoid the text-patching path
entirely, and arm64 would benefit from a bpf_arch_copy_insns() override
that avoids I-cache broadcast IPIs for non-executable data.

[ ... ]

> @@ -1001,37 +1112,35 @@ int bpf_patch_list_build(const struct bpf_patch_l=
ist *pl, const struct bpf_prog

[ ... ]

> +	err =3D patch_image_alloc(prog, img, pl);
>  	if (err)
>  		return err;
> -
> -	for (i =3D 0, map =3D img->relaxed; i < img->short_cnt; i++) {
> -		if (tgt[i] =3D=3D NO_JUMP)
> -			continue;
> -		pos =3D map ? map[i] : i;
> -		rel =3D (s64)(map ? map[tgt[i]] : tgt[i]) - pos - 1;
> -		if (is_short_jump(&img->insns[pos]))
> -			img->insns[pos].off =3D rel;
> -		else
> -			img->insns[pos].imm =3D rel;
> -	}
> -	return 0;
> +	return patch_image_emit(pl, prog, img, jmp);
>  }

[Severity: Low]
Can -EFAULT from patch_image_emit() be misreported by
bpf_patch_list_commit() as an out-of-bounds jump verifier bug at
instruction 0?

With CONFIG_BPF_PROG_INSN_RO enabled, patch_image_emit() calls
bpf_prog_replace_insns() -> bpf_prog_write_insns(), which returns
-EFAULT on an architecture copy failure or readback memcmp() mismatch
without touching img->bad.

kernel/bpf/fixups.c:bpf_patch_list_commit() {
	...
	err =3D bpf_patch_list_build(pl, prog, &img);
	if (verifier_bug_if(err =3D=3D -EFAULT, env, "insn %u jumps out of the pro=
gram",
			    img.bad))
		goto out;
	...
}

Because bpf_patch_list_commit() treats any -EFAULT from
bpf_patch_list_build() as a bad jump from patch_insn_target(), a sealed
instruction write failure fires BPF_WARN_ONCE and sets env->bug blaming
instruction 0.  Returning a distinct error code (or tracking bad jumps
separately from write errors) would avoid the false verifier bug report.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798001241.gi=
t.jorgeekratos@gmail.com?part=3D2
