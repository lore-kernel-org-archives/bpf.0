Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103717;
	b=u2ycNnYiG9V8m+CZpGZPbDP/Sr8SiaZo8Ti5K2NU9h4X4euwsKW0qP8a7tosO0eo3Y3O
	 jLdPDLe/+4x299tirTdtXwHLkK+HVhV9ZllRYOKfuFL4Bl3QFtNnbLcFvUioeBnzGNCLC
	 VmShh9UqqLfzan7WtzEM0XQUg3dLDm9Q6JL/wRJulTw8Okmnlv8AT29CWvGzL3b55/3GC
	 8aXsgg440uLMgXsPiqou8pN5AgIsGbhGWYgi4yTvhRtItu8XOQ3i6HuzwN9W/DG6QyhX4
	 2shYNM6ay5lu50XIlrG66bjQR2ZjWRLvvi9evfwTmReV5EgWaAt2X82LKXowVgWjYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103717;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=OZhDTdgf6UxK3/rB0DxBpRwpNQ1tOa90DGMnyt+j1gw=;
	b=AQFxDN+PsLWHNsFIZl73B+LYi2/e+Ujx5kQN+Xdj7sn8Sem9Lf8NS2tPTcAv+VJzxXG7
	 dImy64oPtliWowSbCRo8vZIdPgmHix3/VCUOKJq6k6lR9qpM6hcDYfXqPQu44FMIgvqrc
	 WPlK8IXBkHlrsZipZ6gYh2tmHUc0OXqNGhlO+NM6aWyyO2VTikHb3b6eqiIQUP79OFuPk
	 2eJxehkDWATe8w4oCZsHu/DY71kQJ+sSuuLD0yHjY98DzSnoAp0dSwnLB5bWE0XDBFn0q
	 +laKD/UifO+5sLy+LArJJVIPcT4ZtYUUx+dQDaKGkLeJagGsVj8Rj7QB02Xj7P30Aag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b89JLdc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A165606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b89JLdc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD44B1F000C1;
	Tue,  1 Dec 2026 05:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103717;
	bh=OZhDTdgf6UxK3/rB0DxBpRwpNQ1tOa90DGMnyt+j1gw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=b89JLdc95QmXRbG1ojrT0YPw5oqCvE/MqskWz5IqLh/v6LFyyIJ0XAmlhTTzNxk/q
	 Vb8YRz2WEfYDMX9YDDQckfc7jmaO/1Y0OMJ2pks4lf2b/wg2R4dvoZysX61nGPDQ6J
	 DVpKO0eJIY0lOFrM4qREa+xfuOf38grCp2DTOSxIPrWv6NU8yM/LpcWshgHibT0cyD
	 R861Pad5Wzm0jmdQ28F3T6VZsoFPgevj2Qc6Jx2RxD9qesWc6cMost4kDWCbewhj1q
	 n7tNcVWKM+jaKg26Psjg7gfNR7LgrdZIzXEli+Pv293vakMn5hD3EeVVtR5ZMmBmKu
	 mY9nRVTeEy5RA==
Content-Type: multipart/mixed; boundary="===============4021198008672258570=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f5e1e5c3273d21a20c99d8961477fbffd0492225c4c3343ce1f1d25c32244b9a@mail.kernel.org>
In-Reply-To: <ffa8d6e5c92f5e940bfa79d771a9b3f860f55e06.1796099737.git.memxor@gmail.com>
References: <ffa8d6e5c92f5e940bfa79d771a9b3f860f55e06.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 16/73] bpf: Let the kernel cancel a program in a global subprog
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:55 +0000 (UTC)

--===============4021198008672258570==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let the kernel cancel a program in a global subprog

TL;DR:
- Programs holding references across a global subprog call may now fail to
  load; fixed later in series, so bisection breaks
- fexit/fmod_ret/fsession may no longer attach to some global functions;
  undocumented
