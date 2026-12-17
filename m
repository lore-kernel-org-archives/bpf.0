Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528491;
	b=HQ81KySfOGnSA0cLL4qdNvSpjbRwlk5MxKNHIOC5oFwFOKy9wj3gmtZOfjLJf7paWdbz
	 Yy0YvmVPxO2fcI2kxxvGk0hwiCOC+Wg7BaPbmIIdHVoLZPhvLiJbZvEpPpKL3447vH8xr
	 Xh2wHk53v2oR570KytlAfmarlGfbK/aIRD+VoC2kUiw0ks+005NCo0lgJPe1lyhUp7Rnx
	 ra0TV9mjG9I9O4Nq2FeTEhtM035iUhNX16eHhOAFl1Q57pASmqHMWZrV/a94BYjPa3IiU
	 Haz6zHoKox7C0fXVRj3eJvZBFdMuShg1s8VwPHdSDZgHWo6BxK1l8uugM8jv7IrmiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cUvoYCDRP0YTaLeTy0a5VDDtStABliSRi0LlMiViGWY=;
	b=W1qq93lQZMOFQvhx7iTt65XZwb8Cfs4bPqsV0zy8DLInFgYlr3wsHiOYQ0c3jXfo5Cx7
	 O6gaCTVKtWLHANDbsG+0+oVbm9t1pdEqxQiej0pgDv8NTAh0CcRxTerBQu7RP6pjqsNYW
	 9j1K3LoC79+WOORsGNt/nu72CL5FKCXs+69uZlc5LgkUNWCAMOhevAKCJtL/+xcLEKI+y
	 P0CKTuqtHThtO+KjVoL3w3rMdLuq/xUNYvOKb5EHWxekp0mSzl7wgreP2pc7WwTqmvBek
	 A8NGznPcvuFwnVTUmhnsF3bZag9sCmQvbu4a9Yoz5m0omUu9nxhZYPrLH3mCB8vSu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhRfQ9Zz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B85606A32E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhRfQ9Zz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5731E1F000D9;
	Thu, 17 Dec 2026 17:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528491;
	bh=cUvoYCDRP0YTaLeTy0a5VDDtStABliSRi0LlMiViGWY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LhRfQ9ZzBd3I6kERh9Ymf2XBQGY6giGylU67p9F03M4F3L6Irhkmz6NoGdcYDhYvZ
	 2k9r/hBAa8LUqfSmIMJRslo4Xfa3QjpJKwlUbAl/8HGGv9sL2Y85p7eH/4+itdmWJS
	 K9pbCUTWqmY3q/BbXm0mBYG9YQ+JiCtgb1KCcjzBCpQxGo7T2wfQtsYlGt30xPOV0+
	 cIrZSXDMJDFPlwbT5XCtNougEeUeHaRay/rdvCHhUvgQ4Pgm5JlAl9Aa1F+tQObfw3
	 wYpTt3N+BouUNc+drfblPvi0xOVJe6LORySDuFZv/9WZwbaulVrEB3Nz0ew0BGf1UE
	 ST02vgeukjmSA==
Message-ID: <sashiko-outbox-275766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 23/36] bpf: Count typed arenas in the memory
 usage of an arena map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <619707bf1751ca5fc99284b9c69fa375f3a58b63.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <619707bf1751ca5fc99284b9c69fa375f3a58b63.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:28:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: typed_init() omits r->ta.record from typed_region fixed_mem
--

commit c208c5f9c0e828eb641e345e532ea796607a8eca
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Count typed arenas in the memory usage of an arena map

This commit tracks the fixed allocations of each typed arena in
typed_region.fixed_mem and updates arena_map_mem_usage() to include
each typed arena's fixed_mem and mapped pages.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 70973a401809b..2c89add2745d0 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> @@ -749,6 +753,7 @@ static int typed_init(struct typed_region *r, u32 siz=
e)
> =20
>  	r->ta.slot_shift =3D order_base_2(size);
>  	r->ta.chunk_shift =3D max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
> +	r->fixed_mem =3D sizeof(*r);
>  	err =3D arena_base_init(base, typed_nr_chunks(r));
>  	if (err)
>  		return err;

[Severity: Low]
Should r->fixed_mem also include r->ta.record?

bpf_typed_arena_get() allocates r->ta.record via btf_record_dup()
alongside r and keeps it until typed_destroy().  typed_split_record()
only counts r->page_records and its per-page sub-records when a chunk
spans multiple pages, leaving r->ta.record uncounted in all cases.

This undercounts each typed arena in arena_map_mem_usage() by
struct_size(r->ta.record, fields, r->ta.record->cnt) bytes; including
that size here would account for it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D23
