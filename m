Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103690;
	b=cOOBHw+5LHs6F3yJ4tosQezm+b4Vfvx7er4uagdem8JxGwFHog9q1OYWoaxhuzYRxGCV
	 No7jX38bFfT3zN8yPoVG/WmBiQ8ajlKmKJwHHiY6PAgFj+OWidNovNqS3BMHJsSblWLrG
	 jV0Z6j09T7dGIdNUjQpSC8H4pUQ/eECvPDDmkuGMCzP7VUrAcTrVbAywGrzjveK0nmbNU
	 NXyR8SzPBgF/xsqjHnAx6zYHx68QY+1CFPiKtcvg9nOQR48uq3ec1Phaioierom/zdNQE
	 aVI2NBtVCZWGXUtzsXs2acNVxXG3cR7CTqXx9tJufGhbws18v/yAq80jzLRj06kx/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103690;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=8VBOemXJPX1RLwQdKfiCs2cZvH6i5I5HuRhEpFiE5ME=;
	b=qI/T8v6M6orUxvVBmEZDtg2zDGQJbq0hiS155Bl+IvDRhtN09fMj/TcobNPYPptIGzla
	 RSCAueJGwHZW7A8unErP+IjhkxCXIaS+0f/eBkpQ0mSfiNNL+sWYUBpoc4pOhu20gsy5p
	 nET5n+9wuSnmzRKlLjJpm3NilYlIV6xuwpFJm2eiWezChaKloKqoLYFLgc19MFl/vVdN4
	 p4/lOQLkgPWVSbmpjGZQuGIAAvv6yadSt+rUAul/me7gMr0RfBNm4sc6aKR7EEEGrcw3Y
	 z1IhncG1da8/OAqITV5O0fK4KWFMQoiLduk3zzEUH7nNKrEiEJrwB/uJrG1VmE9I6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foqnw76l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F45606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foqnw76l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C501F00893;
	Tue,  1 Dec 2026 05:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103689;
	bh=8VBOemXJPX1RLwQdKfiCs2cZvH6i5I5HuRhEpFiE5ME=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=foqnw76lcoYFG1IM/koUAJ2oMRiXAklPHiBZ7eeoOCPhrbC6cZTgoUnDcgr3dtHOJ
	 GrMltnlOwK+XMmZBJmhhVVPotGPfhRsTQbEFLopg2JKtJn2SQlAZp0IGqXpjCcSj61
	 BqqCnJjmmLy45lgZsQmAyMrN2K2BjuXCuPmdQRcwOfT3mjo6PfT0c4XaeCOux1SVox
	 0FeUMUJA/C3UIwW1i5Rto8lITIYd4bYIjKJCmtMKttha5KbmggScMg9UkYGxvgm2Z+
	 O2YvKKcNEGwMa9TmtlIro6C9AyqgHt42yVkIPLeuOfj7DUYNoDN8O5D78Iol7hwCYn
	 eVNr/ePfZb6xg==
Content-Type: multipart/mixed; boundary="===============3335678185429316728=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <58abdd363368a540b12260050911693015034b568da20430de48b4a1b2b42ad5@mail.kernel.org>
In-Reply-To: <7f9d2815cc3feaddff9dc26e1e877edc8331dab3.1796099738.git.memxor@gmail.com>
References: <7f9d2815cc3feaddff9dc26e1e877edc8331dab3.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 64/73] bpf: Find the code that a cleanup pad can reach
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:28 +0000 (UTC)

--===============3335678185429316728==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Find the code that a cleanup pad can reach

TL;DR: The comment and commit message say a function with no exit is "mixed",
but the code only sets that when an insn is both pad and normal code. The
wording looks inaccurate and may mislead readers of later commits.

> A function is mixed if one of its insns is pad code and on the normal
> path as well: the normal path falls into a cleanup pad or jumps to it, a
> cleanup pad jumps back before its call, or the function has no exit. In
> any other function a frame gets from the normal path into pad code in
> two ways only: by the jump of an unwind_goto, and through an entry.

[ ... ]

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> + * A function is MIXED ('cleanup_pads_mixed') if one of its insns is pad code and on the normal path
> + * as well: the normal path falls or jumps into a cleanup pad, a cleanup pad jumps back before its
> + * call, or the function has no exit. In any other function a frame gets from the normal path into
> + * pad code in two ways only: by the jump of an unwind_goto, and through an entry.

[ ... ]

> +	for (s = 0; s < env->subprog_cnt; s++) {
> +		sub = &env->subprog_info[s];
> +		for (i = sub->start; sub->has_cleanup_pads && i < sub[1].start; i++) {
> +			aux[i].cleanup_pad_code = test_bit(i, pad);
> +			if (sub->cleanup_pads_mixed || !test_bit(i, pad) || !test_bit(i, normal))
> +				continue;
> +			sub->cleanup_pads_mixed = true;

Is "or the function has no exit" accurate, both in this comment and in the
commit message?  cleanup_pads_mixed is only set when one insn has both the
pad and the normal bit set, and there is no separate no-exit case.

If "no exit" means exit_idx == U32_MAX, as in frame_cannot_unwind(), such a
function has no unwind_exit, so bpf_find_cleanup_pads() finds no cleanup pad
in it.  has_cleanup_pads stays false and find_pad_code() never looks at the
function.

If it means no plain exit, the function is still not necessarily mixed:

    call g
    unwind_goto +2
    r0 = 0
    unwind_exit
    call dtor
    unwind_exit

The normal path is {0,1,2,3} and the pad code is {4,5}.  They share no insn,
so the function is not mixed although it has no exit.

A function without a plain exit only becomes mixed indirectly: its landing
pads that continue the function are classified as cleanup pads, and the code
they run then overlaps the normal path.

The next commit, 696e1c8c75a1 ("bpf: Emit the stub, the entry and the
remainder of a cleanup pad"), uses cleanup_pads_mixed to decide whether a
function clears the "cancelled" word at its first insn and gets no stubs.
A reader who trusts this sentence would expect any function without an exit
to take that path.

The comment also contains a second paragraph that repeats the claim as "any
pad of a function that has no exit".  b27a88cc13c8 ("bpf: End the path at a
call of a global subprog that never returns") removes that second copy, but
the first paragraph keeps the sentence up to c916df4614a0, the end of the
series.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============3335678185429316728==--
