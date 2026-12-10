Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943352;
	b=E/y+D4+gAyC3CH4+3G5fbtZ+vlSLflqtHh/+EYtV6bVEZjL8Eg6oJSd1WUzWky5gttMd
	 ylFOns8s9UCdxar1nXW1Ca9y8W+lAUt1mRDIGNKrRWa4VFjK9kO/Xxqt6edQYcUemgNF4
	 Sx2sDWkJIuSpN1y+X8HdlzAD6teTW3tjkTgkDbVbEJ9r+KVit5l9a15k1LuDdk/QQ933H
	 3ATw6L9/T27k23ifJCWYizQVzACDxzBscRKpqSdwkChDTbbFXNQVsbcBGU92HTBVEWE8P
	 truCbUS2gL8AGFJmnTDZ/XaTpN2DkDBF0gupLEv1huzKuSk9jcBbiIcgOZJc5kSKcMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rxf4yL5a7nhmRh+dxC6b4e+u2YcglSGiEW3nTnONaNA=;
	b=tlk2fW2mgHD9mjp5TBgvZLP8xIUlpF5tbXQEXd78HOSn0Hj8Jn9CERTTbLxmbCkyG35k
	 dL4RMwPmORTYlNXUmbGZf/jqPJo5Uf65Dc1a4PyBoOd0H7YQtEfTHjj2S9pvvkYJKfj2E
	 DqgSnqjPJ4taeSvoLOpPSnTOJ9Bd8XuhkJBbQ289BfD0tLuHBUBshj6XooI++Ni7DL8cx
	 r4ty/02xtAvthkZjpgaHHT0H25J8a8jsZzHXlTghl+63A9HWGBtLVVoV24pdu/kt8OB17
	 vGGpN1YF3K0HLUFJbyY+9Dn+o8+2QgnR1HaRoLeFuUx0YxWuIZcmJq/quOabauNKf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhb109Js;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCB2606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhb109Js
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAAC1F00936;
	Thu, 10 Dec 2026 22:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943352;
	bh=rxf4yL5a7nhmRh+dxC6b4e+u2YcglSGiEW3nTnONaNA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Nhb109Js+qe/qxmBlLW1XpsoZl1QzQspEv0qVw3aU5juQb9m5mVd8+UK9vXAEWdHS
	 ca3UafvjgA2YMVR36GzkOoCu1DoQ8MFjlYLi6mjdETE7FEwhVkKEMVF0P6ubnqgY+C
	 y+Z/rupst8sNZfZtRJ4QwjF9zROmlktKnNRPQ/Y7FwGMC8Vwwe4UQ1HqXQ0GPGM+7x
	 smVFUFsRAiaBTpzuj6vZkuc1i5TLikcL93zTWwD8ISqCl1gsmPy/hjnzDW83vhPcAm
	 z76jUGFRx7IkkwgBZ2emVZYkXk/fzR4P77nsydziETTP51s0LHuNmrb/yG3UWbg2K7
	 mfkAZxnDqD+TQ==
Message-ID: <sashiko-outbox-262181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/2] bpf: Add kfunc to read user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261210223553.2612208-2-deparker@redhat.com>
References: <20261210223553.2612208-1-deparker@redhat.com>
 <20261210223553.2612208-2-deparker@redhat.com>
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
Date: Thu, 10 Dec 2026 22:55:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: bpf_get_user_fpregs() passes unaligned buffer to
  regset_get()
- [Medium] bpf: bpf_get_user_fpregs() reads stale FP regs on MIPS and
  C-SKY
--

commit 5ca520956ad46e3a138c76d291ee4b75819175dd
Author: Derek Parker <deparker@redhat.com>

bpf: Add kfunc to read user floating-point registers

This commit adds the sleepable bpf_get_user_fpregs() kfunc for uprobe
programs to read the current task's NT_PRFPREG register set using
find_regset() and regset_get().

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 2031c37273203..128f5699e1fae 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

> @@ -3459,6 +3460,41 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
>  	return session_ctx->data;
>  }
> =20

[ ... ]

> +__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
> +{
> +	const struct user_regset *regset;
> +
> +	memset(dst__uninit, 0, dst__sz);
> +
> +	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
> +	if (bpf_in_async_cb())
> +		return -EPERM;
> +
> +	if (!IS_ENABLED(CONFIG_HAVE_ARCH_TRACEHOOK))
> +		return -EOPNOTSUPP;
> +
> +	regset =3D find_regset(task_user_regset_view(current), NT_PRFPREG);
> +	if (!regset)
> +		return -EOPNOTSUPP;
> +
> +	return regset_get(current, regset, dst__sz, dst__uninit);
> +}

[Severity: High]
Can bpf_get_user_fpregs() trigger unaligned kernel stores when a BPF
program passes a byte-aligned dst__uninit?

get_kfunc_arg_type() classifies dst__uninit with dst__sz as
variable-sized ARG_PTR_TO_MEM, and check_func_arg() skips alignment
checks, so a program can pass an odd-aligned stack or map pointer.
__regset_get() hands that pointer directly to membuf_store().

Because membuf_store() performs a direct typed store, NT_PRFPREG getters
that use it (such as riscv_fpr_get() on RISC-V without
CONFIG_RISCV_SCALAR_MISALIGNED) can Oops the kernel.  Since the kfunc is
KF_SLEEPABLE, regset_get_alloc() or an aligned bounce buffer would fix it.

[Severity: Medium]
Does every uprobe-capable architecture's NT_PRFPREG getter actually save
current's live FP registers first?

MIPS and C-SKY both enable ARCH_SUPPORTS_UPROBES and HAVE_ARCH_TRACEHOOK
and save FPU state lazily on context switch rather than on trap entry.
Their fpr_get() callbacks copy target->thread.fpu (MIPS) and
target->thread.user_fp (C-SKY) without flushing live hardware registers.

On those architectures, bpf_get_user_fpregs() returns a positive byte
count while silently supplying stale FP values from the last context
switch (or pre-exec thread.fpu contents on MIPS, since fpr_get() also
omits a tsk_used_math() check).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210223553.2612=
208-1-deparker@redhat.com?part=3D1
