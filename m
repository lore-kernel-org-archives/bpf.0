Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290885;
	b=g5xMb70bWHNDNTsV/BKn3vmmlB+fKZALrz82iM5dpYtwYy9ah8S3++I7cq06P+ZRDGGj
	 q2R2uZMpcUTAF75S6ceX0vjSdR+5JVCdJVgtJXb4wnrYB6CqBjLhCXmnACbYCelj5zVKk
	 2w5Evsk+1TMa4g78BmzvxhpxNelVGhprocBEPpdLQ3NcKpXVKIboMU3rWhKhatOuxjo5O
	 mh/mnQF1MZF5VxEOPhF0xnD7AM2spqy2PaNg+HImkAVZDKS5WdgMzPasSqs5XKsd07N6T
	 GWpNmmwmPIWYaH+88SEXd80aWzS8RG9CUnGnw7Hbnwwf4dy8racL53XjpP5mVx0v0Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290885;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=xYh8YgB76ouhzafuDFL9RwaHkap+zF4Vz2NxD+mDcn8=;
	b=hv2/+q20R1Hu1q5NYG4xJCg5EXuKF3aEQMchHRu7dcMgJ3UFZ2tDdWyNhohYLF6vYZVv
	 oq1Gw7yugOa9AyJn7N0Z3vqNeMOv+SMLXpB4VywsDZi4Sw/NZb66/vtSRLLHyccD5PV12
	 5eGasbcAkdHXVIe7tigWVj/cq3wgVWEu0gcoF4TwDqof5KipvWi/2dSl6hxJce7ROdody
	 +irz3t4s6T8k9jRG5OP2UqzlOadUOiA0D+nq7aFbOuYiXb0gTueetxxRJymXZtRqFdcT+
	 N9LM7hsFJ0U90z2swXjQr7Mg5xhkF6euoi9rw4o0HIjjHgHjOeKUDvj/04EV7DxKbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJrAcNaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1052B606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJrAcNaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B12F1F00936;
	Mon, 14 Dec 2026 23:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290884;
	bh=xYh8YgB76ouhzafuDFL9RwaHkap+zF4Vz2NxD+mDcn8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=MJrAcNaI4iJTWb1eTy6VIf5mO7KnHUrfNumbbG1HaiA7fyr3o8YX6VKqWstLY/IBH
	 dfDGUsbnSbd4BtmOhmJf4DNp8Ru6wylfENiC0HKRwnO7IksaJsJsRcDmY9c/Tg6u6h
	 9HVDvjtUHMw2uuu8ZI2TpN1dxeqLG+PiBsFV7xncdOlJyGme5IZ1Unw0Dz87KT0Q88
	 EpEP/OSnQnxFOxRPTpE4LxHtYPq2ikWOJ4iF/fR577CPzFCy9AEgtWThAjFAeMkJf9
	 EnhViQNtoH3aX6yd5WnQpffoJmOyOBtPkTRPHMekIpDImlCQQv8yDXwOXLuL9DAQo+
	 dibj0h/mcAJkA==
Content-Type: multipart/mixed; boundary="===============4813212159011456193=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <8281f6a4cee76f812cd2703934d9af006dede14afdb62166996f1db33973c613@mail.kernel.org>
In-Reply-To: <20261214224538.483666-2-langston@galois.com>
References: <20261214224538.483666-2-langston@galois.com>
Subject: Re: [PATCH bpf-next v5 1/3] bpf: Preserve stack depth reserved for tail callers
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 14 Dec 2026 23:28:02 +0000 (UTC)

--===============4813212159011456193==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Preserve stack depth reserved for tail callers

TL;DR: Commit message only: the Fixes: tag may point to the wrong commit
(may_goto); the stack_depth overwrite appears to come from 1ade23711971
(bpf_loop inlining). The fix itself isn't questioned.

> bpf: Preserve stack depth reserved for tail callers
>
> A tail call reuses the caller's stack space. The verifier initially
> reserves MAX_BPF_STACK for a tail caller, but this value is later
> overwritten. In the interpreter, and in JITs that don't support tail
> calls from subprogs, such as x86_32 and arm32, a tail callee can then
> perform OOB writes to the kernel stack. With the interpreter:
>   BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x9f52/0xb4a0
>   Write of size 8 at addr ffa0000000c8f638 by task test_progs/118
>   Call Trace:
>    ___bpf_prog_run+0x9f52/0xb4a0
>    __bpf_prog_run32+0xc3/0x100
>    bpf_test_run+0x428/0xaa0
>    bpf_prog_test_run_skb+0x11e4/0x2e40
> This affects kernels built with the interpreter, i.e. with
> CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0 or on
> architectures without a JIT, and kernels using a JIT that doesn't
> support tail calls from subprogs, such as x86_32 and arm32. x86_64 and
> arm64 always use a JIT that supports them. Loading the programs
> generally requires privileges, but once attached, e.g. as a socket
> filter, they may run on packets received from the network.
> Keep the larger depth when finalizing the main program's stack depth.
> The bug was found by Claude Opus 5.5, which also helped write and test
> this fix.
> Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
> Signed-off-by: Langston Barrett <langston.barrett@gmail.com>

The Fixes: tag names 011832b97b31 ("bpf: Introduce may_goto instruction"),
but before that commit do_misc_fixups() already ended with:

  env->prog->aux->stack_depth = env->subprog_info[0].stack_depth;

That assignment was added by 1ade23711971 and is what overwrites the
MAX_BPF_STACK value set earlier in the function for bpf_tail_call.  The
may_goto commit only moved this line into its rewritten loop.

Should the tag be:

  Fixes: 1ade23711971 ("bpf: Inline calls to bpf_loop when callback is known")


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49415172610
--===============4813212159011456193==--
