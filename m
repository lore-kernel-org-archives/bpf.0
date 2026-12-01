Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102740;
	b=CDa6B9xSp4m7UnLXrVqdhRAPUXaInlqmbwlJf2kDdZmIGMCcxxF0kMoFNAaOKCwH6lBw
	 pWqcCKSg2qD2eZ5OG3xnVKvYG6/wX9Cqirj6VvspLuPxLw+3XoQG9gpaCezE8yJ0uG6Fm
	 OtOh8+fRiDhYYrUgXtM85f+o4XQ7rKglO+Rx9orF2j0Qqj6cpk7bGBw8/+kkpHlIYUG1V
	 0neicZf8p6/4IWIbZC93C0DnUBauSPts5eJSXsAf1j3H+V2jdH1Wkiqvv4u843FJTzHlv
	 9a5usL7MAndkc79vbRf6/SR9s7NdX/HikZKgKeXj3LpNI+icZyzl+wtNFGCvjRpKYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102740;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wij99yWq8kjG0652IHOaLdOI6dm0jUVQSmyj6nTatn4=;
	b=ZhpT/n37X2Pxy6ERdHUkQhwVnhbfa7vOMWO4i0I9gCfYboG1S/XVY+PDk7JW/JslLghM
	 Eaj0hi+B5pMSQuI5ms2lgUEIUDbQkSWYB3qgczo6E3pxUeUu/L1sw8Dkl6l1K33IqhkI8
	 8r+OipBUjihP0snYZ89EcEhO0ROoS25Kwxpo9k6KpahQlZcuVPsTUOuZ3GL94yAcM1C57
	 OlF6oKEwoXgQY0UC/VFnNetWdzY3a7tYc8exacbV1FST0ibsLMFRqWrZKgE3kosDtz9eo
	 B6zyznJiMMMpRNav5EyGw1pgKDOPshGuUDxq0jCxr3vDWdPdq2JEWzTGO3U8VwdVvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxDkb8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9253E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxDkb8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B3A1F00893;
	Tue,  1 Dec 2026 05:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102740;
	bh=wij99yWq8kjG0652IHOaLdOI6dm0jUVQSmyj6nTatn4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=RIxDkb8Y2iQhpVvUaHzwXg1nDUnzuqmLBreyv5nYhvjZY8FumHC+yUimHFnHnRN77
	 ZUcKSjcShP1yeeyRKZQGEPL0UI/pFHJgwl9rJ3zGnoCQi95KUI2S53LjwewActpZje
	 scpqxK1MFIqNwr1q4+M0guORfwvfIBgigZ1l757SCsQ2rPtPE/rnKvvt5ndoUIMjhm
	 Ka+T5IczR8s05y7UKGsgbXqfZBgpzrzyZz1VV+s3/F50CwT3Pe5+TNhQ8GN6p2VBHY
	 IQKk8lA3QXywE3GquwiTw5i/j3S25ghe49+Ny/TzP6a+grQyl1i9n5aTCKUxS3UU2a
	 EJoMGnGTclg9w==
Content-Type: multipart/mixed; boundary="===============7678179271979361862=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <9605ac5fd98efc8708ea3d68cb53c476331e58e75be597ddc70321ac6744136a@mail.kernel.org>
In-Reply-To: <90b48c3d28c7a042a23f4acd5f41fbecc048cf48.1796099738.git.memxor@gmail.com>
References: <90b48c3d28c7a042a23f4acd5f41fbecc048cf48.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 51/73] bpf: Log why a call is a site and which functions cannot be cancelled
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:38 +0000 (UTC)

--===============7678179271979361862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Log why a call is a site and which functions cannot be cancelled

TL;DR: Verifier log may misreport why a bpf_rbtree_add comparator cannot
unwind, blaming a missing landing pad instead of the node's fields; the
BPF_STUCK_NO_PAD comment and commit message are inaccurate.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> +/* How a subprog was found to be one that cannot be cancelled, see 'stuck' of bpf_subprog_info */
> +enum bpf_stuck_by {
> +	BPF_STUCK_NO_PAD = 1,	/* a call passes it to a helper that has no unwind label for it */

Is this description accurate for every user of BPF_STUCK_NO_PAD?

subprog_cannot_unwind() is also called from check_kfunc_call() for the
comparator of bpf_rbtree_add, and that kfunc does have an unwind label:

static bool kfunc_has_cb_pad(u32 btf_id)
{
        return is_bpf_rbtree_add_kfunc(btf_id);
}

The comparator is marked there because the node type has fields with
destructors (or NMI-unsafe fields in a tracing program), not because a
label is missing.

With BPF_HAS_CB_PADS, a level 2 log then prints "func#C cannot unwind, the
call at N has no landing pad for it" for the bpf_rbtree_add call, which
points at the call instead of the node type.

Should the comment and the log text say that the helper or kfunc cannot
pass on a cancelled callback, or should the bpf_rbtree_add case get its own
stuck_by value?

[ ... ]

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -3426,7 +3426,7 @@ static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
>  	/* If a state left @subprog or a frame of it made a call before, the pass is repeated. */
>  	env->faults_late |= did_unwind || ((sub->soft_unwinds || sub->made_calls) && !sub->stuck);
>  	sub->bail_unwinds = false;
> -	sub->stuck = true;
> +	bpf_subprog_set_stuck(sub, BPF_STUCK_NO_PAD, env->insn_idx);
>  	return 0;
>  }

subprog_cannot_unwind() always records BPF_STUCK_NO_PAD, and the commit
message says the resulting line means "the call hands the function to a
helper that has no unwind label for it".

That is only true for the push_callback_call() caller, which calls it when
!insn_has_cb_pad(insn).  The two callers in the is_bpf_rbtree_add_kfunc()
branch of check_kfunc_call() mark the comparator because dropping the node
would run field destructors (or NMI-unsafe code), even though
bpf_rbtree_add has an unwind label:

check_kfunc_call()
    if (is_bpf_rbtree_add_kfunc(meta.func_id)) {
        /* When the comparator unwinds, the kfunc drops the node at its
         * unwind label. ...
        err = subprog_cannot_unwind(env, meta.subprogno);

These calls run before push_callback_call() -> stuck_frame_calls(), so a
comparator that is not yet stuck gets BPF_STUCK_NO_PAD, and the log claims
a missing landing pad when the real reason is the node's fields.

Could this use a separate enum value for the rbtree_add cases, or wording
that does not claim a missing label?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============7678179271979361862==--
