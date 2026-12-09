Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842079;
	b=YdrUGuaFswZqKfNhtjbugBhy66eCZurCbWN2y4v2HyXOSHa6b3WBqnA/I5zIp3Glcr/Q
	 2UmsXQDDYlfz3LlLIerSqY2+EgmDaHVLqD01I9MquPHWW31yLhBPHZIiuVMTrsnuPGTbJ
	 xk4sRELnDTvL2Wf71rZxqHH6RoSR+54N3NnPReGnGuUyfD3ooY2dxha5/oAT96YSgJcRp
	 Xr0wL423j5ggDXcP9kuINfWvKrTn55zG2BK1rfrxafJm+SxIyRIkfNKfzW5H4SFYz72Gd
	 IwpiOtZVoLPtCdHqfFSn0mMgt4br5HGuah/PbduENlQmLjFOyKQqk4E4uMaz6O0tEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=85bGG20G/Qku+dcD8Ylub/9yZkqN3xFPW/6K5EdZDEc=;
	b=O6ftbDCyNK8lOgKV6zq3No2GfzQiDhd2L7W6d0UWQEiFv+MWKqHwj7p1dqOx1zHRPdBX
	 hiTwbTOBypxwQINESRsasrnwelgQyoNvc2oBQajOm/xPE2AgnyL3JdV3xd/vh+MdBymmZ
	 NbdtcIEFFizQGQZdpaRjEMEakyhxXcvQ/gWrjCPhFsogcIQB2XcPZ60d2lYdvyRqWNRwp
	 MkmPRB18wpGiYtAz5xcFmxJpzCi41OaKbeCTmuLlizKsdS26E3dkdgEoz2vuGonZaZlzd
	 3Ds75La80bVhr2MzNNl3rCRfdFAjhgETTVISNM2VfGhoK8khioXYRL/km+sv8nS6Gsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv9eMP7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D804F606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv9eMP7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538D61F0092B;
	Wed,  9 Dec 2026 18:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842079;
	bh=85bGG20G/Qku+dcD8Ylub/9yZkqN3xFPW/6K5EdZDEc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hv9eMP7XuEkhZhGIxb7n01Czc9iH15hw3SEiLJ+mjhvgW0aC28UVIuYdsK42g5cFa
	 cWFIYd4xhG6uEsLXi+wf2ol4sVJa2+82t0sJ2YVRktHL4Jxq+3mmAY470oiEy5Sbkw
	 QaLhD0bwqbMMQXGfUW2Os2nTfft89cz4XNR5rHvHf+lkZRvozAWlUmIiwCG0LUwVLU
	 814h0qKw4uDwqZPlbZQshSu3DjFeFJJrDjraQom5arQ1n9ecL6rCZ9/m5llKKRHX7f
	 Zgiw7Lhou3fiSS0dtOxl/NnnBP1RDYWZomm71afYiv1UVqU2q7Q8bcn9GVlokmpmKG
	 +DrhQfOj+NM2g==
Message-ID: <sashiko-outbox-259384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 2/2] selftests/bpf: Test reading user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261209182601.2492487-3-deparker@redhat.com>
References: <20261209182601.2492487-1-deparker@redhat.com>
 <20261209182601.2492487-3-deparker@redhat.com>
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
Date: Wed, 09 Dec 2026 18:47:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: test_uprobe_user_fpregs() fails all subtests
  without fprobe
--

commit bcd3d00c14fa3ad17ad7d43b375a7107ea56a266
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Test reading user floating-point registers

This commit adds BPF selftests for bpf_get_user_fpregs() covering uprobe
argument and return register reads, invalid range checks,
interrupt-disabled behavior, kprobe and kprobe.multi refusal, and verifier
checks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c =
b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..0a260bfa15805
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> @@ -0,0 +1,73 @@

[ ... ]

> +void test_uprobe_user_fpregs(void)
> +{
> +	struct uprobe_user_fpregs *skel;
> +
> +	skel =3D uprobe_user_fpregs__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;
> +
> +	skel->bss->tid =3D sys_gettid();
> +	if (!ASSERT_OK(uprobe_user_fpregs__attach(skel), "attach"))
> +		goto cleanup;

[Severity: Low]
Does uprobe_user_fpregs__attach() fail the whole test when kprobe.multi
is unsupported?

kernel_multi_probe is auto-attached before any subtest runs, and
bpf_kprobe_multi_link_attach() returns -EOPNOTSUPP without CONFIG_FPROBE
(or on 32-bit architectures).  That aborts the test before the uprobe,
irqs_disabled, and regular kprobe subtests can run.

Disabling auto-attach on kernel_multi_probe and attaching it separately,
skipping on -EOPNOTSUPP, would let the remaining subtests still run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209182601.2492=
487-1-deparker@redhat.com?part=3D2
