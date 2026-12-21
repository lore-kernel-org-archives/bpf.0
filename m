Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883209;
	b=mZUNYzM2BhRKAwU9bMjThapoE0VUmc3gXwkiUpv9jpDOMMOfxPy5tUSBGm9a/k9yHiXM
	 x+8o9UInbJhj8iOCJcuMuro5acW0L2A96DVZxQEdv7h9JCmpjx232eTg8ClfadoNnmckX
	 2xgttMCNXYjQ8B2x1vaqa3fG0MFOoIqcmxjpfToMlLioOY2X9K8Seh8o4JseGjupTUOVF
	 +BgsS2XdTM/DROMVA4dbGgAQ1vhb8+aMPni09WyiCuhpjZc6iBr1L8h+O93boWtnvzIsS
	 EveDiMQnHvc/EsI1PYRmRA0sS2j6WdfYveA0NJk3vpcwePon5wGDAJ7teIAq8GhqDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7OoxPrID4i5GbUHamRmc1cApm2/MhV46w+83eqcCdJk=;
	b=GOZZsPr7j72iAW2q7M87EDp7FfiX0acZdUOKzOSEpGFAJaNPlaQgZb/Ngh5EkOKAyX1t
	 xnyhUjyUgk19405zshX7TB6AnZPiDv5bTbm332Pz7O9xVOtg5dc67qnykShfWkuoiDG7C
	 Juld+BbCrCo8xnEZp9arL1rm+FYI4H103y2EfOHfxN7qYcVPu5YpXt4E7g9ZanfhBCtN1
	 2HBV/V5zmq/wnK1KDsN4ydwEiRDKpHf2Ox0D+dQjGkJmPs79q194frr0SHpsubHlcs8dW
	 W+36U5T7jUFGGu573GXnbnYOdSxevB9OO04kKCviSpzzBhLAgzwDdPKLIXLX84Kj2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRhFzVt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1249F606A334
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 20:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRhFzVt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA3D1F000D9;
	Mon, 21 Dec 2026 20:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883208;
	bh=7OoxPrID4i5GbUHamRmc1cApm2/MhV46w+83eqcCdJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRhFzVt2VGsBKfofBAdwkvqeQ2psS4tzNgBeas+Mgz/pmO9GL4VfO6v1vjwj0SNCU
	 WhMLBNo+Em0q/xJMdIs1TkSagTsb+KJn5H86hewl3y9XAfrZbk2Ka/1RZolS3+okl1
	 ihiToMzzOeFClLRR10ablLBsdR8otmE96r4yDk2L98SOp25e+6pQ/rx0uyc2GJ5+Eg
	 QawqrOvvseE72bPa9RsRAfqH4dvHiZLLmHmkIMF7gZbPkYXZxZK5zZBQ2tXu0OJigI
	 MLNSYeAmsEesehgT4j7xYsUSYjgu4zvQTWHJBS+DDQmVdJPvf4TMdGhR0LBofq1CcY
	 XC2zSwAkJE7lw==
Message-ID: <sashiko-outbox-283105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.6] selftests/bpf: Test narrow read of
 bpf_tcp_sock u64 fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1130-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1130-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:00:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: backport omits prerequisite
  bpf_tcp_sock_is_valid_access() fix
--

commit c8d30de0d163bb021f51f309d31ea9fde169b797
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

selftests/bpf: Test narrow read of bpf_tcp_sock u64 fields

This commit adds two BPF verifier selftests checking that u32 loads at
offset + 4 into struct bpf_tcp_sock's bytes_received and bytes_acked fields
are rejected with "invalid tcp_sock access".

Link: https://patch.msgid.link/20261017143819.209510-2-jiayuan.chen@linux.d=
ev

> diff --git a/tools/testing/selftests/bpf/progs/verifier_sock.c b/tools/te=
sting/selftests/bpf/progs/verifier_sock.c
> index bf9f6fb6582ca..d96463f57e414 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_sock.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_sock.c
> @@ -611,6 +611,54 @@ l1_%=3D:	r0 =3D *(u64*)(r0 + %[bpf_tcp_sock_bytes_ac=
ked__end]);\
>  	: __clobber_all);
>  }
> =20
> +SEC("cgroup/skb")
> +__description("bpf_tcp_sock(skb->sk): narrow load of tp->bytes_received")
> +__failure __msg("invalid tcp_sock access")
> +__failure_unpriv
> +__naked void skb_sk_tp_bytes_received_narrow(void)
> +{
> +	asm volatile ("					\
> +	r1 =3D *(u64*)(r1 + %[__sk_buff_sk]);		\
> +	if r1 !=3D 0 goto l0_%=3D;				\
> +	r0 =3D 0;						\
> +	exit;						\
> +l0_%=3D:	call %[bpf_tcp_sock];				\
> +	if r0 !=3D 0 goto l1_%=3D;				\
> +	exit;						\
> +l1_%=3D:	r0 =3D *(u32*)(r0 + %[off]);			\
> +	r0 =3D 0;						\
> +	exit;						\
> +"	:
> +	: __imm(bpf_tcp_sock),
> +	  __imm_const(__sk_buff_sk, offsetof(struct __sk_buff, sk)),
> +	  __imm_const(off, offsetof(struct bpf_tcp_sock, bytes_received) + 4)
> +	: __clobber_all);
> +}
> +
> +SEC("cgroup/skb")
> +__description("bpf_tcp_sock(skb->sk): narrow load of tp->bytes_acked")
> +__failure __msg("invalid tcp_sock access")
> +__failure_unpriv
> +__naked void skb_sk_tp_bytes_acked_narrow(void)
> +{
> +	asm volatile ("					\
> +	r1 =3D *(u64*)(r1 + %[__sk_buff_sk]);		\
> +	if r1 !=3D 0 goto l0_%=3D;				\
> +	r0 =3D 0;						\
> +	exit;						\
> +l0_%=3D:	call %[bpf_tcp_sock];				\
> +	if r0 !=3D 0 goto l1_%=3D;				\
> +	exit;						\
> +l1_%=3D:	r0 =3D *(u32*)(r0 + %[off]);			\
> +	r0 =3D 0;						\
> +	exit;						\
> +"	:
> +	: __imm(bpf_tcp_sock),
> +	  __imm_const(__sk_buff_sk, offsetof(struct __sk_buff, sk)),
> +	  __imm_const(off, offsetof(struct bpf_tcp_sock, bytes_acked) + 4)
> +	: __clobber_all);
> +}

[Severity: Medium]
Is this tree missing the prerequisite fix in bpf_tcp_sock_is_valid_access()?

In this tree, bpf_tcp_sock_is_valid_access() still matches only the exact
start offsets of bytes_received and bytes_acked rather than their full
bpf_ctx_range():

net/core/filter.c:bpf_tcp_sock_is_valid_access() {
    ...
	switch (off) {
	case offsetof(struct bpf_tcp_sock, bytes_received):
	case offsetof(struct bpf_tcp_sock, bytes_acked):
		return size =3D=3D sizeof(__u64);
	default:
		return size =3D=3D sizeof(__u32);
	}
}

A u32 load at bytes_received + 4 or bytes_acked + 4 falls through to the
default case and is accepted.  bpf_tcp_sock_convert_ctx_access() then has no
matching case and emits 0 instructions, so bpf_convert_ctx_accesses() hits
verifier_bug() and returns -EFAULT instead of "invalid tcp_sock access".

Both new selftests will therefore fail and emit a kernel warning when run on
this tree.  The prerequisite fix converting these cases to bpf_ctx_range()
should be backported before or together with this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1130-sashal@kernel.org?part=3D1
