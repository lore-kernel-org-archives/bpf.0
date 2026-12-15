Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345969;
	b=CS9BktsPJajANm15o20UIX9dP6tii8+3XXUlEbAacW9+aCMyhh3Dylc12Z5J87S+SM1k
	 JPaFMUDFltqMjXNpNvPcK2zJAvM1O23pws7cYQojDAUvEZBT/YFEIoyAuntUPv9KZvPP/
	 YFOv5iBKCr8l3rRxKzQYBubkW6SOTV0Q+76/6WRaFyz4787HktNAbpZSjWoNb+/ddrERJ
	 LXnptlr1+janr5D/7PY8sCQkklgbNVEW4feI946DgIXA/iA7nxd/o4LM/xsCO6kddEW2m
	 Jr4rUENbR60DWKk69e38d3aqX/A49OW8Z3Dg9wGBMMhZWJRit2pIUWji9EfSTOsVUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345969;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=OTv0msW02ajiUhUm6dyZUOAh8zQdHyXqqOMCS6Lox+A=;
	b=EcTk2JwBASuHCP6o1RYYFO63IzNdSDhmYBurHuKZWK2AzV7MX1SS3u2WrV5aw85BEt9k
	 CtWCMaQF6luh/um8KyvlUPR+a+CyAzR3+rKILn3NGZ+j61kVwkU/axw/z5lPfV0lv0UBz
	 zYQue2o+WMbifWFPe/baidsC44I1ci6zTJCLQFmV+uRSWJ9GRQK9rnRk2qTdf8O5Uh/oe
	 q9BUIY584loE/8w4Ta8OojcBH6ejqAEA0RD0Q5N49DKEpqCAMjtZjFa6JWa9lSHkYUTRs
	 AFfetzfMyKu61vRWt1dFHpX2fy0+HLUYlIQoeugGvsXvC491l7BsxyuQOCQoCCptr2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dP+rHWNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4EA606A326;
	Tue, 15 Dec 2026 14:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dP+rHWNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674941F01568;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345969;
	bh=OTv0msW02ajiUhUm6dyZUOAh8zQdHyXqqOMCS6Lox+A=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dP+rHWNVblGR6gok3M6JA7P6wWptQKrs3tQ4DgXezsAXa3XD22dWH9Y1Db+sAlBPg
	 moB5c3Ypa+14XS6d9knvOZ8QsLuK9A4TJF7LgxA3rfX+20QaO8fldiSdlv9yROddfR
	 LV6HcdjZue/z4SQXNn3A9yedio5QH2WiJbQ9uZgTUaaShplHd1U4qeZkFIh4umYtJa
	 uY8h92nmrzXtfkFAgP3VQjDtVwXNQ9zbk/TKyh9v8OukQvz6Cs5IP1U7KdZ4N7pe3E
	 LuMN/zoDwYvhcULd3wO/vh6CN8fuYHvA0yGSOf4DV2Fq8BYBNe6nqGRFkTrmW5uXu3
	 bu8f0DiroerhA==
Content-Type: multipart/mixed; boundary="===============8435704266269869358=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <94d8917ce9de19979467bba308b8337a52df69a6ee069ef8fdba598d99c23911@mail.kernel.org>
In-Reply-To: <20261215-clean_bpf_samples-v1-3-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-3-2095cdeda6a4@bootlin.com>
Subject: Re: [PATCH bpf-next 3/6] selftests/bpf: Add tests for other bpf_perf_ helpers
From: bot+bpf-ci@kernel.org
To: alexis.lothore@bootlin.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,danieltimlee@gmail.com,shuah@kernel.org
Cc: ebpf@linuxfoundation.org,bastien.curutchet@bootlin.com,thomas.petazzoni@bootlin.com,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-kernel@vger.kernel.org,alexis.lothore@bootlin.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 15 Dec 2026 14:46:06 +0000 (UTC)

--===============8435704266269869358==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add tests for other bpf_perf_ helpers

TL;DR: Test issue: the prog_read_value subtest checks once after a fixed
usleep(100), so it may fail spuriously if perf_event_max_sample_rate is
lowered (e.g. under parallel runs); polling with a timeout is suggested.

> diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> --- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
> +++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c

[ ... ]

> +static void test_prog_read_value(struct test_perf_event_helpers *skel)
> +{
> +	struct perf_event_attr attr = {
> +		.size = sizeof(struct perf_event_attr),
> +		.type = PERF_TYPE_SOFTWARE,
> +		.config = PERF_COUNT_SW_CPU_CLOCK,
> +		.sample_type = PERF_SAMPLE_IP,
> +		.freq = 1,
> +		.sample_freq = read_perf_max_sample_freq(),
> +	};

[ ... ]

> +	link = bpf_program__attach_perf_event(skel->progs.read_prog_value, pfd);
> +	if (!ASSERT_OK_PTR(link, "attach_perf_event")) {
> +		close(pfd);
> +		return;
> +	}
> +
> +	usleep(100);
> +
> +	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
> +	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_counter");

Can this subtest fail spuriously when perf_event_max_sample_rate has been
lowered?

read_prog_value_ret starts at 1 and only becomes 0 after the program has
run, and it is checked once after a fixed usleep(100).  For cpu-clock,
perf_swevent_init_hrtimer() turns the frequency into a fixed hrtimer
period:

    event->attr.sample_period = NSEC_PER_SEC / freq;

At the default rate of 100000 the period is 10us, which is fine.  But
perf_sample_event_took() can lower sysctl_perf_event_sample_rate (down to
HZ), and read_perf_max_sample_freq() falls back to 5000 if the sysctl
cannot be read.  Commit d4b540544499 ("Improve perf related BPF tests
(sample_freq issue)") notes the kernel lowers this value "when running
tests in parallel on slow systems".

This test has no serial_ prefix, so it also runs under test_progs -j.  At
5000 Hz the period is 200us and at 1000 Hz it is 1ms, so a single window
of about 100us after attach can contain no timer expiry on CPU 0.  Then
read_prog_value_ret stays 1 and the ASSERT_OK() and the ASSERT_GT() checks
fail even though the helper works.

Other perf_event tests that need a program run poll with a timeout, for
example test_perf_link():

    timeout_time_ns = get_time_ns() + BURN_TIMEOUT_NS;
    while (true) {
        burn_cpu();
        if (skel->bss->run_cnt > 0)
            break;
        if (!ASSERT_LT(get_time_ns(), timeout_time_ns, "run_cnt_timeout"))
            break;
    }

Would polling read_prog_value_ret until it changes from 1, with a bounded
timeout, work here instead of the fixed usleep(100)?  A fixed
sample_period that is small compared with the wait would also avoid the
dependency on the current sysctl value.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49561798332
--===============8435704266269869358==--