- Comments mention cancel_exit not yet present (nit)

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -6064,13 +6088,13 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
>  	bpf_call_graph_mark_callees(&cg, BELOW_CB);
>  
>  	/*
> -	 * What only the kernel calls returns to it: the main prog, the callback of a timer.
> -	 * Callers of a global subprog look at can_unwind before the subprog is verified.
> +	 * A function that the program calls can leave with unwind_exit or cancel_exit, if the JIT
> +	 * supports them and the loader has CAP_PERFMON. A function that only the kernel calls, like
> +	 * the main program or a timer callback, returns to the kernel.
>  	 */
>  	for (s = 0; s < cnt; s++) {
>  		si[s].bail_unwinds = si[s].can_unwind ||
> -				     (s && !bpf_subprog_is_global(env, s) &&
> -				      env->prog->jit_requested && bpf_jit_supports_unwind() &&
> +				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
>  				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
>  				      (cg.marks[s] & (CALLED | BELOW_CB)) == CALLED);
>  		si[s].did_unwind = si[s].can_unwind;

Can programs that load at the parent commit be rejected here?

Before this patch a global subprog had bail_unwinds == can_unwind, so in
check_loop_guard() the may_goto that the verifier adds took guard_no_unwind
and left the loop. With !bpf_subprog_is_global() removed, the guard now
unwinds the global frame.  unwind_frame() sets did_unwind and pads_late,
and in the next pass check_func_call() pushes the unwound branch
unconditionally:

    if (env->subprog_info[subprog].did_unwind &&
        env->subprog_info[subprog].bail_unwinds) {
        ...
        branch = push_stack(env, *insn_idx + 1, *insn_idx, false);
        branch->unwound = true;

That branch reaches check_unwound_arrival() -> unwind_frame() with
kind == BPF_SITE_CALL in the caller.  frame_can_unwind() still refuses any
frame that acquired a REF_TYPE_PTR:

    for (i = frame->entry_refs; i < st->acquired_refs; i++)
        if (st->refs[i].type == REF_TYPE_PTR)
            return false;

so the plan gets BPF_CONFLICT_CANNOT_UNWIND ("the frame cannot unwind"),
and since the branch is unconditional the load fails.  For example, as
root with the JIT on:

    __noinline int spin(int n) { int i = 0; while (i != n) i++; return i; }
    SEC("tc") int prog(struct __sk_buff *skb) {
        struct bpf_sock *sk = bpf_sk_lookup_tcp(skb, &t, sizeof(t), -1, 0);
        if (!sk) return 0;
        spin(skb->len);
        bpf_sk_release(sk);
        return 0;
    }

An open-coded iterator in the caller (bpf_for(...) { global_fn(); }) or a
held dynptr fails the same way, because both acquire REF_TYPE_PTR.

The commit message's "What changes for programs that load today" does not
mention these new rejections.  This is fixed later in the series by
3683790e1e6d ("bpf: Let the kernel cancel a frame that holds
references"), so this commit and the three after it still reject these
programs, which matters for bisection.

Separately, there is a related change in which programs can attach.  Global
subprogs now get bail_unwinds, and the landing pad that bpf_insert_sites()
emits for a verifier-added may_goto in such a subprog ends in
unwind_exit_insn(), which sets sub->can_unwind.  jit_subprogs() copies that
into func[i]->aux->can_unwind, and bpf_check_attach_target() then refuses
everything except fentry:

    tgt_can_unwind = subprog && aux->func && aux->func[subprog]->aux->can_unwind;
    if (tgt_can_unwind && !prog_extension &&
        prog->expected_attach_type != BPF_TRACE_FENTRY) {
        bpf_log(log, "Only fentry can attach to %s, which can unwind\n", tname);

Can fexit, fmod_ret and fsession programs no longer attach to global
functions that they could attach to at the parent commit, where the
may_goto left the loop and can_unwind stayed false?  The same happens to
every non-main caller that gets an unwind_goto and a pad for a call of it.

The refusal looks needed, since unwind_exit would return into the
trampoline, but "What changes for programs that load today" does not list
it.  The later commit 0c46504b2d72 ("bpf: Add unwind_goto after helpers
with a callback") does list the same effect for callbacks ("Only fentry
can attach to a callback in which the program can be cancelled."), and
9068ee38c87b ("bpf: Refuse freplace on a function that can unwind")
extends the refusal to freplace.  No later commit restores the old
behaviour.

[ ... ]

> @@ -24024,12 +24060,41 @@ static int check_after_pass(struct bpf_verifier_env *env)
>  	return 0;
>  }
>  
> +/*
> + * A state left a global subprog with unwind_exit or cancel_exit, and the callers did not know. If
> + * the subprog still leaves that way after the pass, as bpf_insert_sites() will see it, did_unwind
> + * and did_cancel go to the next pass, in which the callers expect it.
> + */
> +static void settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)

This isn't a bug, but this comment and the one added in
mark_recursive_subprogs() ("can leave with unwind_exit or cancel_exit")
refer to cancel_exit and did_cancel, which do not exist at this commit.
settle_late_unwinds() and the carry in check_funcs() handle only
did_unwind.

Those terms only become accurate later, with 4faf343a962e ("bpf: Add
cancel_goto and cancel_exit, which only the verifier emits") and
0d9be4be994d ("bpf: Use cancel_exit to leave a frame that the kernel
cancels").  Could the comments describe did_unwind and unwind_exit here,
and have the cancel parts added by those commits?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============4021198008672258570==--
