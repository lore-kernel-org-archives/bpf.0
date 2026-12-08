Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726857;
	b=FOpc/XNw85P3lgcBl/iw1XIwYgsovJrH6qIQhANsvTDBkNttvR7S8yUKzEbdqUTmqOy+
	 9alqQr3IEKazvPYaMkg9XIwVg2Dc5I88yBwnqFPn2JV37wMylgMb7FSksIFc+3utZeY5R
	 QI66cf9sP+Q49wI4UWAzV8u0ejVi0syBwgcLv/E3I1mUi7ZfFD2KhRtsSSl+NtszPjapL
	 qpFcV8RAAhiYYmfTKUCNoSGl/rkG7Qavlxhxu2TSjwiRREPaZUJo4lnO2lTUb1JJnw9qb
	 cmNzXigIS4xSQG+4bujwwbxQyEU2LRcPDB2Q5hmgaczvA2eYJkFv+xXx7PlvD/K/9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DV8edLBL5KAcfazYrqgR2QPOi6WKihkhzuugCYsyPYI=;
	b=u1frqc0fV03TytHEl/3GDtiPJg3Ybt8xZ1lQ9JDXsOXG+Qbo5GEdAWslI7lk8a7NTaCA
	 cEpIIVx8/uaBCF06IEbHUFrYXU35z2FWEFHkr4KskH0LIY03cpzqUsmbKITG7ACKic6Ds
	 B8OocyiWakovQB/v25dIt4idMREUY5rdx8jPEzkl6BDdvzVGKJX4LrHm64h50VZ2BLC41
	 QphgZZktyK+uQ5oOK6g88q3FxdqqjNUVeWEE3FgZy4+ALWWtb/rMr5mVA06gH8SvQaceu
	 9OkFT6/jxrwmLXigRsCWHvylTe2koKDNCfwIs79YvXzybeq6vZkWr6f+RCXb6E5cZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nqvFmTQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8235606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqvFmTQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B6C1F0092B;
	Tue,  8 Dec 2026 10:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726857;
	bh=DV8edLBL5KAcfazYrqgR2QPOi6WKihkhzuugCYsyPYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nqvFmTQ/iOrpWW15o9k79VJ/o9eaDY5oA2qqQHX563rwR7pa5EwOzPwT2H+ESQS/M
	 E3FEP+Sz0SBKvH7N1jiBlkTOjagYa4Ua1FCUFNMezpVotZEQA8j5SP5Le5n4ChSDBX
	 EhSIrnx+Zj8FUqI5lAvAjGv7s6fDMFzICwbhpITjHUGD1OlVMQpjUEEIdHbHt44HD5
	 FyHRiVn7o4CO20Kv5o6k+6i+oFTwNXQ8JE8TSGGrngSa7+/9IO1N6gwGZ2+ar0MUUQ
	 Qky6RN+ElbMWqnoXhE9yoq6Ijm4TYFUbQDA9W0KbOW03v6Vb4lJIL0+ptz/k1a+wBE
	 UCjkJ3LpwHh9w==
Message-ID: <sashiko-outbox-256227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v11 1/2] bpf: tcp: add ecn_init callback to
 bpf_tcp_ops for per-connection ECN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Irlanki Sandeep" <irlanki.s@samsung.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208103356.495507-2-irlanki.s@samsung.com>
References: <20261127132411.2523201-1-irlanki.s@samsung.com>
 <20261208103356.495507-1-irlanki.s@samsung.com>
 <CGME20261208103315epcas5p170771eca0242954adc65f6b8cb481936@epcas5p1.samsung.com>
 <20261208103356.495507-2-irlanki.s@samsung.com>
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
Date: Tue, 08 Dec 2026 10:47:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: multi-line comments in bpf_tcp_ops code violate BPF comment
  style
--

commit 78f9334cf3297952155d29420ecd22155d1156c8
Author: Irlanki Sandeep <irlanki.s@samsung.com>

bpf: tcp: add ecn_init callback to bpf_tcp_ops for per-connection ECN

This patch adds an ecn_init struct_ops callback to struct bpf_tcp_ops so
cgroup-attached BPF programs can override net.ipv4.tcp_ecn per connection
during active and passive TCP handshakes.

> diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
> index 2ba73dd6c52cc..785517364f0be 100644
> --- a/net/ipv4/bpf_tcp_ops.c
> +++ b/net/ipv4/bpf_tcp_ops.c

[ ... ]

> @@ -202,10 +211,11 @@ BPF_CALL_0(bpf_tcp_ops_get_retval)
>  	struct bpf_tramp_run_ctx *ctx =3D
>  		container_of(current->bpf_ctx, struct bpf_tramp_run_ctx, run_ctx);
> =20
> -	/* bpf_get_retval() is only exposed to timeout_init/rwnd_init, which
> -	 * always run via bpf_tcp_ops_call_int(). Its run_ctx carries the int
> -	 * return value chained across the bpf_tcp_ops attached to the cgroup
> -	 * and is this program's saved_run_ctx.
> +	/* bpf_get_retval() is only exposed to timeout_init, rwnd_init and
> +	 * ecn_init, which always run via bpf_tcp_ops_call_int(). Its
> +	 * run_ctx carries the int return value chained across the
> +	 * bpf_tcp_ops attached to the cgroup and is this program's
> +	 * saved_run_ctx.
>  	 */

[Severity: Low]
BPF code uses the multi-line comment style with the opening /* on its own
line and the text starting on the next line, even when nearby comments still
use the older style.  The same applies to the new ecn_init comment in
struct bpf_tcp_ops (include/net/tcp.h) and the new syncookie comment in
tcp_conn_request() (net/ipv4/tcp_input.c).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103356.4955=
07-1-irlanki.s@samsung.com?part=3D1
