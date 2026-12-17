Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530604;
	b=V+WScXm3Mtqye0Q047ViTuzZ93REJmiai8UuYrJK+vF/sXDN4RZkxghUnzOgaLzSSjxu
	 9emY45enXouIVof/Jrq/XSGSaXYedV5C5hxDk+jNStH8YU1sgtiv4ojJK8ogcd5MNpdiS
	 cVrQK18xfTdE6knloqKKUJRTUWnzny/OUMx4fedz4m1s7B4W7/UESFfQXP3AdG82CiGOC
	 Gvf0S5wXZcJz9doO7ch1dIDmPV37AEXx8Ub5qAJwGdzCj8QZLgaibKOzY0oo2oTiZ+6Iq
	 8ppjKIFXxJkUh58GyXCEFfJwLuAIXg3AuTXKJk8/Gc5nbVY8diMD7yJ/fXRqzLVAoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530604;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=N3r6vJnt9VhI9rutVulypi4rnXy7lKNkSdyGEtYMUT0=;
	b=ZL2xPz/L/VAhyBV0owzX16K2pG75Ig6en6s2Y7teBaBCsThX7XBrUabuYLVJR808A7UW
	 GxtWsPCiVcnIny3HHHy577J/5iuEEjiQhCV2O60wZovp1xX5CtmBLB/253TrfgnzWw7gc
	 anLZeOyQDYBoeYzAc49JiKEvE5TvoAymgBNXc5E8uowmx/J4myWz55xTP9dRszJmdMqM8
	 3XRZnB2IyaBCNtUv6K5En/wA+qxeCzg0v+M6czSzRbznZ2sd/YBx6YdDfWfIee1XDddk2
	 tXiNDODbtVZPONZXDuMQP0UVVX8O2At4P6sCZIakXTtWkXSRNNeLbo+x8TZA5vbkX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXcgfmmS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B046606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXcgfmmS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79F71F000DA;
	Thu, 17 Dec 2026 18:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530604;
	bh=N3r6vJnt9VhI9rutVulypi4rnXy7lKNkSdyGEtYMUT0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OXcgfmmSn86Cm7F/C25hu4LSDYwvr2FYj/DXJ/peeS75bHniVRU2kB1ZrCJCnYmQj
	 IbC3c6eLzfsrgTtJ7lU6pskhMjCqJ8jJakX2syMTLuED6yEbjd069fMeG0gKWOOaln
	 NQlsq3rpnLlTR+oXFBKW215AygNSKYzGK7iYuxOGJhtQ2NR21foopmAcMyzugPfw/R
	 dcgbfEzZ//amm2nUtLKqAVLptneK+AHV+u4s0t4DGdn4qQsB1eVvbeLgOF4CS+5W6W
	 B0wDdg3CF8qlHMA+9AhKrOISqOonwkD3CyD8kGNT0FZgl6gwMwdOEn22aSR/jeXieu
	 nu8qid+aPlo8A==
Content-Type: multipart/mixed; boundary="===============7643920499964867372=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <55b6d36130ea51378c6493f94b3055c50def2335c54cef78307b44ce35c2eefd@mail.kernel.org>
In-Reply-To: <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com>
References: <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 01/36] bpf: Allow the atomic exchange instruction on kptr fields
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:22 +0000 (UTC)

--===============7643920499964867372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Allow the atomic exchange instruction on kptr fields

TL;DR: Nit only: the fault_edge comment in struct bpf_func_state wasn't
updated to mention that releasing a caller's reference now also clears it.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -11526,9 +11634,14 @@ static int release_reference_nomark(struct bpf_verifier_env *env, int id)
>  	struct bpf_verifier_state *state = env->cur_state;
>  	int i;
>
> -	for (i = 0; i < state->acquired_refs; i++)
> -		if (state->refs[i].type == REF_TYPE_PTR && state->refs[i].id == id)
> -			bpf_pad_note_release(env, i);
> +	for (i = 0; i < state->acquired_refs; i++) {
> +		if (state->refs[i].type != REF_TYPE_PTR || state->refs[i].id != id)
> +			continue;
> +		bpf_pad_note_release(env, i);
> +		/* A caller holds less from here on, see check_arena_site(). */
> +		if (i < cur_func(env)->entry_refs)
> +			cur_func(env)->fault_edge = false;
> +	}
>  	return __release_reference_nomark(state, id);
>  }

[ ... ]

> @@ -22540,8 +22653,9 @@ static int check_may_goto_site(struct bpf_verifier_env *env)
>   * A program can have thousands of such accesses. So nothing is recorded where no state holds
>   * anything: the landing pad releases nothing. If a state that holds something comes after states
>   * that passed without a record, the pass is repeated and all states record, see bpf_pad_visit().
> - * And one cancelled copy of the state serves a stretch of insns without a call or a store to the
> - * stack of a caller ('fault_edge'), because only those change what the caller gets.
> + * And one cancelled copy of the state serves a stretch of insns without a call, a store to the stack
> + * of a caller or a release of a reference of a caller ('fault_edge'), because only those change
> + * what the caller gets. The exchange insn of a kptr releases without a call.
>   */

This isn't a bug, but the comment on the fault_edge field in struct
bpf_func_state (include/linux/bpf_verifier.h) was not updated along with
this one:

	/*
	 * A copy of the state was cancelled at an access to arena, and the
	 * frame has made no call and no store to the stack of a caller
	 * since, see check_arena_site()
	 */
	bool fault_edge;

Since release_reference_nomark() now also clears fault_edge when a
reference of a caller is released, could that comment mention the release
of a caller's reference as well, so the two descriptions match?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============7643920499964867372==--
