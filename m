Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970557;
	b=VHj04sX1h1J6I/FYLDYZXkHkmvepVzxqx6VHtfcG5gBCCRfblyMsoWR/DZyImD+MugrT
	 mlyPTXp47Tvh92+WhiZ6k/Xu/q1WSU6IlDWwJNvml4Pg1Luf/eYuP70Zi4aWZPl+rC4Ci
	 d79C6SwH87SqKGq+TecRDSxJmoKUCZYkTj/rUhVcoWg/QqcCgUpQggfFnMSrpeOvM6b8g
	 UZHnCK3cWPgI9rCYdbh08b2UtKOWkwRPpj3b95NYSw4cl2MDKAiv/sAZ8x+8ootLXqvbZ
	 ITTPx6EsUQ6OoIcq7ZwgoerUKLIyI8zvSfvzUiDCIp61jq+zpuMqdiOh/7/90RnZSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970557;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=S91KT5EMV8Qnup3OJMOMqWGLgSug+fxFow/jlujUbOQ=;
	b=Halx47HwacAixunZdV4EedSetd1x7sL3ZI3HL+4q9YS0JO7lrsperViIaXLfp26ePA6J
	 1HwfhEHedVqdxlsYRCERMzXsVl7J4e/Qg4lSdseDa34ljKvkfeElN54OdaihDToQNOyuX
	 IRliOG16YpIo2ckXhPmLv3quRabWUoigaVgBnvURYMEZT1Tq7yfeMtwH/ifhMdZ1P++bo
	 7q/Ubxydti2snC7dG1WiysssX1rrmWQXtvhuykXF6kfoTXyz6FsqK0WR8x+R1tkBxO8vw
	 2qmId2ZRqZ4sxyg3YJHCGQkw1FmkF6AVn0EddB+yruDyfxZfqswDTZWQ2JhYDPufU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nSf/z7xr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6887E606A680
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSf/z7xr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 837FB1F0093B;
	Fri, 11 Dec 2026 06:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970557;
	bh=S91KT5EMV8Qnup3OJMOMqWGLgSug+fxFow/jlujUbOQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=nSf/z7xr+uXcQ3kMkCcR5ZtEoN06aGpaf7v0n7nVH6sWGOm3+6i+OOlFC8pca5Zja
	 jrooyew72UmaZukL7HFx2ewH6F07SsvClZUOoatpSgdfSKkoq+9W9+vy1YALkCgw+Y
	 SpxWITsInH1jiAymWvhFI+q3uQsH/EaJuklm7SQCDOob8KGUDzDwuLWNPYE5Nss6TE
	 3qHL1+q5Fnw8H2OajMba/vnE7S2BAKTZjYgt1La4Kr5u4GwbecHY4djo79tqFpe3cB
	 ym4h7yaYsogpf1OC4kCtWoGSBV7nitkWqZYbw4anb/D3IdCBijrmTeFhu2l3jc4eJa
	 Rk4GDNO4kk9uw==
Content-Type: multipart/mixed; boundary="===============4431527113583327767=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7173bcd2e8bfc9ee0922adeb99630165f44c1d1b69d2aa6c5e48b7409460bcfa@mail.kernel.org>
In-Reply-To: <bc4323c2686c263da4552f092ce038f1b7a534a2.1796968068.git.memxor@gmail.com>
References: <bc4323c2686c263da4552f092ce038f1b7a534a2.1796968068.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 01/12] bpf: Ask for a hand-over when a frame holds too much at a call
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: bot+bpf-ci@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 06:29:15 +0000 (UTC)

--===============4431527113583327767==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Ask for a hand-over when a frame holds too much at a call

TL;DR: Comment nit only: the env->ref_conflict comment in struct
bpf_verifier_env looks stale, since conflict_of_ref() now also returns true
for BPF_CONFLICT_TOO_MUCH. Not a bug.

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> @@ -2751,13 +2751,16 @@ static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_pl
>  /*
>   * Is the pad of @plan impossible because of a reference, BPF_PAD_GROUP_REFS: no location holds the
>   * pointer, or nothing tells whether it is held? 'no_place' is always about a pointer. Otherwise the
> - * reason is that of the first release at which settle_plan() stopped.
> + * reason is that of the first release at which settle_plan() stopped. A frame that holds more than
> + * a pad releases counts too: it holds one reference less if its call hands a pointer over.
>   */
>  static bool conflict_of_ref(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
>  {
>  	int i;
>  
>  	switch (plan->conflict) {
> +	case BPF_CONFLICT_TOO_MUCH:
> +		return true;
>  	case BPF_CONFLICT_NO_PLACE:
>  		return plan->no_place;

This isn't a bug, but the comment on env->ref_conflict in struct
bpf_verifier_env now looks stale:

	/*
	 * The last pass with an error had a landing pad that has no location for a reference,
	 * cannot tell whether it is held, or can call nothing that releases what the frame holds,
	 * see bpf_pads_note_causes(). Only then has try_more() more to try than a hand-over.
	 */
	bool ref_conflict;

note_causes() sets it with:

	env->ref_conflict |= conflict_of_ref(env, plan) ||
			     plan->conflict == BPF_CONFLICT_NO_RELEASE;

and conflict_of_ref() now returns true for BPF_CONFLICT_TOO_MUCH at every
site kind, not only at calls.

A TOO_MUCH conflict therefore also enables take_refs() and the take-back in
try_more(), so "Only then has try_more() more to try than a hand-over" is no
longer accurate.

The comment on conflict_of_ref() was updated, but this one was not.  Should
it mention the case where a frame holds more than a pad releases too?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48725723569
--===============4431527113583327767==--
