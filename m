Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103721;
	b=j0JlTL/Zh+zQq5bvdQvs/Wt1xtCKd6jhabXzVxeofwRbziGGmAfi/uXwmHY8QCkGqA/M
	 SEPvwhKIILBwpjucV7/JyWCYogU01nYp4OacGMa+W/U9HScSKmOhPUMwBtFkiyn7iRnmY
	 nIpz3DLAM99XCgGaqEzSyQtsppwCVOflfmyhPxMzWuQ9pB4IRe5g4gni05Y09+3ubREvu
	 Yu2g098Vmlr9ZtGDDS3ImXu6NDTzx0xOYfn/dy3quick2pUZI5tXeSo4xH6TWCiXYh9GM
	 QvbHY1mnBCjO/mJAOnbMCFq6sF/6mzSyfObvKZ1IgvJnnjl5dMeUM0GjcQDX13eJQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103721;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=BDdNndbMgctYDt2WUCtTC08MP2yMnuq9LTPqkFdkV/0=;
	b=dD0/c7xL20DDWthqHGKHBHrxU9EVLOpDPO/CN6gvxQ1fa4hdg+f4ydsDmytlIkrhS5uk
	 YBg9Gr9D35mhfE9b64Zq6JJqybzbPNNppjQOi9cFYBL99y+i5Rs0czoLTh+E/8eMiwLzw
	 Tc9S9DJEBYDgdugkV+LdeAhqfUNRb7JA/t2ZnJVWSGuLG/segSWkT2cp3rrRXeu64d36J
	 BNECwKJnhJJPZrwRWLj2wPG8QCDVvexNL43rjcX9770YPYJ4pbEfSVyEPBGYB5gbpzvIk
	 O7+AhD+hTgDpe1VYnn1TPIe3y5VTAhY+LlSzKUjUnOXTLHaGcwdHAEkgB5PjC2Powqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4GsZAH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46425606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4GsZAH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695731F00893;
	Tue,  1 Dec 2026 05:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103720;
	bh=BDdNndbMgctYDt2WUCtTC08MP2yMnuq9LTPqkFdkV/0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=V4GsZAH7SIx07b1oobmo6QrVB36ssnE5KURuO0jM0mgSpkbMP03PIBP43sjTYszqI
	 Aho87PissEDeFrji0x5Q1dT2qKwKHp3gpvMGlQcTbIPMtN2hQd28ywGl24CmCfCHQB
	 ZAKEAZeQ9FV6mHwc+nB5aPRxzShNJkT3mgTwvwfXN2kCGDy9tafdMNGfxWoDbhQoiJ
	 qGVHgizkOg7aIAH5wtzBS7DSuax5e4NqgoI4kLmI7JzkR+dpiT0VsCEW9EoDtWdxYJ
	 Biy8ACrYTUhJov0tm/NPxbRE4uc34uSnMRqWImlx6GD51tlTWqWi1f3xu2I66z+i3t
	 0I7Z5sXHB01jQ==
Content-Type: multipart/mixed; boundary="===============2495014393463012103=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d50730d2956ef72b8f18f1031a57a7dbb47ec05b4fcb05e57030352e40904552@mail.kernel.org>
In-Reply-To: <9f9cdb72e790f401e478cde3ef95cbe42d953427.1796099738.git.memxor@gmail.com>
References: <9f9cdb72e790f401e478cde3ef95cbe42d953427.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 42/73] bpf: Make bpf_throw() cancel the program through landing pads
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:59 +0000 (UTC)

--===============2495014393463012103==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Make bpf_throw() cancel the program through landing pads

TL;DR: Documentation-only nits in verifier.rst: the intro says the kernel
chooses the return value, which contradicts bpf_throw(); and the doc may
misstate that bpf_throw() is rejected only in uncancellable functions,
omitting the JIT unwinding requirement.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> @@ -908,20 +908,20 @@ A recursion in frames is not joined. It has to end in ``MAX_CALL_FRAMES``.
> [ ... ]
>  The kernel *cancels* a program when it has to end the program before the
> -program returns by itself: a ``may_goto`` of the verifier is taken, or the
> -stack check of a recursive function fails. Each frame of the program then
> -releases what it holds, and the program returns a value that the kernel
> -chooses.
> +program returns by itself: a ``may_goto`` of the verifier is taken, the stack
> +check of a recursive function fails, an access to arena faults, or the program
> +calls ``bpf_throw()``. Each frame of the program then releases what it holds,
> +and the program returns a value that the kernel chooses.

This isn't a bug, but the introduction still says the program returns a value
that the kernel chooses.  For bpf_throw() the value is the argument of
bpf_throw(), or whatever the exception callback returns, as the paragraph
about the pad of the main function says further down.  Should the sentence be
reworded so the two do not disagree?

[ ... ]

> @@ -956,7 +958,10 @@ A function *cannot be cancelled* if it has neither ``exit`` nor a call of
>  function that the program calls cannot be cancelled either if the JIT lacks
>  ``unwind_exit``, which only the JITs of x86-64 and arm64 have, or if its caller
>  is a helper that cannot pass a cancellation on. In such a function a loop that
> -needs a ``may_goto`` of the verifier and a recursion reject the program.
> +needs a ``may_goto`` of the verifier, a recursion and ``bpf_throw()`` reject
> +the program. An access to arena that faults is skipped there, in every function
> +on a JIT without ``unwind_exit``, and where the verifier cannot generate a
> +landing pad for it.

Is it accurate to say that bpf_throw() is rejected only in a function that
cannot be cancelled?  The main function can still be cancelled on a JIT
without unwind_exit, but check_unwind_insns() rejects any program that
contains bpf_throw() when the JIT does not support unwinding:

kernel/bpf/failing_path.c:check_unwind_insns() {
    ...
	if (bpf_is_throw_kfunc(insn)) {
		env->has_throw = true;
		seen = true;
	}
    ...
	if (!bpf_jit_supports_unwind() || bpf_prog_is_offloaded(env->prog->aux)) {
		verbose(env, "JIT does not support unwinding\n");
		return -ENOTSUPP;
	}
    ...
}

So on s390x, powerpc64 and for an offloaded program, bpf_throw() in the main
function is rejected as well, unlike a may_goto loop in the same place.  The
commit message states this ("One that is loaded with CAP_BPF alone, or on
s390x or powerpc64, is rejected now").

Should the document say that a program with bpf_throw() needs a JIT that has
unwind_exit and unwind_goto in every function, for example next to the
CAP_PERFMON sentence in the section about capabilities?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============2495014393463012103==--
