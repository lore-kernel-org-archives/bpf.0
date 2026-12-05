Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433930;
	b=tYmkPWIJ4ZjqdE9Gi7BbQ7XImYfKgH/AJCDtwyQcSrsEKyqoH3hACfaPCpI+w38mJ0Yp
	 1dCHzCWIzRIgLj+WmpYVmOMTUzYsM5z8weQ3kEjBn4K8JRsWY4iMGXUSu0FLpBArgQJxM
	 Oh+w4EwOfivZiKiOrXdyUPDBzJZeITfJXpPly7K/tNReef4lr1eesdIWhkmbaE+cEd3H9
	 j0gLF5NDLpRGz3bixFvHhZFxRps/mr5hxahsz1KZlRWpsFWj1EyTjyTsLs+7csNyXYESt
	 yh+Pj5yZDJTiupyVjVoQXztNmKzzQFHiDZqA6idZq5fJSz7uLZutYHwCZxJnDNY5v7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7aaHHRrQzidj4Kep7WZBBduzymzE5l5Ep7qkmMCFhog=;
	b=pDmvxGhZpIe/80184o4XT5p6m8OgA6hU7BskzNfpeSvKE0aEfgWFlI5Alq3Ofx8GYtKN
	 lY0tuu5++dIGmO0wgfPE8czxkeWdKst5INz9QwpNvji3pI+OjfkaZHNNayzHvRpBggUOj
	 4ILNFIAA2+8RsqOi+gtPXR9JvbkHaDFVHn3++X7vsvVDO7ye+3ExUBcmgf2fvyqQQqXMI
	 yNGpPguwgIoRAX+rhXtwgo1TvjkzuutWWqBXvTPjCffh+NzLIxs74Umj3ruvdb5/ZdCh5
	 vPNiSi4JZTI6u3ByC2zbkTLV49OnjEnpq9fNNT3/226ph0vuOdpDWDiGxCKMjFaqPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuelo+Se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAB0606A683
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kuelo+Se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC0D1F00A11;
	Sat,  5 Dec 2026 01:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433930;
	bh=7aaHHRrQzidj4Kep7WZBBduzymzE5l5Ep7qkmMCFhog=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Kuelo+SeMXk3PnufCvilAO1GSfNK78HZClHRA0wkbtV2Jv5xiZ34RWyfD1xBIooqq
	 +tJ1S9C8OPMuahEkQGlbDOs5NPglqBU1ddIuawG4lSh43rTrxHwtoRpr4AANU5ZrF8
	 1yiLBS0JFZfw/rgja4X6D+FjH3Vt2uvxMYrNPf2sHEuHqLVsMMS0+do/jiiVftziin
	 qKz/TcUzsQm799ASVftWX+yQ8CR6RsrKpGX8wbMWTBB4nxHvcewTshLzZqiHKRyk6d
	 7xMaDT8aC6V7OaTKhU1sRXXp5UeFVPR8/lfCusGwKjaQU+ZHGyHkn/p7AXye1jwTlJ
	 txoVNCgk8PTTw==
Message-ID: <sashiko-outbox-250893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/4] libbpf, bpftool: Keep places of programs
 and maps in light skeletons
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261205010519.2565529-2-alexei.starovoitov@gmail.com>
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
 <20261205010519.2565529-2-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:25:29 +0000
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
- [Low] bpftool: codegen_attach_detach() emits attach helper for
  uncreated struct_ops
--

commit 5cc89494fb6061133b6673a4a512cf419242013b
Author: Alexei Starovoitov <ast@kernel.org>

libbpf, bpftool: Keep places of programs and maps in light skeletons

This commit indexes programs and maps in light skeletons by their
positions in the BPF object rather than load order, so non-autoloaded
programs and non-autocreated maps keep their slots with fd 0. It also
updates bpftool skeleton attach generation to skip non-autoloaded
programs and non-autocreated struct_ops maps.

> diff --git a/tools/bpf/bpftool/gen.c b/tools/bpf/bpftool/gen.c
> index da5f7c9d99abe..97b2a06f6ca0c 100644
> --- a/tools/bpf/bpftool/gen.c
> +++ b/tools/bpf/bpftool/gen.c

[ ... ]

> @@ -656,7 +659,7 @@ static void codegen_attach_detach(struct bpf_object *=
obj, const char *obj_name)
>  			continue;
>  		if (bpf_map__type(map) !=3D BPF_MAP_TYPE_STRUCT_OPS)
>  			continue;
> -		if (!(bpf_map__map_flags(map) & BPF_F_LINK))
> +		if (!(bpf_map__map_flags(map) & BPF_F_LINK) || !bpf_map__autocreate(ma=
p))
>  			continue;
> =20
>  		codegen("\

[Severity: Low]
Should the earlier per-map helper loop in codegen_attach_detach() also
check !bpf_map__autocreate(map)?

The aggregate <obj>__attach() loop skips non-autocreated struct_ops maps,
but the earlier bpf_object__for_each_map() loop still emits
<obj>__<map>__attach() calling skel_link_create() unconditionally with
map_fd equal to 0.

Calling that per-map helper directly issues BPF_LINK_CREATE on fd 0,
failing with -EINVAL or -EBADF (or silently attaching an unrelated
struct_ops map if fd 0 was closed and reused).  Skipping the helper or
emitting a no-op returning 0 when !bpf_map__autocreate(map) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205010519.2565=
529-1-alexei.starovoitov@gmail.com?part=3D1
