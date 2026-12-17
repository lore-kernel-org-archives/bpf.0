Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523054;
	b=5jABke1ps9LURaiG83u4rCCj7YcKx+SM65KDuLzeZee8EnJIDL6YVGsgQRE+vmCt/NAT
	 u/RN7c+YOlrrwIXQvgyRPuDsyPlBe5YeIP4Wf++pxskyKZbKiVv3CQle8cyRzt+m9s4UJ
	 u0xDPX2teqLwV4KNdal2W8tBTONVPXfL9mddmc7rWZd8v3ICzWKBU+i/58kaKFp6hUOMB
	 aDlFQX5f6tX5Ds2YdjrysHSzAEOfsfOE1iYwY3D+nx/O6IsMNFXWATnw/hd+0JnwgJS59
	 m9Mwt/X45ktNfw3GyfsRkW6bmTiVDYLBVxs784kYMyEN8cyrWb3bijy6B/0eY2VwDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523054;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=jsJZa525mBlVYBkW6aIrDhUuxotj4KIz2tM9L/bDa7Y=;
	b=PLq+y+Ep+pLLONgyFNkg+B28xEHAznMMsqA9Vel/omUVmaVu8ARyiLFMaGn0Fcjg+L6b
	 DslPg5GmgVVLetwe20TT3dZNImEf6JLc2F1A0WzmFAPUbaH40s6PHF8S4I5KIGbjBTzML
	 SI3DBoz58PE5pVsiFujLg0Z8/wXSDvL2x+qFzA6DODEj5NXxOSJp9tAwiZ7zoZdI1Xnw0
	 Op1Fg1lkW4G/nMaUTBuHdng9gSYCYpKyMcjNr4WM+a8l2u2e55HT84rs8UQ0TOjP57AGZ
	 cRBKZKNW7WnWudPHB0gAOzcHkpDFcCts/k4O1zAtLShN05rJsU3rpu1EAWoCIO4Im3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OYBzRx9a;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC26606A334
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OYBzRx9a
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9337F1A1B01;
	Thu, 17 Dec 2026 15:57:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 61F3960439;
	Thu, 17 Dec 2026 15:57:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CCDD1103C1D3C;
	Thu, 17 Dec 2026 16:57:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797523051; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jsJZa525mBlVYBkW6aIrDhUuxotj4KIz2tM9L/bDa7Y=;
	b=OYBzRx9a9GGjH5DRz2o04tZhfHLcuWFt8uAU+yLmDB/kNt37i3TfdCMX2m/6N9l7x8ZtTE
	P9qRpgq6jkG7GRrW+WY5zCDrs88AwBCZLstJPACxmn4B4b8Gh+ZEnm+KxVE+Atz3C/Q0dW
	nWOzpEVT6goQQtM9NUOm+mXc/TDO2jNUNXHMneE1zU4TGvdu8WvjBtVpMa+COpR0CBcY1j
	Y9kcEFZoRuJUex3c2oXkMrPBzx+Mq4L157+0P09g29bW28rNbSClnNvT53yfOsQoB3fLe+
	hcOunYSeLsdaNCqcPxRH/RY+hsDqlz4d/Y1Alsk83jTRi+J5s+xN4QME1dJ31Q==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:57:06 +0100
Subject: [PATCH bpf-next v2 2/3] selftests/bpf: make sure that the tested
 perf program had the opportunity to run once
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
Message-Id: <20261217-perf_event_helpers_testing_improvements-v2-2-01a32e058bfa@bootlin.com>
References: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
In-Reply-To: <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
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
index deada285c72b..d1c45c13aef6 100644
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
+	for (i = 0; i < 10000 && !*(volatile int *)&skel->bss->run_cnt; ++i)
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

