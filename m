Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942989;
	b=0p+dSooxdMhNJ+4v8R6DUkLr2sgsVq/WCHUtucFMQ8rco4kygaxoOxf7xdBWqFaiY5jj
	 yRx+woD3RHhR1v5hoE3VL4OVBsNp8Q+osTC9o34QOe5bFWoUdKx3uAFVt0amzuz3SoasY
	 UiGZcmZji2N5lzVuNKp0hYaDQpkDDu14EE1APpSYogYhOvZpdyUVKUObS2ZXQObcTYg8Y
	 TsN876Vaa1WGieJaTfJ6hH6O6a7Z6eap74ptSkc0J9ieKHHrPDBkJtdd5Im344ulZVQ4P
	 jetJ75nqKlz2o+jIkLgT/LUhxRUJKZyq3RbPcaB0YDVhl1cfKj65L52sdP8xuEMSZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wv3enIxczvpQb6LztWQD8Ae5YUeSdNeG9dToe7uGuJk=;
	b=YJOxcXnnjk7qnZUK1PZILbIsGS7d517pHKGIUBu6FQcGq+YraUMgFv61h/f6vNORnpEh
	 +LKs0S48HL0UXkml2DPXpIGG+oGBDy/BMs2TzgHSqE+T5N+kQr1FS7zdYhdDKfNnETHvL
	 3zRZEyGMv3bUP9FSMMEzMUDL9tkgh3bJqXUJWGu9vaBxQC/4QTJrnBzPv/AWyfnMIA7mR
	 TySPmrKDXY5x/YohtEKDmKYJmvjys3z7yaJRspkesyvjVXQPGaNl0PBVESH0LshiP2UKD
	 dsyANadETNUXuB6GLRg+PuCG0TSGDlRqBJv9WjG1FW1igCkQgjJWYceyt8Lvh66IcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfEsIEX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13541606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfEsIEX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962681F0092B;
	Thu, 10 Dec 2026 22:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942988;
	bh=Wv3enIxczvpQb6LztWQD8Ae5YUeSdNeG9dToe7uGuJk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XfEsIEX51nwDg+WAjkCaTcnuBm98ufFjBuNRGda+zdI/YKESux3KRfRF+1kXg9wql
	 KoDII7f+VRyMOfwLaLpQbNEgbgT+XKK2kkaWQAYVG1zl0Qs6AYjUKfIRky4QFMq/Uo
	 h9gw7FDbaTxTHUjkEeIsaKHphSCtwXaMbjzLTpqQ8hR2h052lEnzaD21c4pP/I8cOI
	 U/d3yp0MYvWXq2eBePjTqHRsj5l2iwIVhDTqxH5ljt+FUvi63ARiZ41mZP1fmO6hfn
	 u8AZAfR9obuMwPJ35YiDxmH8rrFQVJCuYT7Lj5K4SW0umX6QP3GlRp8BtXmENcTEI6
	 SOCTNwyluJbJg==
Message-ID: <sashiko-outbox-262172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/2] selftests/bpf: Test reading user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261210223553.2612208-3-deparker@redhat.com>
References: <20261210223553.2612208-1-deparker@redhat.com>
 <20261210223553.2612208-3-deparker@redhat.com>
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
Date: Thu, 10 Dec 2026 22:49:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing release-acquire ordering on wq_done in
  wq_cb()
--

commit 8d39075bd889cf76470c693b76c06968ef5e1cbc
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Test reading user floating-point registers

This commit adds BPF selftests for bpf_get_user_fpregs() covering uprobe and
uretprobe register reads, rejection in a bpf_wq callback, and verifier chec=
ks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c =
b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..4b7372209e802
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
> @@ -0,0 +1,80 @@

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
> +	for (i =3D 0; i < 10000 && !READ_ONCE(skel->bss->wq_done); i++)
> +		usleep(1000);
> +	if (!ASSERT_EQ(skel->bss->wq_done, 1, "wq_done"))
> +		return;
> +	ASSERT_EQ(skel->bss->wq_rc, -EPERM, "wq_rc");
> +	ASSERT_EQ(skel->bss->wq_val, 0, "wq_val");
> +}

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c b/too=
ls/testing/selftests/bpf/progs/uprobe_user_fpregs.c
> new file mode 100644
> index 0000000000000..d96c4ed29e9f8
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
> @@ -0,0 +1,86 @@

[ ... ]

> +static int wq_cb(void *map, int *key, void *value)
> +{
> +	wq_val =3D 42;
> +	wq_rc =3D bpf_get_user_fpregs(&wq_val, sizeof(wq_val));
> +	wq_done =3D 1;
> +	return 0;
> +}

[Severity: Low]
Can subtest_async_cb() observe wq_done =3D=3D 1 before the stores to wq_rc =
and
wq_val are visible on weakly-ordered architectures such as arm64?

CPU0 (kworker)                      CPU1 (userspace)
wq_cb()                             subtest_async_cb()
  wq_val =3D 42;
  wq_rc =3D bpf_get_user_fpregs(...);
  wq_done =3D 1;  (reordered early)
                                      READ_ONCE(skel->bss->wq_done) =3D=3D 1
                                      ASSERT_EQ(skel->bss->wq_rc, -EPERM)
                                        <-- sees stale 0

wq_cb() sets wq_done with a plain store and no release barrier after
bpf_get_user_fpregs() returns -EPERM without a memory barrier.  In
subtest_async_cb(), READ_ONCE() is only a volatile load with no acquire
ordering.

If wq_done =3D=3D 1 is observed on the first poll iteration before usleep()=
 runs,
the compiler or a weakly-ordered CPU can make wq_done visible ahead of wq_rc
or wq_val, causing intermittent test failures.

Using __atomic_store_n(&wq_done, 1, __ATOMIC_RELEASE) in wq_cb() paired with
__atomic_load_n(&skel->bss->wq_done, __ATOMIC_ACQUIRE) in subtest_async_cb()
would order the stores and loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210223553.2612=
208-1-deparker@redhat.com?part=3D2
