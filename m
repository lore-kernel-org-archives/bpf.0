Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528421;
	b=Y6xLJquK3ITyZ09MPXeicC50PCOzs5QHi4mp45t8kP8ogMhQJIDtGTJUXutcta/SYd3J
	 7joE6mxmkGhD6hGdRB5HXaL41UDi2m51/IKKInz5ZL6a/r1pPmSgboyYld18qCDJWMCTe
	 EcldzAxQMP8R5kscZIYaI0eiI2ztYoWS+q1tWbcrD7yzOrKsqcIk+iPiU5dnNhCJ/xMlQ
	 M4zojZL17a3JO+yEZz+yc4pellNNta44phTnDUDdkv5UoKG2BHOlwIUFHbViUI+Ar6o7d
	 U4uCGgfou43LrtEAtztUAiORLJdLnB+CHYiGMHp2rf1NWGRiJiTaRYAHBFMx8ncwX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xJ1XiryKFcl8UVVEyObM5yNGujs7tUGGa7r8MuAq5U=;
	b=tQrVs3+SWbhhwO1wu6kU1M50dO3Ki9SqGBCLW3d4zIxad2BAhgyBwHibLgOYu6rBd3so
	 mms7JZVD4oVLRq7wpisp8WwkwzkOr6PN6RjwADU7YeA/Wxzm0K3KfmO/9igppFHqguUzZ
	 G0KO0YJMel9gZDKRvqPbhAJHWmSP/kKw5lqeK7mdmDwjcvbWYa5IEP1l4B9K6VoSuqDs0
	 I1Y1MeYWAzV9Yfnjv3iJqfZWCNmNdGxD1oXTWt1dswHzfNwXYdc3QoNyGKz+sE21LUi+u
	 YtzDDSlqFpA/IK4+2jJ2VwG0JpoMiiJJ7eg94sAblu/Oh4xk+NWqHSv53bYEyLsCWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4IsdgqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C69606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4IsdgqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850451F000D9;
	Thu, 17 Dec 2026 17:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528420;
	bh=8xJ1XiryKFcl8UVVEyObM5yNGujs7tUGGa7r8MuAq5U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=e4IsdgqOF2OKLDhXttYGHyba+ocgY/QQNyBlawazjZBhcpNXo9Uvaiwtu7XqeUUw9
	 60DJezRMNCG5AN9FKOIgnnmqV573QPzPMewHbI9DmJelrfvusPVY52aWv1Fs1d33dI
	 57Gp0om33hs4XHBep5wTcyG1UvsQx5I6piVOhEkw7syuS7NW8GBB+/zIDH5qWqj5Fv
	 l6oEHKIcHTc0xhzMVwhxOWpVzm6f3QmDgWo4wN2yrBhoFwNEe1sLzfE5MWns8qNR0A
	 dv4ljAHoCjOXaL8VbTrgeeIuZvQ9oS/RDu2dBmCeDPELaY8ZykWroVHo/SvYoYO62T
	 q2Ihqf15F7Cpg==
Message-ID: <sashiko-outbox-275765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 05/36] bpf, x86: Return to the landing pad
 of a call that faulted in arena
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <34dc442287756af97c7ae8317e1ce8a53111e28e.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <34dc442287756af97c7ae8317e1ce8a53111e28e.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:27:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: repeated arena fault in bpf_arch_cancel_caller() collides
  with extables
- [Medium] bpf: bpf_arch_cancel_caller() misses PREEMPT_RT inline
  softirqs
- [Low] bpf: quadratic fgraph shadow-stack rescan via
  bpf_ret_addr_recover()
--

commit 27a94529685f040b9fea681728eb6b971f4d12d8
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf, x86: Return to the landing pad of a call that faulted in arena

This commit implements bpf_arch_cancel_caller() on x86-64 using the ORC
unwinder to redirect a kfunc call that faulted in an arena to its cancel
landing pad, and updates arch_bpf_stack_walk() to recover return addresses
replaced by stacked return tracers.

> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> index 1fd52d4a3372a..3937bdd155ee6 100644
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c
> @@ -5906,6 +5906,42 @@ bool bpf_jit_supports_local_atomics(void)
>  	return true;
>  }
> =20
> +#if defined(CONFIG_UNWINDER_ORC)
> +/*
> + * Return the return address of the current frame of @state, or 0. The u=
nwinder recovers an
> + * address that tracers replaced only for some orders of the tracers, an=
d otherwise stops at a
> + * trampoline. Recover it with bpf_ret_addr_recover(), and point the unw=
inder at it, so that it
> + * finds the next frame.
> + */
> +static unsigned long bpf_unwind_ret_addr(struct unwind_state *state)
> +{
> +	unsigned long addr =3D unwind_get_return_address(state);
> +
> +	if (addr && !state->regs) {
> +		addr =3D bpf_ret_addr_recover(addr, (unsigned long)unwind_get_return_a=
ddress_ptr(state));
> +		state->ip =3D addr;
> +	}
> +	return addr;
> +}

