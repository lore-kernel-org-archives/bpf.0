Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350609;
	b=WSmlD9F6COxYSgIE5Iwdl1ACQE3bq8RfhR0NhXGi21EHMWeeHdBOy4WENwSBw+C661WJ
	 Lkx21cqEcc5/Y2fCufE7wnc73mGuBuQDkYj3dwy2QstbSKXl08/Ixt9sZeWFQJh6jD0AI
	 ruEBuW7j8h2iCT5KKMkZzkusc8kjCsjrIAD/2eOcqZcTJiMPA+oeTfBTT8p7f07aBk0f5
	 9ddRHhqyQHdrXzUGUBxQqQD9idJ+SLnOzhmf92eGS4Yb1h9L5CgxN2XnN1kO0nx9wRlel
	 IAFcnEYZGrrnUdy3AQs4HMmdCH3eKQ8xj3hoCKhKcKVr9Ro/RWoqvnweIH+UXqiX0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ygd8IEOnRv43do3p05tAdjVDfoQEbfBdbtyC8wjTuoo=;
	b=jOhMBlMq0CCrvjaw8M0ASXw9/a8t7DN5jyLRB6aC7ezyAHM/wuElhFwN9a6T1zr2FKl3
	 nqlIvEOUZbQufcebeXkNOjxFOe2/5wbrkWu/gvP+JyNfqKknlh+sb7SI2I/q6AQEQW38f
	 YS1PsAaloVc5/N14etqlyGvbLgqqjqeTq86prSC+IhLgDB0ZYA2ZeEuPI5VFmn0arcY3c
	 RtrdZty9UCcb/y1NL/E+98YJHAALQ8oVSmiN397JTmG8cKImOk3yx84uRNxvCQfELrEiT
	 OH6TiHs3VqhCB5LXAo+8mvd+dMlbQju0wq9pA4/5TW65qhU7GlFuVcQ2mpf7StSLL9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nkow0LOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC0E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nkow0LOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756401F01564;
	Tue, 15 Dec 2026 16:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350609;
	bh=ygd8IEOnRv43do3p05tAdjVDfoQEbfBdbtyC8wjTuoo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Nkow0LOWkCzibi0GIfDLgyx+MrlbphMC8iEQNmm4jmC+GVxJl4Qhrc3cVj4zu1JS6
	 YXdOpdq8ozBLQZR6/55gYqIM/nJg8AY9jGyaXfBWPqzS1iPwqMBXI3NP1RtX7W+FI0
	 9xPDtYAYZcdncYs4idspu1zQw5NbMdLG0ygdFyUmQQBFs2xfdNjsySFjiZRF60d1za
	 pHuxshtTJ7UbVVGWIostJjx5Uy9xLJTd+/7THoRA6QHLY0zsBSJUiEmehvUjHmdGqZ
	 3dpDYaTRc5cg0yjh7P5kRh18jJwwUDyyICuN3MJr1DT6lz5v3s8X3qUYFrQ+qbMkyS
	 /qg6ubcFVWR8A==
Message-ID: <sashiko-outbox-271038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 09/10] libbpf: Add ring__new() and
 ring__free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <c31878d8f5e275ebc7a0d6a8212779d8e264a6a2.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <c31878d8f5e275ebc7a0d6a8212779d8e264a6a2.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:03:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: ring__new() bypasses libbpf_err_ptr() on error return
  paths
--

commit 070b66409a9b7b848c0257e532ca9e0b2d712809
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Add ring__new() and ring__free()

This commit adds ring__new() and ring__free() to libbpf so applications
can create and manage a standalone struct ring directly from a ring
buffer map fd without a ring_buffer manager.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index d5d0fbd41c966..b1a385126f6d6 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c

[ ... ]

> @@ -244,6 +246,44 @@ int ring_buffer__add(struct ring_buffer *rb, int map=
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
Should ring__new() return libbpf_err_ptr() on its error paths instead of
setting errno and returning NULL directly?

Public pointer-returning libbpf API functions report errors through
libbpf_err_ptr() on the return statement (here libbpf_err_ptr(-EINVAL),
libbpf_err_ptr(-ENOMEM), and libbpf_err_ptr(err)) rather than hand-rolled
errno handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D9
