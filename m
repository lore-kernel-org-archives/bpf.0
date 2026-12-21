Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877797;
	b=jROwfslkQja2rRO+4OTEBXe13aYilK/uJenz2CQboxk0t206NFhNmtKxkOJFt5TH+q4i
	 Qip348ZOHM7MRZ6toFTLQqx7euzAg/6Y/QnvoYVavzSLlYXWEWNhRDFY1xXMaDN13lXcg
	 ZoikL4Mv/ngolgs/r7GG3JZIqwdpAqlqdkBSHfiXtj0c1/qBa+1rAzrbJnW1YJRK/GZe5
	 gSjX2Vhmy9b8/I8qDhdI5DJ9Xsk4TSAAu+m7IFqR+OnC7SvEC67/uiytjQS6Is4BVtFV5
	 zdsXC7yvH9LvKpVtxJD7dJNRpBxQT64eKGAOVKv7PYjvxn8Fef3T14SBzNRyI6Z9HTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bssHjT89MAWDCb8rXfopYTm8KAO9ea+b5XgR6TNu7nA=;
	b=jdnLd9JLMZ4X17FIse+HbjowH7KRbCxEQ2odevAPgxgRD4ayEw67dXdAXriqUPI5L7tn
	 Vd2Yw//jH8wOrgd/4qnqhvHw9HnbNuTKmanp3bs42wpbmYGEOs6g2jYxArNrLI+nRzJDf
	 WfUXk+VMPnBLZcpWtOsKeemoMwurAu3OBC16ZpyT6bt+OVxT1ZXD0RO+7i3hhwo20MMUy
	 HwpbIGZ44ddhyrbDTsVjC6i+PGJv4x5T7gaxupk315xBLNvVzZeVVuuYiwTnGkyWTPl2P
	 TwOV/3kiTd7rd+a1tgBJC6OX0GGZ369RbUEtJBQuvpmLaAo7QcPk6WNsPksJAY2oA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWQCu39n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121C0606A69A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWQCu39n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DEAB1F000DA;
	Mon, 21 Dec 2026 18:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877796;
	bh=bssHjT89MAWDCb8rXfopYTm8KAO9ea+b5XgR6TNu7nA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWQCu39neYGbGSsBrh2hYuGwZEiUWDg+bnfk8g2b/u6/D0vO5FxsYxIx4CxlwPZvT
	 7hSVFzrDQm/b10iUumQ8gxAJ5L+Yk1Yc27DWZGk7TRNy//ffCl8Qg/fev5eO+/HFLG
	 aBG/ss/dkbPuxcFCLSVpMVWEJk3qAdbN0XY4zAMRziWz43vXKUW6dtLYmEPqwcuPIz
	 Y65bblV/IgDsIt5MAJVuUSM+B1AJz7cBvgWrj1nblVQuf8UZq7+FM8f3gGmlOhZ5lc
	 djc19kl78e0uWnwaWLYUNDaDQGj1GBW/Npa/5ZKOai2a2rEoXGreP/aZd1pgSlAVLM
	 KoX5fLrDsFZTA==
Message-ID: <sashiko-outbox-282438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Add arena allocation
 race tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-415-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-415-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:29:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: arena_race backport lacks prerequisite
  kernel/bpf/arena.c fixes
--

commit 833b65a9873a5828373871a1291a272e2029906c
Author: Emil Tsalapatis <emil@etsalapatis.com>

selftests/bpf: Add arena allocation race tests

This commit backports BPF arena selftests covering races between arena
frees, reallocations, and concurrent user-space page faults.

Link: https://patch.msgid.link/20261019201108.4552-4-emil@etsalapatis.com

> diff --git a/tools/testing/selftests/bpf/prog_tests/arena_race.c b/tools/=
testing/selftests/bpf/prog_tests/arena_race.c
> new file mode 100644
> index 0000000000000..f9d0e9c3a006f
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/arena_race.c

[ ... ]

> +static void test_realloc_during_free(bool deferred)
> +{

[ ... ]

> +	/* Wait until the free reaches the user zap. */
> +	err =3D wait_for(&skel->bss->zap_entered);
> +	if (!ASSERT_OK(err, "zap_entered"))
> +		goto release;
> +
> +	zap_seen =3D true;
> +
> +	/* The range must stay allocated until the free completes. */
> +	run_prog(skel->progs.try_realloc, "realloc_during_free");
> +	ASSERT_NULL(skel->bss->realloc_ptr, "realloc_during_free");

[Severity: Medium]
Are the prerequisite kernel/bpf/arena.c fixes missing from this tree?

Both realloc_during_free and realloc_during_deferred_free pause a free in
zap_vma_range() and assert that reallocating the slot fails until the free
completes.  In this tree, arena_free_pages() and arena_free_worker() still
release the range into arena->rt before flushing TLBs and calling zap_pages=
():

kernel/bpf/arena.c:arena_free_pages() {
    ...
	range_tree_set(&arena->rt, pgoff, page_cnt);
    ...
	/* drop the lock to do the tlb flush and zap pages */
	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);

	/* ensure no stale TLB entries */
	flush_tlb_kernel_range(kaddr, kaddr + (page_cnt * PAGE_SIZE));
    ...
}

Because the slot is already marked free in arena->rt while paused in
trace_zap, try_realloc succeeds mid-free and both subtests fail
deterministically.

The fault_free_realloc subtest is also broken here: arena_vm_fault() drops
arena->spinlock without serializing against zap_pages() and returns
VM_FAULT_SIGSEGV instead of VM_FAULT_SIGBUS for unavailable ranges, so
concurrent faults can install a stale page or raise SIGSEGV.

The prerequisite kernel/bpf/arena.c race fixes from the same upstream series
need to be backported first, or this selftest backport should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-415-sashal@kernel.org?part=3D1
