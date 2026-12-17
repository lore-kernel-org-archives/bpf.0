Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523051;
	b=v5hmK9r1kIVvsPVgWmj6dXtm59uwuHLd+O/7oQuwep8FS98t7NDG95Zvw3RZAaLGmqz1
	 fG/zYuDcrsk/DiJZ1yxEmPdMnwWigdS9mkq24fVXDqjNxdGGpqk5oEDv1piN5MS0/a0Um
	 JUVA0ClJ9xQV5ckKslDdsIAutLupCtwT+L7l4G79vtEHVj5htEqpyayWZcy3zbWRon8ug
	 dUTTn3kKDIefSVE+8DqFdV0z2j2p1zbQpRMHgc84uRy95+obgOHwmbVYPivSuieKd6EvW
	 CFutis1f4hbWrmRo2pR7/6GrkOKFNo7mLeioODvmNn2rGdXVcTgcwz6nNZne1nsTbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523051;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=h5AYuEpBdqqvFWhBUw+7H7WlBPqL8sCoO7tygQ+Pblg=;
	b=rnZVbB5u9wYquY7uAlQ/0NpYDhgmhAu/9sS0TqQQwVH+KBxXs+6sIjAdQDJsWU2zw203
	 G5PLLbcP7r5vovnfmkkbVnyOtgUIPfnOtlEDwjQrrt0aYrGAlFTY7aglflDg9QnvYd2C8
	 WJ2DRKNpKb2mU7oMDBBmr+475d31SGIpz00q5wWzIvu0mcenr3lU9SX/mg1HZ9Cfxhgx6
	 OazXTdn5PHOaVub+MQmP0Xgorwc/cBAGy3l9Id2SCdsGxHV66uibNaGHKH9edbaL96KTJ
	 J4N0aOXKYlYcNdo1Q3eShiIsOlv6SfBInfVD2VfMqUiVfLYBYhOvd7LIq1qv48475Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yYXGbh7B;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480CD606A338;
	Thu, 17 Dec 2026 15:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480CD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yYXGbh7B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EC1914E41A01;
	Thu, 17 Dec 2026 15:57:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1AFE60439;
	Thu, 17 Dec 2026 15:57:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6678C103C110D;
	Thu, 17 Dec 2026 16:57:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797523044; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=h5AYuEpBdqqvFWhBUw+7H7WlBPqL8sCoO7tygQ+Pblg=;
	b=yYXGbh7BbC0p9qv7dNDnuNGKWhrypP3DuatP/fwrXDj963i9mZ6ht9t3a7Y5LrajLPOvwu
	hptHahWbYsZ3PC9+7BYlR3P0MXpikSGugTmPfOfL3v1yg/rQgw80hsVhCqnJ/W5GtsMG8h
	sjL3qsAqla1cZNCPxH8uWXv7A8lJTUxSliwgcchgZWF6KXFDLhBs8fBHmP3XVZoorIk36d
	IWUx0IqjhhkcklpgF/7myA5TrYFHmNKm6ex1FXNNzQmzOWwqUPXvUf+NhDHEARnFB4knEA
	2UuaXXLZtjCqDk/OJD7tHTfuSsQuYkcKXaAtBeeZ0Tx+z13bX7MWCgq3JIl5/w==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:57:05 +0100
Subject: [PATCH bpf-next v2 1/3] selftests/bpf: use proper assert on
 returned fd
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
Message-Id: <20261217-perf_event_helpers_testing_improvements-v2-1-01a32e058bfa@bootlin.com>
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

