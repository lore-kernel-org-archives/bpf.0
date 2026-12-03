Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321616;
	b=mjBkM1yLWcaRCnKneUnl9bXJjf26EHv7gT3azsQFV9JtdvDDhockzZE4URD+8gfWVLBb
	 Q1IhbeRIE75NL69CoPerWqOAZ8Iz9AK4NqZrVfJ7L8QRXFvBRyTLFNANx4GjOfYFsbZWb
	 aAHGORq42lMxdrlL83AnUxdKyGcWnOs/SfLeC5BArGwHF3ZiHYL/XpeIm6h1WHAaQOUxE
	 yNlRfpgSt3siWYhxoJzwrulCgAc57Y4HJDSYGCfDfr/m1zx8yNd7Cji0RUi01bNDUOuXA
	 sVjB/WJb+dAF3GdxR9XSRSzzHo42Sgn6zuAc1iIAr5fK6wNkd431DyV4UaV7p0pHDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B9CP1sWeT9qS2rcQ23MHJsNHWC4t+8iNG1PuUsJMCfg=;
	b=swk6E6RN5Vekk27X1oFCan5kLk9gDgaTt1daQuhElLtJ8v+a+MBXUEvnAAjWUSnIUcjL
	 jbqPtmbLiUZJu8iEffkHA1KPw8t+YYjSWIS86WYJOlQ1QnTp6Qnu+cy1w3LzVoSrYid5n
	 YQVl6ZniHqa5ZgTB5aTOATmsN2ol0ZgwLzYFGFi7dSE3KAUN/aOvhbiE1ghn40643b6zs
	 M5c3Eidtsk6BxdUnPzOud+XIXN6Gx+YBFAeAixIEqTLIafgLQSybSfHkEEcGWOxlPN+JL
	 oUGAabpJSKdN5TCyiYyZLg+dkeTQ+bKgMhSlXnQK24k3EiUzyMyHBTejH4dGh3e88gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoqE32qw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A0B606A333
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 18:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoqE32qw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DBA01F000C1;
	Thu,  3 Dec 2026 18:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321616;
	bh=B9CP1sWeT9qS2rcQ23MHJsNHWC4t+8iNG1PuUsJMCfg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EoqE32qw8R5KPmbHyuiGMJjxXNWBq76cfxK+Plvni85X/3Kymf6gxBRlqGrzps+p8
	 w+BLkJYrWkrIkfrpDG35UGtVi8ZFjvJLkGj57uIqpL9GbudFeamB6B8hc13+bHNCOo
	 xZHKK1+KOnQXT1WugcnJQa26ar78xySDSSe5yTSpUJSko7etjwcXP+nYA4sIi8B345
	 CJVuwryzGyIGtk6zYK307h3Pk8kGUpAa+5oGIgjRzHaqT9WxNkxAc5ZJVIX64quR/P
	 oVS2wE0kDGigj4dPpxPEbBWKMjrm0uOCZ0PJkeoHjy6mMns43yI+SUpgd6SHjyYz7k
	 766fdliUq5NhA==
Message-ID: <sashiko-outbox-248359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 3/4] lib/buildid: check the file type before
 __kernel_read()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261203163126.48697-4-mason@kernel.org>
References: <20261203163126.48697-1-mason@kernel.org>
 <20261203163126.48697-4-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:13:35 +0000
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
- [Medium] lib/buildid: freader_fetch() allows __kernel_read() on
  S_IFREG stream files
--

commit 2b2bbc9fbc6dc8ab602d62d9f09a6baccfe7d1de
Author: Chris Mason <mason@kernel.org>

lib/buildid: check the file type before __kernel_read()

This commit rejects non-regular, non-block files before calling
__kernel_read() in freader_fetch() so that sleepable build ID lookups do
not read from sockets or other streams.

> diff --git a/lib/buildid.c b/lib/buildid.c
> index 22bbac1ee02f4..6ce7745507342 100644
> --- a/lib/buildid.c
> +++ b/lib/buildid.c
> @@ -99,8 +99,15 @@ const void *freader_fetch(struct freader *r, loff_t fi=
le_off, size_t sz)
> =20
>  	/* use __kernel_read() for sleepable context */
>  	if (r->may_fault) {
> +		umode_t mode =3D file_inode(r->file)->i_mode;
>  		ssize_t ret;
> =20
> +		/* ->read_iter() of a stream waits for a peer and consumes data */
> +		if (!S_ISREG(mode) && !S_ISBLK(mode)) {
> +			r->err =3D -EINVAL;
> +			return NULL;
> +		}

[Severity: Medium]
Can S_IFREG stream files still reach __kernel_read() here?

Inode mode alone misses regular files opened with stream_open() or
nonseekable_open().  FUSE files opened with FOPEN_STREAM still allow
mmap() in fuse_file_mmap(), so do_procmap_query() -> build_id_parse_file()
still calls fuse_file_read_iter(), which can block or consume stream data.

Rejecting files with FMODE_STREAM or without FMODE_LSEEK in
r->file->f_mode would also catch stream regular files while still allowing
seekable pseudo files like shmem and memfd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203163126.4869=
7-1-mason@kernel.org?part=3D3
