Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026164;
	b=NSWmlOESUChaXSh0UMXYepBSobYX/IGODofj+g71qELfYWL+zwqM9iCdhA8dSdcyGWP7
	 dSaAU+dnXk9VOFCFLjUJb8yKZoP96YS8rM73/VrW7B4XTfqclDunM89aUPbAGtiNKa3Bh
	 uas/XqHi460VvRNHrlDLRm0OiSffLhB5qg2lZ66umgPKLVJxRRWmdMBj1+oXqP7ZtfM7m
	 6s8BeVGfzvtmI/ZlIQlgWFAwy4g54xVZX4U+AuTLL77pZNRHoAu+s5oph0MOr3o7+l7pT
	 RR9RK4q9XjE3DULgNc22MMWWEmH0cJjhrllxOB00js9TO5Rc2r0rChTgOqsUQ8JT8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
	b=e63ZEUfRgxkfG6Tvde471FyK0J/zrumFuticl1+4iw2ybNUT/u8YhCYWkJs1fAx9mJtV
	 G0ND+16MLhauJfvIsECoHtriOyVrWdO0gBawUVnSk3gHkccodvtaeiymoUTr8H4/yEjyY
	 AZRKikIVVBHBds6A/ITzrfyrxPyPkLVUkuAJCUAThPBrc16//ZJuodVI8lqtEzJFB4cUu
	 w6wLIFzhCCbkRuRIQXBj8EKPB3ksmJT1qlOy+uvympGKf3jI4QGj+JbqqJj8z6VolDKf5
	 cR/3ouE3syhK7dD0juJ0m9A/qon8KPFKoWoMmlGyKlcKvEtfIyJmCNwS+K3zH2G0ykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUiaN+OD;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D71606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 11:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUiaN+OD
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so559870a91.0
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026164; x=1798630964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
        b=xUiaN+ODmOxOlgPRTpkAEy0jqAbE5NEqU+j1i05tmc15RyR9KbVX8wr6Xq0LTouFoM
         4pevm0CoqGoCxtrVbR6hzikkgni/ig9FZ7+b70rvthyLAMhq4QmnFMIAHS44Hv5q0aHG
         DVSRp0KwCVy7BNKF/7GFj/5VsIyWjKCNOPNFtr0p/8hmkkDEirSpaVsRU4mJWL+bA5We
         30eA1fEyOndZbbk5HDg95mzUcctlK67LGQERqCNXCDsTeHndTUCtJ5HpJUuyxnMaoW91
         4lKC5c11eYTUzAYvSAHUhE7EYLE3/Pnl94Ciq+9Pzu6Ng17jHrhp0pwhcsjfDkD/BkzG
         8nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026164; x=1798630964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2k+jPPjlyIHHKSIEMgU+p9hVhedozMFWobzF4BcyMDQ=;
        b=2hr79/itAbsCbalW/PBEkdkQvfkAfyP6iwjhNFUHhuqUKuvv6TbALqwb9yv8qY1LO2
         aXbNIX6QgA4z6GiuUtpV3RkjOsa2zsjMQt+J1mK+d1Ek3cJwFNJu63utevF7STiRIgbq
         ZdKGr6TQAi2hfYQS0UPMoHoCj0CboI3tEAQCvJV3BRM47oOUAQheHcBvBZ/rCcxf/+rP
         rSURnfb9RsouXJtByX4v4pWBElxXKTCoI/CFyhgNDe2k2DtGgQpnphUcyFeFdpjsdEZ+
         CRBuxazAWHNOt+f012pRV+vK2dWRKv2xuMDsiO9m5RN5W2q2Fcqvdlmo8KnIb+qB7fvH
         pdcg==
X-Gm-Message-State: AB4q+uFZOPobvL8cnX2kkm6HRKh+wVrzytefMD51ZznEx4HeVdcI3f2K
	rtjm8cbp5iX/1sBodKup5osrLPsFt+e57qrWbkuIo724UDcF9CHsrdGwfrZ+l2Ke
