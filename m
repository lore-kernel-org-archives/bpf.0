Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895896;
	b=V/6dnVWzmTXnp/wj7kTPNRLXMQWpEKs72GQ7/KnGqXgl0gs4AYsodm90xb7rG1VgNikE
	 XTZ0Zlw7z+Vakzjnm260Fkx8iHEo2HgaVSwZ9XlzqBrvySpanfLisM8v+pfeg70b0DGnu
	 jZpOf9BaW99g8QdJcKIgFqMIQ4pU51JiNDssY6wE/PvTz59wE4fXAkJCXsib9Bepg8ONQ
	 bpjtOk7m+pVjrjjDWIv7aWcE8iLYehmDtdcQ92kQe1+hIKJ72xIWJMYM4VWuGkx/AflIa
	 mF3S2icPy3IgLYpo3jGO+k88OFm7M0U3GM4ExUtP34CjeZU9Wq4jCvp7waCuDaHL/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WKR3vFdTjCGY+F6FAxtNMPrnq8J2VT8t/7Eh7Mb9OZ8=;
	b=18l2J+o2nEt2DRfCqvQrJZSOO1phvytgEXgnEL47AyBsbM9FDjizQhVJTJOWUiI+xcNI
	 ZPllYSlx76brtGKOlDS7WsAyEqjLNBOGPT4rlxqHwOC4OV49D0YHQ4OpN8Z3LkVuBASJS
	 ubjuPVH0S2SsR28HuwGEwr4yuaGiDHtGVayRFx/9//VE6DQTK54iFZOsjFOiuDvlxyhce
	 16Ol13utZ5PlfKBknZ5OV3GCAAa4dedfEMo40eTcSq9+e4/tljmKZV21bQ+o6P6UPEwdP
	 beCBEK85DJl2ynWWup/MFvsyNWbrlQOB2obK9ZIwyuesTssIFlcOWTkjLIINNs39Xcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GgeC/Zis";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C06606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgeC/Zis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E591F000DA;
	Mon, 21 Dec 2026 23:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895896;
	bh=WKR3vFdTjCGY+F6FAxtNMPrnq8J2VT8t/7Eh7Mb9OZ8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GgeC/Zis5pxFyz02a3VDy6wfv0h0Gdazaxn63sDqpGry3YPQkkmR7TByPE/v5qrzo
	 CVa87soD3vFsm4r8yqxsY9kITVbhduHMEGxY+yWgOHwJib3IlDWnKw5ZN9JmCosvV0
	 mHhkB6/x1IDznOXpK1h4j9joZdqUY5DE49wkMr1fIaqJ29X6QfmJjSDV9aZYWDO1pc
	 +dK+z96pbnqtXNbI4kZo944tUbCGMsCIbuVfLQ2HQsmucZSpD17+9cR6LShR4CifSm
	 j9ytsVukk1Qowglbi/yFnM4xYnx4CnbbvzqjKqHsc9H6z6Z88ZsOoxoCh5p/rdtBYS
	 2ldJb/zViTfoA==
Message-ID: <sashiko-outbox-283489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/6] bpf: Bound the index that bpf_loop()
 passes to its callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-2-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-2-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:31:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: missing Spectre v1 gating on loop index in
  set_loop_callback_state()
--

commit 67f76feae3aea7dad4b4fd32ef4947d0d4ed5e87
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Bound the index that bpf_loop() passes to its callback

This commit updates set_loop_callback_state() to bound the loop index
passed in R1 to [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1] instead of
leaving it as an unbounded scalar.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 03817f2f7ab4c..9dac2c117d020 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -12968,11 +12968,23 @@ static int set_loop_callback_state(struct bpf_v=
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
> +	 * when nr_loops > BPF_MAX_LOOPS.
>  	 */
> -	callee->regs[BPF_REG_1].type =3D SCALAR_VALUE;
> +	max_loops =3D min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX=
_LOOPS);
> +	bpf_mark_reg_unknown(index);
> +	if (max_loops) {
> +		reg_set_urange64(index, 0, max_loops - 1);
> +		reg_set_urange32(index, 0, max_loops - 1);
> +		reg_bounds_sync(index);
> +	}

[Severity: High]
Can bounding the callback index here without checking env->bypass_spec_v1
bypass Spectre v1 mitigations?

bpf_loop() only requires CAP_BPF, whereas env->bypass_spec_v1 requires
CAP_PERFMON.  Neither inline_bpf_loop() nor bpf_loop() emits a speculation
barrier or nospec clamp after the loop bound check before invoking the
callback.

On the exit iteration of a loop such as bpf_loop(64, cb, &ctx, 0), branch
misprediction can speculatively invoke cb with R1 =3D 64, outside the
verifier-assumed [0, 63] range.

A derived scalar such as (index >> 6) << 20 is verified as constant 0, so
passing it as ARG_MEM_SIZE_OR_ZERO to bpf_dynptr_from_mem() followed by
bpf_dynptr_read() succeeds without pointer masking or BPF_ST_NOSPEC(),
allowing speculative out-of-bounds kernel memory reads.

Should this bound be gated on env->bypass_spec_v1, or should
inline_bpf_loop() and bpf_loop() enforce a speculation barrier when
!env->bypass_spec_v1?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D1
