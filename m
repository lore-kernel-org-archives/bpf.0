Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419354;
	b=hzP1VMMFajDvz5D/u2Fj/QmBSmwX7psZW1zH2Eov9T5yeZjdF/1Yye/nf8jsG3sjgJ2k
	 GhzwRRx6k8sxPfmKiLIM3PRDMSX6+mNoyCiqBsVPWZk0TxUxtFXmy8wgTKBJEk1RS6l68
	 XaNoz92k+ANhAdX1QzIj1SjeUsxa37nMTwBYRiW5KijauKfVz1JF51ryEGHv/qPxO5AFb
	 a6QYwbGF90Y3M3VuLGq8AGPTvYyu0WJ/yPUVafzkdYs+qdTWwhpdUtrgKmC8llfs1O36H
	 nDZLdSMS/mOofXfP6RiXs3YUdGazngYG6MD0AFvD6HcmYV7lV5xTpaxAZGP5dVMA0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kWc/6vpI76R8xeTEsl3/qcIruPY1mFDIbFmfQD96qjg=;
	b=HPHuxlcRcUTJXWH9cc6HX3MYNdEkgJ/TjgHU9j5WaSSNPtvnBc0Q4zFospgFs8UCye3O
	 nyevaS9xJv42sadWVu9XpQTTX8IRPoVocWjdcVRQ/Ii8PwkVVBFhAowsqY7vvpAzPO2md
	 l+IPKzbPvZEN2tsgw8GTHbFLh3nuu0W6gmlt/o2riB7v7O494nGOtICvNEmVU7nTyzEZ1
	 W9W2ZBDkg5+Sk10+YLQld8Winbvz7KMHz96vWwLeo25jY01I9GVqKvNcFRqZAi5I1oq9Y
	 fuY0MfCg9l5c5DkK6orxMpmFO6OQ9pP7iMISTTsuQK99U8aXDi9ObXYT3Fx/wBCM6ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmq8Xqwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C908B606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmq8Xqwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925DE1F00936;
	Wed, 16 Dec 2026 11:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419354;
	bh=kWc/6vpI76R8xeTEsl3/qcIruPY1mFDIbFmfQD96qjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jmq8XqwzG4IqfgPA0aESiaKVGZfwwQONNB0WOjYgmL5jmFVpMyvBASZ36L0DrDm/A
	 YomhD2eJ1LiBDu6gFGoMMqLxSmeWpj2YMCo7Hy+oH8t4o1l86Q0pdHyfiQqFReL+Y4
	 3Y6Fe8CpTaPIX530wr1CVVA44RazOU1LBhyFy9sHEtFLOW0vUWrVG4nba5kxwT2/ey
	 aLg/G8oLvamoP9mn+KzSTdM7MS06yxychsat9+QMLZJftZYf0+a55i21E1komKEqb+
	 5l9HEAVOx1/dgMtsm/+eFwGRPMp16deHkwpIRDzFenf1TCVxsi0ZWEvX1bFSqjrs3S
	 zUbvTHetQCV+A==
Message-ID: <sashiko-outbox-272854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/3] selftests/bpf: make sure that the tested
 perf program had the opportunity to run once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216-perf_event_helpers_testing_improvements-v1-2-d2c45b088d44@bootlin.com>
References: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
 <20261216-perf_event_helpers_testing_improvements-v1-2-d2c45b088d44@bootlin.com>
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
Date: Wed, 16 Dec 2026 11:09:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: hardcoded sample_freq=3D1000 fails when perf
  rate is throttled
- [Medium] selftests/bpf: 100M usleep(100) loop hangs
  test_prog_read_value() for hours
--

commit da6e0c0335d6a4bfc98dcf399861786742bee46a
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

selftests/bpf: make sure that the tested perf program had the opportunity t=
o run once

This commit changes test_prog_read_value() to poll until the attached
perf_event program sets run_cnt instead of sleeping once, and replaces
read_perf_max_sample_freq() with a fixed sample_freq of 1000.

> diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c =
b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> index deada285c72bc..b8df465f0d87c 100644
> --- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> +++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> @@ -75,10 +75,10 @@ static void test_prog_read_value(struct test_perf_eve=
nt_helpers *skel)
>  		.config =3D PERF_COUNT_SW_CPU_CLOCK,
>  		.sample_type =3D PERF_SAMPLE_IP,
>  		.freq =3D 1,
> -		.sample_freq =3D read_perf_max_sample_freq(),
> +		.sample_freq =3D 1000
>  	};

[Severity: Medium]
Can hardcoding sample_freq to 1000 cause perf_event_open() to fail with
-EINVAL when the kernel throttles the sampling rate?

Under high VM load, perf_sample_event_took() can lower
sysctl_perf_event_sample_rate down to 1 * HZ (e.g., 100 or 250 on
CONFIG_HZ=3D100/250 kernels).  When sample_freq exceeds that limit,
perf_event_open() returns -EINVAL and ASSERT_OK_FD() fails the subtest.

Clamping against read_perf_max_sample_freq() or configuring a fixed
sample_period with freq =3D 0 would avoid this.

[ ... ]

> @@ -91,7 +91,8 @@ static void test_prog_read_value(struct test_perf_event=
_helpers *skel)
>  		return;
>  	}
> =20
> -	usleep(100);
> +	for (i =3D 0; i < 100000000 && !*(volatile int *)&skel->bss->run_cnt; +=
+i)
> +		usleep(100);

[Severity: Medium]
Will this loop hang test_prog_read_value() for hours if read_prog_value()
never runs?

The 100,000,000 iteration bound in test_perf_branches_common() wraps a
tight CPU spin (++j), whereas each iteration here calls usleep(100),
sleeping at least 10,000 seconds (~2.78 hours).  If the program fails to
trigger, the 120-second test_progs watchdog kills the runner with SIGSEGV.

Bounding the wait to a few seconds and asserting skel->bss->run_cnt > 0
after the loop would distinguish a timeout from a helper error and avoid
the stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-perf_event=
_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com?part=3D2
