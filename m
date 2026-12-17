Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523056;
	b=eb1e8LvSHekERzGWEpOZbpdkASFMWllSEe+kyNnvvAirRJaJAoOSjE5g7g0cXNhoh5z4
	 7EuaMq+cwCRkYIen6Zkssf8nSKSNZo8Cv79VOy3S/k1Sw91bjGrbdXhBtZ6iDRZ7dNcMr
	 fR+KXRgH+94AM1M800jR5KbfUi2Mfa3jq6RGL5EG+u8Yvxa5/73RH6NlAegaNo8Gty6Is
	 lIehKtD6WSppWPMWgjex6vSsT7D+Pn0qkTNMTmHGnJbTg7Z5C2/HMMi3BtR/UXDfyYpZb
	 dEtKOtSi8lcoMGvH/nVVNqOXwd4MuZ3OIMYOg9qIJXvzbWNZHa1E6TmA+2NSR5LB/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523056;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bWYNUXplU4Ljl4kVoRZa6jRSgkucBtm+6F7s6qoGXWM=;
	b=WKpW7Jf9MXz0aBrq7RoSZ1TrP9JyzWJFPiMD9vwmw6CBcntJDThrm2I/7ixoCQ5R9qe+
	 1az7YNmmVR3Fa3gUHdEQT1+4SfxMEmgkM3/SeLoiZXxfw5S3ZH39APWn1RR6uFw7h4xxq
	 Qk4xKpNTzFKtNVQkfudQd93ye+mpoF71B+Ay9kAkwBjF/F4TdM5eYUVIwLRzOdgRmVAej
	 W/4Sk3Ik4yn3dIRnwJqxfA76a/zsOAGM5WauDrJDiHHuix/0YhCxVMDiu3H6HPpQDqy/U
	 VLmgvYN9ZLB23+UbwJgOexjXu+7faw1+Bnf/xXCqj0pE9Sl5v56z0a/nO9nBcfhJQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vrJr9+6z;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508D7606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508D7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vrJr9+6z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 74CE5C072A8;
	Thu, 17 Dec 2026 15:57:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D537E60439;
	Thu, 17 Dec 2026 15:57:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6A3D4103C19DD;
	Thu, 17 Dec 2026 16:57:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797523053; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bWYNUXplU4Ljl4kVoRZa6jRSgkucBtm+6F7s6qoGXWM=;
	b=vrJr9+6zxSIK7fgAV1m6zGjs0M1ggdftJdEqkPK5ZZbVO9m2hvOHWbqa71PbSaaEL7AsZP
	4TzdBMV6tjgwAma62LR3dMkhogQPn6OsazWotJE3PF9ofwPy7HgunS/vdtgT/Mp7h4Ecbb
	Pth/1wkDx6tcGDiq5zx2Mi1n/0y80mTI3PFTGQxJ+2wZtIgFbkf7kNkD1ZCyxSFMTL7dRF
	9qPSDP2+dEq30Pyypxit36hEwb0pSCoBeQNjffAlg56rF3jFvSvj/smGONchjpqpUM00Zk
	VKkLoqT8016yLGJlaWPk5HMpI6C8SeIOlM03DEWl6mMKH2+zGJ50bH9NLucXMg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:57:07 +0100
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: drop duplicate close in
 perf_event_helpers test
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
Message-Id: <20261217-perf_event_helpers_testing_improvements-v2-3-01a32e058bfa@bootlin.com>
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

The file descriptor passed to bpf_program__attach_perf_event is
automatically closed by bpf_link__destroy, so there's no need to
explicitly close it afterward.

Drop the duplicate close. While at it, move the bpf_link__destroy before
the corresponding asserts, to make sure to have performed all the needed
cleanup before testing that the program has been executed correctly.

Fixes: b6ccf2c4f361 ("selftests/bpf: Add tests for other bpf_perf_ helpers")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
index d1c45c13aef6..9d8d0a5e2d1a 100644
--- a/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
+++ b/tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
@@ -94,13 +94,12 @@ static void test_prog_read_value(struct test_perf_event_helpers *skel)
 	for (i = 0; i < 10000 && !*(volatile int *)&skel->bss->run_cnt; ++i)
 		usleep(100);
 
+	bpf_link__destroy(link);
+
 	ASSERT_OK(skel->data->read_prog_value_ret, "bpf_perf_prog_read_value");
 	ASSERT_GT(skel->bss->read_prog_value_counter, 0, "read_prog_value_counter");
 	ASSERT_GT(skel->bss->read_prog_value_enabled, 0, "read_prog_value_enabled");
 	ASSERT_GT(skel->bss->read_prog_value_running, 0, "read_prog_value_running");
-
-	bpf_link__destroy(link);
-	close(pfd);
 }
 
 void test_perf_event_helpers(void)

-- 
2.56.1

