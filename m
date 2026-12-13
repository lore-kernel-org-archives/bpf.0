Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202696;
	b=waccPge817DwMAL7d8WDdti1kF32OSX+0fWl9QU2XslwfaY+iXYY9YzMwQXC3jLjvc7t
	 ufWrml6UiOaE4Jzqe2N5vhMT8tx4xUFRkbNpBns4kIQH32vC6kVA+y+21qKqTW6Y0Q0QI
	 4IPEDC866vQqxVO2A7xoi+PegjneTswDKPQRDwp/knSzrUYLtvJSvQDgEOWWaFQOfU8Cq
	 Fi4Ns3N8ODy52x5qoRoPNMgoNw/+8LI4n4LOw3DJH2r4/vNJMlJWfkawb15NkFulN6FpE
	 tyB1TXmNU0FQlQkdWJWPi3EBROLoxCEKKO2Q2W6MuTy88Pdb/KYL44DT1DXxhw9TyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qs/OXeiEzCwP55tRZUEvFDNU4uzg98o+5vOJQ/5maHI=;
	b=YuB9aTV0NdfpR3U5ApBwz43apykgws3eYwz9QCbiXwvtlA4dlxF7QcC0N1caQkFQYd68
	 m3pIfIoCbqoXBxL55USblZXddHYzldB3VL72YDxr/SxcPJiX7ewHDLlZwRENqYOhlYkke
	 tcIdV+S46zbspzYkdecy7dhMlwJwJdMaqpo12Y9tzuCYOjN0EdJRq0L2QUnmsbNyss8p4
	 lqdMAcMdZE6O7O0uZhcPYR8yxoUid++EU7FQzN7LCgCBLFaimE4FdK8c97kMZ9z/ejDhj
	 io4s6g3dorLlZb5HE5m+J4RvFMbP+85fJsxZjMWGcjmEqOKt/QuiDUYCmKqUWlesg0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzQySJzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8C6606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzQySJzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78BC1F01562;
	Sun, 13 Dec 2026 22:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202696;
	bh=Qs/OXeiEzCwP55tRZUEvFDNU4uzg98o+5vOJQ/5maHI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LzQySJzu8DOMV4gEBxm8GOr+KQyrU7/6UIG2UzNiEaAGS6jukkOr0z7erX10WPFfO
	 smdq5QuHoe5/4DtFOwPQlMwc/SoYM9d2azgaaM5W86G09kgvhLrodMA3+szkF376sb
	 hXv5GGl5ju7nQV5E1KBLRNKAxh/CWZ/FCyBWoK+89nZCiuc/1baEhR4SkuQQrxeENf
	 ZX3Ylkm2HsLt1IzfOoQ35ewpxO7qNKdwiomglwvNTh8HS1rlNG8C4UGa/H5Us5fyEb
	 4ksAtCDeXVSPezGOXHy4op4MeraYZS+1LLVC31klbJQipQonmNjxN/vPuIOji3TWPg
	 AMaMOda4xmsGg==
Message-ID: <sashiko-outbox-267391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 19/22] selftests/bpf: Test the heuristics for
 fmod_ret tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-20-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-20-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:58:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing __no_sanitize_thread on
  bpf_testmod_retval_release()
--

commit 0e33539bf6ee34d7a7618e911e2afb023ecf7d09
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Test the heuristics for fmod_ret tags

This commit adds test functions and fixture entries for the fmod_ret tag
heuristics covering teardown names, unsigned return types, conditional
warnings on error, and generic errnos.

> diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c =
b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
> index bf162c6b7021c..8ebefe7f67817 100644
> --- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
> +++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c

[ ... ]

> +/* Its caller, __fput(), is not in the module */
> +static noinline int bpf_testmod_retval_release(struct inode *inode, stru=
ct file *file)
> +{
> +	return file->private_data ? 0 : -ENODEV;
> +}

[Severity: Low]
Should bpf_testmod_retval_release() be annotated with __no_sanitize_thread,
like RETVAL_CALLEE() and bpf_testmod_retval_no_effect() in this file?

Under CONFIG_KCSAN=3Dy, loading file->private_data emits a call to
__tsan_read8(&file->private_data), which is a void(void *) function in
vmlinux BTF.  Because decode() in tools/bpf/resolve_btfids/fmodret_scan.c
treats calls to void functions taking a pointer argument as side effects,
analyze_func() drops -ENODEV before apply_heuristics() runs.

Since fixtures[] expects an empty tag for bpf_testmod_retval_release(),
the test then passes vacuously without exercising the release teardown
heuristic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D19
