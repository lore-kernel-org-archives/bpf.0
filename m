Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250063;
	b=DDwx7pSzP4NsdcSZ+di1rExv+mF0cbVCE7HnnhxrEU2uGe0ioI2V0jbrTl+PyGK+eTnN
	 /nwgFzc5cVv87+mRCinVws0r9bxSZpFBWyziJ2GTFOyR1xmSpGAKWzo3zcWTtXUtQ9MiH
	 9hEIAIcDGXDkfPjl+LGJ/UQ6j5MP0Tau0qS751nNHSYaVWpdqH3piTMzQ+3apo6r2DvBl
	 8IYXwpMD8OtvtvHGkARRNz01KBbIO9KvKuJbbWTvTBlu5t/iZI7vhegu7q1+X0MdQ7pmI
	 a2MwZBgWGl1HwE1KxHfZkZD5zmixMr9650FbtTt0iLIVgVudhkBIpxJ8L/5Ak/EHPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250063;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=0DYssPcBI8+jZtmfnQ6fgoiq34E5VU7zbUkUFgv1Ct8=;
	b=AIr7AiUZ6Njs3/Gs5vEpVK14LElM2dPvOcVPwzb7vNHfLh2UCDYfoH2uWVb49+NOEsLd
	 R472c3axDyPDXeBPDWg7wVus96FHZCqiuqeNEbRm6f4OrHu2azHWWdy7IcsKOXk4LUQxs
	 7/4sXbBdco7+oJ+plRcH0a1vM1Jr66EEyQUF3MJ9C+Y4NC985/GbWYk6ac9IMJM2FuUaf
	 cLdhfHHlPR4BgKshwbUJAKyTLfWgsZ8YGtRZ6JsTm5ngaYEksBLapc/7ScnRqAPIf2zKA
	 rBt2KVreUCO9JaSHhTIQzEwepflC7Oo7uipB/pfjL8HzIxC6jvT+yQV24lq67d+LxJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1sZsU6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93FB606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1sZsU6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7C01F00893;
	Wed,  2 Dec 2026 22:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250062;
	bh=0DYssPcBI8+jZtmfnQ6fgoiq34E5VU7zbUkUFgv1Ct8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=K1sZsU6uTix4Z+NTdTxpOUF8VSXLX0tR9Mu6uQv9puILKl6yJJEZtg3NFg9XxE327
	 8B6TCvqLw0nUNIjvKdTMY2cu5SFmNqHV39zI0KNCKGLIDiFGQpARs5diVsEvx68p6f
	 99ogfo5rjGcdMPFJv/GGtSLjfyv5Z8HrZpm8HHHhaxppanjVaoJC47AoWPfbqz7WNB
	 exlVVB7uGMtDg8gcTUQL6lTifNGxLWBllecMRCkZmm2RTUvWVVF48Dg/IekFVoGUmj
	 41zEt5+MohDQhVSEm1QZpGzsx82FROlul9fIpobCu5kaP10UTuntnRYEsGk9khenHd
	 Yj64Kz3bD40dg==
Content-Type: multipart/mixed; boundary="===============6797614475349340429=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a40934f95e84ffb049303cc4f6a78262c010a01065dd6c89bd55b4dff469422e@mail.kernel.org>
In-Reply-To: <20261202212743.647706-4-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-4-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH v2 bpf-next 3/7] bpf: Generate landing pads for many main programs
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 22:21:01 +0000 (UTC)

--===============6797614475349340429==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Generate landing pads for many main programs

TL;DR: Comment only: the try_more() comment saying step 3 runs once per load
looks out of date, since handed_back is now reset per main program; the commit
message may also need to mention it.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -25286,6 +25312,8 @@ static bool try_more(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
>  		return false;
>  	env->handed_back = true;
>  	for (s = 1; s < env->subprog_cnt; s++) {
> +		if (initial->subprogs[s].proven)
> +			continue;
>  		owned |= initial->subprogs[s].owns_args;
>  		initial->subprogs[s].owns_args = 0;
>  	}

[ ... ]

> @@ -25513,6 +25562,7 @@ static int do_check_mains(struct bpf_verifier_env *env)
>  		env->max_cost = max_cost;
>  		env->max_mem = max_mem;
>  		bpf_flow_new_main(env);
> +		env->handed_back = false;
>  		err = do_check_all(env);
>  		if (!err && env->main_cnt > 1)
>  			err = check_proven_mains(env);

This isn't a bug, but the comment above try_more() now looks out of date:

 * Steps 2 and 3 happen once per load. They need a callee that released a
 * reference which its call had in a register ('could_take_refs'), ...

With env->handed_back reset for every main program in do_check_mains(), the
guard in try_more() no longer limits step 3 to one time per load:

	if (!env->ref_conflict || env->handed_back)
		return false;
	env->handed_back = true;

Step 3 can now run once per main program, and only for subprograms that
are not already proven.  The do_check_all() shortcut that is gated on
!env->handed_back is also re-enabled for each main program.

Step 2 is still once per load, since env->takes_refs is never cleared.

Should the comment say that step 3 happens once per main program and skips
proven functions, and should the commit message mention the handed_back
reset?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46979206999
--===============6797614475349340429==--
