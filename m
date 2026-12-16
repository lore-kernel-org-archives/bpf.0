Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418652;
	b=Pc+4BLjGKOOelBDA3clshD+U8Ks0+WzHLnecQGE+1UNmvHnVyiuWfdMZNyVu9Ke6m61s
	 AXRDbFwPr0ETfn+c8SVIF1mA4ezMHaizxNQJRrMzQ6ZZLwBOjJToHR81thC/7W83w+TFL
	 Xu5bFnw8uL7ERAFVanich3bG/Niu5D/SfIxSRzg0IIlWeSiiFmPaePwff5KqT+5td6XRl
	 aC1BXlCGaQj5eVAHgcAP3nO+XgcPi2yJ3Sm0CYw3MbdOfjBSCl9KSjtbbW8KJo5ou232m
	 iY22soNWY5rsEBGTZVi2IQSWoFsNUdOP3eD9kVsWftAU0nNocqDV9ZtQlNh65ionQMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418652;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=h5AYuEpBdqqvFWhBUw+7H7WlBPqL8sCoO7tygQ+Pblg=;
	b=0Ud5qmc7NqhWU09WuR1nS5U8oyX+fRY0eGgKZs7hMSZTeO7bAno39JdXLgBnNu16yae2
	 ohgZxM1WGZH7g/fJ6Qd5mpACqFx5hptKfn5pOTNaHI0GoxVKQGBhVWNbLhuo9I0Xm2l9a
	 C8msixKl8Q5sbodkWOVCUNjqXMZ3jFGWPy4UWacRXizvqu8eNQ0P7Yspy9dl3nllK6+Se
	 L0XAcagPFpyJ0SVU99TSMXnOs4gVBAgVt3+5v9kLUbTyAxia8Jmoi8qKbLxhlBnzYb/Rv
	 HogSP1UKU76dpn1AwEnfLcUXkZrHTXSsTmWFzNtjAlZkvP6/LgGI+pdnZVnw8aS5dsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=k21kSTgi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD15606A327;
	Wed, 16 Dec 2026 10:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=k21kSTgi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 22786C0728F;
	Wed, 16 Dec 2026 10:57:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C79C60887;
	Wed, 16 Dec 2026 10:57:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 456B1103C1EAB;
	Wed, 16 Dec 2026 11:57:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418649; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=h5AYuEpBdqqvFWhBUw+7H7WlBPqL8sCoO7tygQ+Pblg=;
	b=k21kSTgiJr3uRuGT8nMJ5cV3VhUQMXAMgASMRYfDKerViuUya8MyO4Xiu2WCaXslBLJQ+4
	txzZ8BHO4aoeeAeP9AdPLsXGzUozbTbLA928kMQv19/Mh4ekM4EsG7C7/BM8ol607+64nI
	LCV5NW7HkUWAonIzAwa0ztjSlQfXJzFrpAqEfI9TSy+l9aC1w6+I0VI0ZeSfldlMYxIgZq
	th90Me1HRSLwcGCGTLdnQJtPBFH2sJ3Z+mh+lD90HmRB0u5yOJfMBxRoYmPtArCbQyxMiU
	5Emh4o2ru+wmxLBAPrGmcizrpPv4EnuSRfjOPkGPncWIOBFSK6n0SNB0rOye2w==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Wed, 16 Dec 2026 11:57:12 +0100
Subject: [PATCH bpf-next 1/3] selftests/bpf: use proper assert on returned
 fd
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
Message-Id: <20261216-perf_event_helpers_testing_improvements-v1-1-d2c45b088d44@bootlin.com>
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

perf_event_open returns a file descriptor, not an arbitrary error code,
so it should be tested with the relevant macro.

Use ASSERT_OK_FD to test perf_event_open return value rather than
ASSERT_GT. Also, the perf_event_helpers test relies on a
software event, which should then always work, so there's no reason to
skip the test if we fail to open the requested perf event, it must
rather explicitly fail.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index 5cefd135109d..deada285c72b 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -17,7 +17,7 @@ static int setup_and_run(struct bpf_map *map, struct bpf_program *prog,
 
 	pfd = syscall(__NR_perf_event_open, &attr, 0 /* pid */,
 		      -1 /* cpu 0 */, -1 /* group id */, 0 /* flags */);
-	if (!ASSERT_GT(pfd, 0, "perf_event_open"))
+	if (!ASSERT_OK_FD(pfd, "perf_event_open"))
 		return pfd;
 
 	err = bpf_map_update_elem(bpf_map__fd(map), &key, &pfd, BPF_ANY);
@@ -82,11 +82,8 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 
 	pfd = syscall(__NR_perf_event_open, &attr, -1 /* pid */,
 		      0 /* cpu */, -1 /* group id */, 0 /* flags */);
-	if (pfd < 0) {
-		printf("%s:SKIP:perf_event_open failed (errno %d)\n", __func__, errno);
-		test__skip();
+	if (!ASSERT_OK_FD(pfd, "open perf event"))
 		return;
-	}
 
 	link = bpf_program__attach_perf_event(skel->progs.read_prog_value, pfd);
 	if (!ASSERT_OK_PTR(link, "attach_perf_event")) {

-- 
2.56.1

