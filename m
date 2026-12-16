Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425820;
	b=vOMlebS5maVZfkpCd1n6NN5fs0+or6aTq8ZOG3UVLGcmP/aNWHASyH6DmhcE526YFY9p
	 UA2JB12nXhUow6ZzAa6d/whgyvXeil32DwIgVADq5y6ANi2kDMw9TbCRV2YhLYthKA0Vv
	 gDl0XKubLBdAO5bQ8BKCLUbfJnr0e2vn6/Ftv2s1ee5W0dVitMG01ql/H2tMfqun+cmt4
	 oXnbr4U/zNWOGmuccy6sd1UPI8ZSXkKEwt151IgFx+ldppjFMBHtideCND0V7YBmOfVoW
	 wMFJNB23QrzS9EqfyhlSFicgrkmBZ60DUZuLBxEtZOTi0CQ9+3E5BrStUOHnZ3D8cVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GyqipILPZ2FwRxIV8P9bOznA0wlSn3wzd4Du+X9JRlg=;
	b=oD9gyAsdnAh3MpkFKSSSebez+p2frGZH2gxIqsjKMN6hZX/xYqLoYC5wub2tb3TaTUm0
	 jCYXD0N9TH8fSd3sUjUTPxC0swFzaN/V0MeeD8WAALSATCnqY+0FlutB5E2z/WkqG7Mzj
	 yGz2l6h6Nii+Nb2lKJUBSb5FsoefA0dTL/4XY9gt4iHoRjtZGMwQpTnTpPHMy4j2ktD5b
	 MpwpfIIS/u+kMhMfM598EiPQkX9QuOByZzoPk3yeWbmHdPf9mb7VLA51uM3aP0E1p+rZt
	 rfUrFvouVzd/VS5wOCTIXdKAiTqGFufPXAXuNM8xKo7kY1ESVNVQ7TXtblP4wfbOkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5u8hYQj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2F5606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5u8hYQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6001F1F01565;
	Wed, 16 Dec 2026 12:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425820;
	bh=GyqipILPZ2FwRxIV8P9bOznA0wlSn3wzd4Du+X9JRlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5u8hYQjsPGEGWSuqhIAmiqjEJWp6yFX87zvaoSvya+nl+g0k67ML8qY8IKArtRYf
	 oTggfLsMjulvFw6O3vIgWpcNh/3529x8R2qu1DREu6q4YBCdtiojA4ZXb7VnTqjgCJ
	 22zaJje6ni44syQrIIDchCF0G2haLhGwSb8qNlxIIWPrQNXWQckTHD+Lf7tY6cNBxz
	 hEfQnBt/tUIT3ol05Xbep0J14QjNuckIEbrj+UNPC20RwC6K26jONZQ9QaQ4OrIO2d
	 JyKcPWIb3RheLkbrSXvTQsc+41Bw50ijeAjmbfdWIvbUO6Opp287jkirknXzym+5b5
	 ZzDW34lI2YXeg==
Message-ID: <sashiko-outbox-273041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 5/6] selftests/bpf: add xdp_shrink_frags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Slawomir Stepien" <sst@poczta.fm>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215125616.908046-6-sst@poczta.fm>
References: <20261215125616.908046-1-sst@poczta.fm>
 <20261215125616.908046-6-sst@poczta.fm>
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
Date: Wed, 16 Dec 2026 12:56:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/bpf: run_subtest() falsely passes if TAINT_BAD_PAGE
  is set
- [Low] selftests/bpf: bad_page_tainted() ignores
  /proc/sys/kernel/tainted errors
- [Low] selftests/bpf: silent test__skip() and open-coded netns in
  xdp_shrink_frags
- [Low] selftests/bpf: ordering race between shrink_ran and frags_shrunk
- [Low] selftests/bpf: veth_cleanup() skips synchronous bpf_xdp_detach()
- [Low] selftests/bpf: unconditional 6s ping stall in
  serial_test_xdp_shrink_frags()
--

commit a891c25513b80d95f06bd6bf63da13c20a463325
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

selftests/bpf: add xdp_shrink_frags

This commit adds a serial BPF selftest exercising xdp.frags programs that
shrink a frag away on tun, veth, and veth XDP_TX paths, checking that
TAINT_BAD_PAGE is not set.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c b/=
tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
> new file mode 100644
> index 0000000000000..252465bd9b465
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c

[ ... ]

> +static bool bad_page_tainted(void)
> +{
> +	unsigned long taint =3D 0;
> +	FILE *f;
> +
> +	f =3D fopen("/proc/sys/kernel/tainted", "r");
> +	if (!f)
> +		return false;
> +	if (fscanf(f, "%lu", &taint) !=3D 1)
> +		taint =3D 0;
> +	fclose(f);
> +
> +	return taint & (1UL << TAINT_BAD_PAGE_BIT);
> +}

[Severity: Low]
If /proc/sys/kernel/tainted cannot be opened or parsed, shouldn't
bad_page_tainted() report an error instead of returning false?

Right now both fopen() and fscanf() failures map to false, so
run_subtest() passes ASSERT_FALSE(bad_page_tainted(), "TAINT_BAD_PAGE")
without ever checking kernel taint state.  Returning a negative error on
open or parse failure (or asserting on fopen() and fscanf()) would prevent
an unreadable taint sysctl from silently passing the test.

