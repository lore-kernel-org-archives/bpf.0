Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343659;
	b=OxdczSVFcHN04T5shAIweK4VDvBCkBAyL+HQVXiMGwDjMrmvurVQbjroQWhBIoOM/MW2
	 WyBNPlp7yWGHOA7DJe+Qhotmkz11dYEkQ/QMvcxo+KOYU7qU1uqbZt7pTg329h9XJJ1BR
	 UuNL1Vwv4kFDhiK4E/c/AOUA1Ilpo3z/UlU0Khc0UpoBBrfkND7NL8kXaPwtYmbYg2i74
	 WD25kfvZ2E9IpeCLYn/bicARqSBA0uo2kTepoWMbzhBMQN3lx+wVLvDnewMWPmzoM7KYk
	 sjTk2Bf6Y3ffLU/jKAqWZcgtlWzwuzpFa1OIge5r6hjbK3QXNbe2BBY2GG5ISlOC88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BzqZUCIW89wntopZBSwkPYuhTlyHV8vlN2rJX4nlbOE=;
	b=0Ri02BqwWck5who//+xYzjvoxQcYHW8A6a2BJcIjBDHqEV/j/XFU5UgeEkXMyYi8fOkX
	 Z0aOGYLS1x2v0SmTQx7g4X96TIXaY+DFY7R8kliKLoqcumGpoRpJcTjKs0GnauTLJVL74
	 +ZQeviW6bRFV/cVlruFKTzM9y7DgNxMHPegRX81tNblORCzbM0J0WS2+khxQXRA2MfWBL
	 8y8udZC3v9zw9F4Be80izcbSMt9Y3aAsM9ZSD03mmGuFeBr2Gjb4pwIyDK3Mg9sjNcTui
	 x2ONMemQC3IQOkeUQ8Z//VUWrBhBRD2aOtRv1/zJXBjGjXcSgqMI9rHtKJm0mRQgaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnCvduhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420F8606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 14:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnCvduhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AF01F00936;
	Tue, 15 Dec 2026 14:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343658;
	bh=BzqZUCIW89wntopZBSwkPYuhTlyHV8vlN2rJX4nlbOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnCvduhFsNI1OkpIPrrf3X6dgnRs2rZWfIMFWppS2mO8Me9ENUIp7LxCMRlO4XWa6
	 Qk25EA8ZWBbmE4dDMUBGD8/hwxHw6zY4+JIaJIWyhTe4KcGJidyNtN0+p24+d1WfMs
	 +p5Gonj5czW75/dpM0UxPnjQ6ZeNBnesCJ213T2LFLGfvIjsZG6R3ZeylQ1LvxbPSK
	 NFkI4WsE7hacJrIxnUd9TMhFour4Oq1GAHBdYupy3YfewRbPCdhW22Jq+0p3UK5Fv+
	 hKx0s7zxlkB1KeWkoqRbjWyky8K0g06SeyXb0OgZPn7cOJKlM/w0hDBGMO2C8NYsrh
	 JAzpLY43GgpRA==
Message-ID: <sashiko-outbox-270773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/6] selftests/bpf: Add tests for other
 bpf_perf_ helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-clean_bpf_samples-v1-3-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
 <20261215-clean_bpf_samples-v1-3-2095cdeda6a4@bootlin.com>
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
Date: Tue, 15 Dec 2026 14:07:38 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/bpf: long BPF globals break skeleton layout on
  32-bit userspace
- [Medium] selftests/bpf: usleep(100) in test_prog_read_value() too
  short for hrtimer
- [Low] selftests/bpf: test_prog_read_value() skips on any
  perf_event_open() error
- [Low] selftests/bpf: read_array_1_legacy() truncates 64-bit counter to
  signed int
- [Low] selftests/bpf: ASSERT_GT(pfd, 0) in setup_and_run() rejects fd 0
- [Low] selftests/bpf: test_prog_read_value() double-closes pfd after
  link destroy
- [Low] selftests/bpf: test_prog_read_value() races with active
  perf_event program
--

commit d8b5c7599acdc550af426a0b3edaf71c0df02b13
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

selftests/bpf: Add tests for other bpf_perf_ helpers

This commit adds selftest subtests for bpf_perf_event_read() and
bpf_perf_prog_read_value() in perf_event_helpers, refactors the shared
setup helper, and converts existing CHECK() calls to ASSERT_*() macros.

> diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c =
b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> index 9721f5bbd37a2..5cefd135109d5 100644
> --- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> +++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c

[ ... ]

