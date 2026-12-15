Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351810;
	b=DV/1h7xvuL2r89Smbd1M/vRh+Fl8Yu578ZEpsYosb6B25FqFKGXXdpbX9Vme4FJAFVKY
	 2fvn1/ovzDWHi8RAqlALIqT0SmodU/8aj56ewIf2mLvCoxaIJfl0XQutnAAvsvBP+IZjn
	 3u4oTKF6Kg7ac0yE52xPtKu4UG11qerk+t75P+pgHGHXxYHy6ZpGIXIQZc2K6IntNSqga
	 j++hVOWwwx6ZTt5scgTGqkgRJM/vvJ1KY8BKxYeRLika5Wwvv6ofY9BJSZdw1hPWPHhGB
	 htLBBvjodvcXPh0eIyyuZY9PIYK89vUbsGbrW9GwYCBJisXzxvQxAlh7LaqAyBblUXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/y1/1fTSEYDOPSbu0hO0eA5NA8zgEGm3KrZos8pE1Lk=;
	b=lrG9Zy3zzKk++o81McnyjrzEd1S96IogyGBu4+J6Aj7IzZRVG/JwRZaBGhT5qF0hLck6
	 SlpZWO3NotFKOG/kM/sULRQy70puVvVhXVe7xBZzT3YO+KHQ4TrBJ9WaJf0kJ3C3mXx+9
	 HAjN/9Olb+2oIuMf5gSTpoeshKz0gK9q+YI2u3TLafSArV0XXmOd5ZZ0S8bCOvyy1jwN8
	 n9XPcv2T+3zLQ+psZIN7bO0TNrqWLDynwG4UsdML+q5Uya+KDg430k3IX6BrLLr2U6AvW
	 tOj9r1UCBC+DhAYC1hX8KTFtsystNVQzykbekD1OA2rg0iUkd3ByKmCXbY8FpoIgmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntbr08NY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9123606A336
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntbr08NY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A511F01564;
	Tue, 15 Dec 2026 16:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351810;
	bh=/y1/1fTSEYDOPSbu0hO0eA5NA8zgEGm3KrZos8pE1Lk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ntbr08NYjanBChFycBiq0a7o9glfrm+eyDLFl+I/8ZDy/Xhpux+0X7qwTCHsvDA5K
	 bLbPqYiK/jIBTireqO185lH9RSUndjOEon+0kfPXNtPRMJBDWF9AfL8WElJpSl5ULN
	 fAkYhb3kNydKIvUXJ413NMZZIRUaxDkffHRIQ7n2bfOU/PFKt5bb6UmA/8WWbdx5gP
	 J8LDlvMLFCBUCuFiDmY3qEEQfInzGYRAcQA5WEzYEOoN4lyIQVVw6DvDSwagQyJhr6
	 rJkJjJknjSWEhGQ7H5aEkOX589llJQBcTgzwc9RdjmYCLuTC7R58j1n1Zn99bjw30R
	 7StMaqzVvUYwg==
Message-ID: <sashiko-outbox-271070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 1/2] bpf: Add kfunc to read user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261215160747.3000160-2-deparker@redhat.com>
References: <20261215160747.3000160-1-deparker@redhat.com>
 <20261215160747.3000160-2-deparker@redhat.com>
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
Date: Tue, 15 Dec 2026 16:23:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_get_user_fpregs() returns stale FP regs on MIPS and
  C-SKY
- [Medium] bpf: bpf_get_user_fpregs() allocates and double-copies
  aligned buffers
--

commit 13a4e0bb04c613c014f457bd7e5db9302795caef
Author: Derek Parker <deparker@redhat.com>

bpf: Add kfunc to read user floating-point registers

This commit adds the sleepable bpf_get_user_fpregs() kfunc so uprobes can
read the current task's NT_PRFPREG floating-point register set via
find_regset() and regset_get_alloc().

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 2031c37273203..5ed4e9bd135e0 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

> @@ -3459,6 +3460,41 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
>  	return session_ctx->data;
>  }

[ ... ]

> +__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
> +{
> +	const struct user_regset *regset;
> +	void *buf;
> +	int ret;
> +
> +	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
> +	if (bpf_in_async_cb())
> +		return -EPERM;
> +
> +	regset =3D find_regset(task_user_regset_view(current), NT_PRFPREG);
> +	if (!regset)
> +		return -EOPNOTSUPP;
> +
> +	/* As ptrace does, give the getter an aligned buffer */
> +	ret =3D regset_get_alloc(current, regset, dst__sz, &buf);

[Severity: Medium]
Can this return stale floating-point registers on MIPS and C-SKY?

Both architectures support uprobes and save live FPU state lazily on
context switch, but their NT_PRFPREG fpr_get() callbacks in
arch/mips/kernel/ptrace.c and arch/csky/kernel/ptrace.c read thread.fpu
and thread.user_fp directly without flushing current's live FPU registers.

On MIPS, fpr_get() also skips tsk_used_math(target) while start_thread()
clears used_math without zeroing thread.fpu, exposing pre-exec contents.
In both cases bpf_get_user_fpregs() succeeds with a positive byte count
while silently returning stale register values.

> +	if (ret > 0)
> +		memcpy(dst__uninit, buf, ret);
> +	kvfree(buf);

[Severity: Medium]
Can this avoid the per-call allocation and extra copy when dst__uninit is
already aligned?

regset_get_alloc() unconditionally calls kvzalloc(size, GFP_KERNEL) on
every uprobe hit (512 bytes on x86-64, 528 bytes from kmalloc-1k on arm64),
copies into dst__uninit, and frees the buffer even when dst__uninit already
satisfies regset->align.

Because uprobe_prog_run() runs under rcu_read_lock_trace() and
migrate_disable(), GFP_KERNEL direct reclaim under memory pressure can
stall RCU Tasks Trace grace periods while pinned to a CPU.

Calling regset_get() directly when IS_ALIGNED((unsigned long)dst__uninit,
regset->align) and falling back to regset_get_alloc() only for unaligned
buffers would avoid the allocation and double copy on the common path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215160747.3000=
160-1-deparker@redhat.com?part=3D1