[ ... ]

> +static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
> +			struct xdp_shrink_frags *skel)
> +{
> +	bool tainted =3D bad_page_tainted();
> +
> +	skel->bss->shrink_ran =3D 0;
> +	skel->bss->frags_shrunk =3D 0;
> +
> +	fn(skel);
> +
> +	if (tainted)
> +		printf("cannot check TAINT_BAD_PAGE, it was set already\n");
> +	else
> +		ASSERT_FALSE(bad_page_tainted(), "TAINT_BAD_PAGE");
> +}

[Severity: Medium]
When TAINT_BAD_PAGE is already set, does run_subtest() silently report the
subtest as passing?

Because neither test__skip() nor a failing assertion runs in the tainted
branch, test_progs counts the subtest as successful (and hides stdout
unless verbose mode is enabled).  In serial_test_xdp_shrink_frags(), tun
runs right before veth, so on an unfixed kernel tun sets sticky
TAINT_BAD_PAGE and causes veth to pass silently instead of failing as the
commit message describes.  Calling test__skip() when tainted is already
set would avoid masking failures.

[ ... ]

> +	if (getpagesize() !=3D PAGE_SIZE_4K) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
This silent test__skip() is duplicated across test_tun(), test_veth(), and
test_veth_tx() without printing why the subtest was skipped (4K pages
required).  Because the check sits inside fn(skel), run_subtest() also
still runs its post-subtest taint check after the subtest already skipped;
moving the check with a skip message into run_subtest() or
serial_test_xdp_shrink_frags() would avoid both.

Also, veth_setup() and veth_cleanup() open-code ip netns add/del with
append_tid() instead of reusing netns_new()/netns_free() as test_tun()
already does.

[ ... ]

> +static void veth_cleanup(const char *ns0, const char *ns1)
> +{
> +	/* Dropping the namespaces takes the veth pair and its XDP programs. */
> +	SYS_NOFAIL("ip netns del %s", ns1);
> +	SYS_NOFAIL("ip netns del %s", ns0);
> +}

[Severity: Low]
Can in-flight packets on the old veth pair still run xdp_shrink() during
the next subtest because veth_cleanup() skips bpf_xdp_detach()?

Deleting a named netns only unlinks the bind mount; __put_net() queues
cleanup_net asynchronously onto netns_wq rather than synchronously
draining veth NAPI.  Since test_veth() sends three pings and
wait_for_prog() returns after the first one:

CPU0 (userspace)                  CPU1 (veth_poll softirq)
test_veth()
  wait_for_prog() returns
  veth_cleanup()
    ip netns del ...
run_subtest(test_veth_tx)
  skel->bss->shrink_ran =3D 0
  skel->bss->frags_shrunk =3D 0
                                  xdp_shrink()
                                    shrink_ran++  <-- pollutes next subtest

Detaching the XDP programs with bpf_xdp_detach() before veth_cleanup(), as
test_tun() already does, runs veth_napi_del_range() which synchronously
waits for napi_disable() and synchronize_net().

[ ... ]

> +	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
> +		   ns1, VETH_LOCAL_IP);

[Severity: Low]
Does this ping in test_veth() and test_veth_tx() add ~6 seconds of idle
wait to every passing run of the serial test phase?

Neither subtest can ever receive an ICMP echo reply: in test_veth(),
xdp_shrink() truncates the packet without updating iph->tot_len so
ip_rcv_core() drops it, and in test_veth_tx(), xdp_tx() bounces every
request back.  Each ping therefore waits out three 1-second intervals plus
the final timeout, and because serial_test_xdp_shrink_frags() runs
sequentially after parallel workers finish, the full ~6 seconds adds
directly to test_progs wall-clock time.  Sending a 5000-byte UDP datagram
with socket()/sendto() (or using a single probe) would avoid the stall.

> diff --git a/tools/testing/selftests/bpf/progs/xdp_shrink_frags.c b/tools=
/testing/selftests/bpf/progs/xdp_shrink_frags.c
> new file mode 100644
> index 0000000000000..36d2f2d3c8dd1
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/xdp_shrink_frags.c

[ ... ]

> +	__sync_fetch_and_add(&shrink_ran, 1);
> +	if (had_frags)
> +		__sync_fetch_and_add(&frags_shrunk, 1);

[Severity: Low]
Can test_veth() and test_veth_tx() spuriously fail ASSERT_GT on
frags_shrunk because shrink_ran is incremented before frags_shrunk?

On veth, xdp_shrink() runs asynchronously in veth_poll() softirq context
while wait_for_prog() polls skel->bss->shrink_ran with a plain load:

CPU0 (userspace)                  CPU1 (veth_poll softirq)
                                  xdp_shrink()
                                    shrink_ran++
wait_for_prog() sees shrink_ran
ASSERT_GT(frags_shrunk, 0)        <-- reads 0, spurious failure
                                    frags_shrunk++

Incrementing frags_shrunk before shrink_ran and reading
skel->bss->shrink_ran with __atomic_load_n(..., __ATOMIC_ACQUIRE) in
wait_for_prog() would close both the store-order window and load
reordering on weakly-ordered architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215125616.9080=
46-1-sst@poczta.fm?part=3D5
