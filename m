Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786224;
	b=d2yNLXLZBd5/g5FRJG4mxK8g/L2jSh3RASKkOZTanW+TgadgNzrq0e4cjFrCQwCf7Vka
	 lgGRE2mlpCS9yVvvhNYgr+M5mpPUUguK7zreiS0sgpOzq2wKC5/Z24v2bMLkAbVicG9tl
	 GhLWgZbW43JvZd8ZaT0QJxUWLbXMdJm1pJEZBboudyAj26IcumBd6GtBRkhDYd1WnOYYy
	 6XtRY6YB/lE9WxJf+5dKkHkcmoxwx9hgcoQf+im4rZt7pVcTAO/TStgxwCUKTPDa7NR5V
	 VqAKCmuEdOctPPlAHPDJxrzh/3xOwCvRWVpJClY1p+IUPKemLJrYPS5vDx295llteEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OlzaCx4wHUyZ+3zb7ycNtIgOZI6KWg//CaFcObMo7nM=;
	b=Zit2fXbMOv9oEHeHdnKqEKhrqbBbk/BkiYgPS5SxzS8ekpfZjMkL5VzA1sag17TUFi6l
	 +4YycxwVHuk7iZQwgo+a2tv37urinmNKXWczcs8UkZhpxlo8tNv3YGFX0ntBDB3wyMFlx
	 tt8gq+5Gy5rnMWxIvNFGtFsv7VLkMXCgpgtbIsNCWXkgI5cFrDdvDRkTxupfmtUFfMhtB
	 cDKvbCLZc50dcPSl54rOtQiJVMbNXD/wdw8PGYmQC5bx2EnxAtqC4G8gTQ/BsDDBIgbpc
	 lSeTS+DvURQOjuRknKOnl1grJ2aiaQ3uxo0B0u88dHdfCwaKPdPut6hSOLnzqNl2fMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxxBIHCx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CAC606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 06:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxxBIHCx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADAF1F000C4;
	Fri,  1 Jan 2027 06:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786224;
	bh=OlzaCx4wHUyZ+3zb7ycNtIgOZI6KWg//CaFcObMo7nM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PxxBIHCxbYZV4gIwnuYNKddy6kbrzbapMI1vsbtgnLDGAA+isghA5DobmDkjpCxqH
	 S0KuLlm+jSODex+uB9ljy/GCrVHVs78kHtJ1YXtmClPkGRBPbJV5NIlj2/dCvz5a7h
	 b/bGMZ671t6cECVdWQdIDdxTBl0BOg/V9Qmrk/iAu1VyDuE8P8RyPQSsKBz3OZxy6n
	 nYxvSAN51EMJgKWZ7GS4g2/9UlIuv/QbkA5yMsz0tva0XPWcm5Q6nzdx9uJ/5sOKmF
	 rCzRvRv9zdtTCLCT4wLzgkcoKcTJnjFcJYmmo9lnxmApS7YM8fDFXDFL6I9BpSIlq2
	 +j91XZUXD2Gdg==
Message-ID: <sashiko-outbox-294538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2 1/2] bpf: Accept bpf_throw() in a subprog of an
 async callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "JT Wang" <ewilde1311@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20270101063916.3698679-1-ewilde1311@gmail.com>
References: <20270101063916.3698679-1-ewilde1311@gmail.com>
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
Date: Fri, 01 Jan 2027 06:50:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: unconditional from_async_callback splits subprog flow
  instances
--

commit 9c722f06c97ad879ad9741aba86e2d481ec32ec6
Author: JT Wang <skyman-wftw@hotmail.com>

bpf: Accept bpf_throw() in a subprog of an async callback

This commit adds a from_async_callback flag to struct bpf_func_state's
join_key, propagates it in call_func_on_its_own(), and checks it in
check_unwound_value() so that bpf_throw() in a static subprogram called
from an async callback is accepted.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 187d9ce4b0c1f..bc4cbb9c7979a 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -12269,6 +12277,7 @@ static int call_func_on_its_own(struct bpf_verifi=
er_env *env, int subprog, int i
>  	init_func_state(env, callee, BPF_MAIN_FUNC, 0, subprog);
>  	/* the frame that says so is not there when the function is verified */
>  	callee->in_rcu_callback_fn =3D in_rcu_callback(env);
> +	callee->from_async_callback =3D in_async_callback(env);

[Severity: Medium]
Should from_async_callback only be set when env->has_throw is true?

Because from_async_callback is in join_key, setting it unconditionally
prevents bpf_flow_call() from sharing or joining a flow_instance between
async and non-async callers.  Every shared static subprogram and its
callees are then verified twice, even when the program never throws.

Each forced second instance also increments env->flow->budget_func_cnt,
shrinking the per-subprogram budget in flow_may_add_instance() across
the whole program.  This can cause premature env->calls_joined or limit
rejections on programs accepted before this patch.

check_unwound_value() is the only consumer of from_async_callback and
only runs when env->has_throw is set by check_unwind_insns() prior to
verification, so gating the assignment on env->has_throw avoids
splitting instances for programs without bpf_throw().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101063916.3698=
679-1-ewilde1311@gmail.com?part=3D1
