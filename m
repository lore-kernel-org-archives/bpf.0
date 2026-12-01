Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087802;
	b=Q7lxmXNnR6TMovveVY48q8jhaRBeO9Cw3M6iG1yjex0PO7jK5xbzQFO0drEbSq6tndCq
	 mTAwDotqP3g8yFTYISKAmF9MgueHY0ql188lunOPGErNDKmNGvh2rMxBN+ozei0daKZLV
	 IsJHDWWuzP50jM6A8E9aMPp9Si8WzapM36kDD5HCYWV3ZiggS1tstF5rCG1ijVWSMYJDg
	 lnxKDi4I4dlsvbOLWRcTOsmlwzAtH5l0nVjc6Tp3z5kh/leYWTrBnEOx5oYmRWA4SB2ge
	 WbbqAb9xLBUckK4gwzUxhrbjxcRxuTGnN7gJX0s6Ik9yalgaU1xWMCpMkUGn1FBczDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BqC0CtAvNYP9NQLD/CvL9o+UFTL0SO72RXwBxNvZhzQ=;
	b=bAzEe3wp9hBAbuP1f9MdlY6w5OiIW5HQ6ye0GbMf8XL6sE5HIEOddWPgtd0H3ZgljVsO
	 jRUot/sSEawSWFvEhpZdH+inuyJK2PZaKuBDdgf+r1ceZ9a0qNcUcFoqjTf8mpNkFriyM
	 04PhXIHaoUhJ/Ry9IKxEsfuAs7BjaNcvA1eGxq9Gz83YvLq8vByP6txqPDKKChmlqhuiG
	 TPGEAnURzU22VqmO1y+DNfN26W3Yz6Lz1J6EZTGymMK/0MkaAwmrXs2EAlQVdDdODtGAo
	 Tebx+4TZApPxTl1A2ap3zNzfQI56EQbHmrqpX0vQUbp983uvp43rO7F4SyqwDcmudsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xe2kW9Do;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130C3606A32C
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 01:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xe2kW9Do
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4421F00897;
	Tue,  1 Dec 2026 01:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087801;
	bh=BqC0CtAvNYP9NQLD/CvL9o+UFTL0SO72RXwBxNvZhzQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xe2kW9DoflaRGbsKmWfSyfaHuBLg23wThnU0FZp4r3y66WqXF32uMnGXdftPOwLgT
	 nueDPY1aWnc/aLoiBJEOAjCszynKNBCuTqlMlCGI3fBACRAevzWo4i3QFJ8kfzr1HN
	 EAGq9gHeAwRU6M4z4t5eur5bko3ujg+ewQUOqZY9HcXfHJ68hpZ6j6gtdw7EgEd7yy
	 y/9Ojn9mN2UNSXTj3EQfhImoL+u3cYlKW0jJJ0j6Z/Cp2gfCDGUIXLKGSFEj9sv56O
	 0jkgX+mSL5oMBpPiESQvAqOR1QY42eNcmV11+p2JNirLg2fA2T5WNnBXRH8akbTCXc
	 z/fE96/jv4aGQ==
Message-ID: <sashiko-outbox-242313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 3/3] selftests/bpf: Test PROBE_MEM loads
 from invalid addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <bc5804a5e45cb8e30e31a0305a56255e23204867.1796086624.git.memxor@gmail.com>
References: <cover.1796086624.git.memxor@gmail.com>
 <bc5804a5e45cb8e30e31a0305a56255e23204867.1796086624.git.memxor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:16:40 +0000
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
- [Medium] selftests/bpf: probe_mem_fault uses LoongArch64 DMW0 base as
  non-canonical
--

commit 86780e4477a0aeef39bfb4a6c844fecd37572420
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Test PROBE_MEM loads from invalid addresses

This commit adds a BPF selftest that checks PROBE_MEM loads of three sizes
from various invalid addresses and verifies that each load produces zero
without oopsing the kernel.

> diff --git a/tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c b/t=
ools/testing/selftests/bpf/prog_tests/probe_mem_fault.c
> new file mode 100644
> index 0000000000000..9b89864b9ac24
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c
> @@ -0,0 +1,77 @@
[ ... ]
> +static const struct {
> +	const char *name;
> +	__u64 addr;
> +} bad_addrs[] =3D {
> +#if !defined(__s390x__)
> +	/* s390x has its lowcore at these addresses, so the loads read it. */
> +	{ "null", 0 },
> +	{ "low_user", 4096 },
> +#endif
> +	{ "last_user_page_4l", (1ULL << 47) - 2 * 4096 },
> +	{ "guard_page_4l", (1ULL << 47) - 4096 },
> +	{ "last_user_page_5l", (1ULL << 56) - 2 * 4096 },
> +	{ "guard_page_5l", (1ULL << 56) - 4096 },
> +	{ "non_canonical", 1ULL << 63 },

[Severity: Medium]
Is 1ULL << 63 guaranteed to fault or be rejected in bad_addrs[] on 64-bit
LoongArch?

On LoongArch64, do_misc_fixups() only zeroes addresses whose upper 32 bits
are at or below TASK_SIZE >> 32, and 0x8000000000000000 is CSR_DMW0_BASE
(UNCACHE_BASE), the base of Direct Mapping Window 0 enabled in kernel mode:

arch/loongarch/include/asm/loongarch.h:
    #define CSR_DMW0_PLV0		_CONST64_(1 << 0)
    #define CSR_DMW0_VSEG		_CONST64_(0x8000)
    #define CSR_DMW0_BASE		(CSR_DMW0_VSEG << DMW_PABITS)
    #define CSR_DMW0_INIT		(CSR_DMW0_BASE | CSR_DMW0_PLV0)

Instead of raising an exception, the PROBE_MEM loads access physical address
0x0 directly with uncached attributes, which fails the zero assertions in
test_probe_mem_fault() if low physical memory contains non-zero data or
triggers an uncached MMIO read if physical address 0x0 is not backed by RAM.
Using an address outside the direct mapping windows such as 1ULL << 60 (as =
in
bpf_testmod_return_ptr()) faults on LoongArch64 while remaining non-canonic=
al
on x86-64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796086624.gi=
t.memxor@gmail.com?part=3D3
