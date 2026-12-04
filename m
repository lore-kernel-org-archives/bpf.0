Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359470;
	b=V6LPUjYVWzW3m5VOob7YHTqrAsey6/47eCH8T5gvIzCjXAWNwd8Ewbd2R5vxH6DVhOsY
	 MIimxT8nhTH4RScVNgXIGqAEXQq7EK1a/kac66c3ZtYDPRS3OVYoeDKVfFvQV4cCqOZR6
	 j5+vKRYmDZ1HyqFjVazr84DVkKYw+C++RNwKd4qPVGCazIdGO+ZN1vYBoD475CjMYfwiN
	 EJk/SOiRT4pqL7YRT7c5n+uJe/Afzuqr3cK1DTy+cP7TtdLujmY9a9scYxEjeVBj+YVTc
	 F7Fby7PKzhHwvprM48JKfxrXjdEFSPf09+Xogu6cREMRum0CbfgiXPai5kjC+uOREcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359470;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	b=uJk36qo0QdtYktQLbBhAiBHJn3Sfvsj8tLbI0ZerCiVWxmyiFxQct4HJpjXziW2VsLct
	 xbn+a2hMwcJKLmB1V4B8hNAgzUmdFkDDQw6lpYWLmLzz98Sk1fJ4RnxQCh67xBKH0y6Dm
	 yRA9RP5GMUDZx/aoa6D3zCtGYQgpYas8U4Qsr9Goj5SAyHfPcBK1Jcf+l75BJTSgsb3qK
	 Hzuhc9/7ZuFNVeYftTef4CQ2iWPoUqcOd0oa6RQSJgiBvpSvQbr1TfC6GC9qt7V/xlfCQ
	 TJwKnfVr1ljfPL81nN3YT99O58kqxXaw/WThArdUzv/wLFHzXt+hdntFTvbhsSh4jaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsa5a2aT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEBE606A681
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsa5a2aT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59481F00931
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 04:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359469;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bsa5a2aTCgrcF1vwXN9hh8XhPcbYEpfwYBDeiOdn34L9+LLR38ZfAIOUgmIhK9sD4
	 FsGUliBkL9qqGh6lMZB4CePU+rr++d5n8YMWG8IhRmxFGhgNMYqQUbPrjuVCl/YgNz
	 epcm+mU7bdr8n+iNr31sy+TJLJjkihX/OYL4a3FdYBdSpmhmpxzVxBNrwQXSI7kYHG
	 4qVi/eXX1cVhcjrLNzo6VUIj/UTm9K5Jv/gCyHfwal4lWdmwcDuuqutiVlxLIvz8P4
	 TQKwKUdsY2PxfJgeViGWllmb73vgFt3nGdPvgj0pxNkR2ZBGq1I71MitA9FndylOjS
	 qLVxGrS6yHF4g==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949664ee41cso55843485a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 20:44:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNlCW8qQH6zYE1GLr5qBrjRgNVrl5NV+wIEh1RCKN7SA018/8kNkCQJmPQiKrXJrYCl0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z93aMmsr7C8/MaqCldf3E90ussgfo4fD0yRcsJp2qWyw5phi6Z4
	0YtPV3U2aZ6MyGQUvYuO65i8lAq7oW9u+U9gvyfl6WM/XhFrsJhvfPMVKkZmYO5f1QEbxnzHUQB
	xT3obHP14Coi+XqxUZEIrJgYU9rhiZ2U=
X-Received: by 2002:a05:620a:468f:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94a82f179e3mr137129485a.78.1796359469233; Thu, 03 Dec 2026
 20:44:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local>
In-Reply-To: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
From: Song Liu <song@kernel.org>
Date: Thu, 3 Dec 2026 20:44:17 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
X-Gm-Features: Aa3M54qzHdML2ey9EJpKWSmcRDb7YjeeKZ4J0JhPJ36NEj4bYZhLLWKkE5YU6NM
Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
> >
> > Does this make sense?
>
> Yes, I understand the livepatch issue you are describing: when a function
> is marked `inline` without `__always_inline` and the compiler generates
> an instance, the implicit `notrace` on `inline` prevents ftrace (and
> thus ftrace-based livepatching) from patching that copy, so you have to
> convert it to `__always_inline` or drop `inline` for such cases.
>
> My concern is that modifying inline macros globally could lead to the
> exclusion of inline function calls, including those within the internal
> execution paths of ftrace and call-graph tracing, from tracing (via
> `notrace`), thus there is a risk of the loss of protection against
> recursive calls.
>
> -----
> For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
> `function_test_events_call()` before `preempt_disable_notrace()` and the
> recursion counter check) call `arch_local_save_flags()` and
> `arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
> `current` via `current_thread_info()` before setting
> `current->trace_recursion`, and `is_kernel_text()` (called by
> `core_kernel_text()` in MIPS `prepare_ftrace_return()` before
> `function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
> architectures without an objtool-like static check for `notrace`, any
> remaining or future plain `static inline` helper on those paths can
> break silently.
> -----
>
> Also, regarding your earlier question about `__switch_to()`:
>
> > Hmm.. Do we really have the protection today? For example, on x86,
> > __switch_to is marked with __notrace_funcgraph. But __switch_to
> > calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xt=
ra
> > is actually traceable.  Is this a problem?
>
> That is actually fine, because __notrace_funcgraph on __switch_to()
> is specifically for function_graph's current->ret_stack tracking across
> the current task switch, not general ftrace recursion.
>
> In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
> if __switch_to() itself were graph-traced, entry would push the return
> address onto prev_p->ret_stack while return would pop from
> next_p->ret_stack. On the other hand, switch_to_extra() is called after
> current_task has already switched to next_p, so `current` remains
> next_p across both entry and exit of __switch_to_xtra().
> This consistency is important for function graph tracer.

Thanks for the explanation! I can understand the concern here.

> On the other hand, if notrace is removed from inline macro without static
> verification, an un-inlined "inline" helper called from notrace or
> ftrace pre-recursion paths has no such safeguard. That is why I believe
> we need compile-time validation (similar to noinstr checks) before
> changing inline globally.

However, it appears that we are using "inline" as "notrace", which
seems wrong. IIUC, recursion avoidance is the requirement for the
tracing subsystem, but "inline means notrace" applies to the whole
kernel.

Shall we review all the "inline" uses in the tracing subsystem, and
add "notrace" to functions that cannot be traced. Then, we can
remove notrace from "inline". Would this work? AFAICT, we may
or may not need a static analysis tool for this.

Thanks,
Song
