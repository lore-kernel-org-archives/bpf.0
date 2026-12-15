Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351550;
	b=CiSAwXti9YduCoD2Jgod7IEow1NUe7epLdbJSgXYciVeL5WkRB0ofVuteyxhVqpoZo9G
	 RfLEa9LtZ4ks2g54kJC+JMaHkvgNDJZM5/93PoGWLta+wDYN9lWyPqYhi68AoMyrtVbgR
	 /uQq+mTp/i78SF0QTT3zAl32xlP0XJzAlIML0p5kcsqMX3wa7pKegfTx6kocW85ITWI+H
	 4hY+1JizuJRrLTGNWe4N5wozNjfgQif5aR2XB45iYEe5khgGY12eAbC8uzTmNI0YnHlvB
	 vxj2lrBjWGonh/7o44oryhOkf5inoRJq1UhLopyd3iJA6iyboQPrVE7USZsVKshRWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4hKXFjgnkOb6akMfT2wQwPAAOato/Ahn0wFS9oFHNIg=;
	b=1EgvKKk72DEiDW2i2kUSXQ63JjxlPdYOuGtBLwfbHqOMJw8+O/Wfqe9mIMRWUsfGG3Z7
	 ugFA+Qm66GmpvBdkIuCdFEHVFlp0BPa+rPK2YsqRh7py3CqZ7h98szsrYy1MydmqGMIDo
	 4BoaNUZ5o3O6WknL82KEWtx0/0Nl5k2hg7Y34br0bCbIDeP/t6xglfbJzHGYM1Mdi1wG2
	 NCmzgQDY+gnodWdZ0ATCC40P7Kcpk4inXQN5mYTepRczV+yK6u3GXr8vB9qD5jSrcsc9Z
	 S5Fj20B1N2PiSqWfUoFSkX6M9QQ9+ShbuQy7qOcqcRHn+4H8quFDrzlV+gfFbsYVm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+UCdgQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29CB606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+UCdgQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56EE1F00936;
	Tue, 15 Dec 2026 16:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351549;
	bh=4hKXFjgnkOb6akMfT2wQwPAAOato/Ahn0wFS9oFHNIg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=n+UCdgQfvqBVD2xzmyU7sms8xtDPog00hp2zMLfro9T0+Sem1CD/bA/vGsLdcYggj
	 7geIae9QVl5uyRquucr5qxRhksln0IWSkGOj5fNQDSwUWEBbvZqh/yY7SxmZFm4rW+
	 msHtDzifEEgTELf5ZMka9jZbqMsk+WCPmMUASiUWEshIzxGhBKU2pRTRW9dlactgpL
	 VEgd4uvKT9SiSff+36pTiziKcskkySqASamcjqLkdnTv19Yaz35cVneXKAk8dK0hxB
	 QGd2sMCUlOz5AsYYjZE78H4YoJcpfNTeEkJ+K8tZ5kA6B04sqn7W6RMX5qk3NMk1zI
	 teCVzTmwZhNfA==
Message-ID: <sashiko-outbox-271068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 2/2] selftests/bpf: Test reading user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261215160747.3000160-3-deparker@redhat.com>
References: <20261215160747.3000160-1-deparker@redhat.com>
 <20261215160747.3000160-3-deparker@redhat.com>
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
Date: Tue, 15 Dec 2026 16:19:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing release ordering on wq_done in wq_cb()
--

commit f120ef0cb89eec879a752e39818f7b32d7210335
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Test reading user floating-point registers

This commit adds BPF selftests for bpf_get_user_fpregs(), covering
uprobe/uretprobe register reads on x86-64 and arm64, rejection from a
bpf_wq callback, and verifier checks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c =
b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..e6f2f484b193f
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> @@ -0,0 +1,79 @@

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
> @@ -0,0 +1,86 @@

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
Does __sync_fetch_and_add(&wq_done, 1) provide release ordering for wq_rc
on weakly-ordered architectures?

When the return value of __sync_fetch_and_add() is discarded, Clang emits
a non-fetching BPF_ADD instruction, which is unordered.  On arm64,
emit_lse_atomic() lowers it to A64_STADD (and the interpreter runs
atomic_add()), so subtest_async_cb() has no matching release barrier:

CPU0 (kworker)                    CPU1 (test_progs)
wq_cb()                           subtest_async_cb()
  wq_rc =3D -EPERM
  BPF_ADD(&wq_done, 1)
  (wq_done visible before wq_rc)
                                    __atomic_load_n(&wq_done,
                                                    __ATOMIC_ACQUIRE)
                                    ASSERT_EQ(wq_rc, -EPERM)  <-- sees 0

This can cause intermittent failures of ASSERT_EQ(skel->bss->wq_rc, -EPERM,
"wq_rc") on arm64 and other weakly-ordered SMP systems.

Separately, if wq_done transitions to 1 during the final usleep(1000) in
subtest_async_cb(), the post-loop ASSERT_EQ() reads skel->bss->wq_done with
a plain non-acquire load before checking skel->bss->wq_rc.

Publishing wq_done with __atomic_store_n(&wq_done, 1, __ATOMIC_RELEASE)
(or a fetching atomic such as __sync_lock_test_and_set(&wq_done, 1)) and
reading skel->bss->wq_done with __ATOMIC_ACQUIRE for the post-loop check
would provide the needed release-acquire pairing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215160747.3000=
160-1-deparker@redhat.com?part=3D2
