Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566557;
	b=s6NgnHIn+mbRWaYZwAR1Eh7/RGj/Hcea8skb3S+1A/AwDurmrAhNVvw+Ps0vUot5GqzI
	 KVNtQZ7+1akM7qXtvnTaIGYPUUyAT1bURh+vlb+nuabWE7puNGSI865NPdaHAJYtDyVSU
	 02VM/8O9uBOyOsn5gptHpSH3D85hIvaR1hZPHh6B0WYUGhxZSEmUfBqoT+s7/Q9x3JWPI
	 yJDkEblhetMRCqSdNhAbj7OINFNy0xgCWfJe/VaIGuW2GaZKds6/ZNzPhvBvxYDuThxEt
	 G/M+MHW4GGtz7EHXPzDf1ltT9ckYOQrbN8TLil40wTiCHOwINNXVhLwWl+ctp+U2T6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566557;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=eXnugT/oREdSyEymu/sE4v56tAjTw1Kb12O1ajRFGHc=;
	b=ZZwEEq7KCgNLhX+XD9Ee3m6Ou8CpuP1cZwohJSV70eYWR8UoNYHeaQBGPm4tZ9ik3XEE
	 W2B9k6HFlzCKKtyRQ0XEOvtK3MAOCkWuKOy7OjOYUOwUtSzqACqvhWShQ3UpNmkYpyqc7
	 ln2XpzCFfw2CWtU1tZtVKWiJa9zia6dZEF4YqbXsoaoAZkHVfIvmMFQ9+AHq49UmXFwtZ
	 LEBazFBziaHniYuDIF/jWpyCO1uwBAU+PWAFKMaohwTeD4/I3J/vCE3jhytmZzYhbqnEh
	 0meE2ktkMqIcrgG8d+GIPkrOHZvfDdgvugGXALI29uvaUSBJmWSnrkvGgLU+nSPH7Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFwJELMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC96606A683;
	Tue, 29 Dec 2026 17:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFwJELMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3761F000DD;
	Tue, 29 Dec 2026 17:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566557;
	bh=eXnugT/oREdSyEymu/sE4v56tAjTw1Kb12O1ajRFGHc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YFwJELMQTxi6R5i2h4BVp2Ei4rFczDAes6wgQ6gnBBfeOrLZwxq6tvQurHKxlrdOw
	 aTaKOXSdIcHiFdMQxUnf94T8bFwuLjRr2PnVENfcf4fwSjzWwviMfg2IPUDcxX/JdQ
	 6XuVjLEWBJClbAeq5NrsXca2AiMtNETwBOqBxUAIP9/2VFE1TWXKzlM6A68sqD108i
	 dUEc4J+88+ACxBhwqnBkdhYsb6YsxkmNvVEt58uYykd93wNZ0k0Vlo+o3zRA+pcQ9B
	 2GDiCh9LMesomoXhFq4+y8BMuxuwm0qKCuPlt9C7OKFbh2rvRvha1T7/uBMWHoBsWL
	 lulDde35hWM1A==
Content-Type: multipart/mixed; boundary="===============5690910310820084182=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0e80d4906c45575ed46e20bca3d29832c959ce59bfc30478ad36bced86ab0fce@mail.kernel.org>
In-Reply-To: <20261229170450.1029249-1-utkuerol71@gmail.com>
References: <20261229170450.1029249-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf v2] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,luke.r.nels@gmail.com,xi.wang@gmail.com,pulehui@huawei.com
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bjorn@kernel.org,bpf@vger.kernel.org,linux-riscv@lists.infradead.org,utkuerol71@gmail.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 17:49:15 +0000 (UTC)

--===============5690910310820084182==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT

TL;DR: Nit only: in the RV32 tail call JIT, the comment "tcc = temp_tcc;"
below the new counter decrement looks stale and contradicts the new comment.
No functional issue is raised.

> diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
> --- a/arch/riscv/net/bpf_jit_comp32.c
> +++ b/arch/riscv/net/bpf_jit_comp32.c

[ ... ]

> @@ -823,6 +827,9 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
>  	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
>  	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
>  
> +	/* The tail call will be taken, so consume one from the counter. */
> +	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
> +
>  	/*
>  	 * tcc = temp_tcc;
>  	 * goto *(prog->bpf_func + 4);

This isn't a bug, but is the "tcc = temp_tcc;" line in the comment below
the new decrement still accurate?

There is no temp_tcc in this function any more, and the code under that
comment only loads prog->bpf_func and emits the epilogue.  The new
one-liner says the counter is consumed by the addi above, while the
following comment says it is done by "tcc = temp_tcc", so the two adjacent
comments describe the same update differently.

Could the stale "tcc = temp_tcc;" line be dropped or folded into the new
comment?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52575150334
--===============5690910310820084182==--
