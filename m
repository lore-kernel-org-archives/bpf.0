Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551993;
	b=WstpiSl1Y8afs3xA/mEH0Ma21RVvHwKb7vhhw0TIEbfLJtU52Gsad13gX6jvtYZ1E3ZS
	 jtzKbmB+yybVAd1h8AWyZ7M/irph/6vnpK9fAHI7PIm6dlSGIF/bDRplzkrpQ5nutCkpS
	 a8dUSj0D7GF7z7V62UJprnxeCzFYWJSKgOAmVgdkboNa/9Sma4C4m0Ba43GKmaYnkv9Rl
	 9bDwv6TSL1aVBvwTn33d+xyLSXayl17i2NCjH21lByDslMf7n3fxNUMt5Cl3kOAlfHSfe
	 aT86CYiWHJ8k1HYj/513fuGAi3WMP7I0xWhw65NQVBifSGcPRImG0BanRn7sBjsW4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551993;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fhzbW2w3jKEGPwQxGimqJM/MTVOMpr+rX6DNtCOiMpU=;
	b=dNppy6YtDaHdpEemAPqL+yc0bcWH1g4EW5sTIMY7zndoeT62WzgkoaEJQcxe3blN5nWc
	 2m1Z4BnC5X0cjwMuIx+z+nhnYXFwBGifVV8QRbrc3I4hxJ26lbu5RVnZWmZBi3svlJUVo
	 tcoOMinCyj7+QkyKPHy3r669ucg9xTQrG/0cpuzdQJSfhSCkBZ4htkh28gEyUazVxaqfW
	 +GtjxADQ3Pmjg0GJADtlzpCeL6kSpfJ3Lt61FnuQCM0/37qGkimL06/zGEP5dgen6vBVB
	 wagWN2RZhIDzSHJXhu7M7IQxIXRb/EKmRwaj2952BaVRLN1YmlHf93w0MKmEqUXCWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYix4zF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6DC606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYix4zF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EB61F000D9;
	Thu, 17 Dec 2026 23:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551993;
	bh=fhzbW2w3jKEGPwQxGimqJM/MTVOMpr+rX6DNtCOiMpU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kYix4zF4wGx1o+7fYqyFvIWfTvEk7UIpUlfcJ/AFizzCZjRL1bvkbEyE6FdFSdKtd
	 6Sm3hkRy83d75t/CGoosLWx3sxGcO17TRjgVlQYMoEh3w+t6NfIDY4K/HL7VWLBW0A
	 9UGAMa/WMFjT5pe4t2DfrgBT1SVpg7b2Q+WMqwJu04KY2rd7e8qznqySGxah7dpDN3
	 Br6zFqkN65rRTx05ksYh4m4D0ci9HRAlZr9fyJgqNAJ4s3i0V+jkRQVmmNbBTGkC/y
	 nEgyJDzn2Dcd8YBEs6cZsqdupiGZJ+GdfXSH2fRLuTn0XTE0cbPlhpnSZ4kf7L/d56
	 q//a9Nfz0i2Mw==
Content-Type: multipart/mixed; boundary="===============6899154215153646907=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <576948f19e1f9ca64bfb3bc8e3b263aa0bbf72834712bca9436b4099f848719b@mail.kernel.org>
In-Reply-To: <20261217231316.3596227-1-langston@galois.com>
References: <20261217231316.3596227-1-langston@galois.com>
Subject: Re: [PATCH bpf-next v6] bpf: Size the tail call frame when selecting the runtime
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,maciej.fijalkowski@intel.com,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 23:59:51 +0000 (UTC)

--===============6899154215153646907==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Size the tail call frame when selecting the runtime

TL;DR: The parisc JIT may ignore the enlarged tail-call frame size, so a
tail-called program using may_goto or inlined bpf_loop() could write past its
512-byte stack. This isn't new in this patch, but the overflow it fixes may
remain on parisc.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -3185,6 +3187,14 @@ static struct bpf_prog *bpf_prog_jit_compile(struct bpf_verifier_env *env, struc
>  #ifdef CONFIG_BPF_JIT
>  	struct bpf_prog *orig_prog;
>
> +	/*
> +	 * A JIT without subprog tail calls can run the target in the frame of
> +	 * the caller. On top of MAX_BPF_STACK the target needs 8 bytes for
> +	 * may_goto and 24 bytes for inlined bpf_loop().
> +	 */
> +	if (prog->aux->tail_call_reachable && !bpf_jit_supports_subprog_tailcalls())
> +		prog->aux->stack_depth = MAX_BPF_STACK + 32;
> +

The parisc JIT does not support subprog tail calls, but this does not seem
to cover it.  Its prologue ignores aux->stack_depth when the program has a
tail call.  In bpf_jit_build_prologue() in arch/parisc/net/bpf_jit_comp64.c
and bpf_jit_comp32.c:

    if (REG_ALL_SEEN(ctx))
        bpf_stack_adjust = MAX_BPF_STACK;
    else
        bpf_stack_adjust = ctx->prog->aux->stack_depth;

emit_bpf_tail_call() sets REG_SET_SEEN_ALL, so a tail caller always gets a
512 byte BPF frame, and the MAX_BPF_STACK + 32 assigned here has no effect.

A tail-called target skips the frame setup and runs in the caller's frame.
The 512 byte recheck in bpf_do_misc_fixups() only applies when
!prog->jit_requested, so a JITed target at depth 512 that uses may_goto has
520 bytes of stack and writes 8 bytes past the 512 byte frame.  With an
inlined bpf_loop() it can reach 544 bytes.

This is not new with this patch, parisc behaves the same before and after.
But the commit message's list of affected JITs leaves out parisc, and the
Fixes: 011832b97b31 overflow remains there.  Could the parisc prologue use
aux->stack_depth, or could the commit message mention parisc?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50183667487
--===============6899154215153646907==--
