Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311541;
	b=3TdIks1Lhs4CyvR0p/FAVGJoBnwMsUFiI8FZs2llt4z0QVEoTXEBdL73+hI3z9Re0xaj
	 sJEL0GDM/Y1Lm12XqdnimF/B1aXKL46GJKUNZJYNEmYjGTd7SQB3p3NLN3d7PSF+Dsm+v
	 Cw8MEscAgm942j+DKN7+NE+p+smWRr/Ntd+ABZ5BAkFevBDPqIbWYiBEU92wsgHupIzi+
	 n/4KZEAikCRkTDO/y+OgrYIbg1s4+ZQyDJbkgdTJ63NNxUB8yqPJbhRUGtP6A0mG/vJEz
	 ikPz8OxuWFvwuN6iPxi9QrJFPCa7JPscIxNFwoMg43Tp/GFJ+q6G6cb07OsROKTtHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pixhGHcf8AvZruLLygZ1EHsfSWdfrAap+9sEwdkW6jI=;
	b=VVFtfbobm2Dyt822tkVTf9cqQ6NJQ2FqxfVlWQ7xS4JaNLLbPwPhmh7LUajKeK2ZLR4e
	 kURqgxhoyo1dguAdYeYlTrw0IAPu8qlIRG8GpT9Nj2GYL8O8uEMOW0Qz+v8v577+z2VRS
	 zkuNnngzS77MG+vxjgV1uibdk2Dc+o/qHLP4Y6HreoqrVgdkPwF4t4ryFUrBPjXD8Qca9
	 KGMjwt9m7d1DFADEUHWrRy1/uxGF2daa25mjJHoO7ksMkEnoU+XJAD6DBiU3rv7o4vPXn
	 T+k2c1cviniL2cTlw0jBM0Hkrcekmcg+RaKwnMzYMXzVJ60c3S8pni0gUNg+ibzKVmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkwEtlVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F5C606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkwEtlVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAFEC1F01564;
	Tue, 15 Dec 2026 05:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311541;
	bh=pixhGHcf8AvZruLLygZ1EHsfSWdfrAap+9sEwdkW6jI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XkwEtlVaXF/zUgZnBvXnGjdNx07tdBykxfBih3CSoh3X74ErPIGfJAWD8SPhIZICh
	 yqx3L69eEdZLpEKHRAAbBekN2+xYUrZXS0EEeO4f49rF1I5m8G88O4xmw0jHpGMsd6
	 gZxgmX0bs96tntcVTfH5mjIrC2dcGyQS6+6od/eYXvj2zQ0iIKz5aXrJIqUUVs+Zlm
	 z0+9TaUhE+aJkkCLCjhzFFNB+cQsqjIRZYzSjfZErnPVHJ/36wKO8usDMyw215BnrN
	 aH6KCKk9nxL4EHgm5DlS4PjhKGK8pzx7kI0cHrGPS8AguCwLn86dGfGUrVSjYid+F3
	 l+RT2efAZbrlA==
Message-ID: <sashiko-outbox-270000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/2] libbpf: Count modifier steps in
 btf_dedup_identical_types() depth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmad Wicaksono" <supersonix03@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261215050257.8235-2-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
 <20261215050257.8235-2-supersonix03@gmail.com>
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
Date: Tue, 15 Dec 2026 05:12:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: missing id1 =3D=3D id2 short-circuit in
  btf_dedup_identical_types()
--

commit fdff0495caa460ef6de9d48717ef4c5347aa9a45
Author: Ahmad Wicaksono <supersonix03@gmail.com>

libbpf: Count modifier steps in btf_dedup_identical_types() depth

This commit decrements depth before jumping to recur for modifier, pointer,
typedef, and func types in btf_dedup_identical_types() so that cycles made
only of those types hit the depth limit and terminate.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 189d0496db3b1..671bbf9974f64 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c
> @@ -5191,6 +5191,7 @@ static bool btf_dedup_identical_types(struct btf_de=
dup *d, __u32 id1, __u32 id2,
>  			return false;
>  		id1 =3D t1->type;
>  		id2 =3D t2->type;
> +		depth--;
>  		goto recur;

[Severity: Low]
Should this short-circuit and return true when id1 =3D=3D id2 before decrem=
enting
depth and jumping to recur?

Without that check, duplicate modifiers or pointers with matching info and
name_off pointing to the same type ID now return false at depth =3D=3D 1, s=
ince
recur rejects depth <=3D 0.  Unlike the array, struct/union, and func_proto
branches, this regression fails to short-circuit equal child type IDs.

It also causes duplicate pointers or modifiers referencing the same recursi=
ve
typedef cycle (e.g., ptr1 -> P and ptr2 -> P where typedef P -> ptr3 -> P) =
to
loop on (P, P) until depth runs out and return false, leaving identical typ=
es
un-deduplicated.

Returning true when id1 =3D=3D id2 before depth-- (or at recur before check=
ing
depth <=3D 0) avoids both false negatives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215050257.8235=
-1-supersonix03@gmail.com?part=3D1