[Severity: Low]
Does calling bpf_ret_addr_recover() here (and bpf_ret_addr_word() in
bpf_arch_cancel_caller() below) introduce an O(D^2) scan of the
function-graph shadow stack?

fgraph_ret_addr_copy() iterates from i =3D 0 calling
ftrace_graph_get_ret_stack(current, i), which restarts from
task->curr_ret_stack and walks i + 1 frames on every call.  With
function-graph tracing active, each unrecovered trampoline frame in
arch_bpf_stack_walk() or a kretprobe-hooked kfunc miss in
bpf_arch_cancel_caller() rescans the shadow stack quadratically instead of
maintaining a cursor as ORC's unwind_recover_ret_addr() does.

[ ... ]

> +bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
> +{
> +#if defined(CONFIG_UNWINDER_ORC)
> +	const struct exception_table_entry *e =3D search_bpf_extables(ret_addr =
- ARENA_EXKEY);
> +	enum stack_type stack =3D STACK_TYPE_UNKNOWN;
> +	struct unwind_state state;
> +	unsigned long *slot, addr;
> +
> +	if (!e)
> +		return false;
> +	for (unwind_start(&state, current, NULL, NULL); !unwind_done(&state);
> +	     unwind_next_frame(&state)) {
> +		if (state.regs) {
> +			if (stack !=3D STACK_TYPE_UNKNOWN)
> +				return false;
> +			stack =3D state.stack_info.type;
> +		} else if (stack !=3D STACK_TYPE_UNKNOWN && state.stack_info.type !=3D=
 stack) {
> +			return false;
> +		}

[Severity: Medium]
Does checking state.stack_info.type catch softirqs run by local_bh_enable()
when CONFIG_PREEMPT_RT is enabled?

CONFIG_SOFTIRQ_ON_OWN_STACK is disabled under PREEMPT_RT, so
__local_bh_enable_ip() calls __do_softirq() directly on STACK_TYPE_TASK
without a stack switch or exception frame when preemptible.  If a C softirq
handler faults in the same arena, the stack walk stays on STACK_TYPE_TASK
with no intervening BPF frame and bpf_arch_cancel_caller() falsely cancels
the calling BPF program.

Checking whether an unwound frame IP falls in
__softirqentry_text_start..__softirqentry_text_end would detect inline
softirq execution on PREEMPT_RT as well.

> +		addr =3D bpf_unwind_ret_addr(&state);
> +		if (!addr)
> +			return false;
> +		if (addr !=3D ret_addr || state.sp !=3D sp) {
> +			if (stack !=3D STACK_TYPE_UNKNOWN && in_bpf_prog(addr))
> +				return false;
> +			continue;
> +		}
> +		if (state.regs)
> +			return false;
> +		/* tracer entries are keyed by the address of the return address slot =
*/
> +		slot =3D unwind_get_return_address_ptr(&state);
> +		slot =3D bpf_ret_addr_word(slot, READ_ONCE_NOCHECK(*slot), (unsigned l=
ong)slot,
> +					 ret_addr);
> +		if (!slot)
> +			return false;
> +		write_ret_addr(slot, ret_addr + e->fixup);
> +		return true;
> +	}

[Severity: High]
What happens if a kfunc faults on a second unmapped arena page after
bpf_arch_cancel_caller() has already rewritten the return address to the
landing pad?

A kfunc that accesses two arena pointers (such as scx_bpf_cid_override()
calling kmemdup() on cpu_to_cid__arena and shard_start__arena) continues on
the scratch page after the first fault and re-enters
bpf_arena_handle_page_fault().  On the second fault, arch_bpf_stack_walk()
reads the rewritten landing_pad address inside the same program and calls
bpf_arch_cancel_caller(landing_pad, sp, bp), which queries
search_bpf_extables(landing_pad - ARENA_EXKEY) with no check that the call
was already redirected or that the matched EX_TYPE_BPF entry is an
ARENA_EXKEY entry.

add_unwind_exentry() stores identical EX_TYPE_BPF data for UNWIND_EXKEY
(end - 1), CANCEL_EXKEY (end - 2), and ARENA_EXKEY (end - 3), and verifier
landing pads sit immediately after the subprogram body.  If a 2-byte short
jump (such as a second BPF_EXIT or short BPF_JA) sits between an
UNWIND_EXKEY site at end - 1 and landing_pad at end + 2, then
landing_pad - ARENA_EXKEY hits end - 1.

write_ret_addr() then overwrites the slot with unwind_target + 2, bypassing
landing-pad cleanup and returning two bytes into the middle of the
instruction at unwind_target.  If a user-supplied BPF_UNWIND_GOTO targets
an unblinded BPF_LD_IMM64 (whose movabs prefix is 2 bytes), this executes
attacker-controlled immediate bytes in kernel mode.

Even when nothing collides at landing_pad - 3, bpf_arch_cancel_caller()
returns false on the second fault, causing bpf_arena_handle_page_fault() to
report unwound=3Dfalse for a call that was already redirected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D5
