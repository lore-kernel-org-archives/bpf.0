Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103687;
	b=iA1L6CKsjs7Hxw1ygQeAWsZmxgLfekVYIP7RQORQYQ4Dd1KBDqEYlktu5Na17IOhSnoR
	 9aTwF0RxbGhjMh+WRC50/H7wDbRpZSv5ByeF5twQo9fag85abMkKwPwswkdTsWUFqBnUX
	 NMMNNIrA6XPze/3qs7CfuPn+9zQ0A4bDCal34T0txsX4X/20LrfFDhNE8DzxiFSBApIh7
	 6fXV4VDys7kI1VJhps5cSwtVnW68f92/QA7xhdcghGV62br/hoGxnu823B1ZPYHzrOuuQ
	 T3qPx0QVMN0qgULpd0Owpk9mZTuZS4/xjUZlWoD4KUCJK8tni070m8a9NXU/FnrT4ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103687;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=LxbLXft9cH3pg4nvy8NRes6+0pmMgrZNV5vTeecRfqU=;
	b=gRZFFy4ZMrjPLgTrxqvSA4h0bRK0YawcclFgImoiSuO6i+RuwM0RumYjD+5T/3DWpMyV
	 YXvlBLQWS7yWM8MDztDtJrbXo03RRtTr6iASmrUWPHlWreGUYC+Fzd8Ms6ff4tPaIFL0c
	 6JSPGPVGFquuOCmMbzUcxQzrGsAx5WQpFfrY0vTH91OuQ7RTSgST9bBoOxfNlS7r8Diu7
	 AitpCzRyN2uNP+0dOMagdTXGj4sEZkROJxTtBRCuWINAv8VXg9z02JhwXNgotiCQEfRFi
	 61plSRPSr785pEYLEO5khcz6v8+EXh4DM696a5LusTQxYxnmXY7VvAjr/XIbUDsC+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKayECxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E835606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKayECxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCA61F00893;
	Tue,  1 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103686;
	bh=LxbLXft9cH3pg4nvy8NRes6+0pmMgrZNV5vTeecRfqU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IKayECxmsWh4lVqs67k7t7Wts7iBFhzzkXnz5v7areEr4uH8mKaXo5ZoVC+U+y6Oo
	 oif1vZoNWMMUUOmrZfPuSuWxmPRL8nZdFZHhBDdzFj36Ldf296AHKtxDfF+VFESFPE
	 EslUlWR8tTbM/q8F7O9NiemEhtbLTQZZVu/lMMNb6CFy0Yel3WqD5ZFH912Q8+ntmL
	 DERb92d3/pD0xMsIB97Lh5DenP0BX3D6mYu7fkWd8ksZxXtNjesxB/vm9UEuYAAMiL
	 8APz9mtxDUwJukN2CdoVoXypzDTASY6wqq/eW1RP+UAWedw4c/FIBaOXaqW/FZCBsK
	 Lgq5g0CydVlQQ==
Content-Type: multipart/mixed; boundary="===============8969656407672918484=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <037720ce5b73524014cdb169bea2433bb544c0b7a0d683c72aa9600e097addd7@mail.kernel.org>
In-Reply-To: <8b9397f5cbbf2090d16e197ef9ca822494fdff8d.1796099737.git.memxor@gmail.com>
References: <8b9397f5cbbf2090d16e197ef9ca822494fdff8d.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 29/73] bpf: Let a callee hold a reference that its call hands over
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:25 +0000 (UTC)

--===============8969656407672918484==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let a callee hold a reference that its call hands over

TL;DR: Possible logging gap: bpf_pad_log() is only reached for visit-time
conflicts, so errors found later in bpf_pads_settle() may not print the
"callee holds a handed-over reference" line the comment promises. Diagnostics
only.

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +/*
> + * Log that @subprog owns the references that its calls hand over in the argument registers @args,
> + * see bpf_pad_handed_ref(). The log of an error about a reference at one of its sites says so,
> + * because no insn of the function acquired what its pad has to release.
> + */
> +void bpf_pad_log_handed_over(struct bpf_verifier_env *env, int subprog, u8 args)

[ ... ]

>  /* Log what the pad of the site of @plan at @insn_idx releases, or why it cannot be generated */
>  void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan)
>  {
> +	const struct bpf_subprog_info *sub = bpf_find_containing_subprog(env, insn_idx);
> +
> +	if (plan->conflict) {
> +		/* a release that the pad may not make is one of a pointer or of an object */
> +		if (sub->owns_args && (plan->conflict == BPF_CONFLICT_NO_RELEASE ||
> +				       conflict_of_ref(env, plan)))
> +			bpf_pad_log_handed_over(env, sub - env->subprog_info, sub->owns_args);
> +	}
>  	print_plan(env, insn_idx, plan);
>  }

The comment on bpf_pad_log_handed_over() says the log of an error about a
reference at one of its sites says that the function holds a handed-over
reference.  Does that happen for the cases the commit message lists as
still rejected?

bpf_pad_log() is only called from unwind_frame() during the main pass, which
sees only the conflict that bpf_pad_visit() set.  A pointer without a
location is not a visit conflict, because visit_refs() stores it in
plan->no_place and continues.  BPF_CONFLICT_NOT_ALWAYS_HELD and
BPF_CONFLICT_CALLER_SAVED for a reference come only from
settle_ent()/settle_plan().

Those are found later in bpf_pads_settle(), which logs them directly:

    plan->conflict = err;
    if (plan->conflict) {
            print_plan(env, i, plan);
            return -EINVAL;
    }

So when the callee has no location for the handed-over pointer at one of
its sites, or holds it on some paths only, the final log shows only
"landing pad of ... conflict: no place has the handle on all paths" (or "...
held on some paths only"), and the "func#%d holds the reference that its
call hands over" line is not printed.  At log level 1 the hand_over_more()
message is not printed either.

Later commits in the series change this print_plan() in bpf_pads_settle()
to bpf_pad_log(): c68ba30b8446 ("bpf: Log why a call is a site and which
functions cannot be cancelled") and then 2fc97018416d ("bpf: Verify a
cleanup pad for a frame that is cancelled").  In this commit, does the
conflict_of_ref() branch of bpf_pad_log() do what its comment says?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8969656407672918484==--
