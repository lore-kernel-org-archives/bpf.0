Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528736;
	b=S3ZJPko8qnvshmyXYv9Ryuf48hdWSDBgwNbw6zqeXy1AsetJTo0J7Z/8yb9YhAamiZrU
	 sHeThScMZjyBWxP7Btwn7LJfinjkLIwKXjNLn+PP68nKYe5ENYrBmdHTpcx4YaiwUJqQp
	 pzyQZSWlM6i8cbl1nA+2vg5nXQJx5ah4zW60+/kwcBay0STYX/TGt0KtN2gX9qOkl529S
	 lH9TifqhlBhJpS3qRvglF5ygKfJhC540aTsNTKOLkkAM0pCklZtHlKxv5fGd0UuemEE6M
	 roTg4ZDqOB1ZszYV/HK7SRpOq88I3JVle6laztiJC4bteaCyHqNSr4jVyG3QIrGj+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RLdpSpEKcgmOV+yBfR9AFZQaQY4BjVj9NdV5zPSt8Ec=;
	b=xjviZOXLaF+0H0cMFrWLg34zGDLTiVFxcsJ17XMHhZ25bQbHuSLp9NZh7wLz0dmgMXMv
	 wk3slos83XFcCN6Hz7Qv+edtyi4nvz5R+VSoZlL65H+6PTptG58OQPGvpN4GUef/lQgjF
	 /9sij41FG+jxupwjS80/i14ild+Bc4mxidHZkPxKhmKM+J9lpsRe0PEPo+Fdm9Cupxtyb
	 +T/67bbza2R9vynGsAMVZs0vBXURI6CGMX4qeUx37+4A8qvPWLdAKtyJAUNFfHoXDhl/q
	 /7g6Zqz1GkzRu/OzJCenbn/2g9QIq4dMQQkeaZ4gUuop4qPENJqgrDvk9I+KgKflacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Agxc2xJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482A7606A68E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Agxc2xJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21631F000D9;
	Thu, 17 Dec 2026 17:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528736;
	bh=RLdpSpEKcgmOV+yBfR9AFZQaQY4BjVj9NdV5zPSt8Ec=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Agxc2xJqPmh9vm3AkdUW5v3Sfjdwic+CW9pWIppBzcKDmDMjdbd0oi1kYSFeMzasK
	 P8oh25kx7e57NvKToI16m0eh5AYcw9EDgMTu+zLfCgexb+gbvLsnqrrLvHgBMT7Iw3
	 3YnEBixuayn98iefPn7sab/VZAA/UoLFjCl9pJAeRSaCTI6C43zZqydr63tu95PEOC
	 P4SF5RUS1McGKY0kOqHFAZIN5g7Mg142dChbE0p8rkk+9qiuPtg3h9WQS8fVV1Dgiq
	 h1O+5EyhrBo9/6KznEO0EL8ThIkVNh5nNEduQ65oyW+O9yq4HBnyVzw5NTkIKI3btB
	 mqmbp6Or74tgA==
Message-ID: <sashiko-outbox-275775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 03/36] bpf: Cancel the program when kernel
 code it called faults in arena
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <76ed89b91131c0ec82560c519160ebc0d78fd4d3.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <76ed89b91131c0ec82560c519160ebc0d78fd4d3.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:32:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf, x86: ARENA_EXKEY collides with UNWIND_EXKEY on second
  kfunc arena fault
- [Medium] bpf: bpf_arena_handle_page_fault() overwrites return address
  before stack dump
- [Low] bpf: redundant stack walk in bpf_arena_handle_page_fault()
--

commit b65eb1269cd33be3f8d1ed4889c2cc1a90f026f7
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Cancel the program when kernel code it called faults in arena

This patch adds BPF_SITE_ARENA_CALL so that when a helper or kfunc taking an
arena pointer faults on an unmapped page, the arena fault handler can cancel
the program on return via bpf_arch_cancel_caller().  The x86-64 and arm64
JITs record these sites in the exception table at ret_addr - 3 (ARENA_EXKEY=
).

[ ... ]

> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> index 3469c7d822775..1fd52d4a3372a 100644
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c
> @@ -2458,9 +2458,14 @@ static void adjust_cmp_imm(u32 *op, s32 *imm)
>   * ret_addr - 1. No insn starts there either: a call that cancel_goto fo=
llows
>   * is at least 3 bytes long, see emit_indirect_call(). cancel_goto never
>   * follows an access to arena, whose code can end in an insn of 2 bytes.
> + *
> + * The cancel_goto after a call with an arena pointer, BPF_CANCEL_GOTO_A=
RENA,
> + * has its entry at ret_addr - 3, so that only bpf_arch_cancel_caller() =
finds
> + * it. Such a call is a direct call of 5 bytes.
>   */
>  #define UNWIND_EXKEY	1
>  #define CANCEL_EXKEY	2
> +#define ARENA_EXKEY	3

[Severity: High]
Can ARENA_EXKEY collide with an unrelated UNWIND_EXKEY entry on x86-64 when
a single kfunc call faults on two unmapped arena pages?

add_unwind_exentry() writes UNWIND_EXKEY, CANCEL_EXKEY, and ARENA_EXKEY
entries with the same EX_TYPE_BPF data value and no discriminator bits.
Once commit "bpf, x86: Return to the landing pad of a call that faulted in
arena" implements bpf_arch_cancel_caller(), the first fault rewrites the
saved return address to the first landing pad pad1 (when there is no
post-call restore stub).

Because collect_pads() places pad1 right after the subprogram body, if the
body ends with an arena access or call that has an unwind_goto (recording
UNWIND_EXKEY at ret_addr_prev - 1 with fixup =3D padA - ret_addr_prev)
followed by a 2-byte short jump (such as BPF_EXIT when seen_exit is true),
pad1 starts at ret_addr_prev + 2.  On the second fault in the same kfunc
call, bpf_arch_cancel_caller() looks up pad1 - ARENA_EXKEY, which equals
ret_addr_prev - 1 and matches that UNWIND_EXKEY entry.  It then overwrites
the saved return address with pad1 + e->fixup =3D padA + 2, jumping two byt=
es
into the first instruction of padA and causing misaligned execution or a
kernel oops when the kfunc returns.

Tagging ARENA_EXKEY entries in the unused bits 15-8 of ex->data and checking
that tag in bpf_arch_cancel_caller() would prevent cross-key collisions.

[ ... ]

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 8d6e067aee890..b9aa9227a46c7 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> @@ -1451,9 +1451,14 @@ bool bpf_arena_handle_page_fault(unsigned long add=
r, bool is_write, unsigned lon
>  			    apply_range_set_scratch_cb, arena->scratch_page);
>  	flush_vmap_cache(page_addr, PAGE_SIZE);
> =20
> -	if (prog && prog->aux->arena =3D=3D arena)
> +	/*
> +	 * Kernel code now works on scratch memory. Cancel the program that it
> +	 * runs for when the code returns, if the program can be cancelled ther=
e.
> +	 */
> +	prog =3D bpf_prog_find_arena_caller(arena, &unwound);

[Severity: Low]
Does this repeat the stack walk that bpf_prog_find_from_stack() already did
earlier in bpf_arena_handle_page_fault()?

bpf_prog_find_from_stack() runs a full arch_bpf_stack_walk() only to avoid
one latch_tree_find() on arena_tree, and its prog result is then discarded
here when bpf_prog_find_arena_caller() walks the same stack a second time.
Looking up arena directly in arena_tree first and calling
bpf_prog_find_arena_caller() once would avoid the redundant walk on arena
faults and skip walking the stack altogether on non-arena faults.

> +	if (prog)
>  		__bpf_prog_report_arena_violation(prog, is_write,
> -						  page_addr - kbase, fault_ip, false);
> +						  page_addr - kbase, fault_ip, unwound);

[Severity: Medium]
Does calling bpf_prog_find_arena_caller() before
__bpf_prog_report_arena_violation() corrupt the stack trace written to
BPF_STDERR?

bpf_prog_find_arena_caller() calls bpf_arch_cancel_caller(), which
overwrites the caller frame's saved return address with the landing pad
address.  __bpf_prog_report_arena_violation() then calls
bpf_stream_dump_stack() over the already-mutated stack, so dump_stack_cb()
prints the landing pad offset and bpf_prog_get_file_line() resolves it to
the last source line of the BPF function instead of the kfunc call site.
Reporting the violation before rewriting the return address would preserve
the original call site in the stack dump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D3
