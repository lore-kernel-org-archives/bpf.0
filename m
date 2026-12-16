Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426218;
	b=V9MWSOMVgOolbfAVXzypPK4ZljBOEVz53R4RegU9j3lS7src7yArJW7MtEvgvBhVp7pN
	 h/b0q59PM5QsUS1hcC8tbCgieHpq4t+FQ7jgHr8YWVoKj5BkHWje+t8xXAIhiuiu6ZII1
	 qWvaPSG07M2zUXnxzpKLIW2ssDQvwEBHi5pk7IeRP8HkAtrrRYeKYA2pldZEPdUZXLknx
	 KCzyb3Twky0lMJM+qybSvVZaAcnV80WUqR0ClaScd1LZnxihiqLC+Wd9f/yiO5MWl/Hko
	 ANk470741t1pclJr1U5vOZzEnlVR/+fOaWvUXbALOxGeUCPDAcr3qOaof0+nAGSnaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+6qfWEw5csUCcemjbzCuKv4a5evDFWUAvgzFBUQ0yxY=;
	b=5RVNwIYlgOGKrbbm+WrTOREivvsNovZn464GYpcZE3sWuZQBvm8I6GieXeoAS3svmPAa
	 b/CY0gsMddKJPWEqtn07ZdiMQvXkZ7ZxJsbSg5zTxD5hRfwDy+84tE8rCfF7uUioOwLxk
	 59bLAkSX3aIvrBhTVs7C45pzS5YwsyUhQ1LeKTZqQumnZ5uZNTtHMZlbk4tUGaQq8esdt
	 0FtJNWBcpfeKOLLZStYMsEF6Nx2hsrmPClojCGPlq1MpZEMT0SVtEcd9jJqYtlNq534g6
	 hSlFmekiFZ9c6xjV8HtEpKYPAIEuNL8A0oD/9FYbQGHKykul8irNQKTNiwpdc3s508A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G1jtlX3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF2E606A320;
	Wed, 16 Dec 2026 13:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G1jtlX3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15981F01569;
	Wed, 16 Dec 2026 13:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426218;
	bh=+6qfWEw5csUCcemjbzCuKv4a5evDFWUAvgzFBUQ0yxY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G1jtlX3aBreGOGBSCKh4+dmkq09obBrihxDvKmxgVZ2S3AIHRGnzHDweENSmGGGJS
	 uV7UASc4uaOUKgldyMGro98NKVbMl5xqIm7n0MnFfpL7st73xlLa9vL7LN3UTiKvg3
	 UbD0rLg6WWrKkNAIiyzbZ6M8eFZJgMbjbfrVjzJk=
Date: Wed, 16 Dec 2026 13:50:55 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Wijnand Modderman-Lenstra <maze@maze.io>
Cc: stable@vger.kernel.org, bpf@vger.kernel.org,
	Eduard Zingerman <eddyz87@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: Re: 6.1.y: ld_abs subprog exit backtracking fix (CVE-2026-98085)
 missing
Message-ID: <2026121643-uproot-bloomers-0124@gregkh>
References: <c38806ca-f061-4315-955c-b42e101105e5@maze.io>
 <2026121549-eclair-swear-0013@gregkh>
 <3cb42c1d-b03d-4ee9-a7ad-d57fa97e8fc3@maze.io>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3cb42c1d-b03d-4ee9-a7ad-d57fa97e8fc3@maze.io>

