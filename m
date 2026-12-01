Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103683;
	b=soRHiZsyIFE4e2NgZDP0GexL+9dCx8CC6xf3bFEVg0p1quKPJgrZyA9kZeka/P6B0Hvr
	 APGE5AIRJt6gE7bcf3VDKziEgU8sYBQxztsvWQIRXEHeRk3/8J8lCSRTzEyZDOUCt1dvB
	 3zLMNlOkLHacestUijv+Tfk+GzFIuWEFBcbLkUtb92pVJ018kZWtx+/wKro/wBAlSQD7g
	 sGN5yo6d8efg1hAGtV5nFyG5EQHbSOOn2NtwyRzaFLkRjcaW1qRvbST2W4AKgo/lQykqC
	 dnQRq7+jbtgplpiHJYLYtCbJSfFPv/Zza3/iap9qqVtpHuM5Dr2nIx3SErdn8AYb0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103683;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ZF6Wxh02QopmoB5FdihQrqDW5WFtzq+CQLxYeOTqjLc=;
	b=MacSL2TOQz+8rDVvlxkMA+/S6Nj4+ZIAK96jZsh4CcsBROZvKmpBTtVo6wszBxIoLRLT
	 XAjwkyPF4hNW9ZnlKUtX6yz2wfnhTt+8NuH2qUNVSOSc1VVBKWPwap43zDSWIYhX/i9Rp
	 agFuy0eSchhSgmPQCr1iTbcirUNjdN1FwZ5K310WPgsH8+dIv3Wv3NxpZ3HfNSjsRVBy1
	 mjoEO3wqYQIQNW7vWMqoME6QJHGBPFUXKaQ8DwU/aWhxS+vnN/0zd+bfZ0bQLCBlELgmq
	 d1mU2XngKLKJYR4/KqXy30EenJES+FenKJhOVe5D9BTH2IL4XThVF3cvUNuBrvUkUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLdbop3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18B7606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLdbop3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE461F000C1;
	Tue,  1 Dec 2026 05:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103683;
	bh=ZF6Wxh02QopmoB5FdihQrqDW5WFtzq+CQLxYeOTqjLc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dLdbop3elP4t91ibn2Qyfg/7JpBrUAoWDjlr+WnSiEN9iFApFJeT4WwKOGuQB5MzA
	 zcliRp6Um2Gkz/sQQteejzQSta4XK086e/Msn7ViBXNeAfB3aBvfrT3RUyV4j5V0hW
	 trW/IkHDa4yr3Q17VI1dGqT9r88DIyRNC88/iiW6grogqiG2x2ydpGvez0CvCzwjvs
	 kd3M078zi4zPty1v0V7w3H/Dqx5GN8KWe0F0uxD/A85z24IQ1Uvm2AgCRTx5mlOL5z
	 p2qft5PBI4QCWLTVZaXynqThMlRRQ6VAejGiOC0GyKkZJf666BZqqoHJNyyJBXnmol
	 jFlZplmleGoAQ==
Content-Type: multipart/mixed; boundary="===============3848846262081676619=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d63c3a33f3d4862e7688d9e3ddec5ab82a90cd8121a37b1cbcf0555f6184cce8@mail.kernel.org>
In-Reply-To: <d30b79d55c51927d30291f56c53736277aa5a017.1796099738.git.memxor@gmail.com>
References: <d30b79d55c51927d30291f56c53736277aa5a017.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 62/73] bpf: Verify a cleanup pad for a frame that is cancelled
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:21 +0000 (UTC)

--===============3848846262081676619==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Verify a cleanup pad for a frame that is cancelled

TL;DR: Commit message only: the claim that no program is verified differently
looks wrong, since bpf_pads_settle() changes (deferred rejection, new cost
charge) may alter pass count, cost or verdict for all programs.

>     Currently a state that returns from a call cancelled is cancelled in
>     turn at that call, through the generated pad, whatever landing pad the
>     program has there. Before a cancellation can run a cleanup pad, the
>     verifier has to check the pad for the cancelled frame: with 0 in R0, and
>     with what the frame holds when its callee is cancelled.
>     Add that to the main pass. Nothing calls bpf_find_cleanup_pads() yet, so
>     no program is verified differently.
>     [ ... ]
>     It now looks at all sites before it raises the first error, so that the
>     next pass can react to every one.
>     [ ... ]
>     Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

The message says "Nothing calls bpf_find_cleanup_pads() yet, so no program
is verified differently."  Is that accurate?

The bpf_pads_settle() part of the patch does not depend on
bpf_find_cleanup_pads().  check_pass() calls it after every error-free
pass, for every program, including programs without any unwind_goto:

    ret = mark_used_sites(env, initial) ?: bpf_pads_settle(env);

Two changes in it affect existing programs.

First, the rejection is deferred until all plans have been seen:

    /* the first one is the one that the log names */
    if (!reject)
            at = i;
    reject = reject ?: plan;
    ...
    if (reject) {
            bpf_pad_log(env, at, reject);
            return -EINVAL;
    }

Before the patch, the first plan_rejects() plan returned -EINVAL at once,
so later used plans were never settled and their conflict (for example
NOT_ALWAYS_HELD, SECTIONS_DIFFER or NO_ROOM) stayed 0.  Now every used plan
is settled, so bpf_find_unproven_after_pass() (through bpf_pads_conflict())
and bpf_pads_note_causes() see more conflicts, and the next pass keeps
apart a different set of calls.

bpf_pad_skip_faults() also now runs for stuck sites that come after a
rejecting plan.  If it marks a new subprog stuck, env->faults_late is set,
and do_check_all() takes the branch:

    if (ret && env->faults_late && !env->over_limit)

and repeats the pass, where before the program went on to partitioning or
rejection.  So the number of passes, the budget used and possibly the
verdict can change for programs that have no cleanup pads.

Second, a new cost charge runs on every settle:

    err = bpf_add_cost_and_check(env, env->prog->len + BPF_PAD_MAX_ENTS * plans, BPF_COST_XREG);

This adds 16 * (len + 8 * plans) to every successful pass of every program,
so the limits are reached sooner.

The paragraph of the message that says "It now looks at all sites before it
raises the first error" does describe the first change, so that one appears
intended.  But the unconditional claim that no program is verified
differently is wrong as written, and someone bisecting a change in verifier
behavior (pass count, cost, or a verdict near the limit) to this commit
would be misled.

Could the claim be qualified, or could the bpf_pads_settle() change
(deferred rejection plus the cost charge) be split into its own patch?
Both are still present at the end of the series.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============3848846262081676619==--
