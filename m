Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891516;
	b=CLMNu4IkAEIMph0MuW4STSujrGmvC1CWfTX8tLcqu/VYaAcl6DNv4dy8ozKcv8BDcWxJ
	 Tt0yy3fYxn0f4lARZ7q99A077K+d4LGEgE6xPtpHxWrNFngtd95RDC5q2XQObjs+Whulf
	 E8dXlx3A/c3BdyzVeuauQUOdMWYWHXoQttTdsEWeOvxSEq2y8z1xvjl6dLKO/+C28KyFq
	 pCh1IzqI9gfMm54g6/grVgcl7gWS/2zDc+exk9nxyMojg30BDSM8ijtu04hLExNumzxEa
	 rU9GFjC4PUQgnxqq2itXV7cyHARtfF9JwZ0PMvmdMirI5UF3N8ll/cKu8Svc7tzgVzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0dC+lH8LDqChgbn3pl8hgHMD6G2hjER/ZzPAGifDUpI=;
	b=y0WkTK5FR5YZrbzhgYNLgrvXzfdSwv6KD9KOdc34/MwxlggxbCNzQBGio3Tp620f7mRA
	 HMWoQLOy/IEVtx4nW78Db/xVySw2W1gh9Dp5chuexuJ+/ljFYM0/mlUf4acgovieH6DQ/
	 BeJAzgNhlZcW3PEMuIClV7JkSdk9QtpQ9T/4RfdxMBChf5CLN1YqpjJlst/1ELyLVvONp
	 XkrQpmpvHLsdMM9dDAuOypEYGQ4lYQOufuToDY/gQrATrMidcOKR+M38Kss6JW1KK80hE
	 cgORUFvBlHvse0Rm/qQZ+vLe/dXYpeqasErBPGaXeMwm9c+uL+aD500paHvrwnUqJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ya5/EnPC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4706606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 22:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya5/EnPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345881F000DA;
	Mon, 21 Dec 2026 22:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891516;
	bh=0dC+lH8LDqChgbn3pl8hgHMD6G2hjER/ZzPAGifDUpI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ya5/EnPC81EW9guGihFnwhDd7u/C363R2ZXKSr21pSwS7hgQGMFkq4Z8zdUKp9oLz
	 1iq3Icn88M8IHma/X6h3hYEFidNXW47F7t/ISod0iNZHia2ZvYnBD00gGxaMfKIm8v
	 XeR7ZEUx+HKqkcepkNdEGIZOZH2zNbWfCo6L0soKO7Y2RQoY1brGe2qx01jcbE52h+
	 sHtOWsl63lbMLRZrkWhhn3O88/3uDjgCXJdRH0FhbIIPXaVXeC8hKMR5VgJ5J53Bbi
	 m70GW+z8mq7GGB7uFVe0GlPTZVgGFEwKj6hVrYrzucH6Ve8FU5iz2q3sz9n+3YpXYh
	 r5YcB1bm1+qSA==
Message-ID: <sashiko-outbox-283391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 2/2] selftests/bpf: Test reading user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261221220819.3618546-3-deparker@redhat.com>
References: <20261221220819.3618546-1-deparker@redhat.com>
 <20261221220819.3618546-3-deparker@redhat.com>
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
Date: Mon, 21 Dec 2026 22:18:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing release ordering in wq_cb() and post-loop
  acquire load
--

commit 38fdc8a675bf90211f3d1d179d9ecf68ab16d114
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Test reading user floating-point registers

This commit adds BPF selftests for bpf_get_user_fpregs(), covering uprobe a=
nd
uretprobe FP register reads on x86-64 and arm64, rejection with -EPERM from=
 a
bpf_wq callback, and verifier checks on invalid call contexts and buffer si=
zes.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c =
b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..e6f2f484b193f
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c

[ ... ]

> +/* bpf_wq callbacks run in a kworker, not in the probed task. */
> +static void subtest_async_cb(struct uprobe_user_fpregs *skel)
> +{
> +	int i;
> +
> +	user_fpregs_trigger_wq();
> +	/* bpf_wq_init() needs kmalloc_nolock(), which fails without cmpxchg_do=
uble */
> +	if (skel->bss->wq_init_rc =3D=3D -ENOMEM) {
> +		test__skip();
> +		return;
> +	}
> +	for (i =3D 0; i < 10000; i++) {
> +		if (__atomic_load_n(&skel->bss->wq_done, __ATOMIC_ACQUIRE))
> +			break;
> +		usleep(1000);
> +	}
> +	if (!ASSERT_EQ(skel->bss->wq_done, 1, "wq_done"))
> +		return;
> +	ASSERT_EQ(skel->bss->wq_rc, -EPERM, "wq_rc");
> +}

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c b/too=
ls/testing/selftests/bpf/progs/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..2998472a1bd58
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c

[ ... ]

> +static int wq_cb(void *map, int *key, void *value)
> +{
> +	__u64 val;
> +
> +	wq_rc =3D bpf_get_user_fpregs(&val, sizeof(val));
> +	__sync_fetch_and_add(&wq_done, 1);
> +	return 0;
> +}

[Severity: Low]
Does __sync_fetch_and_add(&wq_done, 1) provide the release barrier needed to
order the store to wq_rc before wq_done becomes visible to subtest_async_cb=
()?

When the return value of __sync_fetch_and_add() on a non-volatile variable =
is
discarded, Clang lowers it to a non-fetching BPF_ADD (without BPF_FETCH).
Non-fetching BPF_ADD has relaxed semantics on weakly-ordered architectures:
the arm64 JIT emits unordered A64_STADD and the interpreter uses atomic_add=
().

CPU0 (subtest_async_cb)           CPU1 (kworker: wq_cb)
                                  wq_rc =3D bpf_get_user_fpregs(...)
                                  __sync_fetch_and_add(&wq_done, 1)
                                    (unordered BPF_ADD)
__atomic_load_n(&wq_done, ...)
  sees 1
ASSERT_EQ(wq_rc, -EPERM, ...)     (wq_rc store not yet visible)
  <-- reads stale 0

As a result, subtest_async_cb() can observe wq_done =3D=3D 1 while wq_rc is=
 still
0 on arm64, causing intermittent test failures.

Similarly, if wq_done transitions to 1 during the final usleep(1000), the
poll loop exits and ASSERT_EQ(skel->bss->wq_done, 1, "wq_done") reads wq_do=
ne
with a plain non-acquire load before checking wq_rc.

Publishing wq_done with explicit release or full-barrier semantics and
checking the post-loop assertion against a value loaded with __ATOMIC_ACQUI=
RE
would close both ordering gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221220819.3618=
546-1-deparker@redhat.com?part=3D2
