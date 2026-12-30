Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666921;
	b=V0DLL0dYZstWYd53U8F5GcU9Ha/Kt5NTjwCdTe4cMTi+6FghoL8WIAXkvVfvQS/fZ01M
	 jC/OCVkBKupWnp03GBfHq+xVWCPS5kKCc8X28R4L+Y4C2qa3spRTcgYRoLe3drg2xp76o
	 I/Vq+KQMqfsnd3JI/lC7DITxmfQ/HR3Z2P1GrK793QTwC3RVymtTh7eVq0etsMkXZ/n0G
	 GAlrV8QATgmwh2DtRo5XZ9C/MTN4j//lo7Q9rAHOy5T+LyOjomjlJJgjN9X0QUUCaqznL
	 XmY7Mupi32JwezcSJab9kGVBDQHrZSaAg+UTaoPSIJ765POq40qfDj7/jrRMBcOmLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVqCeiHNcTD77pB03IfHTkJDKjp9OYFgsu6PZ5jBWjo=;
	b=2smQUGELBRXMkQwd3g8DY5kU/qaXTYqZuu99JFFYYmuHmCK958GzGA+rwLsRnh5wXA0P
	 ED9F4I6475QLdckJ1tpk2C9hJrb0vKi6fcvH8Oa2Fx+KMnjp792luEn0IideLuVXI5nBI
	 y807+8sB+3iw/lnc7bWh8Te9msUIbYhxYsyDwe6P9oa3PCURkZYgmhaQMPxftlGFVCc+y
	 7FKGbj7cdJ8ATuMp/nEGoJil/vcI1TSmDROmORm7W3ldWqFo9TayiGsZAe2F7fFaieQno
	 PNRo2gA9je2japSLwVtIj4mqYbdM4aSVvASY+8BRUFQCuBaP9MLgEIQeemS/Y4+0t+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odxaWL4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184F3606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odxaWL4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9611F000DA;
	Wed, 30 Dec 2026 21:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666920;
	bh=NVqCeiHNcTD77pB03IfHTkJDKjp9OYFgsu6PZ5jBWjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odxaWL4HR8fGLn29kVusWtoAWA3dEjBgSa6qlA2DWGronv/MbhotYgSAi4JtobiVy
	 Ls+4447R2UrV/Ceb45s4zhfdryhMHQEiSNsxSqDn8bNiK6I4IQmS7LC/uR+MEu51S7
	 95mXVmk09Pj6inEnl0SRqHwC4M/VZjMlUlqV1+7C9PLTFeOWqBUZvhMvFIQ3wUT/C+
	 YKMPp22GgKSg8KdPGv8bTXMgeifchri/2IWcD+oQvw+vxCtR0AgNJz2LQhHx4SSZZ7
	 naPxiVakfF7Q76evmVCyyMsA6Enot2nC4VxTzO2ypb5d7oja6kvAofGGCLH/CJ9PGo
	 JVhQax92yMI9Q==
Message-ID: <sashiko-outbox-293338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 3/3] selftests/bpf: Test that kfuncs writing to an
 skb dynptr unclone the skb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Dudar" <main.kalliope@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com>
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
 <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com>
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
Date: Wed, 30 Dec 2026 21:41:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: duplicated bpf_unclone_prologue() __xlated()
  assertion block
--

commit 8c8991e8c906f4e28200d73345af1dd9c7b4d4eb
Author: Nicholas Dudar <main.kalliope@gmail.com>

selftests/bpf: Test that kfuncs writing to an skb dynptr unclone the skb

This commit adds four tc verifier selftests in
verifier_kfunc_packet_access.c checking that bpf_crypto_encrypt(),
bpf_crypto_decrypt(), and bpf_cgroup_read_xattr() writing to an skb
dynptr cause bpf_unclone_prologue() to be emitted.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_acce=
ss.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
> index 88009566d92f9..f0b4d28c2d137 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c

[ ... ]

> @@ -45,3 +50,153 @@ int kfunc_packet_write(struct __sk_buff *skb)
>  		bpf_ct_release(nfct);
>  	return 0;
>  }
> +
> +char crypto_buf[16];
> +char crypto_iv[16];
> +
> +SEC("tc")
> +__description("bpf_crypto_encrypt() to an skb requests writable skb")
> +__success
> +/* bpf_unclone_prologue() */
> +__xlated("r6 =3D *(u8 *)(r1 +{{[0-9]+}})")
> +__xlated("...")
> +__xlated("w6 &=3D {{(1|128)}}")
> +__xlated("...")
> +__xlated("if r6 =3D=3D 0x0 goto")
> +__xlated("r6 =3D r1")
> +__xlated("r2 ^=3D r2")
> +__xlated("call")
> +__xlated("if r0 =3D=3D 0x0 goto")
> +__xlated("w0 =3D 2")
> +__xlated("...")
> +__xlated("exit")
> +__xlated("r1 =3D r6")
> +int crypto_encrypt_to_skb(struct __sk_buff *skb)

[Severity: Low]
Can this bpf_unclone_prologue() __xlated() block be factored into a
file-local macro?

The same sequence of __xlated() annotations is already on
kfunc_packet_write() and is copied verbatim before all four new tests
(crypto_encrypt_to_skb(), crypto_decrypt_to_skb(), crypto_iv_in_skb(),
and cgroup_read_xattr_to_skb()).  Grouping it into a macro keeps the
prologue match patterns in one place if bpf_unclone_prologue() changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bpf_crypto=
_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com?part=3D3
