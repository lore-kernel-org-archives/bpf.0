Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810754;
	b=ws9EYtHLbrZgcajHZiWTbfwUJT5NA+ezuhUfZtSv4+T/IabUrbqAO7ALGpH/qv+upeij
	 BkMsy7+H3ot1CVifUjeZ0F7uZ7WA/kX+I7W8SgwBYSo96tIyDhnyxzqfXpA/DKZR6BR6K
	 M0M/su5sJEOWDwwXG+4Sq84SiY49nSQa6WjaQ2pq1jg5JXcBULukY6BuXaSqUVqU/JCSF
	 a8DTxgQnJgHQeJLbjbubaZRe+DAcK0RHJDzNgVK7NMxHKxOrwdJfJ2bLFkkaZLS2glEkR
	 Iw3UAjiDP5Sl/2qaK3eu+8Wx041SCanwadMyVeVlapCIOuHRJQY0/6QIcWliB4hDnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=39aJLEcxSbLwwABpWgfOCiTvfGRDOwm0r5fRJ3OLjBE=;
	b=Gw6N1UnMjdo0c01oHjuSEvHY3TNSA9DSQWI0lXIkmqgpKXH00npOwGN4wAiO07sIyuR+
	 fPOVora+0Qrb9LbbmopGElAr0oLl6XtMUb9z/Z6VIQY9bvzKpbjBJV7gaW8BtrhuCTPlU
	 QwwqvhD7ILuguuiJagfoeE4nfMRaf8o70XFPnY4vhF3zPMNgYdKK7Ioj95daYAOxkyIHL
	 hSOzNftKvcwDLTjBn5tCkfK4PLyrJmYtsFz+pBGDLUHYLsQUEupw3dGyuAS3Rs03O1Vsj
	 BQKQfW/VK1fRwBOhElSC1Gti20xFXkqTMp/MBfWgh7jtabT27+AgOtrEoaO92W6G/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn2xMEHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A830606A684
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 10:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn2xMEHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253CB1F00936;
	Wed,  9 Dec 2026 10:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810754;
	bh=39aJLEcxSbLwwABpWgfOCiTvfGRDOwm0r5fRJ3OLjBE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vn2xMEHqYjRPBeDGwlqRLvMgya95gVFnPjb8xx5IECrBk3aOjTDrrRmLMJt7O+v7T
	 LIF38e4GCAT+4vqK1rZtZ8GIXyQObb/OKXLjCo/TUbI6XF2vTqr/AYQ+83ToIqfshT
	 3RcAWtJ2mFn9Nd+G95tYI8fBrgxU7omXJRbbNiHCUjq3wNMFjNzVB65SxLl7ABFiVP
	 9SEDdcx/WSEwPqDrAMBVG8F54egdmsKlhd8b5Co7TPEkytMr2TPJJUOCd24sFRENk6
	 tatEOTrSNYilRHOHcA6UtB2LOtS6u0Rj/i9/4m5lduWK+YAVwovezgAgF5dhbc4QIx
	 Npq3hBai1PCLA==
Message-ID: <sashiko-outbox-258467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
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
Date: Wed, 09 Dec 2026 10:05:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: stale CONFIG_BPF_STREAM_PARSER=3Dy in hid selftest config and
  defconfigs
- [Low] selftests/bpf: vacuous invalid-map attach check in
  test_sockmap()
--

commit 0d542398d8d396e07635f4116c058f39729793c3
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf, sockmap: Disable the stream parser

This commit marks BPF_STREAM_PARSER as BROKEN in net/Kconfig and removes
stream parser test cases and config entries from the BPF selftests.

> diff --git a/net/Kconfig b/net/Kconfig
> index 76ab44aa439a6..eebce224536c8 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -362,6 +362,7 @@ config BPF_STREAM_PARSER
>  	depends on INET
>  	depends on BPF_SYSCALL
>  	depends on CGROUP_BPF
> +	depends on BROKEN
>  	select STREAM_PARSER
>  	select NET_SOCK_MSG
>  	help

[Severity: Low]
Should CONFIG_BPF_STREAM_PARSER=3Dy also be dropped from
tools/testing/selftests/hid/config,
arch/loongarch/configs/loongson32_defconfig, and
arch/loongarch/configs/loongson64_defconfig?

With BPF_STREAM_PARSER depending on BROKEN, merging
tools/testing/selftests/hid/config through scripts/kconfig/merge_config.sh
(as tools/testing/selftests/hid/vmtest.sh does) emits a mismatch warning
and fails in strict mode (-s).

[ ... ]

> diff --git a/tools/testing/selftests/bpf/test_maps.c b/tools/testing/self=
tests/bpf/test_maps.c
> index 6a2641ee78975..27453b19a8fb4 100644
> --- a/tools/testing/selftests/bpf/test_maps.c
> +++ b/tools/testing/selftests/bpf/test_maps.c
> @@ -905,13 +905,6 @@ static void test_sockmap(unsigned int tasks, void *d=
ata)
>  		goto out_sockmap;
>  	}
> =20
> -	err =3D bpf_prog_attach(parse_prog, map_fd_rx,
> -		      BPF_SK_SKB_STREAM_PARSER, 0);
> -	if (err) {
> -		printf("Failed stream parser bpf prog attach\n");
> -		goto out_sockmap;
> -	}
> -
>  	err =3D bpf_prog_attach(verdict_prog, map_fd_rx,
>  			      BPF_SK_SKB_STREAM_VERDICT, 0);
>  	if (err) {

[Severity: Low]
Does the invalid-map attach check just above this hunk become vacuous now?

test_sockmap() calls bpf_prog_attach(parse_prog, map_fd_break,
BPF_SK_SKB_STREAM_PARSER, 0) and expects an error to verify that SK_SKB
programs cannot attach to a non-sockmap map.  With CONFIG_BPF_STREAM_PARSER
disabled, sock_map_prog_link_lookup() always returns -EOPNOTSUPP for
BPF_SK_SKB_STREAM_PARSER, so the check passes even without exercising
invalid-map rejection.

Switching that check to attach verdict_prog with BPF_SK_SKB_STREAM_VERDICT
would keep the negative test effective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209094532.7217=
7-1-jiayuan.chen@linux.dev?part=3D1
