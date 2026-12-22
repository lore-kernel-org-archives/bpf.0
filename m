Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905091;
	b=rnm7NJV2a8VO+XDZHCUA6vfUocu4Y+mauvtW/gL5dSKfwnY2G52l9zXBfe4fl+FMjkzu
	 4BygnJ8AqSyIT9d2WhejnmC8Mnmi3GffzGsibYxz4ZGP1IkuNE2uh7+2bin05fmhhUwd1
	 2RGpft/txqtGgHE+YxVszltZmofDdFgnB/qrNQPUK0nMaBFzW4pFhnd5a+ymzEF+L5ox0
	 MnWlWb1ml/NrgiBtNe133KD4eAuVuaVjSaJmCCuCYNwpPkryIr1Etv2/iuWMxUSGH1hF3
	 sBX/XM3x218N2tC2srOXnMayASetSDruqaP014G9La7rXbESzlajypQrSqdYq8+1OZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eKU9mB0A9NYl9QJX5xU4Ir8DzxdCFYS68pHYw3tz1+w=;
	b=gDdWwzFzIrgdFoGdEKDYP/YsB5G7ZlPwgxJKpxi9YfjGQPFnZ0OLfRLLKWO/oYY4pjju
	 fxrJkxwZDqUL3K7NZjGbeQSxVuBbM6aFEJXuN3lVEQZW66rDFT4YC6Ak6EsPtWa7FF5iD
	 A8y2a5nAExP0RK7GiYdINcOkhijdLiuVMcmfp3VrGYwBBYgmWlbSMG09omOHA8QRL8DpY
	 XX5my4iQLQuDGseVfmsi8wDzLdhS9jaWP1BvFOxMuaOL7Bvn77y5f7UFKWV+vL0Symk5O
	 g8EZqDdzSH7Z9+vGX5+LLh7jeQobwvUITUHejJB6znmnV6xPf2e5TEsN+wIBoiEel1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mTY0Bpc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD64606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTY0Bpc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C126F1F000D9;
	Tue, 22 Dec 2026 02:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905090;
	bh=eKU9mB0A9NYl9QJX5xU4Ir8DzxdCFYS68pHYw3tz1+w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mTY0Bpc/mb1yKvMCcIvAGiJfTOdVpRLT/iEu4y6jH51eplhB2eIjYeTAGhAiiMBug
	 fIaSZWhhgp917RaEKXIWlfjuDDlEGZALBhd+frWSmcpIGcYR7LPItqIrabJWOZCuWK
	 nQIGULE7imZzrJCikp0AGLf3EanBSKAGEWHhogZ7EGa2LP9+1LUdR9LhbytQnfYn0H
	 A5T0uIhwQPKCML2hqYhxQuLREPhgUaPTWSSfxD0/RPzxE+od0JiPVLM4x753vIDKD+
	 MWkIkPXMLZE2Th1XszgQzSNf2Pcmjk/O8poHNRkZI5K2WWMB5i4/St5KpC6ALXOA8n
	 F+Fk5W+tNuKKQ==
Message-ID: <sashiko-outbox-283610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop()
 passes to its callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261222015417.4167978-2-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-2-priya13swarn@gmail.com>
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
Date: Tue, 22 Dec 2026 02:04:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: multi-line comment in set_loop_callback_state() violates
  BPF style
--

commit 372af1bfe44484cc2e70ae1ed4fc25b3c954cae7
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Bound the index that bpf_loop() passes to its callback

This commit bounds the callback index register in set_loop_callback_state()
to [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1] when Spectre v1 mitigation
is bypassed.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 03817f2f7ab4c..5a6960be60581 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf_v=
erifier_env *env,
>  				   struct bpf_func_state *callee,
>  				   int insn_idx)
>  {
> +	struct bpf_reg_state *index =3D &callee->regs[BPF_REG_1];
> +	u32 max_loops;
> +
>  	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
>  	 *	    u64 flags);
>  	 * callback_fn(u64 index, void *callback_ctx);
> +	 *
> +	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
> +	 * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may still
> +	 * call the callback with index nr_loops: bound the index only when
> +	 * Spectre v1 need not be mitigated.
>  	 */

[Severity: Low]
Should this multi-line comment put the opening /* on its own line?  BPF
uses the modern kernel multi-line comment style, where comment text
starts on the line after /*.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.4167=
978-1-priya13swarn@gmail.com?part=3D1
