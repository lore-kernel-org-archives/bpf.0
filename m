Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420263;
	b=i9aDyQlNBplbIIsguZOQC/lx73KkINO2CgXLpssR5lCjvR+Vpf8+w3NYayCfMQEGYWMt
	 KoPmUxuBA+DV3qzfwtEbNC26aR2YYh+yWlm/ATDI64rE3VffcK/F+Vz2RwQ+l/U3u9TzM
	 35Bu0ZudgiVGHCm6tXxHocpu1s1hdHCSHJXZRDdLSttx7fI6H2WvvyQLC3bTPvqaZjE6O
	 33krgJVxPjCSQ72mUREyC28b+662nPr6YSPzCWaIeCOd/Tb0zBDsZ0sAqJ8TYykr+yP1q
	 Be37fkl0GW9bOBVublzUD/GODzynxqzd1rmckLm3g8L0mUtezpGRd0dGmdsSNwtke/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420263;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=iqxmqdFp2igdj8Ucz9DXQtAbSiAzihnP4+sB/J5JbLs=;
	b=OQk8Httma7mxoCEiiBKDtxHkGlxXTVK4K34ZMPmY+YS1kWYOJAeoZ7q9vb027Q6WieDh
	 Sg0Fk2cUopnSESvKzOeWZpRggEsLmsq+cBMVGq2bQPjjfmwRZ20Vlpir0P73o8WhmtMul
	 S2vx8IoasBcWH73jsKDyZrFKNVkPTNvTm3eLrFYSbPi4VMgHfRgBd/LjkWy/wxEu0J2fo
	 xKLynUdizaQE+sOfBRGU4MlIJvf8sINvUi0u1Bu8y6gKhPgDCYeLTbaPEoKsOwyRoBsE/
	 Vv60v2AJCoiCsvCE+oZNMxGxVpxVpS4iHGymn3GGyJNMPZWvTyVArlWHSkQFLx3n/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nxRjfjb9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5428D606A69E
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5428D606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nxRjfjb9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 78FBEC0728E
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:24:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6436960887;
	Wed, 16 Dec 2026 11:24:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A483103C1EF7;
	Wed, 16 Dec 2026 12:24:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797420256; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iqxmqdFp2igdj8Ucz9DXQtAbSiAzihnP4+sB/J5JbLs=;
	b=nxRjfjb9KYXdrUACvnW9I/AMYi2mkH8o4VBWC/cud9JzyroDbtyx0h2Hjccf57EORifDE7
	lojafXoHdJ6wendyjTbNaR0EWMUntjJZA4XSAg95uRXOZFC+lRrc6N1wkBjY4CK786arc4
	a5cK3RKOKPORskF8YQm82ZAJ1oSsQyF/qVmNWOzKUF20bZoNwb1dDVl6sGpwkRQGtPE+tS
	ZQXLuDTTpR/2aOoKBg80uScHF3NX6QNsyds0Xo7MzFK/g9vnVFw+c1cGa03ukDTXibML3B
	rymn6ghn86yIP2xLhDDGcj9HnitCDqzCzbFrZTQYPpwx62q0AGIzRAdpKBcqPA==
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 12:24:14 +0100
Message-Id: <DNM4AXMSJ6K4.QNC1B1MLX1C5@bootlin.com>
Subject: Re: [PATCH bpf-next 2/3] selftests/bpf: make sure that the tested
 perf program had the opportunity to run once
Cc: <bpf@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com> <20261216-perf_event_helpers_testing_improvements-v1-2-d2c45b088d44@bootlin.com> <sashiko-outbox-272854@kernel.org>
In-Reply-To: <sashiko-outbox-272854@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Dec 16, 2026 at 12:09 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] selftests/bpf: hardcoded sample_freq=3D1000 fails when perf
>   rate is throttled
> - [Medium] selftests/bpf: 100M usleep(100) loop hangs
>   test_prog_read_value() for hours
> --
>
> commit da6e0c0335d6a4bfc98dcf399861786742bee46a
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> selftests/bpf: make sure that the tested perf program had the opportunity=
 to run once
>
> This commit changes test_prog_read_value() to poll until the attached
> perf_event program sets run_cnt instead of sleeping once, and replaces
> read_perf_max_sample_freq() with a fixed sample_freq of 1000.
>
>> diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c=
 b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
>> index deada285c72bc..b8df465f0d87c 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
>> @@ -75,10 +75,10 @@ static void test_prog_read_value(struct test_perf_ev=
ent_helpers *skel)
>>  		.config =3D PERF_COUNT_SW_CPU_CLOCK,
>>  		.sample_type =3D PERF_SAMPLE_IP,
>>  		.freq =3D 1,
>> -		.sample_freq =3D read_perf_max_sample_freq(),
>> +		.sample_freq =3D 1000
>>  	};
>
> [Severity: Medium]
> Can hardcoding sample_freq to 1000 cause perf_event_open() to fail with
> -EINVAL when the kernel throttles the sampling rate?
>
> Under high VM load, perf_sample_event_took() can lower
> sysctl_perf_event_sample_rate down to 1 * HZ (e.g., 100 or 250 on
> CONFIG_HZ=3D100/250 kernels).  When sample_freq exceeds that limit,
> perf_event_open() returns -EINVAL and ASSERT_OK_FD() fails the subtest.
>
> Clamping against read_perf_max_sample_freq() or configuring a fixed
> sample_period with freq =3D 0 would avoid this.
>
> [ ... ]

I'd argue that it is very unlikely that the sampling rate will go so
low, even in CI.

>> @@ -91,7 +91,8 @@ static void test_prog_read_value(struct test_perf_even=
t_helpers *skel)
>>  		return;
>>  	}
>> =20
>> -	usleep(100);
>> +	for (i =3D 0; i < 100000000 && !*(volatile int *)&skel->bss->run_cnt; =
++i)
>> +		usleep(100);
>
> [Severity: Medium]
> Will this loop hang test_prog_read_value() for hours if read_prog_value()
> never runs?
>
> The 100,000,000 iteration bound in test_perf_branches_common() wraps a
> tight CPU spin (++j), whereas each iteration here calls usleep(100),
> sleeping at least 10,000 seconds (~2.78 hours).  If the program fails to
> trigger, the 120-second test_progs watchdog kills the runner with SIGSEGV=
.
>
> Bounding the wait to a few seconds and asserting skel->bss->run_cnt > 0
> after the loop would distinguish a timeout from a helper error and avoid
> the stall.

Yes, shame on me, I copy-pasted this value from perf_branches, but
replaced the ++j with the usleep(100), so it ends up being way too long.

A single second should be enough, I'll update accordingly.

Alexis
--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

