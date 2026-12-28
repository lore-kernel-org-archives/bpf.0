Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448211;
	b=EhXIBiiC/vcGJJ7k6IeKCvd1kWJS10Y/EYG95eahsXfXggSGewIB3Oh7SRSjEwaVlFtn
	 H4zk14+45Ku5q8z85eySitTUpJWvm3qnP4N/Q73Iz9fDpvPgDm70+Vy+CD6cYc+DyYQGB
	 D5NyLLGid0Kn2P5S1C4O7EfpfOs4LCEijB2zcm2N6ZcUygBMhqX7xYbfgSHAatIOkXBZH
	 8pq1Jfpua+yGBrvDHSXGEbAY2tHponqVTE2MNF4O3ZgwbIpjicyKQilZsJQghUFxmoWLR
	 AmeiqWJ//qgjGqyJrAzjMpXSf6gNVPWoaonyNlCoH5Cz8THPVfKz6gAl1NhgRqmyfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZOnrA7WPt3JQIj1H7i6aPjHESDuAKvaCFle+cLkIxUo=;
	b=XRnjvyQwOBxVmmNA6DDCej4EatzLIKDTXfpf81bS7kmlJ9/LVoEsZ5sFuJaheuiVPrfr
	 re9JgQPf2v+ffsF5QrWZ0aubvnGmiJ1g/9UtEngDfYedzNSyfMZIrLtk3Go7SfCEvftkC
	 WV/+CGVeYeOMj3umwWaox/MUO+fQpKKCzHem1LfrNsVItn6DTMu3pVOU7PANWwOX3dvsH
	 TimnmEMh7GLCvUKWcixlywEP9NoACZI3ZJlZLEgu0TODk9c2kNZlIaRm7bQXDjZjeer0v
	 a9m4mm5zgsFhxA/BeRILF0yG1b/Yegl1QXfg86SmrxkQ4z9Fjd5mQKZ0cBPH+claWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lVFUYmJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC8F606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVFUYmJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769791F000D9;
	Mon, 28 Dec 2026 08:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448211;
	bh=ZOnrA7WPt3JQIj1H7i6aPjHESDuAKvaCFle+cLkIxUo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lVFUYmJ/emvd+jznIivGKoaDJ3owvsMYg1H6at09vXumH42KPUtA9fxSgeyx5XVjk
	 Ruk/58nAfQumJQFzEQnFn1Vcy8Ke8a3gsXSB0y2+pa5mk71cS4Ci/jsy4TdT8Wkr3y
	 2XWTwnyXTBEmJshTAX/psWW82iC+u4iYvpUa0pOEX/TKMLy8SCvni+5HLViNDgOiWw
	 dbFYA4+gUjZ1HDqxb1ZuvAt1RlVy8teOjJdObozdg7rN7WDBKQXzQFRKrH7b7bi1e9
	 WfN9sx9kaQEHwIK3aFMksrqcZcafKTg715GpB8wvJ4GHzivA4npownoJXD8TXnekXZ
	 UZkalJTDj/MLg==
Message-ID: <sashiko-outbox-290166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: Fix family mismatch between socket and address
 in bpf_bind()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261228084543.312148-1-jiayuan.chen@linux.dev>
References: <20261228084543.312148-1-jiayuan.chen@linux.dev>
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
Date: Mon, 28 Dec 2026 08:56:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: TOCTOU race on repeated addr->sa_family reads in
  bpf_bind()
--

commit f5ec117771da1d25646ea0a9bb5b536e4d402774
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf: Fix family mismatch between socket and address in bpf_bind()

This commit adds a check in bpf_bind() to return -EAFNOSUPPORT when
addr->sa_family does not match sk->sk_family before dispatching to
__inet_bind() or __inet6_bind().

> diff --git a/net/core/filter.c b/net/core/filter.c
> index a89c777a3da6c..5b2c5932be3b0 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -6273,6 +6273,8 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, c=
tx, struct sockaddr *, addr,
>  	err =3D -EINVAL;
>  	if (addr_len < offsetofend(struct sockaddr, sa_family))
>  		return err;
> +	if (addr->sa_family !=3D sk->sk_family)
> +		return -EAFNOSUPPORT;
>  	if (addr->sa_family =3D=3D AF_INET) {
>  		if (addr_len < sizeof(struct sockaddr_in))
>  			return err;

[Severity: Medium]
Can a concurrent write to addr->sa_family bypass this check via a compiler
reload between the family check and the dispatch below?

bpf_bind_proto declares addr as ARG_PTR_TO_MEM | MEM_RDONLY, which allows
a BPF program to pass a PTR_TO_MAP_VALUE from a shared or mmap-writable
array map.  Because the reads of addr->sa_family are unmarked, the compiler
can reload it after the check:

CPU0 (AF_INET sk, inet6_sk =3D=3D NULL)  CPU1
bpf_bind(ctx, addr, addr_len)
  addr->sa_family !=3D sk->sk_family
  /* reads AF_INET, passes */
                                     addr->sa_family =3D AF_INET6
  addr->sa_family =3D=3D AF_INET
  /* reloads AF_INET6, false */
  addr->sa_family =3D=3D AF_INET6
  /* true */
  __inet6_bind(sk, addr, ...)        <-- NULL pointer dereference

This creates a KCSAN data race and still lets an AF_INET socket reach
__inet6_bind() with inet6_sk(sk) =3D=3D NULL, hitting the same crash on
np->saddr.

Copying *addr into a local struct sockaddr_storage (and dispatching on
sk->sk_family or the private copy) would avoid both this TOCTOU race and
further reloads inside __inet_bind() and __inet6_bind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228084543.3121=
48-1-jiayuan.chen@linux.dev?part=3D1
