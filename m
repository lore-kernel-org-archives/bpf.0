Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586449;
	b=m8BsdXdsclROeAH0N3VwpOVsjQhR+joKX8iT6EnktvA60h8Ts1aaJ/Uly1cWVEywPITU
	 qD9kbDWm6sADzX3ou9hUsfEkP8s4IpbZPLaaM8S18pi86cJPM9vhdsUyB1XQSNj47upG4
	 hrNacjrcywlfQNtv8LFwazr7rffT32PAMZEWfQnE8qiujImkB/+TWJ7PIrLrdxALFrGqb
	 aLt9m1zhEho2o8rzNjgmRMwym5XnY1tC71SlvChiQrY2eB7Mhs1XoE6NJ9pHUGeDtlQiY
	 t5QKMGFahunw4xN5f6MJ408g5dQxuMLAMb1K/PL0fqbbdE/sX1vN5PYgst5PX9W72eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586449;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h4X7Rn+/2OhBpmuJ/ICi0ec+8mDv33+jGbnX12th04w=;
	b=tftWrNyNQyHjc2QgOqUNSO++AB1sK95jE2656JOlpjCEKuymHrhlg4SYaTWdELMIlMGy
	 Ls+Ffdd1bA8/Niv8794Wc5r7bAyrdAS3ZLbOpusjeAENLzg5jPB8cpyG3qgbRjiZygEKa
	 5mGl718p6Z3JQQ/leiXtl79oA9ij9lSsxHbmNP+erVrlqJsLevPQCfzXO2bh6I7BISeSc
	 7eWADtaCAdr7dWVFLuuO68XfM/JJE3FPFu4QLZL7oSr8HRMFjJsUgJ9KoMejA6LdzUVJt
	 I6M4OoJ5YGWgqcBMX+DsNU5MBWLPc/eYYJusdeEJOFW8jSB+qb+8VFsWYY0+uKGNLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFuy+iNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B95606A33E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFuy+iNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254DF1F000DE;
	Fri, 18 Dec 2026 09:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586449;
	bh=h4X7Rn+/2OhBpmuJ/ICi0ec+8mDv33+jGbnX12th04w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eFuy+iNlcydEZGK48WmYRnX7heNvNgu7OEOFENfvZPD+im1ut5RAedwAkR1J+P+Pe
	 zBShMNmpSD5c884wqExtMpCva0RO32iEP1+yBodgmxobHQTxd/iygVIWz/az0+q37K
	 vDVgxz46lUEqCg9JgDNP717HElQgybUXlJp+u+yhZ3jcnTwdbrMGHYVZo5ySjYJbHK
	 qgly/j4f+fAWWdnUOQR2TEEiZU+p5nwE01Zk0h9xWkwqbih4bkXA4IeaqlJN+Dthz0
	 0Z7kyOcBaUotLuNfHpqCT+B1tqgl7D5MYTBY6dzvIkfSJkq/cNozILhw/jiZlSsL8X
	 LJ8YpgR+f1dHg==
Message-ID: <sashiko-outbox-277185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate
 packs for JIT-spraying mitigation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com>
 <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com>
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
Date: Fri, 18 Dec 2026 09:34:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: unpriv_cbpf pack segregation causes empty-pack thrashing
  and IPI storms
- [Low] bpf: bpf_prog_pack_alloc() refreshes unused dirty_map on
  privileged packs
--

commit aad2a27235c41c1e62e09a20e381cb593756b703
Author: Viktor Malik <vmalik@redhat.com>

bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation

This commit places unprivileged classic BPF programs into dedicated
bpf_prog_pack instances when the JIT-spraying mitigation is armed, and
restricts branch predictor flushes to unprivileged cBPF allocations.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index dc000a6e137f3..2a35b34d0adcb 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -1353,6 +1357,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_ho=
le_t bpf_fill_ill_insns, bool
>  	}
> =20
>  	list_for_each_entry(pack, &pack_list, list) {
> +		if (pack->unpriv_cbpf !=3D unpriv_cbpf)
> +			continue;
>  		pos =3D bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT,=
 0, nbits, 0);
>  		if (pos < BPF_PROG_CHUNK_COUNT)
>  			goto found_free_area;

[Severity: Medium]
Can isolating unprivileged cBPF into separate packs cause pack thrashing
and IPI storms when no unprivileged cBPF program stays resident?

Before this patch, resident privileged BPF programs kept shared packs
pinned in pack_list so short-lived unprivileged cBPF loads reused clean
chunks.  With separate packs, bpf_prog_pack_free() immediately frees an
unpriv_cbpf pack whenever its last program is released, since classic BPF
skips RCU deferral in bpf_prog_free_deferred().

An unprivileged user can hit this in a loop with
setsockopt(SO_ATTACH_REUSEPORT_CBPF) on a socket without SO_REUSEPORT,
where sk_reuseport_attach_filter() JIT-allocates before failing and
releasing the program.

Each cycle then allocates and frees a full BPF_PROG_PACK_SIZE execmem
area with global TLB shootdowns and triggers a synchronous all-CPU IBPB
IPI.

The later commit "bpf: Keep one cBPF pack allocated for systems with
nohz_full CPUs" only pins a pack when nohz_full housekeeping is enabled,
leaving default systems affected.  Keeping one unprivileged cBPF pack
cached unconditionally would avoid this regression.

> @@ -1363,9 +1369,11 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_h=
ole_t bpf_fill_ill_insns, bool
>  		goto out;
> =20
>  	pos =3D 0;
> +	if (unpriv_cbpf)
> +		pack->unpriv_cbpf =3D true;
> =20
>  found_free_area:
> -	if (need_clean) {
> +	if (unpriv_cbpf) {
>  		/*
>  		 * The flush below covers all chunks that are free now. Chunks in
>  		 * use stay dirty, the rest become clean.

[Severity: Low]
Should the pack_list loop under found_free_area skip packs where
!p->unpriv_cbpf?

pack->dirty_map is now only consulted for unpriv_cbpf packs, so calling
bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT) on privileged
packs copies unused bitmaps while holding the global pack_mutex.
Similarly, bitmap_set(pack->dirty_map, pos, nbits) at found_clean_area
only needs to run when unpriv_cbpf is true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797585110.gi=
t.vmalik@redhat.com?part=3D1
