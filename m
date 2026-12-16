Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385834;
	b=C7wrMwo5mSlwA+x0Gqdx2k2qdPgurt97wypcplUbs7wqCSwdguW2nMnQrS2VsmafPHnF
	 QWcZeMdRLB6xXzr1OdP/YuwL1kjXl46JKoQyCZAHgOo5WjTbU4KQnk+a+AJJ6whiHsJ6T
	 Yo4Uxl4QdBPCCQ/2Wb0CyGk4bHo5hCpv2tV+OLNrRsw1kNAt0XQJU0zRiUYDYx1ij1rkx
	 ReTtCBSd1BFFyNly4jt2sUK/tOcKObdYizP+Qzl962Y3Apb00KgeW1pW7QXqHfuqfueoN
	 UsSwJ2qx+tbvn6jX4pXw1YIEZhNi1AIa77WRJGIZceSH2sizgWzUszvnW4gftm3Tojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T/AAAwV5dG6R0YtTPE1F4/AJI4sFuuRVdux2l64yM20=;
	b=Xz++0C8ekRD+PDgRznPho+ofTJdV/NygCntlAv6O/76KksA9Y/DcCYQNwLPc3y6S/PMM
	 SZFjG+tCR/FGbvFOIVAQJ6Of6Bk6Lx9C+4BHKOr/5O37RzHJwVf9dEN43WYTutd7phPcw
	 f0TnyVdp5W0cFw56VOTnPMpO/o0FSJhPsn1Y+5bQ4CzaVmbNh3BvBnE0UBaOURbZjnbQ3
	 zAPZ6gO3G1mu5PeIFTMLhVPRHqUuMBrmjBx68b7KodmqAIrmo6L4dk9gmiSCKlN/lvY85
	 SuZUtMoVzduSCHEqbt6DKdhj9h4079+17NsChMw6yJV+QJeqajeDVSEqi44LkN+Y+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGLG9FGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9514B606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGLG9FGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13AA1F00936;
	Wed, 16 Dec 2026 01:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385833;
	bh=T/AAAwV5dG6R0YtTPE1F4/AJI4sFuuRVdux2l64yM20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mGLG9FGEKi9R4MPbaASSLauGJPQCm5c+JSXmfudVbnU8clTZfqY3uw1oPtLT6G3t5
	 yGfx4+pPjmgtR2NTbbhJeJskUhiBLow8bOSnz+m5C59RMoTdJsBx3LEcXdQRlabO4M
	 51JUz0+q3KMN3/I5QYkjveuzrtt0ZB9OAE0MYST+VHjSjHri8E5HCHT4bodCCZMSou
	 /Zr2rVnOz01RF0YOJWMGAFbM2xrYYzChnIEQLUNU4DGgqBg363gE00mf8jqTcjX3T8
	 RkZ5Yel76gpq2vsJMojr2+13euowXIv1pIgsGjo7fYlgX7Cb3DGLWTHd61xn00ewk4
	 9Sz4WPUvxyu4A==
Message-ID: <sashiko-outbox-271815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/5] selftests/bpf: Fix ringbuf worker
 lifetimes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tamir Duberstein" <tamird@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-3-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
 <20261215-bpf-ringbuf-fixes-v4-3-4cf8b13d31ed@kernel.org>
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
Date: Wed, 16 Dec 2026 01:50:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing Fixes trailer for ringbuf_subtest()
  worker lifetime fix
--

commit 9e31adde58b68c4da463fc2555dbd712065f0b90
Author: Tamir Duberstein <tamird@kernel.org>

> selftests/bpf: Fix ringbuf worker lifetimes
>
> After starting the polling thread, ringbuf_subtest() could jump to
> cleanup on an error without joining it. In particular, a final try-join
> that returned EBUSY freed the ring buffer while the worker could still
> be polling it.
>
> Stop or cancel workers and join them before releasing their ring buffer
> managers and skeletons. Keep successful try-joins and the ownership
> state update together in one helper, so cleanup cannot join a thread
> that has already been joined.
>
> Use cleanup attributes for skeletons, managers, and file descriptors,
> and pass callback state explicitly instead of through globals. Preserve
> the existing zero-bound, NULL-callback, and overwrite-map cases.
>
> Signed-off-by: Tamir Duberstein <tamird@kernel.org>

[Severity: Low]
This fixes a use-after-free on error paths in ringbuf_subtest() where
cleanup freed the ring buffer while poll_thread() could still be polling
it.  Should this include:

  Fixes: cb1c9ddd5525 ("selftests/bpf: Add BPF ringbuf selftests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-bpf-ringbu=
f-fixes-v4-0-4cf8b13d31ed@kernel.org?part=3D3
