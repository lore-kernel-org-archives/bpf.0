Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102759;
	b=w3jCiiNTYDMQKsM0jNxWwNDzWD+cPSr0ZcBy0Ss0du3FABwyOa3GW9Ufp8v6lW4cxD4W
	 rKZV8wjOqgQpX2XgJ5GzJrejS0ZHu3PDadDk4lJo5Ob/+V+39Bvfgeegai1/K/ci8+Atj
	 Qu5je31UmloP9QSwI07+6K1DVagfOrxVyp+aqev4ndGmPGGJ502zVTIsBd7XsZu1aPjtY
	 Ij6Unzx3ptRsmOfKzrkWRw0BEA/7qPa00+3B88kZXtQh3d6nw+Gs73E/8g7M26kRi3z1X
	 sTiR9llGrBkl92f/JgoStvHELrSkrdcrQDe5ZdPx6RJaZ62Czx9khl84RjDq4V2V6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102759;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=xL9Vn0rGj6K4pT/cu8F9Po8RoXpdrzI9WVXOLqgOMOg=;
	b=XDPlUyCvO+2VCci22hzSMSJ3tC25TaqFuuLgOca+5tFVuKZFwZH1QMG6fcd6QLLh6YaK
	 a/HxWP0X3qMxWCvzZ0iDOF5IGMam4ETgbiv/L0qjtdIvGMUj/T1RAQKkacs86pjU31UHe
	 n3hnovJveciCUB8ts+2j02yaHYSyflTeax4Vv34wB7I+vvmgDiCGAbK5sD8nEYfC2PCMt
	 yRHh+unJzOka55aMX4hOQOK3tp+K3nC55wlcxZwdtbDz5s1FpEbfuqMZIhVxtJ2dvZrx9
	 wB+54dnSDKp628b8Tjlz4lTvVZcU3R1YCv7hMNtdxTVmm1AbF7zzdJ7kjavRiXAfUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQiSl3Y4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E74606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQiSl3Y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1824F1F000C1;
	Tue,  1 Dec 2026 05:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102759;
	bh=xL9Vn0rGj6K4pT/cu8F9Po8RoXpdrzI9WVXOLqgOMOg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IQiSl3Y4uxKBxST0zWAA/d2kxA6I7eAkC9Eot3pYUpdbTS7Ws2EkxHfucmTLzzWLB
	 Qf7MBbOAjRtBl1Sk5DR09jNNBKnh4g1aC80FG+b7GgJGiKrkwD6GhOvUV4JGpHeliY
	 KA8KmWhg7js3FX7aCuu9A0QoQOgPr45fd5+ZN6tmCWFhQttkazgmjwY7LpLrFFwH0d
	 zSMzi1pl4dvhv3t+B/Yzh9uUOL95QavhNZZorH1m9R0AdGAh/UTHgy1bhdASnoh323
	 LkIexxvuF5QPxnw19izLLHMIQ7+LwW31vcKcVxvjy+GspeswEIs+OP5p7TlrAcjuBz
	 wAPpg1ACT+qIg==
Content-Type: multipart/mixed; boundary="===============6989984149304906719=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1be71aea156acf31ece385628560e0f746425aac168fef2c5c2dd3e39c8800f1@mail.kernel.org>
In-Reply-To: <a09358564d03e7a1da849fa23b256545ad6983f7.1796099737.git.memxor@gmail.com>
References: <a09358564d03e7a1da849fa23b256545ad6983f7.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 39/73] bpf: Refuse freplace on a function that can unwind
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:58 +0000 (UTC)

--===============6989984149304906719==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Refuse freplace on a function that can unwind

TL;DR: Marking the main program as can_unwind may make settle_late_unwinds()
trigger a needless extra verification pass, possibly doubling verification
cost and hitting the cost limit on large programs.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -664,7 +665,7 @@ void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
>  		changed = false;
>  		for (s = 0; s < env->subprog_cnt; s++) {
>  			sub = &env->subprog_info[s];
> -			if (sub->can_unwind || !sub->bail_unwinds)
> +			if (sub->can_unwind || (s && !sub->bail_unwinds))
>  				continue;

The added comment says the main program is marked only for
bpf_check_attach_target(), but bpf_mark_subprogs_that_unwind() is also called
during every verification pass, from settle_late_unwinds() and
mark_used_sites().

Can this change the restart decision in settle_late_unwinds()?

    bpf_mark_subprogs_that_unwind(env);
    for (s = 0; s < env->subprog_cnt; s++, sub++) {
        unwinds = sub->can_unwind;
        sub->can_unwind = initial->subprogs[s].can_unwind;
        late |= unwinds && !initial->subprogs[s].did_unwind &&
                bpf_subprog_is_global(env, s);
        sub->did_unwind = unwinds;
    }
    ...
    env->pads_late = late;

Before this patch subprog 0 was skipped, so its can_unwind never changed
here.  Now it is set whenever the main program keeps a site (a loop that
needs may_goto, an arena access that can fault, a used call site).

initial->subprogs[0].did_unwind is never updated, since check_funcs() copies
did_unwind into @initial only for i >= 1, and the main program is a global
subprog, so bpf_subprog_is_global(env, 0) is true.  That makes late true and
leaves env->pads_late set even when no global subprog unwinds late.

For example, take a global main with a "while (!ready)" loop that calls a
global subprog g() which has a loop with a trip count.  In pass 0 g() takes
its guard edge and unwinds in-pass, which sets env->pads_late.  At the end
of the pass bpf_flow_drop_guards() drops g()'s guard and g() no longer
can_unwind.  Before the patch late was false and the pass was accepted.  Now
main has loop_guard set, so late is true, pass_needs_restart() is true and
do_check_all() runs another full pass.

env->cost and env->insn_processed accumulate across passes, so this doubles
the verification work for such programs and raises the reported
verified_insns.  Could a large program that fit in one pass now hit "the
limit on cost or memory ended pass N"?

Would skipping s == 0 in settle_late_unwinds(), or marking subprog 0 only in
bpf_insert_sites(), avoid this?  The issue does not appear to be fixed later
in the series.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============6989984149304906719==--
