Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881130;
	b=wYd6e3wkkf26TB0+8f1iRDXNDsL9Ih07CuMPYniB0kcLvXIE/5boimlUogmbQrTZnFpf
	 bUjcP8j/1N7OfovhncomZVLqrfy4xkjv7YflQNldNCMECuK4Z5Pr3MAs66vxCR4cqQusX
	 hGYuriKM7StH82Cyb8CVMiLd51TKMbclCdXPOlsa87XgkatSq4tDpp2es1hkrfl8fqchR
	 b1qa0QPrwsY3Hxv2d3fCehI78Z8htTLA66Dokx83JdZp9Pk3kUekwt9oKtFVTZT6+2CoX
	 bh1uTvrgE9CIUYWhZpQHuEScAXRzOPPMAhDY/V8B1l3R3hbwRyMxbjggQQ+1PNfxGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qoJQMR/C8/XW1DhDotg4GuMC13ENDWNhBtrm/wJ1Mlo=;
	b=IdfeCJAGFR0qChXNqEq97A+JvAONwypyPFqh+zk1WN7RjBMrDtqE2s6sasl8MPW5Uc8X
	 VW/YTgrGYQqxbBgHXWWDQ0JB/FwqtJGnePaejQtk0BZNZLpDaLukKWUTdJRMUg49gYj1A
	 vpVE57KIi9Dc5UbX3aKdibG3nk9r0Jd8CeRllm5wu2IiNX4xymqs+5FPnB0pV4gdrE55Z
	 7ndPbFyQJG/EMjoq3vEhZN7V1OKffpzMfAz/8PCBeYpyTUejOiO2awfFrnmbG/3yziPwV
	 jwl+3plkdDt6q08vv6SF7Dk67aSo0ozvTITWCNXURcNSK7u8Zig3s4ZvRTokP6xbEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSTrkz06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CFB606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSTrkz06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6BC61F0092B;
	Thu, 10 Dec 2026 05:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881130;
	bh=qoJQMR/C8/XW1DhDotg4GuMC13ENDWNhBtrm/wJ1Mlo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mSTrkz06Z+BU/9sDY0ivuQeprk3N3gGKF/h2OCqkqt6V32mpf0nEvB1XzvNkJHBCD
	 XOka+znBLzLowNjWuaXiCgolVq+M+k+elwgl44H9pGC1oC5KHHw55mWWHaZtf66o4J
	 OIxGVV1SjOmLM5W2nXysTSMBC2sXTPKtNt90iPgtXmTuSYalra6dU8oefstrK5X7Jc
	 wIPO2zVeHR7j/VjsWLfdKEfIDGGlOEsxDMWjODmUg86ZqS2Tg0NSC45L6MN3JVRqlc
	 1kc8YqaQH6nzUwVU9SCkHPhGQf2pWGtJEdhq71GTPJn4NUMuHLRNQR4RlrZ3VGUys5
	 mEAuJIcMaH6wA==
Message-ID: <sashiko-outbox-260255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/4] libbpf: Reject BTF with reference loops
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261210052021.119122-4-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
 <20261210052021.119122-4-mehmetozkal12@gmail.com>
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
Date: Thu, 10 Dec 2026 05:38:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] libbpf: btf_check_ref_loops() omits FUNC_PROTO and ARRAY
  index_type cycles
- [Medium] libbpf: btf_check_ref_loops() rejects valid Go recursive
  typedef BTF cycles
- [Low] libbpf: btf_sanity_check() doc comment detached and left above
  btf_ref_next()
- [Low] libbpf: btf_ref_next() omits BTF_KIND_VAR from reference loop
  check
--

commit cbaf83d74f647c1dce9929248d89dddd65d1ce72
Author: Mehmet R=C4=B1fat =C3=96zkal <mehmetozkal12@gmail.com>

libbpf: Reject BTF with reference loops

This commit adds btf_check_ref_loops() to btf_sanity_check() to walk
single-reference BTF type chains and reject reference loops with -EINVAL.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..25438adf0ade9 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -820,6 +820,74 @@ static int btf_validate_type(const struct btf *btf, =
const struct btf_type *t, __
>   * kernel's validation and validates only properties of BTF that libbpf =
relies
>   * on to be correct (e.g., valid type IDs, valid string offsets, etc)
>   */
> +/* type that t refers to through a pointer, modifier, typedef, array or =
tag */
> +static bool btf_ref_next(const struct btf_type *t, __u32 *next)

[Severity: Low]
This places btf_ref_next() and btf_check_ref_loops() between
btf_sanity_check() and its block comment.  Moving the two new helpers above
that comment keeps it attached to btf_sanity_check().

> +{
> +	switch (btf_kind(t)) {
> +	case BTF_KIND_PTR:
> +	case BTF_KIND_TYPEDEF:

[Severity: Medium]
Can including BTF_KIND_TYPEDEF here regress parsing of valid Go BTF?

Go allows recursive pointer typedefs such as "type T *T", which encode as
TYPEDEF -> PTR -> TYPEDEF.  Commit 3781413465df ("libbpf: Fix BTF dedup to
support recursive typedef definitions") explicitly treats BTF_KIND_TYPEDEF
as a valid cycle breaker alongside struct and union.

Rejecting these cycles in btf_sanity_check() breaks btf__parse() and
btf__new() on such Go BTF files, even for consumers like btf__dedup() or raw
dumping.

> +	case BTF_KIND_VOLATILE:
> +	case BTF_KIND_CONST:
> +	case BTF_KIND_RESTRICT:
> +	case BTF_KIND_TYPE_TAG:
> +	case BTF_KIND_DECL_TAG:
> +		*next =3D t->type;
> +		return true;

[Severity: Low]
Should BTF_KIND_VAR also be handled here?

A crafted object with a self-referential VAR passes btf_sanity_check() and
loops forever in tools/lib/bpf/linker.c:glob_sym_btf_matches() when linked
via bpf_linker__add_file().  Adding case BTF_KIND_VAR: here closes that gap
at parse time.

> +	case BTF_KIND_ARRAY:
> +		*next =3D btf_array(t)->type;
> +		return true;
> +	default:
> +		return false;
> +	}
> +}

[Severity: Medium]
Does btf_ref_next() miss reference cycles through BTF_KIND_FUNC_PROTO and
btf_array(t)->index_type?

A crafted BTF with a self-referential FUNC_PROTO (or PTR -> FUNC_PROTO ->
PTR) bypasses btf_check_ref_loops() and overflows the stack in
btf_dump_order_type() during "bpftool btf dump file X format c", because
FUNC_PROTO recurses into return and parameter types without marking ORDERIN=
G.

Likewise, a cycle through btf_array(t)->index_type bypasses this check and
overflows the stack in tools/bpf/bpftool/gen.c:btfgen_mark_type().  Note
that if FUNC_PROTO cycles are checked, valid Go recursive typedefs
(TYPEDEF -> FUNC_PROTO -> TYPEDEF) still rely on TYPEDEF breaking the cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210052021.1191=
22-1-mehmetozkal12@gmail.com?part=3D3
