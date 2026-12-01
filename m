Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103707;
	b=chKGpCSGwSU7HlriTCp3C+3NHU1BIXzoAbfyNr1jb/OMLxtsOQaUB0sjZD/9uMLVnvi7
	 9iXuXZmQY8DWOUkcZ+vGluDkkSeIUBgYF7hHm5Q9asvGGI83ZIqbBLdsmbAhes6108GYu
	 r0wp7uDBIAn4zvdb2MbwIo6YvpHIrwBw0wvFpQaNo0ab8Tg8mjWI6OCl8PvoJGLXJloDQ
	 wj9Nvvy1EPbDorEm9hzbl2AMucLJKAlgjWVfTjgOvuuiiPOZ7wbmFEMgqsR33BL15M3bB
	 7xuTp3zlevipCREqqWnXK3RQnzjpPv984xe6F83LOEBM1zild6t57jbvp3jiZz1dR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103707;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=DsvIaV5WJXKycMP+z6pQv3mxQNAQuRmovhmSjbKCV7o=;
	b=wc4pQza+iHFsnL/FFMDPPTZf7XqFdzfrNTOpU15vQCoxPYK+0t2ZtiAdBgOPAmqfEY30
	 BUVRs2FIYmE5hCb5Qa5cZzH4bcm8/Mr5Ito2IwPyHsfgIIHa6h6zTuy39XoU2DdxNen1u
	 yqpUMaRQJvce+wC2PV+JRavDvYvwBGovrs24r47hwHmWxM+CG5+R26AscBuchXvaSv9f+
	 EKmqqnU+ppPMK9sGfFI4cPWoAF8GcFqwIDVj9rvl70ON59S5ZbsGHdRmMP+yOzKBiQWlj
	 wzjViqJDdreXXUeHwzOLkFDnYBdwvVE8ChnQ+2vR0r1UhTUcEvLqAmipWE7P2JXKEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3dS0+4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0B9606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3dS0+4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B1D1F000C1;
	Tue,  1 Dec 2026 05:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103707;
	bh=DsvIaV5WJXKycMP+z6pQv3mxQNAQuRmovhmSjbKCV7o=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=o3dS0+4LtFRxwosiwhsEW1DCWDYxpJn4OdkPk6AxXYkCjIL4F4QyqTK0xkczSZ8nF
	 MVbKY5gMYSrSJ8TeMD998gjaOzDUIgtfak2xy2giUetsrCiuKkh4xSf42BBVSYCu/1
	 tC7oUPOePWss9C08AGz80ApB51Tgbn2qg2n0GV8UJ368l8tkvW6JgTl4JG26W5DRmr
	 /EgYfhvMIfAETg437eQtEqTfRQf5DfG5o6jNHQ76PhA5Slvpkoabm9FReoBwXF+npD
	 q/x4729dKZkCJlpD3mrcDxBmgiG/N4fwUcK3As1hNeTI4/pprLlDFC74TJ2480ujev
	 2+P9RBi/J+ZeQ==
Content-Type: multipart/mixed; boundary="===============8237861881171521276=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1492a807f4e307d95cbb59e1d4201a7ab79da2702685bd1ebd7cfc5bd08692ce@mail.kernel.org>
In-Reply-To: <597464264538bb260baa90d8cc6b6e600bb39c9b.1796099737.git.memxor@gmail.com>
References: <597464264538bb260baa90d8cc6b6e600bb39c9b.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 22/73] bpf: Let a may_goto that the verifier adds go to its landing pad only
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:45 +0000 (UTC)

--===============8237861881171521276==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let a may_goto that the verifier adds go to its landing pad only

TL;DR:
- Docs claim frames are cancelled, but a program's own unwind_goto after a
  call can run its landing pad and continue
- Fixups.c comment describes code from later commits and wrongly says each
  site has its own pad

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> +The pad of a function that the program called ends in ``unwind_exit``. That
> +insn returns to the ``unwind_goto`` after the call, which jumps to the landing
> +pad of the call in the caller. So the frames are cancelled one by one. When a
> +callback is cancelled, its helper returns to the ``unwind_goto`` after its own
> +call. The verifier adds the ``unwind_goto`` where the program has none.

