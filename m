Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523654;
	b=3rW4hw6oYW1biNMFGueTit9K+SqArpYxQu0EMfXJiTH9z6TvaZ1xJ6DY3b9OXxxIlybT
	 Z77vKcpcCcVALH7QFB8CIbujdFPmG7kEXUia9ZOpBsPdg5wV1qkJwycknO55ls7iWnR6R
	 1WXvUBceKkjVIXT6dNF5QlBRj/Bm/bV5SHLTCaKA6jpOmi/BL7whWNsBbpqnmIJzGuOUR
	 +QgDMFFY1MvhIETrq+HSzpevy7RzbAJFzJpHIlyq/Vx28lHyluXthLaTzMdPY/FQ6uE1B
	 3Vr9ERQvMIZY0onmVRWePJzbkA0HHryYwkQXYu547QxgXWDtYBH5SqRMCBqMl7w2XTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OYLTR71EoS85ImEBaS0kYdIQvz26TksmRGtUvyD2o2k=;
	b=D5m+H3aE2DtAExZ9EjYydGonRyv0FpwdsvJyHgZxeW/KjNuAHwQPi/1PtJsArAjc8Z6H
	 QHeTY+qGbNtaQgboMqJ+x17kqVIjAmAv2yHaA3a15UjBMuD9zaUOTjMDjaPEXiJ6YtZk0
	 ecuTo3HYvrE6dnM/EgLokxT+8xBJ6We3dp67Ji9W28RkHvYdwNwl0dmFRuDiN+7c9XHo7
	 kdWp4To4uwsXzOCX3dTWlq5kd8jh/zoVbHKlTJg+pXDJlvNQD012vC4TDYJ2ID+iETRDg
	 FJtPLki2hYbGJD7gAvIrckrYO3c7L1FNrzvIIW0U2XByk3/OrFQKIe6KdSZ/1fJ+t3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyNLWURB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5443F606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 16:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyNLWURB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7A91F1F3D3;
	Thu, 17 Dec 2026 16:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523653;
	bh=OYLTR71EoS85ImEBaS0kYdIQvz26TksmRGtUvyD2o2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyNLWURBzwCakCsEx7031GBMvuxzU6nIbvpdKXwyX7hX/gv0WhFaikUYq8JgTfFpH
	 Zap203+uuHw3HgHbUc4WvsUglekQg3XapByIarRzVfQmNp/63vHZ50eqvws+V//d5G
	 0eHh1dNL4sXTKQ/vfPRX0QmM97g1HrcVlJp3dYXE2iHEvkmujHyWipaDIjzeY2+pAP
	 9P4U2B9IYAxxql1Xd266iwbRtmZ1B/cw8xqGMK+WpnaFjk0anCVTqX8+qjo1zYcXa/
	 gusBTnoe07V4sIpe24z6AFpSr7uIqmvvtuW2wEKiTFtmdiV2zdSfgotVibmKTuXqu2
	 q4Ad52EYgLYKg==
Message-ID: <sashiko-outbox-275621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/3] selftests/bpf: make sure that the
 tested perf program had the opportunity to run once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-perf_event_helpers_testing_improvements-v2-2-01a32e058bfa@bootlin.com>
References: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
 <20261217-perf_event_helpers_testing_improvements-v2-2-01a32e058bfa@bootlin.com>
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
Date: Thu, 17 Dec 2026 16:07:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: hardcoded sample_freq=3D1000 fails when perf
  rate is throttled
--

commit 2d6b6cbd96e639e8df6087d36baaa04e0b476f04
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

selftests/bpf: make sure that the tested perf program had the opportunity t=
o run once

This commit updates test_prog_read_value() to poll until the attached
perf_event program has run at least once instead of sleeping for a fixed
100 us, and changes sample_freq from read_perf_max_sample_freq() to a
hardcoded 1000 Hz.

> diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c =
b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> index deada285c72bc..d1c45c13aef69 100644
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

When attr.freq is set, perf_event_open() rejects any sample_freq above
sysctl_perf_event_sample_rate.  Under load, perf_sample_event_took() can
lower that limit down to HZ, which is below 1000 on CONFIG_HZ_100 kernels
(such as config.aarch64 and config.s390x), making ASSERT_OK_FD() fail.

Clamping the rate against read_perf_max_sample_freq() or using a fixed
sample_period with freq =3D 0 would avoid the -EINVAL failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-perf_event=
_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com?part=3D2
