Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203605;
	b=wzK8s0y0O69GD5v2h/S7i2A4lVeVjmtdGof1yXMcmQkhxNGmT3agOU1g6Uu4lbIMsik/
	 YDYpZ+YX1k6N/vomBVPxLZfr99vRqFVmmmRjdTgeriIlWWuqrvRD38EF60MbcEhkyynh3
	 p3huemmB/jQn1C0GOs4WBlqUTxjqZ9AUMMk8jGYt8nQpqPU9iSha44wG/ob925MzI7+sb
	 gDEuAijS7QJIOlrylySzx6G7OXzPluZFab+W480JQwW46PFQAlD/mlDTofI48Fxit4odn
	 jIguAwn4qEIZTupz1bZaOZ+AfrBiz2IBHIITEvjlQSr/XaKt7BicULR6A0wYSEWZ/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203605;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=RbS9YZff+JK877KL4V0i98s5jGWxKh405Cy8M3dBh2Q=;
	b=zdSHSVk2uDyUbivY04qjSGbD0TbdfwSvjy1k0Xfh/mX/HDKKnz8/YKQ9njzZGcjPeeJO
	 0+SEec3EIZNf9B5EBJcG3hmbGejyC/POBAx5bB6oYmldYkJNzb+nShYlu+wKPReezgPx6
	 z/+jXwMmenlQ4baDX9pnuS8UnbYXhby9gfaSTsfGhezOa2lL5jWSGKgeXPheAn8Caf+wb
	 qcOCDofMg9W93CLdfeeQvjM2vPRCM/XNTBk3v34kYKZdQUtOd7R7bJVCkMg/05NyUcTn3
	 lm38ZNVtYTEzou0LGN+MdxTVn9ydILfPPU00kXzaqIIoafgc4nipapeCSBS47mH1yLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRvkJPnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86B4606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRvkJPnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D441F01562;
	Sun, 13 Dec 2026 23:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203604;
	bh=RbS9YZff+JK877KL4V0i98s5jGWxKh405Cy8M3dBh2Q=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=CRvkJPnXq8tz1DyO98Vs7xF2Iqfz+A6Mf5vRs6q0oLzXTr9BUiW1JZkrAfLOi95G1
	 3N6quwETrfPKnT5gDu8EZXhZR5EFvosML5YjDS7c05n5+S6Hq58/V09SrlcLss5q4o
	 jdgtPP75aKjfGpbs5pkwAhUjP9lDehSZ1sIoE+X1nWd0XCZPVvb1naRI+3RrWl2Fjl
	 HDFhaHFFhhMxVkxTngsV5iHDxL7cYLfqXsnJBxtZ8QpWCCng+gz7cq0988j1cpuike
	 /2C+E3WdsV/CUMJnIIDzWBOoCVrPLIwzd71KNVhyvZ0myD5NDsUiHUDUf2DCT2FOLB
	 FnlLRLVBM59rg==
Content-Type: multipart/mixed; boundary="===============5946321241874991350=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d2c7ce4b8cf3c8138abf4b72c73825954bd486154856701725c28a48bd9a3b82@mail.kernel.org>
In-Reply-To: <20261213223126.3689016-18-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-18-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 17/22] resolve_btfids: Untag functions that are not expected to fail
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:13:23 +0000 (UTC)

--===============5946321241874991350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> resolve_btfids: Untag functions that are not expected to fail

TL;DR: The zero-return walk in resolve_btfids may wrongly stop at a join, so a
callee whose WARN() can fire on return 0 could be untagged, losing fmod_ret
coverage, possibly varying by compiler.

> diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
> --- a/tools/bpf/resolve_btfids/text_retval.c
> +++ b/tools/bpf/resolve_btfids/text_retval.c

[ ... ]

> @@ -143,6 +160,15 @@ int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct te
>  	for (i = 0; i < flow->arch->nr_args; i++)
>  		w.arg_regs |= BIT(flow->arch->args[i]);
>  	walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
> +	if (w.trap_idx) {
> +		struct text_retval_use unused = {};
> +
> +		w.use = &unused;
> +		s.retval_regs |= RETVAL_ZERO;
> +		memset(w.visited, 0, flow->nr_insns * sizeof(*w.visited));
> +		walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
> +		use->trap_on_error = !w.visited[w.trap_idx].retval_regs;
> +	}
>  	free(w.visited);
>  	return 0;
>  }

The second walk is meant to answer whether the trap can be reached when the
callee returns 0, but it reuses merge_state(), which is the right join for
the error walk and not for this question:

    bool changed = s->retval_regs & ~visited->retval_regs ||
                   s->flags & ~visited->flags ||
                   s->err_branch > visited->err_branch;

In the zero walk, eval_cmp() treats every register in retval_regs as
holding exactly 0 and drops the branch that 0 cannot take.  A path that
reaches an instruction with fewer zero registers is less constrained, but
merge_state() sees it as already covered and stops it.  walk_path() also
explores the taken target first, so which path survives depends on block
layout.

Can this untag a callee whose WARN() does fire when it returns 0?
Consider a void caller:

    err = f(obj);
    if (!err && obj->flag)
        err = g(obj);
    WARN_ON(err && obj->busy);
    obj->value = err;

Suppose the compiler emits "je .Lj" for !flag.  The zero walk first
reaches .Lj with {eax/ebp, RETVAL_ZERO}, where the test sees 0 and skips
the WARN.  The second path goes through "call g", which clobbers the
register, and arrives at .Lj with only {RETVAL_ZERO}.  Its flags
(FLAGS_UNKNOWN) and err_branch (false) match the first path, so
merge_state() returns false and the walk stops.  The ud2 is never reached,
w.visited[w.trap_idx].retval_regs stays 0, and trap_on_error is set.

apply_heuristics() then prunes f() with reason "trap_on_error", yet the
WARN fires when f() returns 0, flag is set, g() fails and busy is set.
That is the case the commit message says keeps the tag:

    the WARN() can also fire when f() returns 0  ->  keep the tag

TEXT_SELECT looks to have the same problem, since dst stays in
retval_regs when only one input holds 0 and eval_cmp() then treats it as
definitely 0.

The effect is only extra untagging, so fmod_ret coverage is lost, but the
result can differ between compilers for the same source.  Would tracking
which registers must hold 0 (an intersection at joins), or not cutting a
path whose register set shrank, match the stated rule better?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49174511310
--===============5946321241874991350==--
