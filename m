Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783949;
	b=LNxhAYM8JtXb9/+l7nvefj5eVBAhl4WAhLlQxtZzEwFl8lAd0BdIbFZm+vdT882E0dYz
	 jtJUStG3cJZHDKOVMidpgpLixGN86F5/wsuiNkNu+Oi/pGaz59jjnnRb3bwqJGtKWGs01
	 CvqQkZ4lPu9UMvpzdnM3Ia5IC30Wgrhy5Cw9WhdsuMi5474IhAc6hpj2kvyrIqP8dmqQq
	 40x4nPZIKMTe9LzqvezJ4fzPD38lB2tIWSHcE1PdZEoVmJSljxQjijPWniAj4xvqLXm/3
	 tVrUqQ9+RhDxFpAWaLcFUmuxReogYQ4cAmec/E4KPEQcJ78auarueo0fnXR+ocGhtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8/e5LdvUWmwSboxnQ/qSMGEXRy74DvBdRmZHVhOY2os=;
	b=vUWMPt1eHxWYwKwQMVmAou9muYfVZev8cpP6hasF4qY6cGx5n1IEnqEFoN9gcEh5ENcr
	 oFSrGFzS0AkNYUWQ0AAbXCTQhoeifz4AYJNPPtBzzRwSaO2PA/BoYO6x8ztNCEn/uU/X2
	 3ULuTK+CLSPo+A9An0RfYn7G7jMLhRlCPksGF8NR+nPPmwbtphtf3PJAX3ynCXDfdwZzx
	 rTbK5jQ2h7AUpERUpgoCbtScBL/R7IlJvQDav6sT2kUSKlECwI0agHPooQsVskOTt9oKv
	 cWsbVGPXPfO4bqCAoQ80JvipKx7L2192K7rw3nefg44LrWCR5ZiG8DNhlG27rOOesKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q3tXyV//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A91A606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 06:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3tXyV//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242C91F000C4;
	Fri,  1 Jan 2027 06:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783949;
	bh=8/e5LdvUWmwSboxnQ/qSMGEXRy74DvBdRmZHVhOY2os=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q3tXyV//P7MapdgOnPEfkHxfpYqfJ56z6JTBWzr2ihcb3OoBHU6GPZvsAXHLngFel
	 Y9c+BXvrUd4GsvBMymU/lmcNb79K4GlZwJdj5IyGjZRrVF7i5BEXLw8oBOjU8zlaSq
	 wuKkUkqx+Tu35rXPw1KfCizTrKFME9gwJnFnCYBeP8kIZyts1640qTPln95cQ1n/Xj
	 rUzdwaIc3qZx3iFXf8JLtE4IQX9DnwlTBT4jH20YDdzU4intx1IsFx8IT5jhWmj6YE
	 hK7wHOuUlwfOIdVZitY4rLWQ6OU7uE+aJK/k6QAUEsla8a9fWHVYNDsegrvJYQpsLb
	 bjn6as2iNbCBg==
Message-ID: <sashiko-outbox-294528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/2] bpf: Accept bpf_throw() in a subprog of an
 async callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "JT Wang" <ewilde1311@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20270101055858.3684963-1-ewilde1311@gmail.com>
References: <20270101055858.3684963-1-ewilde1311@gmail.com>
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
Date: Fri, 01 Jan 2027 06:12:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: disabling func_is_on_its_own() regresses async-callback
  complexity
- [Low] bpf: func_is_on_its_own() guard misses async-callback unwind
  paths
- [Low] bpf: incorrect Fixes trailer citing 8fd58560b71e in commit
  message
--

commit 388e19b4fc7bd7f8cb8c5497c1a4ae0520d6da73
Author: JT Wang <skyman-wftw@hotmail.com>

