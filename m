Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646977;
	b=iN1i1xhoj/npvyl/E57AykxxwDsayeATlTGGzTBBz2XR5oX7iQ2G8dS3yEKHzg+jHKxq
	 nOJf4LKHlKdX4+N2rxuGvQ2eSbrTiytY3+0zrf91oZ21BYVvpghRae8zYNi/x2lIN0szu
	 6bDOnVeRxHkxnpK1ngZg9Xe6+ZWOyZjBJiktqKY5+m6FPnCGF+cNZjgwVKXu95Wm0bmDd
	 me4pLZDiHIHDl+zVdrkxg+iifCq1/nxmCfK1sRW2fiBghEV61QsOocIgYsaNcfwbXAZJ9
	 PqEu+P6rdh7xUNZ4O9jCGSdnhMrtt25xavrjzv9vs/RpoQyHkOJTBOxWp51RhjxOWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=m8qnsfhvWVvHxdeVufI2as3BY1HfkxfqsgS7m89Z7wQ=;
	b=jYpNEGe/4VYXl1ytFGjy6YDq9UYfqFqDeWuGBujk2HpcE7XfS1fh/wlRKeH4VVhW+pTT
	 wGaPVnF50LBSQ9d4JAf9RjaAQ86LecezRRV/KtTJN27bwq29lODq2SVN7dgH8rnMhVdTq
	 x9Nef1MNx5CpLBpJFnjn/95Hps5Q7j3etmJ8ZJSgMz/TDm5+0d+jPXDVhosJaSAMRI7aR
	 y95/3DQ0LXUg9jfoQamLxWu3gTTLHou+pXXvqt2vdHH57wX728OSaNPyhRzVZOZAviaAd
	 jU3CviMe5ILvVkhwsg9qYKwaDSaziy+5SkQNCMzff75WfGNtw8bMdcZlhH/552EOZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSf3FBtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9AF606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSf3FBtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192F11F00936;
	Mon,  7 Dec 2026 12:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646977;
	bh=m8qnsfhvWVvHxdeVufI2as3BY1HfkxfqsgS7m89Z7wQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NSf3FBtHL+Q8ttyg6PZs3krnN09+EcMt9fSmKxpR+MNuIfwoliKrBw0qbc3+hjkMm
	 OyoP6/wp8Kf3lidX8ggWBEMoC7poSH+CTp19eqYdXdXCgXtOkpYjAfjG1h5p0mnklH
	 7nwQQJCXiZDmfzslE0ICCF1vrsULV3anoFV1ow6g3nu0mCMbBoBSEZdjyUB+5D72kh
	 HuHAdpVfHvE4pRj/ILN8+kOMblHuC9axP+G9Eb5Hw2LBVybjckpzFrm/Zr8kjD+K+B
	 ObIis6lGGEPGpllbtcMEcnwE3atAP0O/SMZ6/SMBIN4YkyScPgOssXDjaTWqdUC+Ns
	 7EYPJXLJsIM0A==
Message-ID: <sashiko-outbox-254031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/3] selftests/bpf: Test weak typed ksyms
 without vmlinux BTF
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R2V5c2xhbiBHcmVnw7NyaW8=?= <gg@condado.dev>, bpf@vger.kernel.org
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-3-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
 <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-3-92ae7ea3ed1a@condado.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:36:16 +0000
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
- [Low] selftests/bpf: silent test__skip() in
  test_weak_syms_no_vmlinux_btf()
--

commit 57f7d04b5378a09319f61d0f487fada42c0e1899
Author: Geyslan Greg=C3=B3rio <gg@condado.dev>

selftests/bpf: Test weak typed ksyms without vmlinux BTF

This commit adds a BPF selftest subtest that hides /sys/kernel/btf in a
child mount namespace and checks that an object with weak typed ksyms
loads and sees them as absent when libbpf finds no kernel BTF.

> diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c b/tools/t=
esting/selftests/bpf/prog_tests/ksyms_btf.c
> index 1bc3089f10fca..f96869686ea11 100644
> --- a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
> +++ b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c

[ ... ]

> @@ -139,6 +144,63 @@ static void test_weak_syms_lskel(void)

[ ... ]

> +static void test_weak_syms_no_vmlinux_btf(void)
> +{
> +	int status;
> +	pid_t pid;
> +
> +	pid =3D fork();
> +	if (!ASSERT_GE(pid, 0, "fork"))
> +		return;
> +	if (pid =3D=3D 0)
> +		_exit(weak_syms_no_vmlinux_btf());
> +
> +	if (!ASSERT_EQ(waitpid(pid, &status, 0), pid, "waitpid") ||
> +	    !ASSERT_TRUE(WIFEXITED(status), "exited"))
> +		return;
> +	if (WEXITSTATUS(status) =3D=3D 2) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should this print a reason before calling test__skip()?

test__skip() only marks the subtest as skipped without logging why, so
runs where libbpf still finds kernel BTF in a vmlinux image skip
silently.  test_ksyms_btf() in this same file prints a reason with
printf() before calling test__skip().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-libbpf-wea=
k-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev?part=3D3
