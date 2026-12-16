Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418654;
	b=u4CBQk5sFHK/QYrwWDR6x6o0o3NDZ/08GrB/esLTIKwn4yCzx5K+5ZGMwUWbU7f+53ko
	 1fuyeqLRC7UxMZznU//vBRhh/IQmGe4gqJdZ9yx1XbREs6BnpRVULlf6XDdbKHMBt9agF
	 bzr8elmU6vedBgPzPCED0F3QblUsd6PLn8YQGwhlRMjUcEdJAjYHq77L6uMjT7fMvxJyY
	 QDj11s5YXBEV3EzO3xEzHtEm7flTCdUKxDgniduSSkmznnas1lTm+Ri/E5eA4IG4jw84q
	 CjMCLSFCMJo2HFMiDV1uAasecQrlwC5pewLIyUXucLClHIQyJcz2auZDFdDdwhnmZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418654;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=0aBv9P0Hjxrxd8thkuppIXS8xpEQx6alMNgmk4YeNjY=;
	b=NefW6IxOC16pbvvQ1Hs5/vi1xHAcEIthU1sFgRlhSPBTFy7MqqjofGfKwRsLzlSdzN/1
	 cdZZBrCto4SuSn6nIjn5sllnWl4lPSuIAeNGUEWB1vjXh9IIpDWQH0uztSrjHkdSM17kE
	 XPFDqQtiYjNpoO/SaAchMP47pziMYsE/aZH3QN+rvR0vrv91NdvsQz3C0cxC7OZYHp9F2
	 9sS5hSbkplH62ii7OhpvK0Ef/26itFJ7LMBogIFrg0scZ7vhzOeJg5xXApY9Zo6lvuGov
	 BC1ZwMzHfdORUGq3UywzoGh6Mn3zL0AYmY0mPl6W8UKk0+ZpLoKqQA9hKnoiuOhzkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EJoXB91B;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB51C606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB51C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EJoXB91B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 40F2A4E419E0;
	Wed, 16 Dec 2026 10:57:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1423A60887;
	Wed, 16 Dec 2026 10:57:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 51E90103C1EB1;
	Wed, 16 Dec 2026 11:57:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418651; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0aBv9P0Hjxrxd8thkuppIXS8xpEQx6alMNgmk4YeNjY=;
	b=EJoXB91B+yzu+PGQyVR+M0HtghUoZZNomitj6BOMDvFjxJ//ZWH7XceUJKqPqW1sBJok4k
	pIMFpaq/MttdtZuHv61FMjIpPTxiXW9ZZy+mXK70nhuUpSW5j9gUYDFAZAD5v32ko1TXk7
	3s+m3FIE2uCqwrLGn58k+xqmlwgluwXMNM+8j71OmmPMkh6Rqfo9tIFCqQ88g5126r1m+g
	JJF4XUhRHEvv5zeML01t83LHI7WnjyYV6uG7HMLjiLG8lLSFKYn4/vdcYvobLEnwepNt1E
	Iuy82XKz7L8LHOUxpzrU5B6S+mqdEN0+oM3A7Fc/sOo2RCJ1O4nzZqz8LKtlNQ==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Wed, 16 Dec 2026 11:57:13 +0100
Subject: [PATCH bpf-next 2/3] selftests/bpf: make sure that the tested perf
 program had the opportunity to run once
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-perf_event_helpers_testing_improvements-v1-2-d2c45b088d44@bootlin.com>
References: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
In-Reply-To: <20261216-perf_event_helpers_testing_improvements-v1-0-d2c45b088d44@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The small perf_event program introduced in perf_event_helpers test to
exercize bpf_perf_prog_read_value is expected to run during a small
usleep(100) window, which is fine in the nominal case. But if the kernel
chooses to decrease the sampling rate (eg under high VM load), this can
lead to the corresponding perf event not triggering between attach time
and asserts, and so the corresponding program not running. Such issue
has already been observed in other perf-related selftests: see commit
ae24fc8a16b0 ("selftests/bpf: Improve reliability of
test_perf_branches_no_hw()")

Apply the same fix as done in perf_branches test for perf_event_helpers
test: use a loop that breaks either after a large timeout, or after we
are sure that the attached program ran at least once. While at it, do
not set the sampling frequency at the highest rate anymore; just set a
lower value.

Fixes: b6ccf2c4f361 ("selftests/bpf: Add tests for other bpf_perf_ helpers")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c | 7 ++++---
 tools/testing/selftests/bpf/progs/test_perf_event_helpers.c | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index deada285c72b..b8df465f0d87 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -75,10 +75,10 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 		.config = PERF_COUNT_SW_CPU_CLOCK,
 		.sample_type = PERF_SAMPLE_IP,
 		.freq = 1,
-		.sample_freq = read_perf_max_sample_freq(),
+		.sample_freq = 1000
 	};
 	struct bpf_link *link;
-	int pfd;
+	int pfd, i;
 
 	pfd = syscall(__NR_perf_event_open, &attr, -1 /* pid */,
 		      0 /* cpu */, -1 /* group id */, 0 /* flags */);
@@ -91,7 +91,8 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 		return;
 	}
 
-	usleep(100);
+	for (i = 0; i < 100000000 && !*(volatile int *)&skel->bss->run_cnt; ++i)
+		usleep(100);
 
 	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
 	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_counter");
diff --git a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
index 2fc926327a87..aab244313b1f 100644
--- a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
@@ -48,7 +48,8 @@ int BPF_PROG(read_array_1_legacy)
 	return bpf_perf_event_read(&array_3, 0);
 }
 
-long read_prog_value_ret = 1;
+int run_cnt = 0;
+int read_prog_value_ret = 1;
 long read_prog_value_counter = 0;
 long read_prog_value_enabled = 0;
 long read_prog_value_running = 0;
@@ -65,6 +66,7 @@ int read_prog_value(struct bpf_perf_event_data *ctx)
 		read_prog_value_enabled = value.enabled;
 		read_prog_value_running = value.running;
 	}
+	run_cnt = 1;
 	return 0;
 }
 

-- 
2.56.1

