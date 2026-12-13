Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202549;
	b=5DhHeuB+kOmSfn6V4s3fGLDmoCZtFCeUGvLsvdAakKxfDF1v5gsEf6fwmiZtqds2nuI4
	 3DD0trXiJ88f7qeLzXLNHCUikdpMVq01ke02YOuPZrQqcmzle6n7Z1OiE7HwA3oSJk0N9
	 bm4E5nt0q3cseYA2MQsdZekFpDWqOZVirJJ0h0/UF2d+/5gBC/Urabg11SEYJwCwJoLYD
	 7TL8SfgpH3fxhoCA2zcmQWMhCnP9wyamZpCKzCFIzatZ3jL3TncPWjI2M44aIZMZrIo8k
	 imossLIQw3MwawLpX0vEZu8Z7s+UouswltIyRa9hWVrUdqbgY+QXLZQW+sc1CL23Mlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tz/Zo+Kdu2AgyO5n4z4VM013+hnTUJZxtHIIxtN7yqk=;
	b=t3OnyOUMFmJIpYtfFDrJ8DpBOkDtnkl0hESKuwOxA5kET4s2JvNUgnWncnmu7f7hjt+M
	 OETMhFH7/a/KrVKdSljaPfKqli2Dq8LYMZAdWhxBOl7Bj7I/VJROYh9wZNPZDBTOb4DpP
	 E4i41WvZWfpwbqmzcHy8wi7Oxq+c5Z1nsNqxjO/WvmykF7dqykCc1s2max8lRe4Es7yOv
	 PPpiAZT5Shbpx0p7Kd1E+UXCbxea6TshDaNecP+UbO6zf5vxebb+4ma9dNnuUBjojjfUs
	 RCjdf6P37636yHaewOEqT34MQiOUt47S++nW0/WxLnlWxkCHzFIefQCsr87UVLBkszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXUYOP2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B274606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXUYOP2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86561F01562;
	Sun, 13 Dec 2026 22:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202549;
	bh=tz/Zo+Kdu2AgyO5n4z4VM013+hnTUJZxtHIIxtN7yqk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OXUYOP2aIJDlD5Z/e4YaJrqZxrTZpBwiLDYCBPHU7YFx9zFpFbQaqGY9ricqHXw+e
	 MtDJdhR6bYRR21ZmJ5IgudCdP5QC/fnALQz5wQBB6MjDfKX3nRZLjw2uL5vRCCT/rw
	 QdsZe29CLEr2/NHQCr2Qx0SN+W8T1cYqc75ImkpT7hc2W7jRvgbo+6ZK8qH75Utyxz
	 BAI06hOcjOu1BYvwP5hPLsSt9y/Ydxvf4oTNoR2Y+nfWXXCfdi0iYgpXnaYWXGZ4tH
	 RZyDbbSPYKxDvPEtMxMKk6yNB93Oo4T7Yzxy4Ah+E1viEou7uYqhMuiccU+e4JIRZU
	 Sq89J+NbWvzWQ==
Message-ID: <sashiko-outbox-267386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 16/22] resolve_btfids: Untag teardown and
 completion functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-17-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-17-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:55:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: resolve_btfids fails to untag callees returned by
  release callbacks
--

commit 0ea1941a9f94bf24e3c430a5f4884a425b6d85d9
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Untag teardown and completion functions

This commit adds a heuristic to untag teardown and completion functions
and their callees unless their errors are returned to user space, with
an exception for release and RDMA destroy callbacks that run on close().

> diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve=
_btfids/fmodret_calls.c
> index 14ea20af0e70e..d7a5c0907ffc7 100644
> --- a/tools/bpf/resolve_btfids/fmodret_calls.c
> +++ b/tools/bpf/resolve_btfids/fmodret_calls.c

[ ... ]

> +/* Heuristics for the cases which check_call_site() cannot detect */
> +static void apply_heuristics(const struct btf *btf, struct func *f, bool=
 verbose)
> +{
> +	const struct call_site self_call =3D { .callee =3D f };
> +	struct prune_ctx ctx =3D {
> +		.caller =3D f, .call =3D &self_call, .skip_user_visible =3D true, .ver=
bose =3D verbose
> +	};
> +	bool teardown =3D name_has_token(f, teardown_tokens);
> +	u32 i;
> +
> +	if (teardown &&
> +	    (!f->user_visible || (f->fptr_mask && has_param_type(btf, f, releas=
e_types))))
> +		ctx.reason =3D "teardown";
> +	if (ctx.reason) {
> +		/* prune_callee() skips a ->release(), which is user_visible */
> +		remove_errnos(&ctx, f);
> +		prune_call_targets(&ctx, &self_call);
> +	}

[ ... ]

> @@ -352,4 +461,12 @@ void prune_errnos(const struct scan *s, bool verbose)
>  		for (i =3D 0; i < f->nr_calls; i++)
>  			check_call_site(f, &f->calls[i], verbose);
>  	apply_deny_list(s, verbose);
> +	for_each_func(s, f)
> +		if (!fnmatch("__*_sys_*", f->sym->name, 0) ||
> +		    has_param_type(s->btf, f, request_types))
> +			mark_user_visible(f);
> +	/* Must be last: it stops at user_visible, and prune_callee() visits a =
function once */
> +	for_each_func(s, f)
> +		if (f->nr_values || f->nr_calls)
> +			apply_heuristics(s->btf, f, verbose);
>  }

[Severity: Medium]
Does this leave teardown callees returned by ->release() and RDMA
destroy callbacks tagged?

Because these callbacks take file, socket, or uverbs_attr_bundle,
prune_errnos() marks them and their returned direct callees as
user_visible.  In apply_heuristics(), remove_errnos() then strips only f
while prune_call_targets() exits early in prune_callee().

This skips both returned direct callees (such as uverbs_free_wq() ->
ib_destroy_wq_user()) and returned indirect callees (such as
uverbs_free_flow() -> ops.destroy_flow).

An fmod_ret program attached to ib_destroy_wq_user() can then inject
-EBUSY during close() and leave live hardware resources behind when the
ucontext is torn down.

Excluding release callbacks (f->fptr_mask && name_has_token(f,
teardown_tokens) && has_param_type(s->btf, f, release_types)) from
mark_user_visible() in prune_errnos() would avoid tainting close-only
callees and let prune_call_targets() traverse them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D16
