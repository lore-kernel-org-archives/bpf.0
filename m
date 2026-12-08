Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715865;
	b=KyG8XSouWIa15vcTgafpJuhLRo7ZUgLRlq/HIkFZX5DQxQarVN2TX/ZPi+JZxnISVMYb
	 l6HHo09RE1R0TbzR5/ZMt98xUwVRYTSg4I/py13HxNXroi4vz1ipBA5376TTZuHo39Gaa
	 3MD6COxz9iTPpBjXfIZnV3JKxhJlRBRFzpJt6dbmdfYZUZukVFRu/GS4DbIcpLwguH2Sg
	 VpVrxjq6OMtRnW3QACzc/3TjVi9plKGM02N32MLB1CwfztnJZ/jB8veNiZBaxSQahS28h
	 oK+8wHB4WQB6G5Tbs2y/vu2eqo/I28YueywA34KkaEqquMbQ2WOtM0Ufdy3rs6AQfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715865;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=93TlB4NVAkAp/HPXbUSNgRyOdBZyD/Q/cRqgluogWuA=;
	b=dk1EgAuP1JIH/U/r0/wCgtjtn/2rpqiMwUmsHQ0Bt8TRIg/VXFaD1WfN0IpgTj6cmpAz
	 4iCRhjbtt6KE4mfNHBZ2tuEUIWq/nS4CuQguFu8fyxswJalfnRsf3qqeyFohomUqK1drH
	 nHgr64l9phVqwltYcAYW5lejzB6V3Gb8qHh42R59KtIl4NPaeR249JWoP2FK1HWbg7NcY
	 k/OFPXb0EAcZ3UOUeD2RlnAfLWEIGawT2YPhNcRxSHbtI9LrCp7/9J1HkzZam/a3BCHwd
	 Ka6TP7fwdfPhEwhBUIqt7IYQaHt6zAvk/+pbQGrmKFlzXjrvDxohHUhfFHAOt53Rz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3xZGqhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EABD606A31D;
	Tue,  8 Dec 2026 07:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3xZGqhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4001F00936;
	Tue,  8 Dec 2026 07:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715865;
	bh=93TlB4NVAkAp/HPXbUSNgRyOdBZyD/Q/cRqgluogWuA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=b3xZGqhITra6yygdk7SC/a5Az7KJvTTPgKp59QNNDVG1QvjzjBwZf9z3gvVSZuRqp
	 VuTcvap8Mgf/Z5o1Qu+qIooXmVI7VdsWBiSv/tolWvxODzPfE5fWG3yUkLxJdtPwIe
	 rXvLQUumgzFkcoSjioJK4zupVgozzU4pajzkTE8e4hwH7WyDYUVmRlgw0xDvXKZbq2
	 iHW0vMoolgD9TVhDqCWoRdzCPx9KTOCP4hREa/GK+zMOEIjPi+IXVBnrZQ7HAJa30f
	 SxEtdn0vU1/7+3zNXIIOpHVm6K85J9C2AM2DN1nKO41nkwL/qRpjYR/fxt+dsG2187
	 rLJDpP9T+qU/w==
Content-Type: multipart/mixed; boundary="===============8445321584228974450=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1bd180e75be39258dfe2bf8ca60e3efa578ebce335c1c73e45d0622cf522713b@mail.kernel.org>
In-Reply-To: <20261208070905.128385-2-r41k0u@ubuntu.com>
References: <20261208070905.128385-2-r41k0u@ubuntu.com>
Subject: Re: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in test_run
From: bot+bpf-ci@kernel.org
To: r41k0u@ubuntu.com,bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,kc@kcsrk.info,ngs@cse.iitm.ac.in,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,memxor@gmail.com,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,r41k0u@ubuntu.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 07:44:23 +0000 (UTC)

--===============8445321584228974450==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Back the full raw_tp context in test_run

TL;DR: Commit message only: the claim that attach rejects tail-call freplace
"for SYSCALL targets only" looks inaccurate. The same tail-call ctx problem
may also exist, pre-existing, in SYSCALL test_run (unverified).

> bpf: Back the full raw_tp context in test_run
>
> BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
> max_ctx_offset of the program that it runs. The target of a tail call
> gets the same context:
>   first:   bpf_tail_call(ctx, ...)      max_ctx_offset 0, ctx_size_in 8
>   target:  r0 = *(u64 *)(ctx + 88)      out of bounds
> The target is not known before the run, and the tail_call_reachable
> flag of the entry program does not fully account for who can reach
> the ctx: a freplace extension that contains a tail call can attach to
> a raw_tp program that has none (bpf_tracing_prog_attach() rejects that
> combination for SYSCALL targets only). With ctx_size_in 0 the entry
> even runs with a NULL ctx.
> [ ... ]
> Fixes: 1b4d60ec162f ("bpf: Enable BPF_PROG_TEST_RUN for raw_tracepoint")
> Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>

The changelog says bpf_tracing_prog_attach() "rejects that combination for
SYSCALL targets only".  Is that accurate?

bpf_tracing_prog_attach() has no tail-call check for any target type.  The
only check naming SYSCALL targets compares max_ctx_offset, and it covers
RAW_TRACEPOINT and TRACEPOINT as well:

	if (prog->type == BPF_PROG_TYPE_EXT &&
	    (tgt_prog->type == BPF_PROG_TYPE_RAW_TRACEPOINT ||
	     tgt_prog->type == BPF_PROG_TYPE_TRACEPOINT ||
	     tgt_prog->type == BPF_PROG_TYPE_SYSCALL) &&
	    prog->aux->max_ctx_offset > tgt_prog->aux->max_ctx_offset) {

Extensions of SYSCALL programs are refused elsewhere: bpf_check_attach_target()
fails when func_has_rcu_read_lock() is false.  For the main function that is
"return !prog->sleepable;", and every SYSCALL program is sleepable.  That
check refuses every extension of a sleepable program and does not look at
tail calls.

The remark also implies that SYSCALL test runs do not have this problem.  The
first case in the changelog (an entry that only tail-calls and a target that
reads further into the ctx) needs no freplace.  From reading the code (not
tested), it applies to SYSCALL programs too.  bpf_base_func_proto() returns
bpf_tail_call_proto, map_needs_no_rcu() allows BPF_MAP_TYPE_PROG_ARRAY in
sleepable programs, and syscall_prog_is_valid_access() allows accesses up to
U16_MAX.  bpf_prog_test_run_syscall() in this file still checks ctx_size_in
only against the entry program's max_ctx_offset and allocates exactly that
many bytes, or leaves ctx NULL when the size is 0:

	if (ctx_size_in < prog->aux->max_ctx_offset ||
	    ctx_size_in > U16_MAX)
		return -EINVAL;

	if (ctx_size_in) {
		ctx = memdup_user(ctx_in, ctx_size_in);

This patch does not cause that SYSCALL problem, which already existed.  Could
the parenthetical be corrected or dropped, and could the SYSCALL test run (and
kern_sys_bpf()'s BPF_PROG_TEST_RUN, which does the same max_ctx_offset check)
be looked at for the same tail-call case?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48010165914
--===============8445321584228974450==--