On Wed, Dec 16, 2026 at 12:40:30PM +0100, Wijnand Modderman-Lenstra wrote:
> 
> On 15/12/2026 18:06, Greg KH wrote:
> > On Tue, Dec 15, 2026 at 05:49:39PM +0100, Wijnand Modderman-Lenstra wrote:
> > > Hi,
> > > 
> > > 6.1.y has carried commit ee861486e377 ("bpf: Fix ld_{abs,ind} failure
> > > path analysis in subprogs") since 6.1.183, as de1055e7f9e6. It does
> > > not have the follow-up 387b1baefbb7 ("bpf: backtrack_insn(): Handle
> > > ld_{abs,ind} subprog exit edge", CVE-2026-98085), which went to 6.6.160,
> > > 6.12.114, 6.18.57 and 7.2.7. I assume it was left out because it does
> > > not apply: 6.1 has no backtrack.c, no bt_subprog_enter() and no
> > > per-frame backtracking masks.
> > That is correct, so what exactly is the problem?  Please send a fix for
> > what you feel is needed.
> 
> The 6.1.183 backport de1055e7f9e6 taught check_ld_abs() to model the
> ld_abs/ld_ind subprog exit as an implicit return, but backtrack_insn() was
> never taught to stop there, so when a register other than r0 is tracked, the
> walk crosses that edge still in the caller frame and reads the callee’s
> insns as the caller’s, so the caller’s register is never marked precise and
> differing states can be pruned (the unsound-pruning half of CVE-2026-98085;
> 6.1 can’t hit the oops, having no frame index to underflow).
> 
> Upstream’s 387b1baefbb7 switches frames, which 6.1’s backtracker can’t do,
> so the patch below falls back to mark_all_scalars_precise() for any
> ld_abs/ld_ind that can reach the implicit exit. Built and tested on 6.1.195
> (x86-64).
> 
> Cheers,
> 
> ~maze
> 
> |
> bpf: backtrack_insn(): fall back for ld_{abs,ind} subprog exit edge [6.1
> only]
> Since the 6.1.183 backport de1055e7f9e6, check_ld_abs() models the hidden
> "r0 = 0; exit" of an ld_abs/ld_ind in a subprogram as an implicit return
> to the caller, but backtrack_insn() never learned about that edge. For
> ld_abs/ld_ind it returns -ENOTSUPP only when r0 is in the mask; otherwise
> it returns 0 and keeps walking, so it crosses the implicit exit still in
> the caller frame and reads the callee's instructions as the caller's. A
> callee write to the tracked register is taken as the caller's definition,
> backtracking stops early, and the caller's register is never marked
> precise, so states that differ in it can be pruned. That is the
> unsound-pruning half of CVE-2026-98085. 6.1 cannot hit the
> __mark_chain_precision oops that upstream 387b1baefbb7 fixes, because it
> has no frame index to underflow.
> 6.1 has no bt_subprog_enter() to switch to, so fall back to the existing
> mark_all_scalars_precise() path whenever backtracking crosses an
> ld_abs/ld_ind that can reach the implicit exit, i.e. one in a subprogram.
> subprog_info[1].start is the first instruction past the main program (and
> the end sentinel when there are no subprograms), so the guard stays false
> for the main program and for straight-line programs.
> Reaching precision tracking needs CAP_BPF.
> Tested on 6.1.195 (x86-64). With the v7.3
> verifier_subprog_precision selftest ld_abs_backtrack_both_paths (callee
> "r7 = r1" changed to "r7 = 0" so the mask empties on the callee
> instruction), backtracking the implicit-exit path used to walk into the
> callee and clear the caller's r7; it now stops at the ld_abs and falls
> back, and the program still loads. On the v7.3 verifier selftest corpus,
> the 1515 cases that completed on both patched 6.1.195 and stock 6.1.194
> gave identical results: same verdict, load outcome and errno in every
> case.
> Fixes: de1055e7f9e6 ("bpf: Fix ld_{abs,ind} failure path analysis in
> subprogs")
> Signed-off-by: Wijnand Modderman-Lenstra <maze@maze.io>
> ---
> kernel/bpf/verifier.c | 9 +++++++++
> 1 file changed, 9 insertions(+)
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -2720,6 +2720,15 @@
> */
> }
> } else if (class == BPF_LD) {
> + /* An ld_abs/ld_ind in a subprogram has an implicit subprog-exit
> + * edge (see check_ld_abs()) that this frame-less backtracker
> + * cannot follow into the caller, so fall back to marking all
> + * scalars precise. subprog_info[1].start is the first insn
> + * after the main program, so the main program is unchanged.
> + */
> + if ((mode == BPF_ABS || mode == BPF_IND) &&
> + idx >= env->subprog_info[1].start)
> + return -ENOTSUPP;
> if (!(*reg_mask & dreg))
> return 0;
> *reg_mask &= ~dreg;|
> 

This obviously can not be applied :(
