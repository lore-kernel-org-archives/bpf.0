Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201917;
	b=ivbPuyc+EjP7sHcWRNvZAMg84kJCq2clIBXC0uyqWIT0kz14hHoPJfqxKKBrq1Y2gMaE
	 ucxGxf/Bj/6rCJgugH/PD3t6J/cVmhuXX4q6sVqJ+UQpqAWW4Taoumme7CQ3gYXvWfTcQ
	 2RjUUOSvi+9WXbn3ubv8OKzyLdO9AQil5WJX364zOlI4hWZZxnJzI/7jJN7jLvh4GIJuI
	 3uv1+Sue8jlxoOsBXVbpSKs67zSdNokTvHf7qvwvQ6azf9DzALmZOdCIkYgKKNsDfY2xR
	 5RTaATjZcs1TttVEHr5lCCp0w++n/2tWG1h+g/hI6IXsZ3CR4fjY7k6hO76Y74XYipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jltv2QueB5P4bfeQ1J2y1Spa0mfk0AQVg6HAFIHmMNI=;
	b=X8+6NC/NXKvLlAa03uZVIc9mRCD77O4XM7QycKf8O9duFKyCpxHV5L5ofSV+kmXweBgq
	 WICgDFqk2h99/Qy3QB0nqQa/X78ewymk+66Nip3HtV82wgPskk8plVn5D/vNW2EiY0QbU
	 OtlfyR2Ed8m3L7wyeoIMugPz1G/sYgGAVZ6O5zyl4UGeC5cDgxOcKMDqheIiUUq3FLf+z
	 wXESdSchBv21TDxIBJjpV9WYLM+ZXc/DjwQPKDsWI6Rtca3ohMTwz0r/vC6kiDItH0eGT
	 H1e7WmeLC3xRo9LU19LPOojsN6LJtgqAZ4KQrmqI6dhg5xrZ8Hos4pGflz2ey7IL4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyTrRxWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C997606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyTrRxWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5D51F00936;
	Sun, 13 Dec 2026 22:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201916;
	bh=Jltv2QueB5P4bfeQ1J2y1Spa0mfk0AQVg6HAFIHmMNI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iyTrRxWMMIlzaN18SiWnUQjc4SwppW9TaQivQXDVdzWC7sGqYp/Ed6YVqvM2+XfBV
	 674ChwHGB6Bz7mnyVK3aFs1XNsAoicJ88IsAKEZwWwOHU3UaMQ8y8ESwHKL7bdbUdX
	 cUSA26M5eeMWkbxXPxsv78LVhg8aCX2cki3gzesgFvX8KKcBNOI0uRNc1v7odgn4gd
	 cOmIitl5yIINo9g8al0QKE7jBKf6bgSFQLd9MGUXt2BjaBBts15q6R4ME/j1wP507m
	 NLvQNiRoGEbOeDLSLsDOpOMK5/Yof2UjWYpXS1jZR458qdTK7tCEMl8tY+88l8D17V
	 7yUCYvI/XbUIg==
Message-ID: <sashiko-outbox-267366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 11/22] resolve_btfids: Do not tag functions
 that return size_t
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-12-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-12-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:45:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] resolve_btfids: missing Fixes trailer for size_t tagging bug fix
--

commit 452c43736eab634fcad51da56d303f54ffdaab38
Author: Alexei Starovoitov <ast@kernel.org>

> resolve_btfids: Do not tag functions that return size_t
>
> A function returns an errno in an ssize_t, not in a size_t. zstd returns
> its own error codes in a size_t, and the scan mistakes them for errnos.
> For example, the tag of ZSTD_CCtx_setParameter() has -60 and -40:
>
>   skip ZSTD_CCtx_setParameter()
>     -> btrfs runs an error path that has a bug
>     -> zstd_compress_bio() oopses
>
> Do not tag a function that returns size_t. This prevents the skip. It does
> not fix the btrfs bug.
>
> This removes 90 of 17277 tags on x86-64 with clang, all in zstd.
>
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

[Severity: Low]
This looks like a bug fix for fmodret tagging of functions returning
size_t.  Should this include:

  Fixes: 4dd950adacad ("resolve_btfids: Tag the functions that return error=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D11
