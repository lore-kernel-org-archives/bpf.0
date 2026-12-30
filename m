Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645273;
	b=VYoiJRpt0wvPGv/m+zx1Iv9m2v3Qg0aXlOd9sDCs5VrBpt1s60ledkB6nG34fXEKngox
	 IQOESMH6qEw4hQsznBSgwcJtnnfCW5l4kFl5mJAmKWQTzt48wnphq27/+Vq2KkC5D9cNv
	 bI43kaghc6Q37GfuLNgLtLp9aACSCj4qFXZs67+9MODI3h6eo38cZDdksAbNWc8Dsg54z
	 0ok+M3+3GneOdmsm/f92Zquqf5VZzROiUsxqVTxXIMFpR4nwQ3K6tnRDU/CfZXGqjWSj/
	 YXizakLAFJedgWkZiyegB3hs98WRasDLFhAhgLKoHAPsyGDHaKe5gd7Eu/5Oc1m7BJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z3a5mPqh3C7HUlU3n7ZkKFWCRwFM5sr9ISXWCu67p1c=;
	b=V/RHRr46Pn5MhF441f76cE8zUi6qwjN8l7fga+3CeI403RMxAQ8apwKfjtfeKqS7oMrB
	 D5DBaIycs9AtyZGEk+gnI0VAe55P4deDipZB+BJPG8Fm2lyyI7Oc51vkw3j3TVb74CY/E
	 rrS/pDTojNX0fT2E6grFCTDHd416QiHVxsG5vwe/0QuVKUw0+019zD4daUKpKJQb+Xk1D
	 b/fH9F9/Nlhgz8+rt/ELTm8Lxu0/SSuZRWmxRxi6V7zyeWhf5EaP6LGRcVSJpdwfLp1Pr
	 4pH1jPw/dUaY7/ZPPouWJgvZlq3LZkGG+/lsisrQcvvQ8DyC/E7Q4GNQ939tMdnQoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nfw+JZXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4821C606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nfw+JZXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105DA1F000D9;
	Wed, 30 Dec 2026 15:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645273;
	bh=Z3a5mPqh3C7HUlU3n7ZkKFWCRwFM5sr9ISXWCu67p1c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Nfw+JZXkZh16+FwV0CAP9rmKo1U6aRLnqGwLXdOt2334w38O1GkbcGCWuCi7bhlmO
	 88McWVHdpkkhs/7OvZFtz8EsTJqlogacKxf+i4ufLfeCq2zHf3JbMPx+Y/cZKGIRGk
	 ziP3AvwLLYRbQNr0iA4XqJhFCBSfYnWe7VtOKTukhLCd5FYN/221PE2ix/WUVetfxA
	 //pZqdMCWjJyA9g6+vkBSTWM+2BgAaevo8hD60FHPdLk+qIhHtJXERbZ8ExI1oivoM
	 zomo+bDoasWoflv1njBJ+YlvLywEcGNNun/HP4uhnqgxGdN8nloF8LtFs5Z5i06Jhe
	 DBvwYBwaN16/w==
Message-ID: <sashiko-outbox-292992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] selftests/bpf: Skip bpf_gotox if the kernel
 has no indirect jumps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261230154516.153997-1-a.s.protopopov@gmail.com>
References: <20261230154516.153997-1-a.s.protopopov@gmail.com>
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
Date: Wed, 30 Dec 2026 15:41:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing Fixes trailer for bpf_gotox skip bug fix
--

commit 0f68335cec008ab549b1a92badc4e3326f82ec4b
Author: Anton Protopopov <a.s.protopopov@gmail.com>

> selftests/bpf: Skip bpf_gotox if the kernel has no indirect jumps
>
> The bpf_gotox test is skipped if the compiler doesn't support
> indirect jumps. This is the case for clang 21, which the BPF CI uses
> now. But clang 22 and later with -mcpu=3Dv4 emits indirect jumps for
> any arch, while only the x86, arm64, powerpc64 and riscv64 JITs
> support them, and the interpreter doesn't. So, with a newer clang, on
> s390x or with the JIT disabled, the skeleton will fail to load with
> -ENOTSUPP, and the test will fail instead of being skipped.
>
> Add a helper, is_gotox_supported(), which checks the arch and that
> the JIT is enabled, and skip the test if it returns false. The helper
> is in testing_helpers.c, so that other tests which use indirect jumps
> can use it too.
>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

[Severity: Low]
This fixes test_bpf_gotox() failing instead of skipping when the kernel
does not support indirect jumps.  Should this include:

  Fixes: ac4d838ce122 ("selftests/bpf: add C-level selftests for indirect j=
umps")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230154516.1539=
97-1-a.s.protopopov@gmail.com?part=3D1
