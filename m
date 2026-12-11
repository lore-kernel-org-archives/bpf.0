Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994123;
	b=1gJ0CeXTXsfqEUNg1KZYUBI9MlP3Wf/bUVT5C+aNag0Lo5rrCBbuG4QhxhLjX6IgzTDn
	 PQO5U7iwRvaoTBfri/08O2F+2LGf3Vf7XnUXG8IwhcN5dvmMxOAFwb0tiiNf0gSN94yzw
	 bQCYvVWp9B/7bfovK33BcOz7mOyJZKLwoIhD5WBhwSjwH03+W81pgOe6ugZdWlI7b1U1j
	 kgNAE8izKhLYLmqpjESi7UF7/ZpUNY7miyFHU9yt7iKOhw2FMVgFB3X83B7+UO8LlM2hw
	 2Ghx1o3PyUfl3HnY25CqlCYPfOjYITQ+uVZp1YrRgD3gXmqn0ybVC9JhyZhyvmG8JVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y08Ej8qAWnT+11MWGIQ85qUy82d6/rI31+ifHmdRf9c=;
	b=JXTAQ41JZzWTkxx1D6u242J/DszsPTIb0mk0CMNOK7GdqIfvDRJD1ojiE/Z6qD+6lM29
	 8S6sm7oFDxNDtEGhn4E0Y/skNgmcHfSCV1eWLeHR4qo17Pm4pgQaSD6tfLO/Eh2cdpbee
	 Tx5kk12ePzCLh97YuLCo15tK3HXFJJST6ZrC1DrR576oJvqo5uHmh0SV3xj7V3ahQdiGN
	 VIXMJCWkK98mjYflhWfpj/jLbT5Mr3WG2esoXtcAdAlKv3DuMIlxgNGyTTmuKtk8YjOiO
	 3UYxK+ZVcnQB368CSXnqNxexs7bjZJgE8ct8o8hvHNPP1NOZyu2jNLJG/HtyvDWFmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8XqzCOU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F02606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8XqzCOU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3800C1F0092B;
	Fri, 11 Dec 2026 13:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994123;
	bh=Y08Ej8qAWnT+11MWGIQ85qUy82d6/rI31+ifHmdRf9c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=i8XqzCOUfsGC3U11WT3yxCs7W53csie2ixHD1W2cYqVLTCwVNmikMrTsVBI9CK/mI
	 nUIBqq7+7P9hCgbrS4KObgWIkAh50wOvko7buMTrkvnsFfst1Y8r7Dmi81tBHt8SuU
	 bEs7gfRdFL9Nz06ESpzNXcuMbwDSdFfxatXuLomvYnR8AgRq96mjxttuHPD7rDckaE
	 vvdNO+yPbAwxNBfX37WKpvJvdg6Gc57PHd/YVJrd9IYuhI5ws9pHBQRcCleSqWHxTF
	 br+nl3Z4EXx4I25SMG0DjZMqPaVPE+3yI7LwWswjLbmBTarVOBb/m2JIQ9oOcW0EEH
	 CjAK6CVeyov3A==
Message-ID: <sashiko-outbox-263453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 05/15] bpf: generate direct-call images for
 mprog chains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261211123044.4037985-6-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-6-razor@blackwall.org>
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
Date: Fri, 11 Dec 2026 13:02:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_mprog_compile() leaves constant blinding enabled on
  kernel images
- [Low] bpf: bpf_mprog_image_free() removes ksym before execution RCU
  grace period
--

commit b658bb54302b57d435d0b803392b281cd6268235
Author: Nikolay Aleksandrov <razor@blackwall.org>

bpf: generate direct-call images for mprog chains

This commit adds bpf_mprog_compile() and bpf_mprog_image_free() to build
and tear down JITed direct-call wrapper images for mprog chains.

> diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
> index 1394168062e85..b756931a00c8e 100644
> --- a/kernel/bpf/mprog.c
> +++ b/kernel/bpf/mprog.c

[ ... ]

> +struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 co=
unt,
> +				   const struct bpf_mprog_jit_opts *opts)
> +{

[ ... ]

> +	len =3D count * per_prog + 3;
> +	image =3D bpf_prog_alloc_no_stats(bpf_prog_size(len), 0);
> +	if (!image)
> +		return NULL;
> +
> +	atomic64_set(&image->aux->refcnt, 1);
> +	image->type =3D progs[0]->type;
> +	image->jit_required =3D true;
> +	insn =3D image->insnsi;
> +	*insn++ =3D BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
> +	for (i =3D 0; i < count; i++) {
> +		*insn++ =3D BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
> +		*insn++ =3D BPF_EMIT_CALL(progs[i]->bpf_func);
> +		*insn =3D BPF_JMP32_IMM(BPF_JNE, BPF_REG_0, opts->next,
> +				      len - 2 - (insn - image->insnsi));
> +		insn++;
> +		if (opts->on_next)
> +			*insn++ =3D BPF_EMIT_CALL(opts->on_next);
> +	}
> +	*insn++ =3D BPF_MOV32_IMM(BPF_REG_0, opts->end);
> +	*insn++ =3D BPF_EXIT_INSN();
> +	image->len =3D len;
> +
> +	image =3D bpf_prog_select_runtime(image, &err);

[Severity: Medium]
Should image->blinding_requested be cleared before calling
bpf_prog_select_runtime()?

bpf_prog_alloc_no_stats() sets blinding_requested via
bpf_jit_blinding_enabled(), which returns true when
net.core.bpf_jit_harden is 2 (or 1 without CAP_BPF).

Although the image has no user-controlled immediates, constant blinding
expands every BPF_JMP32_IMM verdict check into a 3-instruction AX
load/XOR/compare sequence on the hot path.  Its extra allocations can
also fail and silently demote the chain to the indirect-call loop.

[ ... ]

> +void bpf_mprog_image_free(struct bpf_prog *image)
> +{
> +	bpf_ksym_del(&image->aux->ksym);
> +	perf_event_ksymbol(PERF_RECORD_KSYMBOL_TYPE_BPF,
> +			   (unsigned long)image->bpf_func, image->jited_len,
> +			   true, image->aux->ksym.name);
> +	call_rcu(&image->aux->rcu, bpf_mprog_image_free_rcu);
> +}

[Severity: Low]
Does bpf_mprog_image_free() remove image->aux->ksym and emit the perf
unregister event before in-flight RCU readers finish executing the
image?

If a caller unpublishes the image and calls bpf_mprog_image_free()
without an earlier synchronize_rcu() (as expected for future TCX and
netkit users; XDP currently calls synchronize_net() first), CPUs can
still execute image->bpf_func after bpf_ksym_del().

Once aux->ksym is gone from bpf_tree, x86-64 ORC unwinding fails in
orc_bpf_find() -> bpf_has_frame_pointer(), marking unwinds unreliable
for livepatch and perf.

Calling bpf_ksym_del() early also does not skip the grace period in
bpf_prog_free_deferred(), since list_del_rcu() leaves
!list_empty(&aux->ksym.lnode) true.

Deferring the perf_event_ksymbol() unregister into
bpf_mprog_image_free_rcu() and letting bpf_prog_free_deferred() delete
aux->ksym keeps the symbol valid until execution ends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123044.4037=
985-1-razor@blackwall.org?part=3D5
