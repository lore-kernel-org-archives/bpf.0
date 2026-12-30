Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647081;
	b=47gj1Kl2QEe/bogI9ULnqu20eBl6IziF4EMH/lGWdUvt1m2dUzkEphOe5Le17gxB4HO5
	 lARMoH4/LiRrA9XnFNM6Kk2rJp4/ab0UHnkl2elJnNlZPstsfv+jHRI2JyxCcUmSxJyc5
	 to4hkkrEsLRT1mHUQmPboyqDhKLv9dL2owV5VEU6pXZE+2xkqjndVLTfehe9Sf4BZw/9e
	 43kFsXVUZXSw0FS1SCzAPe++tIHFThl51phrCM3Q+8UBdJ6kX5JDXcu6+j68xQL7WKBnK
	 uN1cf0GP83f4FQrV1IZZixUx78qN82ai8I5hh4bSy62X/ZRC8O4Iv6R0xwMRsQ+swow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rHWhEzGLXgjdZ3Azp6fFEPuIDwcQIOwmAezRYhdDCfA=;
	b=m1zycFwbCVjNr7nNr8sy2yXKmbFRypGrah+3S/gFGtJJcB4NCa8uck8WsYvDv4UuJDg/
	 TjfoOGx7XdD60l/HWzRvUQlht/AKjfDfIbomXVaBAdMe1szM16tCt1QzBRyabW9PBp+NC
	 opE8QVexKPqtpH2q+ffzxNhscP4JubPdqXEYFWoncTcv1HLKoF8xXF0e9Eb7qalPDg4w+
	 01AG4qbDKDKlfgoK0Jk327g0ZQlqFrgt1ACXdwhPTX/fOY+SaQ8RCVIMmmF704jHIz5EU
	 WnQZqhlrdTHlHArcUFtrM72vQrYyACD/NTfZhEhOac6+E4JWXFplyZC3sYX54g8RvOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVrITjM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC6C606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVrITjM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6181F000DA;
	Wed, 30 Dec 2026 16:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647080;
	bh=rHWhEzGLXgjdZ3Azp6fFEPuIDwcQIOwmAezRYhdDCfA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VVrITjM+Qz5bECtO/1HZyYfUclw5rJe1wnVOaOK54XFhNIHgzRgwfGthCJso5F27e
	 HikCg9bQ96Jug5bK3SYcBrQmFB0bc/KmlC+DfBZhlWEsyeMyyxOKpnn7Dy/xs6Gfjh
	 15eMVmZH+8qF+560+V4v9P0/I+wO8DqUsLj+hghrkVs9cY46qHkqymF/X1JYGLlC7z
	 R5EEh+Ntn8K/XZeBYRTz9tp4inVO4OAM3yYcB8oSTISb64cHzRBmGdwHZgpozddhlr
	 pimWtRK7RUpXmIKNEwRLfNLgzj7ouuZU9ffahtouhnjMCry1bkDZkc8tXmKn/w2Imy
	 /f3bWsVGob3OA==
Message-ID: <sashiko-outbox-293044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 09/10] libbpf: Add ring__new() and
 ring__free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <602f792f392f5c9c4a6a6f251e3f3d69ea04862a.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
 <602f792f392f5c9c4a6a6f251e3f3d69ea04862a.1798645332.git.memxor@gmail.com>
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
Date: Wed, 30 Dec 2026 16:11:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: ring__new() bypasses libbpf_err_ptr() on error return
  paths
--

commit c4e00b450ea114dd0d35193130254b069e28c4d2
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Add ring__new() and ring__free()

This commit adds ring__new() and ring__free() to create and destroy a
standalone struct ring for a single BPF_MAP_TYPE_RINGBUF map without a
ring_buffer manager.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index dc155f63412a7..2a047e9ad5bd6 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c

[ ... ]

> @@ -205,6 +207,44 @@ int ring_buffer__add(struct ring_buffer *rb, int map=
_fd,
>  	return libbpf_err(err);
>  }
> =20
> +struct ring *ring__new(int map_fd, const struct ring_opts *opts)
> +{
> +	struct ring *r;
> +	int err;
> +
> +	if (!OPTS_VALID(opts, ring_opts))
> +		return errno =3D EINVAL, NULL;
> +
> +	r =3D calloc(1, sizeof(*r));
> +	if (!r)
> +		return errno =3D ENOMEM, NULL;
> +
> +	r->page_size =3D getpagesize();
> +	r->standalone =3D true;
> +
> +	err =3D ringbuf_map_ring(r, map_fd);
> +	if (err) {
> +		ringbuf_free_ring(r);
> +		return errno =3D -err, NULL;
> +	}
> +
> +	return r;
> +}

[Severity: Medium]
Should the error return paths in ring__new() use libbpf_err_ptr() instead
of assigning errno directly and returning NULL?

ring__new() is a public LIBBPF_API function exported in libbpf.map, and
libbpf's public API convention is to report errors through libbpf_err_ptr()
on the return statements (libbpf_err_ptr(-EINVAL), libbpf_err_ptr(-ENOMEM),
and libbpf_err_ptr(err)) rather than hand-rolled errno handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798645332.gi=
t.memxor@gmail.com?part=3D9