> bpf: Accept bpf_throw() in a subprog of an async callback
>
> check_unwound_value() doesn't check the thrown value in an async
> callback. It looks at frame[0]->in_async_callback_fn for that.
>
> A static subprog that is verified on its own doesn't have the frames of
> its caller, so the flag is not seen. If a bpf_timer callback of a
> cgroup_skb/egress program calls a subprog that throws 99, a valid
> program is rejected:
>
>   At program exit the register R1 has smin=3D99 smax=3D99 should have bee=
n in [0, 3]
>
> The same bpf_throw() in the callback itself is accepted.
>
> Keep non-recursive static subprogs that are marked might_throw in the
> frames of their caller when that is an async callback.
>
> Leave recursive subprogs as they are, they would run out of frames. They
> and their callees can still lose the async callback. So can a subprog
> that only throws through callx, as might_throw can be missing there.
>
> This patch and its commit message were prepared and tested with AI
> assistance; I reviewed the code change, commit message, and test results.
>
> Fixes: 8fd58560b71e ("bpf: Verify static subprogs on their own")
> Signed-off-by: JT Wang <skyman-wftw@hotmail.com>

[Severity: Low]
Does this Fixes tag point to the right commit?

At 8fd58560b71e ("bpf: Verify static subprogs on their own"),
check_unwound_value() did not exist and check_callbacks() still rejected
bpf_throw() in callbacks.

check_unwound_value() was added in e935c59c3ff1 ("bpf: Let landing pads
pass on the value of unwind_exit"), and af5311c370d8 ("bpf: Make
bpf_throw() cancel the program through landing pads") enabled bpf_throw()
in callbacks through it.  Should the Fixes tag point to af5311c370d8?

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 187d9ce4b0c1f..14b77905b4f03 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -12222,6 +12222,12 @@ static bool func_is_on_its_own(struct bpf_verifi=
er_env *env, struct bpf_verifier
>  	/* what must not be done in that callback is refused by looking at the =
frames */
>  	if (in_rbtree_lock_required_cb(env))
>  		return false;
> +	/*
> +	 * Keep the frame of the async callback visible to check_unwound_value(=
). Recursive
> +	 * subprogs would run out of frames.
> +	 */
> +	if (sub->might_throw && !sub->recursive && state->frame[0]->in_async_ca=
llback_fn)
> +		return false;
>  	for (i =3D BPF_REG_1; i <=3D BPF_REG_5; i++) {
>  		if (!(live & BIT(i)))
>  			continue;

[Severity: Medium]
Can disabling func_is_on_its_own() here cause state explosion and -E2BIG
regressions on valid async-callback programs?

merge_callee_effects() propagates might_throw transitively up the call
graph, so every static caller above any bpf_throw() or bpf_assert() in an
async callback is now verified in the caller's full frame stack.

Because bpf_same_join_key() compares callsite, frameno, and subprogno
across all frames, calls from different callsites can no longer join.
flow_keep() also pins join-point states while
frame[0]->in_async_callback_fn is set, adding further memory overhead.

Propagating an async-callback context flag in call_func_on_its_own(),
like in_sleepable or in_rcu_callback_fn, would avoid this regression while
keeping single-frame verification intact.

[Severity: Low]
Does checking sub->might_throw && !sub->recursive still miss non-recursive
async-callback paths that reach check_unwound_value()?

do_check_insn() also calls check_unwound_value() on BPF_UNWIND_EXIT
whenever env->has_throw is true anywhere in the program, but visit_insn()
only sets sub->might_throw on bpf_throw() calls, so a static subprog using
BPF_UNWIND_EXIT still drops frame[0]->in_async_callback_fn and fails.

The same happens if an async callback passes a throwing PTR_TO_FUNC
callback to a static wrapper that invokes it via bpf_loop(), since
merge_callee_effects() adds no edge and arg_needs_caller() returns false.

In addition, mark_recursive_subprogs() can spuriously set sub->recursive
on a non-recursive subprog when callx is present, bypassing the guard.

Propagating an async-callback flag through call_func_on_its_own() (in
join_key so main and async callers stay distinct) would cover these cases
along with recursive and callx paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101055858.3684=
963-1-ewilde1311@gmail.com?part=3D1
