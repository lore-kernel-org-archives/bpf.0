Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897109;
	b=BjR9c2dkpbUaSrTXimdQGOLqp1F3pwoUDWUf+7ypBv62I6b3Bb+T4nRG8Jp4DRipRum0
	 KcRhYUt+eVg4saJtbAlR9Ts9sj1gtlv6QV/HwZoyqqPXFYSURjX+ZBM0ZKm4J2imsnH9r
	 zf4KbXnblV+VxRqdTmrwiphTg8UuskNBdD6KJXkdihPsow8ZA93RFiCH4CieWXsmMHzKW
	 Kn1G6OSp86DosjloUMoX6dMwe0KCA1hiH3Xhj4gOdXABnkJywTvLcYLVsyl5VvEeRcuO6
	 B1TgwNjvnptt0lepU26/1lAXdyjgcy4ApXfWshLCU8ub+OYTVcEmzJCiWQ+CdLTdqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897109;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=j26v4xTuSwaa9+WxIKXcmjmq6q9UucgNo3qdWCJjmrk=;
	b=fO7pBsl+pRYM7FjqpiNqiHFa5t4ncKsRHlPiIx0hQy3Kkh4Los3RW/iWtdKK99N+l8Di
	 fMFQk+91vN+I5wR/cBsdSGp/aGtk2HSnyJtH71N66Kwdu1Y2lXmkDtXj0EwmpZXGrzCov
	 I0q5iC4KpiG62EqBo1Y1z+T0isuPpmAhr5gBsBzvx2agk6Kfed2jUBoY0mq7tm+NMUqud
	 XpzjRNZU3M/Cm0ksFnatIsx8/m5VrTAL65lHaI6xhqfZn9h8y3GsMZ1YO28Q8ZH1ypBs8
	 q4yegxqyght4S9miGBfYIYprtEtvydSO8iIyxMmgkTLBnjPy+/2Ca4so2r4GREyHGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dErsFCiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B704F606A333;
	Mon, 21 Dec 2026 23:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dErsFCiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4281F000DB;
	Mon, 21 Dec 2026 23:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897109;
	bh=j26v4xTuSwaa9+WxIKXcmjmq6q9UucgNo3qdWCJjmrk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dErsFCiT41br5Jfa4oZwE1NA52iPaSA6yTXh2kLjVbDYAZ9EaL+H+lOn67dNuz6FZ
	 MyoJTpWFHCUix6xjJAAFkNzGna7N0wmJq1nN6rIO/wErkKZJ09JDmxJTp0lfyDiOL+
	 71r4kdyMXGRSTxbVZDr5JpJIIDRqlcJrvRSKLAugpRoo3w41sQgYSPi7CBowGhN6d7
	 Eczd2Amsfg5PuDwgN5WqEGJeWj/fGIXKTyoROHBKN9LtQfKiw6cl9yDvHq333hxNgf
	 wj2AcilhfZ/Ag2ppOZhVmMrsigzSlfZkzk5afJkW0uYnG3kzMCpvOmUTG3pONN7lDP
	 NtJ4/xWNekaBw==
Content-Type: multipart/mixed; boundary="===============1639307182375671596=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e852a48602613865b4838a5e5b2122208ac5aab7f737398e04992f25b1889881@mail.kernel.org>
In-Reply-To: <20261221231643.4148390-6-priya13swarn@gmail.com>
References: <20261221231643.4148390-6-priya13swarn@gmail.com>
Subject: Re: [PATCH bpf-next 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,sdf@fomichev.me,netdev@vger.kernel.org,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 21 Dec 2026 23:51:46 +0000 (UTC)

--===============1639307182375671596==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Give the union of spilled scalars to a stack read at a variable offset

TL;DR: Nit only: the comment above check_stack_read_var_off() may now be
stale, since variable-offset 8-byte reads of spilled scalars are now detected
and unioned. Could it mention that case?

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -4503,6 +4548,10 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
>  	if (err)
>  		return err;
>  
> +	if (size == BPF_REG_SIZE &&
> +	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
> +		return 0;
> +
>  	min_off = reg_smin(reg) + off;
>  	max_off = reg_smax(reg) + off;
>  	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);

This isn't a bug, but is the comment above check_stack_read_var_off() still
accurate after this change?

 * As opposed to check_stack_read_fixed_off, this function doesn't deal with
 * filling registers (i.e. reads of spilled register cannot be detected when
 * the offset is not fixed). We conservatively mark 'dst_regno' as containing
 * SCALAR_VALUE. A fixed offset gets here only for a part of a spilled
 * pointer, see check_stack_read().

With this patch, an 8-byte read where every possible offset is the start of
a slot holding an 8-byte spilled scalar does detect the spilled registers
and returns early with their union:

    if (size == BPF_REG_SIZE &&
        mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
            return 0;

mark_stack_read_union() reads ss->spilled_ptr for each candidate slot, which
is the case the comment says cannot be detected.

Could the comment mention this spilled-scalar union case, and that it is
limited to 8-byte reads of full 8-byte scalar spills?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50924760826
--===============1639307182375671596==--
