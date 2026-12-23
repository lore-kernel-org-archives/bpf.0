Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066841;
	b=whpXtbroOldTDqvTEfHqJupzp/fQKeVMZHeKc2qKKTVxb/Hs7G/kGcF+ncLq+/FDMIrf
	 rn41hvcrVJvYe9xqPNCyqqdCLoXq9kl/A9//zTyX9gQPkTEetAE8buCweP3v9FdEkElDB
	 xvNr+SWts1F2SKRMa63jioxGi0fxeGm6dSNCKV8+yg3kfyeEC278Irjuhb8hSh5GZb6Z9
	 R0NIp6RasSuHjS+t1nuHUsmGj/19VvxoqTc9mpYl9o0DGPa1D8Pr8hWvw+K+9BIxlMz/s
	 /a04069D08H/7jH/Q5Gkm4jj3ahcvR2WvygSIdPS8V+h+f+sxBh4xs2MCI8Wwognuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066841;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+3/InkMVNYlW5l3IiGzXtf+qsr7ILSM2txKvXtNaBnE=;
	b=KgOJyS0Dnqsp9IMiNOKd+7uq+DdIgOkuC3GpVTOyp96SLiY6vYrvRsei6vTYdpQgjAqe
	 J4kKrOqWQisQEiL2qUysG+NpSBeevitzzoaJypeuedWX32pUA4asRHUcRtH1JkerhII5w
	 Fl2eDHXAVbsrAnwFuLNlm8lPLqHSohdLV4P0dApyaVAM2DOyJ+AaSEU4yWTHGzOzG/E+Q
	 ljkfiQQUfi3CctwHIQsulBMsAWemEvaKzgnSsTWUjFzc3/IUvbrRsqh6lg31Fo+sRfTil
	 X3zfev9tSz4rWvDkGM0zOSLKBKg/67zWEuBgSMW+NVu+GplAFwCOPllYXc6b2fsW3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR7YZ3ob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C5606A31A;
	Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR7YZ3ob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F3291F000D9;
	Wed, 23 Dec 2026 23:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066841;
	bh=+3/InkMVNYlW5l3IiGzXtf+qsr7ILSM2txKvXtNaBnE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ZR7YZ3obcGJJyNRsAL+yogfklkBbIaC5CJFnkdYqu4jewMbih7NDIe7XVHbp9a28G
	 22dHXyOpV9u52Tu4ypiSfyGSPgR9ARH9rzPwYOBQLexhMWljULuRhhgVTrGZKuCigk
	 VvIY9AS/nh9AyQgkgbD2/wrTmmeRoWFhYMKPKr5wqnlO57eeYL5SUAIF7DNwi1xjDq
	 YDUTIcNNh/8u/JrS99V4Yi9JRLoeIrPRNDJeHHPy9k2wZdM9pM8/ckPxyT5KV5QpTa
	 KQHgAf3XGSZsDNJeRPmFpYhPdVcupJ67JC6OmdO6U35eXUV1W6VneWgVxjlLCtkZ3v
	 aOrZk1w2KD0nw==
Content-Type: multipart/mixed; boundary="===============4643288916857509828=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f19ea32217f36ff4d4f4d9f28368a94528bca03855684daefcc5b9832a5e2c2b@mail.kernel.org>
In-Reply-To: <20261223221635.551202-2-vineet.gupta@linux.dev>
References: <20261223221635.551202-2-vineet.gupta@linux.dev>
Subject: Re: [PATCH bpf v2 1/2] selftests/bpf: Stop the arena_htab inserts when the arena is full
From: bot+bpf-ci@kernel.org
To: vineet.gupta@linux.dev,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,emil@etsalapatis.com,puranjay@kernel.org,shuah@kernel.org,linux-kselftest@vger.kernel.org,vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 23:00:39 +0000 (UTC)

--===============4643288916857509828==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Stop the arena_htab inserts when the arena is full

TL;DR: Commit message only: it blames 16a4ef70ff73 for the plain_c_arena_htab
failure, but that test has no program-written may_goto, so 782f1b24ba78 may be
the cause and may need its own Fixes: tag.

>     selftests/bpf: Stop the arena_htab inserts when the arena is full
>
>     arena_htab fails intermittently in BPF CI:
>       test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)
>     plain_c_arena_htab has the same loop and fails the same way.
>     Since commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its
>     own may_goto is up"), the kernel cancels a program when its may_goto
>     runs out of time. may_goto reads the clock once every 65,535
>     executions. The first read records the start time, and a later read
>     cancels the program after about 256ms. A cancelled syscall program
>     returns -ECANCELED, the 4294967171 above.
>     [ ... ]
>     Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
>     Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>

The changelog says plain_c_arena_htab "has the same loop and fails the same
way" because of 16a4ef70ff73, and carries only that Fixes: tag.  But
16a4ef70ff73 changes the handling of a may_goto written by the program
itself (can_loop, cond_break), and plain_c_arena_htab.c has none of those.

Its only may_goto is the one the verifier adds to the list_for_each_entry()
walk in lookup_elem_raw(), which is called from the global htab_update_elem().
The 16a4ef70ff73 changelog says "A may_goto of the verifier jumps to a
landing pad, and the kernel cancels the program.  Do the same for a may_goto
of the program."

Cancellation from a global subprog came from 782f1b24ba78 ("bpf: Let the
kernel cancel a program in a global subprog"), which is 33 commits earlier.
Both commits are in the same unreleased series, so backports are not
affected.

Should the changelog describe this for plain_c_arena_htab, and should the
commit also carry:

  Fixes: 782f1b24ba78 ("bpf: Let the kernel cancel a program in a global subprog")


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51452883580
--===============4643288916857509828==--