X-Gm-Gg: AZFdTZc+2cVYG4y5u3cck0yeMF3Ay7oknRlLPriVGqrQIQ3WW3la3+DFLb36EVFHhVw
	6Z/oHbtk7zU/6h5I8oZ8Cmyq0gQNQrvmBg4PfGk9irkU2rWcOOOO56MO77qQiNafLaF9Ls4yaYD
	7uAea0I3bzKAzY2CBdBU8gBuh+OLjixghWIiulkKD7oa60jPmr+tRRXTA2/6DJuSbkHWanLamwY
	j6CMtSOG8VmHKubBxZRM0rpjatMw+ishMGXZwm63YyxRcRgbJufFYgVZIJE51mp5rHFWk4sg8Zx
	/EKrEp0GMq8ASm9poGvunWPBCtp7yvpU4hXYWU9GAPWmRwmLyPlFB/21cs8L3mpB4jJ8QWSDYin
	MdOqT+whae03ndErQ5e66b49Cq/maQNRMp+18AV4EIO0lFENGoE+rlUf/RsfKfcplXVlug4BKPV
	6rZanv9WdcjtHpcKg2rDqUn93ZySeynT8kJHo3bCcIE2rECDe6XxAhIC/gGB3PQ6d6ubTTBDc3P
	Y0S7yF9jURqorTQ5ad9HqgfW4AebcbUqzpPCmbjuhbSAF0foR7iQ3D3KdpY9pL5FpUPtCpey3Bz
	aFfaqFZF8gbS4wP+Ie3c+zydcW2XGiXTKMLb0+B5Txpz8Bl9w2HO1cPw6XohzC/pmkwawl021Kx
	m
X-Received: by 2002:a17:90b:2ed0:b0:3b9:be4d:1113 with SMTP id 98e67ed59e1d1-3bbbb486bf5mr3808531a91.12.1798026163596;
        Wed, 23 Dec 2026 03:42:43 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:43 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test clearing a program log buffer after object load
Date: Wed, 23 Dec 2026 19:42:10 +0800
Message-ID: <20261223114210.675-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261223114210.675-1-denghaowen59@gmail.com>
References: <20261223114210.675-1-denghaowen59@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Load only good_prog from the log_buf skeleton so the object loads
successfully. Clear its per-program buffer and verify that the getter
returns NULL and a size of zero. Check that installing a buffer again
still fails with -EBUSY.

Codex assisted with writing and running the regression test.

Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 .../selftests/bpf/prog_tests/log_buf.c        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/log_buf.c b/tools/testing/selftests/bpf/prog_tests/log_buf.c
index 4f821fdc4..d257bf8a4 100644
--- a/tools/testing/selftests/bpf/prog_tests/log_buf.c
+++ b/tools/testing/selftests/bpf/prog_tests/log_buf.c
@@ -142,6 +142,37 @@ static void obj_load_log_buf(void)
 	libbpf_set_print(old_print_cb);
 }
 
+static void clear_prog_log_buf(void)
+{
+	struct test_log_buf *skel;
+	struct bpf_program *prog;
+	char buf[4096];
+	size_t size;
+	int err;
+
+	skel = test_log_buf__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	prog = skel->progs.good_prog;
+	bpf_program__set_autoload(skel->progs.bad_prog, false);
+	err = bpf_program__set_log_buf(prog, buf, sizeof(buf));
+	if (!ASSERT_OK(err, "set_log_buf"))
+		goto cleanup;
+	if (!ASSERT_OK(test_log_buf__load(skel), "skel_load"))
+		goto cleanup;
+
+	err = bpf_program__set_log_buf(prog, NULL, 0);
+	ASSERT_OK(err, "clear_log_buf");
+	ASSERT_NULL(bpf_program__log_buf(prog, &size), "log_buf");
+	ASSERT_EQ(size, 0, "log_size");
+
+	err = bpf_program__set_log_buf(prog, buf, sizeof(buf));
+	ASSERT_EQ(err, -EBUSY, "reset_log_buf");
+cleanup:
+	test_log_buf__destroy(skel);
+}
+
 static void bpf_prog_load_log_buf(void)
 {
 	const struct bpf_insn good_prog_insns[] = {
@@ -271,6 +302,8 @@ void test_log_buf(void)
 {
 	if (test__start_subtest("obj_load_log_buf"))
 		obj_load_log_buf();
+	if (test__start_subtest("clear_prog_log_buf"))
+		clear_prog_log_buf();
 	if (test__start_subtest("bpf_prog_load_log_buf"))
 		bpf_prog_load_log_buf();
 	if (test__start_subtest("bpf_btf_load_log_buf"))
