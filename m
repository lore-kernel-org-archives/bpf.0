Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444315;
	b=uKN3dcgqwybId8oCwxCC5xnTQvA6MyZl4LBVF2mgCmBV8mYxXLZzOUr8IdXDqd6efSaJ
	 7C9BwqOzTpU21PCUoWZTtJHRqnWfnlAbB2FFcBsjAZ7ngNvAg0WZnLxkpLkxMW+hum/LZ
	 3uq7Dyq7AhaumK2+Nb/r2Iff7TndBdurb+UjYvr3N+5OU08WlYWD9Vsn8GJOftq/cZFmT
	 NtYDLiqXp3e6ag2OvF6nl8FrVhWpaSmL9vRGPQfrj+51BZ+Xm59A6d5zH86wpf3AMpKxc
	 HZ39OE2dbw6ULgj1GjBEkfZYeS/Nqz9bMh1P6L6C45cMprb1vDTP/RSDtmFS0TiAieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444315;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=eQRC/wM4+hekhBIYCz7FKVE2+rP5CQGUcsU+3oMg7ms=;
	b=CA+74To0peoPLC83CG4QMOiIy6UyZfz7wc7EyBKiJr7Hj8Pe5Yd4SXwPTvRQsz1ORgtc
	 NHKuFVPWYuPzpNDyyTL+PuNq/vsY1z/6HlRLKD1fz2O9w3GS0xNufshnHM6gL25e42ESd
	 q/gp4aNxpFT5odlEUSvSv7uAAihWiNzNtyZZyu9BJMNJRuXn8USuIMpJog2oS7+kqnAnY
	 00PTGEbQgknNdqH2dWtAqb6xFUx/OyvwouWQC1tAo2g53bv3/Tpj53g5blmgUlBUq+z2b
	 ciwRcvO6CiLvFGt2Wx6MQ5mhM024AlxCXfH96X0HLLk9fnlf7rs9q4JPWgtguWg2UnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7OBHIyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5938B606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7OBHIyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1F01F0092B;
	Sat,  5 Dec 2026 04:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444315;
	bh=eQRC/wM4+hekhBIYCz7FKVE2+rP5CQGUcsU+3oMg7ms=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=H7OBHIyx7uIfObfq7jSUTVVGkVXRJF8BU+H5AsNFQWfkGDiRQhjKPIVHlXklVvI9e
	 N+AJKE9IzVMDU9c38p/b2tjpLlAwmp2Q0cGDzNwNC3/hwFqpGvZ+z8311cGhT0e3fV
	 iZSrpDJ3k9XA92dRxJvbUf5ThLMhy7PSwxjSrtxdkFT8X0PylmWpEC6T1MJuINB9Ub
	 /l3iwKb/QR2v/6u2ieW4dxK+xVkOPag7CDFPfAuzr4X/Sj+RKk+/TnMQNEFlWaV2Cm
	 pNn2M781ewmKnHTG7xBb03tLKs+GO9pzrzwPau5QOz7wKtgHe67Lq+9TKVger6PJ15
	 KSN21bJRqHiOQ==
Content-Type: multipart/mixed; boundary="===============1251618781125912422=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <97ac50fc2f34b44ee980b99426f1f1a750b6b68a0694585e2aa3ff60db829d5b@mail.kernel.org>
In-Reply-To: <20261205033801.1046411-7-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-7-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 6/7] bpf: Keep the state of may_goto in the task on other archs
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:18:33 +0000 (UTC)

--===============1251618781125912422==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Keep the state of may_goto in the task on other archs

TL;DR: Possible behaviour change: setting has_may_goto in the in-task path may
make freplace of a subprog fail with -EOPNOTSUPP on riscv, powerpc64,
loongarch and s390. Is that intended? It is undocumented and untested.

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h

[ ... ]

> @@ -2000,9 +2000,7 @@ struct bpf_prog_aux {
>  	bool arena_stack_entry;
>  	struct bpf_prog **func;
>  	struct bpf_prog_aux *main_prog_aux;
> -	/* main prog: there when the prog has timed may_goto */
> -	struct bpf_timed_may_goto __percpu *timed_may_goto;
> -	/* main prog: the JIT gets may_goto as an insn */
> +	/* main prog: the prog has timed may_goto */
>  	bool has_may_goto;

Redefining has_may_goto from "the JIT gets may_goto as an insn" to "the prog
has timed may_goto" changes what bpf_check_attach_target() sees on these
archs.  Is the new freplace refusal intended there?

bpf_check_attach_target() uses the flag like this:

    /* x86: the extension doesn't preserve the register with the state of may_goto */
    if (subprog && aux->has_may_goto && prog_extension) {
        bpf_log(log, "Cannot replace a subprog of a program with may_goto\n");
        return -EOPNOTSUPP;
    }

On the parent commit has_may_goto stayed false on riscv, powerpc64,
loongarch and s390, so such an extension could load.  Now it fails with
-EOPNOTSUPP.

The reason given in that comment only applies when the state is kept in a
CPU register.  Here the state lives in current->bpf_may_goto_state, and an
extension with may_goto is a main prog, so insert_may_goto_save_restore()
saves and restores the caller's state around it.

The commit message does not mention the new refusal, and the test added
later in the series (test_freplace_refused) returns early from
serial_test_timed_may_goto() unless the arch is x86_64 or aarch64, so
nothing covers it on these archs.  If it is intended, should the commit
message and the "x86:" comment say so?  Otherwise, should the check test
may_goto_in_reg or bpf_jit_supports_may_goto_insn() instead of
has_may_goto?

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -3372,32 +3378,32 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
>  			insn_buf[10] = BPF_JMP_IMM(BPF_JSLT, BPF_REG_AX, 0, 0);
>  			prog->jit_required = 1;
> +			prog->aux->has_may_goto = true;

This is where the in-task branch now sets has_may_goto, which was
previously set only in the may_goto_insn branch (x86/arm64).

A freplace program attached to a global subprog of a target with any
may_goto, including may_gotos the verifier adds itself for loop guards and
recursion checks, now fails to load on riscv, powerpc64, loongarch and
s390.  Could the "x86:" check in bpf_check_attach_target() be limited to
JITs that keep the state in a register, or the changelog be updated to
state that the refusal now applies to every arch?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47475675368
--===============1251618781125912422==--