Is this description accurate when the caller has an unwind_goto of its own
after the call?

check_unwound_return() returns 0 without recording a BPF_SITE_CALL when the
program already has an unwind_goto:

    if (bpf_is_unwind_goto(&env->prog->insnsi[call_idx + 1]))
            return 0;

and check_cond_jmp_op() then jumps to the program's own target:

    if (bpf_is_unwind_goto(insn)) {
            if (!env->cur_state->unwound)
                    return 0;
            env->cur_state->unwound = false;
            *insn_idx += insn->off;

So with 'call wait; unwind_goto catch; ... catch: r0 = 42; exit', where
wait() has a loop that gets a verifier may_goto, the pad of wait() leaves
with unwind_exit, the program's own landing pad runs, and the program
returns 42.  It is not cancelled and does not return
bpf_cancelled_retval().  The program's unwind_goto jumps to program code
that can continue running, not to "the landing pad of the call in the
caller".

The same guarantee is stated in the intro of the Cancellation section ("Each
frame of the program then releases what it holds, and the program returns a
value that the kernel chooses") and in the glossary entry for 'cancel'.

Later commits in the series describe this gap: 4faf343a962e ("bpf: Add
cancel_goto and cancel_exit, which only the verifier emits") says the
cancellation lands in the program's landing pad, which can continue
running, and 0d9be4be994d ("bpf: Use cancel_exit to leave a frame that the
kernel cancels") fixes the code and rewrites this paragraph.  At this
commit the documentation describes a guarantee that the code does not yet
provide.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

>  /*
>   * Emit what the main pass decided about the sites: may_goto before the insns that it
> - * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. It verified the
> - * edge from the insn to where may_goto goes. What a pad does it did to the states that left the
> - * frame at the site, see unwind_frame().
> + * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. What a pad does it
> + * did to the states that left the frame at the site, see unwind_frame().
>   *
> - *	may_goto to		or	may_goto pad
> - *	insn				insn
> - *					...
> - *					last insn of the subprog
> - *				pad:	the releases
> - *					r0 = bpf_cancelled_retval()
> - *					exit
> + *	may_goto pad		before an insn of a loop, see check_loop_guard(). A may_goto
> + *	insn			of the program that is a site jumps to its pad too.
> + *	call foo		or an access to arena
> + *	unwind_goto pad		or cancel_goto, or both, see insert_unwind_gotos()
> + *	gotol pad		in place of a call of bpf_throw()
> + *	...
> + *	last insn of the subprog
> + * pad:	the releases		each site has its own pad, see collect_pads()
> + *	r0 = bpf_cancelled_retval()
> + *	cancel_exit		or exit, see unwind_exit_insn()

This isn't a bug, but does this diagram describe code that this commit does
not have?

enum bpf_site_kind has only BPF_SITE_GUARD, BPF_SITE_RECURSION and
BPF_SITE_CALL here, so "A may_goto insn of the program that is a site" does
not exist yet, and the commit message says "A may_goto of the program
itself is not changed."  There are also no arena-access sites, no
cancel_goto, no bpf_throw() rewrite to gotol, and no BPF_CANCEL_EXIT at
this commit; insert_unwind_gotos() emits only:

    struct bpf_insn unwind_goto = BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);

These arrive later in e67560bb7d19 ("bpf: Cancel the program when the time
of its own may_goto is up"), e49eff9842d3 ("bpf: Cancel a program at a
fault in arena"), 4faf343a962e, 8df41abc2f1f ("bpf: Make bpf_throw() cancel
the program through landing pads") and 0d9be4be994d.

The line "each site has its own pad, see collect_pads()" also seems to
contradict collect_pads(), which shares a pad between sites whose insns are
the same:

    if (pad < cnt)
            continue;

That one is still the case at the end of the series.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8237861881171521276==--
