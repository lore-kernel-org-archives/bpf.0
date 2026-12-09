Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793037;
	b=XVQinEljTLz4gzz3biWs9eF/qckznkS28qwZGtps/dg4+chnM0F3jkasCmcGzdSzfUrk
	 q7XZ42lTZId4EcdYCDPG24y8o2W2nJLaQiT/9h0M6PMr0h20Z8uICSoWGjvadbLpLENEm
	 jhztFOBk37IGFnuOTeDm4JyNF4AzssJ+d5BX2a+A7e9Lx2PzHLjsKgK2ypmdS3HAzyoYy
	 +RTk1P9yxqn5NE8mMNdR4SoIrA8J3JmdfBZnLAPw/miXuhK+gdlLQ+Pkjxa9GC/++Ur4y
	 OMqXphHA5Gz79sWkBFJjebfO98DH0jzjtj5lCJdmvSdX6N1+veCFPmH51FIdBpBGd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1BPM8JYTlBNoeUO6JEA4io10A9v1PikBKVBC5wgaPIY=;
	b=jstllaLp+4p0BDpOkv7r3ZXgIuKCGJz8FkVhcuy4qK8KpSkLvwYjWaTjAzEVWSV1FaHs
	 BtYVcubmgUU9JMe7v3yZd/Jy53WzBUlX9WOpyQdj6mi1xd+UxGELCqv7lOl3d0yZaJo6h
	 PXK0AQEMZ8Tz45QeST3DgoTi/yk1HZd+C3xCoooCwc0u5trqDf834kAQy2RkGvHaHYnlM
	 ZIIWCTN7y5IoWHUok1+fQpuGROuBASLyHCDUIFjOb/Ok4uMqVZYujTXNgA6ibi1oE5Qos
	 K9PxqcVrrqXmLoylOldCVAdd8KQ9zKDQ4LPsUr7WaacEHAUX49bxL4aqg1mbwR+9kvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TloKoLXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B802F606A69A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 05:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TloKoLXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CAA1F00A18;
	Wed,  9 Dec 2026 05:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793037;
	bh=1BPM8JYTlBNoeUO6JEA4io10A9v1PikBKVBC5wgaPIY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TloKoLXXF9vYBr+T1t6QUCcQWwkyzVfw8dSSfNGqnmgldClw8WC6KnxN+tgHyKZr7
	 4Y+wjamRY+syWw9vK2x496SsGmY6AGGtwz2445Ed1H4TH/HF7FShqCh1cAuoO/30bl
	 YFS53SEhEo1xoyfZGaC5AB18gnVg/HHDGzeF44+DlAFFSpdYqK6y3pHgTGhHjwmTy3
	 CtMu9kIndxaP5RbLHZLfi8ez8gPCzpBTa06p2rh4aLLv1crwkWa2gcdW8NFqVl6oQC
	 K+mOLSGbvgKka10S9ZwASaVfw3ildt9MReS+RrW4ZsroOpqV1Iinq3ezXa4KY9Hy60
	 pyKaSqxrIz52w==
Message-ID: <sashiko-outbox-258059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/5] bpf: Call struct_ops programs without
 trampolines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209044212.1251242-5-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
 <20261209044212.1251242-5-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 05:10:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: missing Kconfig guards and stubs for direct-call
  struct_ops helpers
- [Low] bpf: inline bpf_struct_ops_exit() forces volatile
  static_call_query() load
--

commit 1107a73a54b95fb200cab673de52c05efdf0b7ea
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Call struct_ops programs without trampolines

This commit adds direct-call support for bpf_struct_ops programs, pointing
struct_ops members directly at prog->bpf_func and introducing
bpf_struct_ops_enter()/bpf_struct_ops_exit() helpers for callers to run
them without trampolines.

> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index 48cf3471c27b3..ad5da045c9652 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -908,6 +908,37 @@ struct sk_filter {
> =20
>  DECLARE_STATIC_KEY_FALSE(bpf_stats_enabled_key);
> =20
> +void bpf_struct_ops_update_stats(const void *func, u64 start);
> +u64 bpf_struct_ops_enter_sleepable(struct bpf_run_ctx *run_ctx);
> +void bpf_struct_ops_exit_sleepable(const void *func, u64 start, struct b=
pf_run_ctx *run_ctx);

[Severity: Medium]
Should these declarations and the inline helpers below be guarded by
CONFIG_BPF_JIT and CONFIG_BPF_SYSCALL with no-op stubs in the #else
branch?

kernel/bpf/Makefile builds trampoline.o only when CONFIG_BPF_JIT=3Dy, so
callers of bpf_struct_ops_exit() or the sleepable helpers fail to link
when CONFIG_BPF_JIT=3Dn, since static_branch_unlikely() does not drop the
reference to bpf_struct_ops_update_stats().

When CONFIG_BPF_JIT=3Dy with CONFIG_BPF_SYSCALL=3Dn and
CONFIG_TASKS_TRACE_RCU=3Dn, trampoline.o still exports the sleepable
helpers, where rcu_read_lock_trace() and rcu_read_unlock_trace() expand
to BUG() in include/linux/rcupdate_trace.h.

Guarding both the header and trampoline.c definitions with CONFIG_BPF_JIT
&& CONFIG_BPF_SYSCALL matches the existing struct_ops APIs in
include/linux/bpf.h.

[ ... ]

> +static __always_inline void bpf_struct_ops_exit(const void *func, u64 st=
art,
> +						struct bpf_run_ctx *run_ctx)
> +{
> +	bpf_reset_run_ctx(run_ctx->saved_run_ctx);
> +	if (static_branch_unlikely(&bpf_stats_enabled_key))
> +		bpf_struct_ops_update_stats(func, start);
> +}

[Severity: Low]
Does defining bpf_struct_ops_exit() as an inline function force an
unconditional volatile load when callers pass static_call_query()?

static_call_query(name) expands to READ_ONCE(STATIC_CALL_KEY(name).func).
Because C evaluates function arguments before entering the body, the
compiler cannot sink that volatile load into the static_branch_unlikely()
branch, adding a cacheline load on the fast path with stats disabled.

Making bpf_struct_ops_exit() a macro that evaluates func only inside the
static_branch_unlikely() block avoids the load when stats are off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209044212.1251=
242-1-alexei.starovoitov@gmail.com?part=3D4
