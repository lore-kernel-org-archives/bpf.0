Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201624;
	b=YWVJxFtlQIYstaNeEzAkHoMley1M+jVjpbknit8GBE1kOfDbRl6vUUN6taCuneYSxdFU
	 8s7os1XQtF4YCvBq1k/kdWOMkgdpgmJ8EP3XdE3a00ItPGGbWXcRJzLUgt3SPEpcnk/p5
	 EGFER83R46TzRkOJ+k+fjddUBgTSFShImQAke4MIwdEX2yA+1Vec3bvE6SWS3vPcXuqXs
	 Q32zylqXsDVBwGSvBP3stKW2g/Jt8ETRSosUc3cp9oGtMNQEnZNaOd0UROzTF+kX+3WWd
	 9KCsG5qgpURtxM+6VPOXGTUTqYAmJBxi9YqGBK1SxuFx3exxxZ93rNhMgYAtRuE7NPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cra9wn9RWMObz9QdS+5McS4hNejuLDX33nbQ2eKo2UY=;
	b=ScSpVdwXrCNHiQtpCm9lStaoQhYql1UE8qvil4qaphPQyFLlQA9H1OKC68HRLSLbQtuo
	 P4ZO0f/7e3G7UW3TdKxa3BeKfU7e7o2vIt14Q4fl9Vk3eB+OjtmNv/X+WzSMRzt2HtwQS
	 h5qeut2XKjqlBdc/Rr7qkHSsB2Tstpj9da/YneutPlSW9b9kQSSlTQdEgpwqJZDRvE9M6
	 pcy5VO1+z2HqVVNJgoMQUJ1NJFR86kgQoFH4B01h1D1SJsdWFmT0FUcBELtDf4Ep4k8KO
	 B93UojL7OYRTpSW8TKDkVmnnidVTkI4YMeNSORSQxiCJuOly3zenIwMNuM26ITj0LtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIpB8jZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D061606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIpB8jZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0891F00936;
	Sun, 13 Dec 2026 22:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201624;
	bh=Cra9wn9RWMObz9QdS+5McS4hNejuLDX33nbQ2eKo2UY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fIpB8jZgNIdqf/2pCifygZb0h2S0eE9NfDhNVGxy4eepCvfRuUAgR7d3wrYXX3tGL
	 MzSdkOVML/x4xUM2Xbwmi4CsG+iS82RJS8ECZYTLDsWW7eWfnb3y6q7b2XYcHXeoCD
	 5SwIbcefPYDYljkveiDUtkchycaC85haxxH943zoM3tDubZtemW5VtMo6foIUxYPpU
	 2xiyhLqb7MtyM2UrTC4o282XtPGvUoKmFqOjVm0HV+lNFPyFEa0DB/5LEq9ySfIDeS
	 FuufzG4RdpaVBmkDW6H1HWf8zsPZvKl34fSkW5Co1v6SZ0FqedCBAWWJzDOzUwCd/B
	 3MmmrPrCZGqLw==
Message-ID: <sashiko-outbox-267362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 12/22] resolve_btfids: Remove -EINTR and
 -EEXIST from all tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-13-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-13-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:40:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] resolve_btfids: missing Fixes trailer for means_failure() errno
  filter bug
--

commit d8c43a48c0e04dca1f9bbfd53b5e5e50d8e962ac
Author: Alexei Starovoitov <ast@kernel.org>

> resolve_btfids: Remove -EINTR and -EEXIST from all tags
>
> -EINTR means "a signal is pending". -EEXIST means "the object exists".
> A skip returns these errnos without a signal or an object:
>
>   skip bit_wait_io() with -EINTR
>     -> the uninterruptible wait_on_buffer() returns too early
>     -> jbd2 frees a buffer during I/O
>
>   skip nft_rhash_insert() with -EEXIST
>     -> the pointer to the existing element is not set
>     -> nf_tables dereferences that pointer
>
> Remove both errnos from all tags. The scan already does this for -EAGAIN.
>
> On x86-64 with clang this removes 156 of 17187 tags. Another 432 tags
> lose some errnos. brk(), munlock() and munlockall() lose their tags, but
> a program does not need a tag to attach to a syscall.
>
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

[Severity: Low]
This fixes an incomplete errno filter in means_failure() that allows
fmod_ret programs to inject -EINTR or -EEXIST where callers do not expect
them.  Should this include:

  Fixes: 4dd950adacad ("resolve_btfids: Tag the functions that return error=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D12
