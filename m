Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102766;
	b=oEHU57gp7ayBUQe+Qb/epAH1Tma1pmfJ+ru1FOUjNacuuRpMWacUxC29C5EZ/L2kw0so
	 7bHt400O4fnkcdvCfXKldwuMyNBAa4n4cqR1mLZxkBD/jaBL/7JkLi7K+wK4xl4VnB6OZ
	 lxe/yLQRKkEIUN+snGji09cKSgDOekx+zGXJnDttT15mNOhP8Foz5GyoGGNXO8gcBGIu8
	 9u4EZ6L5u96un4hySwvUJZkigtLRbHSLg/zG8+QDGeWD3VKsne9bzNndObRUSXIu81exl
	 TiLVpJnxDz2FO89DB9vK82zoFZTS4TJVfDUB1Y/RYhD6wMDUw3vEg4kjRV/unyIol3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102766;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=uVo/olRcu0/mt0D9jwCwUOyhD3CT6km2aD1icfoH0yo=;
	b=wqpH/91SAW3hbt5PFwHumUarD8BJ9MO0DhRDHPEaF1Qo7hbsveya4hX/0sipfXa6R4Jo
	 FltGN6DuQFnYrKWnH6lZoh2SFzV6nGtBpahaa3qOLnXnEcXqYm/EA/DzAkmbLJH1cuNAZ
	 GbuWPTDb6RFDntVIQmLd1x0Dbj50B5H3OWK8TDsnyjQK7uPxeDmwNPEMLN9eHZpf4VK6i
	 Bk6pUAM8FvpjmDi1xPrHQvVymdzre+4PLxB2ixZ2oKwPR1a/PMFO3TV6A/uPki3rYEz+Y
	 eHk/EVblvVGpbkT1rFZ13knRgjZ3ISKV1U9160tCqYEVaoP8OISHArNFbyS+hVt+32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbEkQliK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0442606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbEkQliK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5980C1F000C1;
	Tue,  1 Dec 2026 05:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102765;
	bh=uVo/olRcu0/mt0D9jwCwUOyhD3CT6km2aD1icfoH0yo=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=MbEkQliKSzZLaqX3ycvKgU/qMjiyWfMVj3sSLfT5Tyuvyw73/dfySKokkOkqzDwAx
	 KmSbAt5o5sHdTPGa2gaS4+D21O/OCyoY/FOj2LXoBnzPIbQr4iT7SN5cbUB6OrfWZf
	 YoJmmiZQLAkJW+1paitOpN6T8mhanDtgOXiOgxtjEOZUxv4asHkaRv4s8zSgOKpNs5
	 L8Nd4W6sM5pAy0PXYwmNO7ncAto9aosX3zl46MAsZwqjefBJvwWlaYe3A8pfL79y94
	 7nyYv+tKSNxGKWSAeK3dMKYT5fIqf4pwe5fuhokUhwd3IiphsKKVEQrwCaijrKReT8
	 f+9OSb5CE+zxg==
Content-Type: multipart/mixed; boundary="===============0414072138864293263=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1b516ac535f424388b59b3d93f617476acd8e0c378dda1b70a6ddc420b75f0b1@mail.kernel.org>
In-Reply-To: <84622434259f3f790fae380cb5c1f2f866c11cdb.1796099737.git.memxor@gmail.com>
References: <84622434259f3f790fae380cb5c1f2f866c11cdb.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 23/73] bpf: Record why a callee is cancelled when its call gets no landing pad
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:04 +0000 (UTC)

--===============0414072138864293263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Record why a callee is cancelled when its call gets no landing pad

TL;DR:
- bpf_pads_note_causes() may print a misleading "BPF program is too complex"
  line after the real verifier error, or twice
- Comments describe code not yet in this commit

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +/*
> + * Record the causes of the errors of the pass in the functions that note_causes() and
> + * note_entered() marked, and in the functions that were cancelled below them: the calls, accesses
> + * to arena and may_gotos of the program at which a function is cancelled, and the conditional jumps
> + * that leave a loop which has a may_goto of the verifier. One walk serves all errors.
> + */
> +static void note_causes_below(struct bpf_verifier_env *env)

This isn't a bug, but this comment describes code that is not in this
commit.  note_entered() is not defined at this point in the series, and the
walk only looks at call plans:

    if (below->kind != BPF_SITE_CALL || !below->visited)
            continue;

enum bpf_site_kind has only BPF_SITE_GUARD, BPF_SITE_RECURSION and
BPF_SITE_CALL here, so there are no accesses to arena or may_gotos of the
program to record.

The comment of bpf_note_controlled_cause() in kernel/bpf/precision.c has
the same problem.  It lists "an access that faults" as a use, but its only
caller passes call insns.

Can the comments describe what this commit does, and be extended when
note_entered() and the arena and may_goto sites arrive?

[ ... ]

> +void bpf_pads_note_causes(struct bpf_verifier_env *env)
> +{

[ ... ]

> +	note_causes_below(env);
> +	/* The caller checks the limits before the next pass. This is for a load that ends here. */
> +	bpf_check_limits(env);
> +}

Can this unconditional bpf_check_limits() print a misleading "BPF program
is too complex" line after the real error?

The first error of a pass goes through note_error(), which sets
env->log.level = 0 and cuts env->pass_max_cost.  If the rest of the pass
costs more than that, an in-pass bpf_check_limits() sets env->over_limit
= true, and its verbose() prints nothing because the log level is 0.

check_funcs() then restores the log level and resets pass_max_cost:

    env->log.level = level;
    env->pass_max_cost = U64_MAX;
    return ret == -EINTR ? ret : env->err ?: ret;

check_pass() sees ret && env->err and calls bpf_pads_note_causes(), and
bpf_check_limits() finds over_limit still set:

    if (env->cost <= min(env->max_cost, env->pass_max_cost) && env->mem <= env->max_mem &&
        !env->over_limit)
            return 0;
    verbose(env, "BPF program is too complex: cost %llu of %llu, memory %llu of %llu\n", ...);

This now prints at the user's log level, and it prints max_cost as the
limit, which can be well above the reported cost.  Before this patch
nothing printed after check_funcs() returned in this case, and
do_check_all() deliberately leaves out its own limit message when env->err
is set.

The same call also prints the message a second time when
bpf_pads_settle() already went over the limit on the after-pass path.

The next pass, bpf_partition_more() and find_calls_to_unproven() already
check the limits.  Could the call be dropped, or made only when this walk
pushes the cost over the limit while env->over_limit is still clear?  This
is not changed later in the series: bpf_pads_note_causes() at c916df4614a0
still ends with the same bpf_check_limits() call.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0414072138864293263==--
