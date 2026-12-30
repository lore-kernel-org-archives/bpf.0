Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623716;
	b=SCy7suasaOECl0iCbBaE2hEbDNGyd/Lkouc8LDPOIJes3Ag9zpCPb1sjdXNvtGqcnbkY
	 uK7XyZB0G8ijDisaVGBn1PKtGChFJxrCdaaV5M/AffsfPU9SmdkPeLBN2nuZVZH4TfsVd
	 Am8M0QivNh8XMDBetT6vgFkn5WSRowoJLld21EbO6Y3syC1zNu8ugFAB3MvTkQO9GijW0
	 pJr0bIxhSs/VONrCVWE4FhtlpSQMnwwKFvVwIL27LGIYw8EMJt6meHX09BkCvAYZsxPX2
	 nkHqM9JJbstIMDOJGbaJNzWQJEzc1f2WP+EJfSplf+ACwBEKGUHiEqeoSTqtqBjL5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FCJ6SH5gh8R77LeXepZ1bSkTQdOXwJQ8cOgGYIOF2kQ=;
	b=C0hACoBsQGgzIQZNh8OrxSpgfHU00aK/GavCCLHgShMpVWvF8y0Hky8hsdFfSfz6/Di8
	 h4EyYSzCadGPiuMTcf2r+YpOhJwKN66MbQv+O5LGcHghrBkA5FviJ+NAzxCl9AwShTyA6
	 TA+FAj+kWTslefL8edY7U6altaK5DdVy1R+cgSDGrNWYi1+bIZl01D6psyjnrRswQr8rb
	 lNQ74wqRdY1ID1Vahyw0YrQyhNhLY+GXJG/Qq69+QcxX2wjtEXB0GofIvxoociXMGYbGC
	 IusqdlyFSqzptMrvPqZ6oZST3uQqBXUw73YnihQkIXR2Oqm+Z5V86rPPV3PYH0ZFgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDjiiRHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E57B606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 09:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDjiiRHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F401F000D9;
	Wed, 30 Dec 2026 09:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623715;
	bh=FCJ6SH5gh8R77LeXepZ1bSkTQdOXwJQ8cOgGYIOF2kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YDjiiRHZXYkuXTkJ8pQN+5MRM+nV+fUCbS42QHpdhe97VkhIEt+sdKZWBRlz5A2hk
	 1RwcameEEryMw7rmyxVTZjhHVeZULUQwJEKgZ4LgmDU6Jt5hxc/vFUTvIulHy2WJOm
	 RNo4MP0471tBUfnYqQDL5EaIncb6uQI9Nk6KxIIF7DgARTpDjIsk3JqnWJ5Sq5qKkY
	 9ummlycZS1yYLFoNuQU9MCKysHFpMNpe7RsyWC5nfqnPVN0+kf++9a3S7V/5/lLrXk
	 EKjIi8fG5CAkK52trhbcj1St15IeNIGzuE84901IHkh2mgyT3oHEA7rrm9NWVLnkWq
	 sd2x6tW5sQxLQ==
Message-ID: <sashiko-outbox-292627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v11 5/6] selftests/bpf: add xdp_shrink_frags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Slawomir Stepien" <sst@poczta.fm>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229094117.425334-6-sst@poczta.fm>
References: <20261229094117.425334-1-sst@poczta.fm>
 <20261229094117.425334-6-sst@poczta.fm>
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
Date: Wed, 30 Dec 2026 09:41:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/bpf: run_subtest() executes subtests before checking
  taint bits
- [Low] selftests/bpf: test_tun() lacks error branch on writev() failure
- [Low] selftests/bpf: unconditional 6s ping stall in
  serial_test_xdp_shrink_frags()
--

commit 0d1c44366af696ce4f488c3e02a1eb4bcbdc857e
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

selftests/bpf: add xdp_shrink_frags

This commit adds a serial BPF selftest that attaches an xdp.frags program
shrinking a full fragment on tun and veth paths, checking that
bpf_xdp_adjust_tail() does not trigger TAINT_BAD_PAGE or TAINT_WARN.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c b/=
tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
> new file mode 100644
> index 0000000000000..89802e77559c4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c

[ ... ]

> +static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
> +			struct xdp_shrink_frags *skel)
> +{
> +	unsigned long before, after;
> +
> +	if (getpagesize() !=3D PAGE_SIZE_4K) {
> +		printf("%s:SKIP: the packets only leave a frag on 4K pages\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	if (read_taint(&before)) {
> +		printf("%s:SKIP: cannot read /proc/sys/kernel/tainted\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}
> +
> +	skel->bss->frags_shrunk =3D 0;
> +
> +	fn(skel);
> +
> +	if (before & TAINT_CHECKED) {
> +		printf("%s:SKIP: TAINT_BAD_PAGE or TAINT_WARN was set already\n",
> +		       __func__);
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should the before & TAINT_CHECKED check happen before calling fn(skel)?

Because before is already read and unchanged by fn(skel), a subtest that
starts with a taint bit set still creates namespaces and interfaces,
sends traffic, and hits the buggy free path again on an unfixed kernel
before skipping.

If an assertion inside fn(skel) fails in that case, run_subtest() prints
a skip message and calls test__skip(), while test__end_subtest() checks
error_cnt before skipped and reports the subtest as failed.

[ ... ]

> +	n =3D writev(tap_fd, iov, ARRAY_SIZE(iov));
> +	ASSERT_EQ(n, sizeof(head) + sizeof(frag1) + sizeof(frag2), "writev");
> +
> +	wait_for_prog(skel);
> +	/* the shrink has to free a frag, or the subtest tests nothing */
> +	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
> +
> +	bpf_xdp_detach(ifindex, 0, NULL);

[Severity: Low]
Can test_tun() branch past wait_for_prog() when writev() fails?

If writev() fails or writes short, no packet reaches xdp_shrink(), so
execution falls through into a 10-second poll in wait_for_prog() and a
redundant frags_shrunk failure.  Jumping past the wait while still
detaching XDP and cleaning up would fail fast.

[ ... ]

> +static void test_veth(struct xdp_shrink_frags *skel)
> +{

[ ... ]

> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1.name, VETH_LOCAL_IP);

[ ... ]

> +static void test_veth_tx(struct xdp_shrink_frags *skel)
> +{

[ ... ]

> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1.name, VETH_LOCAL_IP);

[Severity: Low]
Does using ping here add about 6 seconds of unconditional idle wait to
every serial_test_xdp_shrink_frags() run?

Neither subtest can receive a reply: test_veth() truncates packets
without updating IPv4 tot_len so ip_rcv_core() drops them, and
test_veth_tx() bounces every packet back to VETH_PEER.  Each ping waits
through three probes and a timeout in the non-parallel serial phase.

Sending three 5000-byte UDP datagrams directly with socket() and
sendto() from ns1 (with a static neighbor entry as test_veth_tx()
already configures) would hit the same skb_pp_cow_data() path in
veth_convert_skb_to_xdp_buff() without the stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229094117.4253=
34-1-sst@poczta.fm?part=3D5
