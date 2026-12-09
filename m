Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842240;
	b=Rkf8uB8C7gOVK14QYAmlfTtMZjtjc3wGoWTam+uR+RYmQubIZFpUN1pBL5uq5wbPTuCR
	 QKikmDVd4nfJN0mAS8UfC2YwjeneXYQbf8iMx2QFKUQY6NjI3zf/goUFD9EjeT1lFQnYQ
	 JKMIRmD6xkCWf2Z0LjZlXz1YjQ2GKTR0WvPOK7StXtReGJAZ9MKb+kgBMPmhr9AidbJGA
	 hNhwSBdmgpMpo0qLir+pXKsNgRcDA0ya494V3xCp3aNV31OUjEgiIRb+c4lSkJZVdox5L
	 1VzlgZ0vi0KSwCidH/A4O/qXuxeUzKnxiX4Bu/kaGis8ExH7jFVubK32X3BMae/zy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tp5gs45GRCAJMWOPUoIfNu+Vqzm35TMJ2PBWbWn6LHc=;
	b=WhrIgzrfZvZmG2sSIKeLCr78BD3E/xrILwqwaPfsfoHsZuyc/ny4Z2qLysyc0+p0n1Ua
	 Y5Qnh1unjmCLY+aJnqxNolM0ly6hxhRUVnOozPCpZK6Qu5wmNFd6CCgPCtFEWIVhHUMBI
	 kvzY4OA5AlgQvwY3RbPfnS/ZAo6L1IFF9uD6TGBCIj3k1XUmIZ++BYSwCuY1x4V4ylKIo
	 0oJna9b0A31hF9ZwFgcDwo+R7UiT07ZR09Lk3uiG+sT8042e1laaJKabqwFhQSsvF4a5q
	 1jjfbRtaecl+GylcdMJIiEO0J+wEkr6wI4dYpLRlipY7ygqN/rLfd03gEVXHFx6RSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMhWK7P+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE405606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMhWK7P+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810EB1F0092B;
	Wed,  9 Dec 2026 18:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842239;
	bh=Tp5gs45GRCAJMWOPUoIfNu+Vqzm35TMJ2PBWbWn6LHc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bMhWK7P+B+xK7Sz/bLaRoAmUWxmVhVDFJPHhsRVVMblgQL1KQycxV5bo+rpykivTv
	 XULhdFM8B2emou3ohQixF3KhnpA+PRIuJSyrFoH2i2grxEKXydzjC0b3YfptoaTr8m
	 tqmwZD7N7jScUXq9Dp33wg9kElcxL3TI7se7tHdM2AXs2IOXs44yFDc9cJ3/HbKLqF
	 Ivvfa6+nywG4WwIYaNZ3qPO/t/7763BZ2BWYpBnbsHaRzE5ZAcsM6yIvDB+Rw9QsNF
	 PAPlJXXW+jOcDdlN6oif9MIFuUpFFDZ0fX+v+LchODwavh5KV7nkP5ICo5uKtiHFT7
	 uGlayBUpom8Vw==
Message-ID: <sashiko-outbox-259392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261209182601.2492487-2-deparker@redhat.com>
References: <20261209182601.2492487-1-deparker@redhat.com>
 <20261209182601.2492487-2-deparker@redhat.com>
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
Date: Wed, 09 Dec 2026 18:50:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: bpf_get_user_fpregs() returns stale FP regs on MIPS and
  C-SKY
- [Medium] bpf: read_user_fpregs() buffer too small for SPARC64 compat
  regset
- [Medium] bpf: read_user_fpregs() hardcodes NT_PRFPREG, breaking ARM
  VFP and IA32 SSE
--

commit 480ce5874af46f920cae0ecdf640efcda8d69483
Author: Derek Parker <deparker@redhat.com>

bpf: Add kfunc to read user floating-point registers

This commit adds the bpf_get_user_fpregs() kfunc so uprobe programs can
read a byte range of the current task's NT_PRFPREG register set.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 2031c37273203..1af6eb1ae8031 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

> @@ -3459,6 +3460,75 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
>  	return session_ctx->data;
>  }
> =20
> +/* Read part of current's NT_PRFPREG regset, as PTRACE_GETREGSET would. =
*/
> +static int read_user_fpregs(void *dst, u32 size, u32 offset)
> +{
> +	const struct user_regset *regset;
> +	elf_fpregset_t fp;
> +	u32 end =3D offset + size;
> +	int ret;
> +
> +	if (!IS_ENABLED(CONFIG_HAVE_ARCH_TRACEHOOK))
> +		return -EOPNOTSUPP;
> +
> +	regset =3D find_regset(task_user_regset_view(current), NT_PRFPREG);

[Severity: Medium]
Does hardcoding NT_PRFPREG prevent uprobes from reading hardware FP
registers on ARM, AArch32 compat, and x86-32?

On 32-bit ARM, NT_PRFPREG maps to fpa_get() and returns zeroed legacy FPA
emulator state, while live VFP/NEON registers are in NT_ARM_VFP.  On arm64
AArch32 compat tasks, aarch32_regsets only defines NT_PRSTATUS and
NT_ARM_VFP, so find_regset() returns NULL and bpf_get_user_fpregs() always
fails with -EOPNOTSUPP.

On x86-32 and IA32 compat tasks, NT_PRFPREG returns only the 108-byte x87
state, leaving SSE/XMM registers in NT_PRXFPREG unreachable.  Accepting a
regset note type or selecting the architecture's FP regset would allow
uprobes to read these registers.

> +	if (!regset)
> +		return -EOPNOTSUPP;
> +	if (end < offset || end > sizeof(fp) || end > regset->n * regset->size)
> +		return -EINVAL;

[Severity: Medium]
Is sizeof(elf_fpregset_t) large enough for 32-bit compat tasks on SPARC64?

Native elf_fpregset_t on SPARC64 is 280 bytes, but for a 32-bit compat task
task_user_regset_view() returns user_sparc32_view where the NT_PRFPREG
regset is 396 bytes (99 * sizeof(u32), matching compat_elf_fpregset_t).
Any uprobe reading the full compat regset or a range ending past 280 bytes
fails with -EINVAL instead of matching PTRACE_GETREGSET.

> +
> +	ret =3D regset_get(current, regset, end, &fp);

[Severity: Medium]
Can regset_get(current, ...) return stale FP registers on MIPS and C-SKY?

Both architectures support uprobes and save live hardware FPU state lazily
on context switch rather than on trap entry, but their NT_PRFPREG getters
read saved thread state without flushing live registers when target =3D=3D
current.

On MIPS, arch/mips/kernel/ptrace.c:fpr_get() reads target->thread.fpu
directly without flushing live FPU/MSA state or checking tsk_used_math().
On C-SKY, arch/csky/kernel/ptrace.c:fpr_get() reads target->thread.user_fp
without calling save_to_user_fp().  In both cases bpf_get_user_fpregs()
silently returns 0 with stale register contents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209182601.2492=
487-1-deparker@redhat.com?part=3D1
