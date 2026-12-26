Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292576;
	b=V09ZOslZXGZoMQCPiH8ld/hMlzZad0meJziNRDM9jQ4oJD+a00mE3KjRmDyU8Rq0SNNj
	 YV1bHz/CRgCmV+JsEpvDdgvBgpmfXbHnTXgcarzRCZDQmQTPo286lSxIdc1m5xWNa/tRs
	 0QFkRdyYYKXgzYEawJsYufrDHGLSzb22+PzE+NUOwhJPl/sJkyts3twXZTZTDJWPs/OzB
	 KhpnIZHsz4wPEeutagUC9jOErwIsHnqZbAtQu7AiEaiDQLI5m3WHCxTB4h3ksUePSRmrE
	 LiSPPr4kmTn/Z1El7uQT0llGWx1YxDS4q+D3WfAdWRh/RkHIDtiQkUINHuWYH4egyjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qLrrFh/xuuPFf+LcUtQCSm/+Ea1l3xbyOBXPs+H8RAI=;
	b=YxzY/OEPvKZOMhgEAo/adz4RIenNEOLgr1Ip+SuczMOvvIUjVmkr0DjlpoDMsXJ+Gvbd
	 /ItdHcnw4gJ/wm7mX2K3eTaOlRWrfbMmcL5qCEZuROyiBAmfK6AFJ3KyJUxNzc5sZGMJ1
	 vpF6fnz7ZoTdUcShf9kMwtgsDBiXxgpRJXCjmx9gPrUR/vd26SWI/VLpdZErvtMful0Kn
	 6KpJq0jct1CWtT0B2Ns9c0s9AqiNntVlPvw5cUg+jL/z3Rd/YZAMZy+UzzRMIS9M5znhN
	 u95NHIGjSfzqe8HAH6090HiDxb2Lrq01XmmjoasfzEnh5jsjOAG+pB62o+lbbcuGS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaSdFL5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EADD606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaSdFL5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD72C1F000D9;
	Sat, 26 Dec 2026 13:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292576;
	bh=qLrrFh/xuuPFf+LcUtQCSm/+Ea1l3xbyOBXPs+H8RAI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EaSdFL5kt20e7r3P9iabODpXneOm5TUS64z2K33rAeS7ib8qd1x0CBD2lGg83HjsJ
	 eYUTBvrGB0YX9miUODT7zAM3enINrM40iWCUZbd3WkY5YnmXJoQTxuQtMGjpCAmNMc
	 jQVWjr4VcXTiMAt+4VxlxtLr7jNgpwD2iLxY5VnSb8NJmnOxidY2u/nKwKhcwiLdlh
	 n08UvNksYdhKj0rpGRr7ys6KMSngYRbtajuiZ4e/OL0Wr/acKmtglnNg7ubrDM9deo
	 9P7c6g7+MnvGuR4WmjEN7rQNEUuOeOMYf9pWTItZ0c80iLiP2aMMtx1qp2VDv7y8ed
	 k5BRLyWtz9Rvg==
Message-ID: <sashiko-outbox-288983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 06/15] bpf: Search the equations for the
 largest offset of an access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-7-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-7-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:42:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: size_at_max_offset() forces exhaustive equation search
  on stack and maps
--

commit 5fe5855f532bafb26e35fbca44ee19548949214d
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Search the equations for the largest offset of an access

This commit replaces the single-equation lookup in bpf_equations_max_sum()
with a multi-step equation search and uses it to refine pointer offsets
when memory accesses exceed known ranges.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 3d6da088c5166..cbb9f7fe0dc4c 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -8594,16 +8624,25 @@ enum bpf_mem_size_failure {
>  static u32 size_at_max_offset(struct bpf_verifier_env *env, struct bpf_r=
eg_state *mem_reg,
>  			      struct bpf_reg_state *size_reg, argno_t mem_argno, argno_t size=
_argno)
>  {
> -	u32 type =3D base_type(mem_reg->type);
> -	s64 end;
> +	u32 min_size =3D reg_umin(size_reg), max_size =3D reg_umax(size_reg);
> +	s64 end =3D mem_end(mem_reg), max_off =3D reg_smax(mem_reg);
> =20
> -	if ((type !=3D PTR_TO_MAP_VALUE && type !=3D PTR_TO_MEM && type !=3D PT=
R_TO_STACK) ||
> -	    reg_smin(mem_reg) <=3D -BPF_MAX_VAR_OFF || reg_smax(mem_reg) >=3D B=
PF_MAX_VAR_OFF)
> -		return reg_umax(size_reg);
> -	end =3D bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_=
argno(size_argno));
> -	end =3D clamp(end, reg_smax(mem_reg) + (s64)reg_umin(size_reg),
> -		    reg_smax(mem_reg) + (s64)reg_umax(size_reg));
> -	return end - reg_smax(mem_reg);
> +	if (end =3D=3D S64_MAX || reg_smin(mem_reg) <=3D -BPF_MAX_VAR_OFF ||
> +	    max_off >=3D BPF_MAX_VAR_OFF || min_size =3D=3D max_size)
> +		return max_size;
> +	/*
> +	 * The bytes of the stack that the call can use are marked, and a map v=
alue can have a lock
> +	 * or a kptr behind the buffer. So there the smallest bound counts.
> +	 */
> +	if (base_type(mem_reg->type) =3D=3D PTR_TO_STACK ||
> +	    (base_type(mem_reg->type) =3D=3D PTR_TO_MAP_VALUE &&
> +	     !IS_ERR_OR_NULL(mem_reg->map_ptr->record)))
> +		end =3D max_off + min_size;
> +	else if (max_off + max_size <=3D end)
> +		return max_size;
> +	end =3D bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_=
argno(size_argno),
> +				    end);
> +	return clamp(end, max_off + min_size, max_off + max_size) - max_off;
>  }

[Severity: Medium]
Can setting end to max_off + min_size here force an exhaustive equation
search on common stack and map-value calls?

Consider a helper call like bpf_probe_read_user() with a constant-offset
stack buffer and a genuinely variable size in [min_size, max_size] whose
register has a sym while sym_equation_cnt > 0.  Before this patch,
bpf_find_next_diff() returned in O(1) whenever mem_reg was constant.

Now max_of_sum() sees max > enough, rebuilds use_links via
link_sym_equations(), and runs all three rounds to exhaustion (up to
MAX_FORMS =3D 64) since max_off + min_size cannot be proven.  Across loop
states, this inflates env->cost and can push complex programs to -E2BIG.

For PTR_TO_MAP_VALUE with a btf_record, check_map_access() only restricts
fields in [reg_smin(mem_reg), max_off + max_size).  Using the first
overlapping field offset as end (keeping mem_end() when none overlaps) and
skipping the search when mem_reg is constant would avoid the regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D6
