Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528950;
	b=KzvleMERZ7F31D9BgUJzoUN5ki9dWJ6hLGJE/z0iwBlBAJcoOlEaZB71PAR08a2+xgW6
	 xpzfzoGBh2OBTv3lVpLAr1Ske55ibamPDyINWW5ZHPmoY14gmSwkCWTotjrbWWLUgp7Lu
	 ssxHP3EDEbwhiw3hy1YGFL7cTWK4/zfZ5W2PtVCaJ02oa4GpTNxg56JyHYCeX3ZxF1DAz
	 AQIsOnu2lLijGqiyO3N7tSgwcyQJelcFO3aA4Q068nYqJVGFx7E1749cavL4nurrcWkrw
	 FduthoWLXOnglwMERD6tSJxQRKSxlJBNAQsb2CwC9XdrpLcdN7hO2Qt4EQM2z+u6Peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O8DPEclZz9A9wxdEz3mbh+3vCu7ty5VH9BjgkzbzMTw=;
	b=0jx/d17LP6Iui3WFI/MAtENNuxTRGuYZYUuZjrkpe4J2hRZ4g/JEQbNQQuWT8tOFTVuX
	 L7PEA3i5IlhUSv3WwCce64fXrk9+rfNQ/5Lb+ob3UQq1RpTEo0rR9zr5oDDRn7cdNEhD2
	 tFdWB9PwJuFk3vxgJWusupATyqBRtT7qBGtec4FWzStb7f8Ok4gQojSBuZiNs+7HVMHdt
	 clB4ikJ8trNMaYNCpexwYAGsBUwkSkSvKz8kNJDkjZao7YWdpUqg3WgDLfYL/ncoQvcra
	 Ng3+u9wdg7ZMsXxkTmzAPg0kM6crbVXpdWjy9Z2fjnPfrnV7IWplM1VKSRPqeEYpIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EC4QAz2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86010606A68F
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EC4QAz2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7931F000DB;
	Thu, 17 Dec 2026 17:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528950;
	bh=O8DPEclZz9A9wxdEz3mbh+3vCu7ty5VH9BjgkzbzMTw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EC4QAz2I8xVPJN5tQ0w2RlGk1Ja74BMyDgKlJg1tSdjwycAInq59L0NKZJiHCGaYk
	 jOtybtT42ip3ODGpTryB7Vcrbkk7pjBgdADpE/UPMeUImXZnmxwKIlc0VfjL6zUrRM
	 IhhKPkEKdZXP52i8KEyBddyWBGAswc0W+T3FnmhquXFkFttLtjBOIb8JyA2zGjLNaN
	 8OusUepU5gxLAba7L5wPlB5aGidGYcM8Qdat+OXtm78axh0zZM17lyxhZavjXANPNN
	 /qaQsaZYXhCI+Fvs2t/KrR/VT3c9LT3aMqiWSiRd+P5IvgVRVueKMt99V7Dt96dwoP
	 NI92AGtNAydDQ==
Message-ID: <sashiko-outbox-275786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 04/36] bpf: Read and change return addresses
 saved by return tracers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <f4ea4645f4a9811eb5ee0bca8fa1bbf13dbcf1b5.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <f4ea4645f4a9811eb5ee0bca8fa1bbf13dbcf1b5.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:35:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: fgraph_ret_addr_copy() reads uncommitted fgraph slot
  with stale retp
- [Low] bpf: quadratic shadow-stack scan in fgraph_ret_addr_copy()
--

commit 12731261414d3f4d75758ae2d3eedf51edc14efa
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Read and change return addresses saved by return tracers

This commit adds bpf_ret_addr_recover() and bpf_ret_addr_word() helpers to
look up and update the real return address of a frame in the current task's
function graph shadow stack or kretprobe entries.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index fdbff9d04cdab..b7163471adcaa 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> +static unsigned long *fgraph_ret_addr_copy(unsigned long key)
> +{
> +#ifdef CONFIG_FUNCTION_GRAPH_TRACER
> +	struct ftrace_ret_stack *ret_stack;
> +	int i;
> +
> +	for (i =3D 0; (ret_stack =3D ftrace_graph_get_ret_stack(current, i)); i=
++)
> +		if (ret_stack->retp =3D=3D (unsigned long *)key && !is_ret_trampoline(=
ret_stack->ret))
> +			return &ret_stack->ret;
> +#endif
> +	return NULL;
> +}

[Severity: Medium]
Can this read an uninitialized or stale ret_stack->retp from an uncommitted
fgraph slot?

ftrace_push_return_trace() publishes current->curr_ret_stack with an
FGRAPH_TYPE_RESERVED entry before initializing ret_stack->retp, and
ftrace_graph_get_ret_stack() returns reserved slots.  Because
fgraph_stack_cachep is not zeroed, retp is uninitialized or stale.

ftrace_push_return_trace()
  ret_stack->ret =3D ret;
  WRITE_ONCE(current->curr_ret_stack, offset + 1);
  <irq>
    bpf_ret_addr_word()
      ret_addr_copy(key)
        fgraph_ret_addr_copy(key)
          ftrace_graph_get_ret_stack(current, i)
          ret_stack->retp =3D=3D (unsigned long *)key  <-- uninit/stale retp
  ret_stack->retp =3D retp;

On a fresh slot this reads uninitialized slab memory.  On a reused slot
whose stale retp matches an IRQ frame's key, ret_stack->ret already holds
the interrupted task's non-trampoline return address, so
fgraph_ret_addr_copy() returns that unrelated entry.

ret_addr_copy() then never checks kretprobe_ret_addr_copy(), causing
bpf_ret_addr_word() to return NULL and fail to cancel a faulting BPF program
(or bpf_ret_addr_recover() to return the wrong address).  Skipping
FGRAPH_TYPE_RESERVED entries when walking the shadow stack would avoid this.

[Severity: Low]
Does calling ftrace_graph_get_ret_stack() in this loop make the shadow-stack
scan quadratic?

ftrace_graph_get_ret_stack(current, i) restarts from current->curr_ret_stack
and walks i + 1 frames via get_ret_stack() on every iteration, so scanning N
entries takes O(N^2) steps.

Because ret_addr_copy() always runs fgraph_ret_addr_copy() before
kretprobe_ret_addr_copy(), every kretprobe-backed lookup pays a full O(N^2)
miss when function_graph tracing is active, adding avoidable latency during
stack walks and arena fault cancellation.

Exposing a single-pass helper in kernel/trace/fgraph.c that advances an
offset cursor through get_ret_stack() once would keep each lookup O(N).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D4