> @@ -19,36 +17,92 @@ static void test_one_map(struct bpf_map *map, struct =
bpf_program *prog,
> =20
>  	pfd =3D syscall(__NR_perf_event_open, &attr, 0 /* pid */,
>  		      -1 /* cpu 0 */, -1 /* group id */, 0 /* flags */);
> -	if (CHECK(pfd < 0, "perf_event_open", "failed\n"))
> -		return;
> +	if (!ASSERT_GT(pfd, 0, "perf_event_open"))
> +		return pfd;

[Severity: Low]
Can perf_event_open() return fd 0 here?  ASSERT_GT(pfd, 0, ...) rejects
fd 0, leaks it without calling close(pfd), and returns 0 without setting
*prog_retval, causing test_one_map() and test_legacy_read() to read an
uninitialized prog_retval.  Using ASSERT_OK_FD() accepts fd 0 and ensures
error returns are negative.

[ ... ]

> +static void test_prog_read_value(struct test_perf_event_helpers *skel)
> +{
> +	struct perf_event_attr attr =3D {
> +		.size =3D sizeof(struct perf_event_attr),
> +		.type =3D PERF_TYPE_SOFTWARE,
> +		.config =3D PERF_COUNT_SW_CPU_CLOCK,
> +		.sample_type =3D PERF_SAMPLE_IP,
> +		.freq =3D 1,
> +		.sample_freq =3D read_perf_max_sample_freq(),
> +	};
> +	struct bpf_link *link;
> +	int pfd;
> +
> +	pfd =3D syscall(__NR_perf_event_open, &attr, -1 /* pid */,
> +		      0 /* cpu */, -1 /* group id */, 0 /* flags */);
> +	if (pfd < 0) {
> +		printf("%s:SKIP:perf_event_open failed (errno %d)\n", __func__, errno);
> +		test__skip();
> +		return;
>  	}

[Severity: Low]
Should test_prog_read_value() fail instead of skipping when
perf_event_open() returns an error?  PERF_COUNT_SW_CPU_CLOCK is a software
event already required unconditionally by setup_and_run(), so turning any
error into a skip masks genuine failures such as -EINVAL when sample_freq
exceeds a dynamically throttled sysctl_perf_event_sample_rate or -ENODEV
if CPU 0 is offline.

> +
> +	link =3D bpf_program__attach_perf_event(skel->progs.read_prog_value, pf=
d);
> +	if (!ASSERT_OK_PTR(link, "attach_perf_event")) {
> +		close(pfd);
> +		return;
> +	}
> +
> +	usleep(100);

[Severity: Medium]
Is usleep(100) long enough for the PERF_COUNT_SW_CPU_CLOCK hrtimer on
CPU 0 to fire once?

perf_swevent_init_hrtimer() sets the timer period to NSEC_PER_SEC / freq,
which exceeds 100 us whenever sample_freq is below 10000 Hz, for example
when sysctl_perf_event_sample_rate is throttled down on a VM or debug
kernel, or when read_perf_max_sample_freq() falls back to 5000 Hz.
Polling with a bounded timeout until the BPF program signals completion
would avoid flaky failures.

> +
> +	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
> +	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_count=
er");
> +	ASSERT_GT(skel->bss->read_prog_value_enabled, 0, "read_prog_value_enabl=
ed");
> +	ASSERT_GT(skel->bss->read_prog_value_running, 0, "read_prog_value_runni=
ng");

[Severity: Low]
Can these assertions race with read_prog_value() still running in hardirq
context on CPU 0?

read_prog_value() writes read_prog_value_ret before storing the three .bss
fields with no synchronization, while test_prog_read_value() checks them
before bpf_link__destroy(link) stops the perf event:

CPU0 (hardirq)                    CPU1 (test thread)
read_prog_value()
  read_prog_value_ret =3D 0
                                  usleep(100) returns
                                  ASSERT_OK(read_prog_value_ret)
                                  ASSERT_GT(read_prog_value_counter, 0)
                                    <-- still 0, fails assertion
  read_prog_value_counter =3D ...

Calling bpf_link__destroy(link) before the assertions disables the perf
event on CPU 0 via PERF_EVENT_IOC_DISABLE and ensures no callback is in
flight.

> +
> +	bpf_link__destroy(link);
> +	close(pfd);
>  }

[Severity: Low]
Does close(pfd) double-close the perf event descriptor?
bpf_program__attach_perf_event() takes ownership of pfd on success, and
bpf_link__destroy() -> bpf_link_perf_detach() already closes it, so this
close(pfd) fails with EBADF or closes a reused descriptor.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c =
b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
> index 1249a945699fd..2fc926327a879 100644
> --- a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
> +++ b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c

[ ... ]

> @@ -35,4 +42,30 @@ int BPF_PROG(read_array_2)
>  	return bpf_perf_event_read_value(&array_2, 0, &val, sizeof(val));
>  }
> =20
> +SEC("raw_tp/sched_switch")
> +int BPF_PROG(read_array_1_legacy)
> +{
> +	return bpf_perf_event_read(&array_3, 0);
> +}

[Severity: Low]
Does returning bpf_perf_event_read() directly from read_array_1_legacy()
truncate the 64-bit counter?

bpf_perf_event_read() returns a u64 counter value, but BPF_PROG_TEST_RUN
only copies 32 bits into opts.retval, which setup_and_run() stores in a
signed int.  If bit 31 of the counter is set or the lower 32 bits wrap to
0, ASSERT_GT(prog_retval, 0, ...) in test_legacy_read() fails spuriously.
Storing the result in a 64-bit global variable would preserve the full
return value.

> +
> +long read_prog_value_ret =3D 1;
> +long read_prog_value_counter =3D 0;
> +long read_prog_value_enabled =3D 0;
> +long read_prog_value_running =3D 0;

[Severity: Medium]
Will declaring these skeleton globals as long break the skeleton layout on
32-bit userspace?

On the 64-bit BPF target each long is 8 bytes, and bpftool's
codegen_datasec_def() emits long verbatim without inserting padding for
32-bit hosts where sizeof(long) is 4.  On 32-bit little-endian userspace,
skel->bss->read_prog_value_enabled reads the upper 32 bits of counter (0)
and fails ASSERT_GT; on 32-bit big-endian userspace,
skel->data->read_prog_value_ret reads the upper 32 bits of 1 (0) and
falsely passes ASSERT_OK even if read_prog_value() never ran.  Using __s64
(or int) for read_prog_value_ret and __u64 for the three value fields
matches struct bpf_perf_event_value and keeps the layout fixed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-clean_bpf_=
samples-v1-0-2095cdeda6a4@bootlin.com?part=3D3
