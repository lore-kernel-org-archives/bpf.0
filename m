Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858588;
	b=4iBPBRJovQga4eOylkAt3Bqv3G63xGm/qACjBgCx1exBH3GG+YEft3xlg2mo5uOAbJD/
	 60QYxlD4tB603myNJSpcdUZF7KvxizT6VQYz3rBD1sp+pDdhNvyepIJeQqieT3eedkN2c
	 KuEXdBYEaZ5XO+QPm59DU2oBRozqN2V5WqBUB0nx6SvDwaOLqC8BvhHCmXn86QHpB6qqw
	 kUsPsCQ00VGnoUl/yy++cusQAJBEOFBuRb9k78QsiI2Sr3L0MxyQIg8rI3MwhSqx4X+3C
	 23ypI9jmjYxqXA7uu54hsTqDDPIRgz29Um02QhRGuZIv6UkB26oBepasfQeFdFLWzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cjh81RWzWoSlPW4xdRWXh4hbB0uM42KYv9gIx9/Gimo=;
	b=OG1gS3T578dlJL2HF09UiUbP7ZzmJvCaPny9Nh/0+hXHerGatqOPNljVK+ousvys6GCT
	 6dXMohf+q8015xou9Q4KkvQW9iDi5QNX2xiB2ZOH32IMAMk0no4y8uRGYoA2u1MKByz7n
	 FhicVxzJrFvVsB5elHkfb4dDOBuIq0Rlz3KHvuIoVxmGIvEJsea3cvfMnehSjVYrDVBnr
	 F8U8xD8CJ+4ws8Hsn49RIq4eWQ8uUIO2knnHDfcjAAWx5logpHqge1VblMxj7v+6Wn8HN
	 ihZw2tsf1LFDiuCayfcoBt0cYugJCEjzJxIT5sUWlAT5CyG6B4iYuEqNb4jRCUAv/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzvO4xrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00973606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzvO4xrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE021F0092B;
	Wed,  9 Dec 2026 23:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858587;
	bh=cjh81RWzWoSlPW4xdRWXh4hbB0uM42KYv9gIx9/Gimo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dzvO4xrgxwInJQsGzVU7oz10BlcRHZcUOwUcQ6V6IOUCnGGA64rPbcUfnI2kD3SeP
	 8pKYuReRqehE6fcFuwfwOcpqt9prW844/5SqoWZHFeq4XQCBacSW1HVrZE1HuVW4ME
	 WcHoU+M2p6Kbsgkl6jFu1Gs5QtsTJXuoBOtijGdmQSJmQ0SASdlfm3VCnsJF3/q1L7
	 EbH2hXOJFRrnj1JK0mfjzvHKbgAvx+uF2dp9kl9usFLxxHUPvtazNTTlVnL2DjmfDH
	 p2vhcJJTv6rZGRMUxcWvvSnrYA307eB9BJdqnyHVQyu4iIwS0NggaJB49IpiOVYibN
	 Q63T7hIiRLm6A==
Message-ID: <sashiko-outbox-259863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/5] bpf: Call struct_ops programs without
 trampolines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261209225807.3515667-5-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
 <20261209225807.3515667-5-alexei.starovoitov@gmail.com>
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
Date: Wed, 09 Dec 2026 23:23:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_struct_ops_enter() allows running without
  rcu_read_lock()
- [Low] bpf: inline bpf_struct_ops_exit() forces volatile
  static_call_query() load
--

commit 7d8584f25c93c2b07966dd581b99d31ece8e1cb4
Author: Alexei Starovoitov <ast@kernel.org>

bpf: Call struct_ops programs without trampolines

This commit allows struct_ops with the direct_call flag to point directly at
BPF programs instead of going through trampolines, adding inline
bpf_struct_ops_enter()/bpf_struct_ops_exit() helpers and sleepable variants.

> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index 6e5f70a333735..c70b9f5400804 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -918,6 +918,37 @@ struct sk_filter {
> =20
>  DECLARE_STATIC_KEY_FALSE(bpf_stats_enabled_key);
> =20
> +void bpf_struct_ops_update_stats(const void *func, u64 start);
> +u64 bpf_struct_ops_enter_sleepable(struct bpf_run_ctx *run_ctx);
> +void bpf_struct_ops_exit_sleepable(const void *func, u64 start, struct b=
pf_run_ctx *run_ctx);
> +
> +/*
> + * What the kernel does around a call of a program when bpf_struct_ops::=
direct_call is set:
> + *
> + *	start =3D bpf_struct_ops_enter(&run_ctx);
> + *	ret =3D ops->member(args);
> + *	bpf_struct_ops_exit(ops->member, start, &run_ctx);
> + *
> + * The caller is in an RCU read-side critical section, or has BH or inte=
rrupts disabled, and
> + * can't migrate. Nothing but the call belongs in between: setsockopt() =
doesn't lock the
> + * socket there.
> + */
> +static __always_inline u64 bpf_struct_ops_enter(struct bpf_run_ctx *run_=
ctx)
> +{
> +	RCU_LOCKDEP_WARN(!bpf_rcu_lock_held(), "BPF program is called without R=
CU protection");
> +	cant_migrate();
> +	bpf_set_run_ctx(run_ctx);
> +	return static_branch_unlikely(&bpf_stats_enabled_key) ? sched_clock() :=
 0;
> +}

[Severity: Medium]
Can calling a non-sleepable direct_call program with only BH or interrupts
disabled violate the verifier's rcu_read_lock_held() assumption?

Under CONFIG_DEBUG_LOCK_ALLOC, rcu_read_lock_held() checks rcu_lock_map and
returns false when only BH or interrupts are disabled, while
bpf_rcu_lock_held() passes.  The verifier's has_rcu_read_lock() still
assumes rcu_read_lock_held() is true without requiring bpf_rcu_read_lock().

If a direct_call caller invokes the program from softirq or with interrupts
disabled and the program calls bpf_iter_css_next(), the call to
cgroup_assert_mutex_or_rcu_locked() triggers an RCU_LOCKDEP_WARN splat.

> +
> +static __always_inline void bpf_struct_ops_exit(const void *func, u64 st=
art,
> +						struct bpf_run_ctx *run_ctx)
> +{
> +	bpf_reset_run_ctx(run_ctx->saved_run_ctx);
> +	if (static_branch_unlikely(&bpf_stats_enabled_key))
> +		bpf_struct_ops_update_stats(func, start);
> +}

[Severity: Low]
Does making bpf_struct_ops_exit() an inline function force an unconditional
volatile load when callers pass static_call_query()?

static_call_query() expands to READ_ONCE(STATIC_CALL_KEY(name).func).
Because func is evaluated before the bpf_stats_enabled_key branch, the
compiler cannot sink or eliminate that volatile load when stats are
disabled, touching the static call key cacheline on every call.

Defining bpf_struct_ops_exit() as a macro that only evaluates func inside
the static_branch_unlikely(&bpf_stats_enabled_key) block would avoid the
load on the hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209225807.3515=
667-1-alexei.starovoitov@gmail.com?part=3D4
