Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843227;
	b=ZYU9Cb/aW00HQopCrOoz4VdL14KCvChLBUpqfRx8C8qZHpZjcM4N4eeFuAWlwSrt8nz/
	 eMstt6BDQb7frUtVOS9SKZbhB15bTtBVlIfjaD0YPqNzCgZHEqGG+Sv68saucT6Hal06L
	 16SZQKjg3eAKvrnFryR9i94b+IgKXBD8cZZKbMzgmwDAZf9KCgIKZNAS1I0PIC4ZZj+jG
	 WVqWKNB0R5WpmYLQk+IVhGV1aA+TbqXl6CkAWVpsZfkvqKPiKVMRJYj46h9GVkiAgrlra
	 JSy4Bdglrt//dOlrGdZJZU4WrNkUMCFkeklrY6f/I7l0910MZFQRkBVfm6YifD0Ds5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843227;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Uh6CXz4B9NgPQ9YhXOzc4HJUy6VaU+Ex5iIpwEZRdg4=;
	b=IjdF3g6ETSmt6nreRIBuJc6iJTJusS2ckajDcvUl1scp/gj6XCyWag6eZY1HvAKs3XYL
	 5+hEwRTzmVfiH2Q5DfKjM8jMxenOoLg5Ivoip3sVYsbJWw3Js3ytXFds8DZY8dmPT+BVR
	 I57ZOyItG0dFfLVKL6U3VeTH8xmLYH98IPU6UwdaXZMqbjD1KoM+8FSlPClo/oJyNTnMH
	 tvvEEtXHkHZxspJ4HfehOkSRD2PvkMOD8woXDcyGIbZQ/fxeKLiZl8TdJJ1naxvi/ZDhQ
	 fwuWFrhpp9ec4ALWwzdwuETyMOWscmB9uZVpeZysaRqjBjYGp05RcKc+d9UsmfBiXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kn0eFv1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A311606A327
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 19:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kn0eFv1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B2B11F00A06;
	Wed,  9 Dec 2026 19:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843226;
	bh=Uh6CXz4B9NgPQ9YhXOzc4HJUy6VaU+Ex5iIpwEZRdg4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Kn0eFv1G4Gx2quAkMzEjAgAhc/kmtwZTGvGoylOGYHG2UV/r8CX5GzULiwQ1FbMhe
	 BM2g3RYWPInXorxpOODRWuYwQ81Chnn7JwGYWtt8fpbkTGoImZQWZZkcwVQhBm7H8u
	 ytv3HFXi20oUaESUQdmdv5j2adep4MNVfFCR6sEivjgu5DeE1FY2wr8vDVjih0jh7Y
	 a0wLVBQGDrsXQ6nDL88DOc6CuD5MUYUK/644tkbWmpUpGB15qLti3wKgggIe7frO8e
	 OtSs2AAD9pbEYA5OqD/nZYqk3JSWWX4yiQHfsjtSf5nnWLK/0tUY4igKWHGYfvkwEn
	 OMWIecCZFyogQ==
Content-Type: multipart/mixed; boundary="===============3112295848626250353=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <45db8aea6a5cb47e13a4c0403425de43c68b1c3b700d722ee6412e1405357a38@mail.kernel.org>
In-Reply-To: <20261209182601.2492487-2-deparker@redhat.com>
References: <20261209182601.2492487-2-deparker@redhat.com>
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user floating-point registers
From: bot+bpf-ci@kernel.org
To: deparker@redhat.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,jolsa@kernel.org,oleg@redhat.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 19:07:06 +0000 (UTC)

--===============3112295848626250353==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add kfunc to read user floating-point registers

TL;DR: On arm64, bpf_get_user_fpregs() may call the FP regset getter on
current with IRQs enabled, without holding the FPSIMD context. This could race
with softirq NEON use, likely a benign data race.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

> +/* Read part of current's NT_PRFPREG regset, as PTRACE_GETREGSET would. */
> +static int read_user_fpregs(void *dst, u32 size, u32 offset)
> +{

[ ... ]

> +	if (end < offset || end > sizeof(fp) || end > regset->n * regset->size)
> +		return -EINVAL;
> +
> +	ret = regset_get(current, regset, end, &fp);

On arm64, the NT_PRFPREG getter called here may write current's saved FP
state without holding the FPSIMD context.  Is that safe with IRQs enabled?

The call chain is:

bpf_get_user_fpregs()
  read_user_fpregs()
    regset_get(current, ...)
      fpr_get()

and fpr_get() does:

    if (target == current)
        fpsimd_preserve_current_state();
    return __fpr_get(target, regset, to);

fpsimd_preserve_current_state() releases the context before returning, and
leaves TIF_FOREIGN_FPSTATE clear.  __fpr_get() then calls
fpsimd_sync_from_effective_state(), which for FP_STATE_SVE ends up in
sve_to_fpsimd(current).  That writes current->thread.uw.fpsimd_state.vregs[]
with no context held, while the comment on sve_to_fpsimd() says the caller
must own the CPU FPSIMD context when the task is current.

bpf_get_user_fpregs() returns -EAGAIN for irqs_disabled(), so this getter
always runs with IRQs on.  A softirq kernel_neon_begin() can then run
fpsimd_save_user_state() concurrently.  The arm64 rules treat "with IRQs
disabled" as the safe case, which is exactly the case this kfunc rejects.

The likely effect is a benign data race, since both writers store the same
user register values, and the core dump path already reaches the same
getter on current.  Should the kfunc satisfy the getter's precondition on
arm64, for example by not rejecting IRQs-off there, or by flushing the
state first?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48376393030
--===============3112295848626250353==--
