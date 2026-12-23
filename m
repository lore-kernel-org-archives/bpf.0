Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989810;
	b=wdi0x7UF4r7Y+JIImtRYM7urE4UKP2ma94sHEHN/6VI8d245q1rzJNpvihysTRY4woQA
	 vYE6QpdsF32LiBRQJ4Gy2Sn13XetffqpwmcjFPSx8ifcukKh/ZW71YkXKwIKR6zxOxN4n
	 vLiJ8FHJhQI+PPqELZp6gnpeDuHaO+lGUHzuUt04GKUZG5TOUXobhxIxkzfZzbHsr36JW
	 W1m1+MkHH3lVbzN/urJSIsZYKcXW1K8n80yMXmAtDi7s5CIXFppUXNzduo0vd+WqP5Okd
	 HbuOplQHhUXa/ecDpUsZIQ7dhvdon/l63hGMHjmLEJBePDN9sR+ZY46a11Y2lyaViQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WJuSvaMY3hALClX97BNYKR0DGrPqmd3Ve5ezNecVEO8=;
	b=xYb8p1IeWaHnRQ3ATGGoSVP1y6h/zVlWJXjyudOdT/0h70q9yju6pikaLmJ/2aOsDheM
	 akeezOhYPARRh1Dd2akzqjuE6aq94fOy1U0hG9cOJvg9noK1C545Z55887tsCtry6MKsV
	 tXD2Mri+9SYg5/8zKKiyLN1AE5z+E/KR5UmApvbJxMAYMbOiRC741hcHcRRAmylT/Hdzy
	 TpxwROeqRQCYu7Xx2atYx4fypwiTFx7JLa57x00KDpLTOkVCX5SrB4s97xYrMpr1T6/6D
	 H2k4vY/RmFPj122T4Cj6i4Ti4wYumERszhXXfNr9rUJBuRx0LTRR09BRmRzB8uB9CIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbzEbieu;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D28E606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 01:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D28E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbzEbieu
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce4444892a7so614622a12.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 17:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797989809; x=1798594609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJuSvaMY3hALClX97BNYKR0DGrPqmd3Ve5ezNecVEO8=;
        b=zbzEbieuO2T4feFH8+bkmMocX7YxD8jVu0I5KQvCgMEtXo8tUKMAxLrJo8E0ElcX1K
         qH9IoNtRxP6Vzk/meEdrgcGK4u8Ki49F7EhcsYtMe5auLQWRPkGO62Zdk7rxi+FrykmB
         iDBKcNT6KQ8nu7/UldoYr2FyKtnwm9bqxaLbRbE9lOfmJwdkUZ1ZwapPMwChTXh4jI7l
         11NLNzlFurhqVQ+7POQKQhE/WcuoUK09l8kxZpME1vDbf8a1oJ3uFnCMjbXLcri0Xrun
         YUB5pQnmKJb6yqL24Lc1fxVG1Fz4IfVUouRcqowj8O3DKUrMlq98m5yCerizVuC/yp2s
         7m+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989809; x=1798594609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJuSvaMY3hALClX97BNYKR0DGrPqmd3Ve5ezNecVEO8=;
        b=oksP0TNdJ/mJhpS5BcrD+WaKs2G7HZC5cFsrVgOTBhuCqiIeok65nbnabDY5BAyWQu
         Kz6SXPlPEradkTUyGHVUvkO+pdV3oEgoIITK7VxOglaEJRSxt3KmpkIAjrJ/elhGHTi7
         qolBl7HEldd2DUHMWjJ6NHEr3cKP1gIGEZLfKxb0LxfWfvipZKreMG6IvIBgw13+SEPe
         SFDxrvxU7Ff6jcn4SYzrMaFzbWOHL3Mufjhx3Emkw1VJtUeyfzy90gMb6848vIFZUaRO
         /A+cx2SwG+q93+SOWgXegkGNVWI0eCBwSBSp2S4tJ6utnKOkjB+b562mDQBhH9+bvJbr
         tSFw==
X-Gm-Message-State: AB4q+uFnsOVece5b0g55gB1zAZqnMIstdWQDDWikxo/JQf8sjtiq0Cu3
	mhNHEO2JEqH91HZfXkYYugfLb1WCOFmyrCb09XIXYOP82kvEKB/z5dvBEoW1KA==
X-Gm-Gg: AZFdTZdtjDzDWXpWB9TS6BntYjV2T23Ao5OayixidVSW3/J2erxbL7K5LpXklVKaQti
	MznEPhxr+WT1mgaP5EKF7GIHK9BY26OVQq9dYQ4ldTrKaxMsHmpoKfTVqitWHax/jqS6bPKx1kT
	ER7fv81ePb8eyeKQf/K8zfpBlLz5dlpehx3pWreQjPdAr1FT4c4MXTTU3hAyAUDDTZAcc/RCATG
	KomwId0TRdWvNKZmteEg2tKSFRpy2kGHfsiHvwNqgT/rS0gDLNA2OCNtqXQetovnG8UV+NjyaVJ
	amJpDKDb5eoZt6GRBkxT4MxELwn7afYNzrB2swUzCiDpPArXdtlEKUpdiBWJex6FX2JOcZSNCgF
	GY6/fLp0jyS5VxZrEVA45+EO6Yg+BrSnD54PIQtL2+e5Xvie9GpFtW/4KECfeNWZdju+we9O8hF
	FfcrvE1DCXijIN5bzFGMEdhlFls3MAolbSDZNej46AVO6VdKnu9sDYFQ+rqsHldyytf5jO257Z9
	Rk12lQo9j2MgV9Zv2zEb/YiglXlUzce1PlWiwtVnYEz4VpvoGXazkG8lKJpC2yefh/bohtVS8bT
	MzdqUmybwWb7IA1TcbKFcR1z5f31KqEnE+cNwtb2zFU/X/BqF26m9KwdzS8UZ+TA7amFeCe2IcL
	A1EJihCMngjZVPdLbbIibdsellbVSU27gJzBjG7YXnTEetNrDPuO0m14yAGO8XjWkruL4jMCPhb
	sgUxNQk3HAtNxjk27yYFU=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr3654036a91.61.1797989808770;
        Tue, 22 Dec 2026 17:36:48 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm2720658a91.11.2026.12.22.17.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:36:48 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf] selftests/bpf: Fix stream_arena_fault_address with KALLSYMS_LINEINFO
Date: Wed, 23 Dec 2026 01:36:46 +0000
Message-ID: <20261223013646.3335785-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Alexei Starovoitov <ast@kernel.org>

stream_arena_fault_address fails with CONFIG_KALLSYMS_LINEINFO=y:

  test_address:FAIL:len for buf unexpected len for buf: actual 1024 > expected 1023

The test expects that the arena fault report, including the stack trace,
fits into a 1024 byte buffer. Since commit 6a058de2c2fb ("kallsyms: embed
source file:line info in kernel stack traces") %pS adds file:line to every
kernel frame and the report doesn't fit. The test then also writes '\0'
past the end of the buffer.

The test only needs the fault address, which is in the first line of the
report. Read as much as fits, leave room for '\0' and drop the length
check. Return early when the read fails, so that a negative error is not
used as an index.

Fixes: 86f2225065be ("selftests/bpf: Add tests for arena fault reporting")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/stream.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/stream.c b/tools/testing/selftests/bpf/prog_tests/stream.c
index b1ad2dfe432f..f50ae8b03861 100644
--- a/tools/testing/selftests/bpf/prog_tests/stream.c
+++ b/tools/testing/selftests/bpf/prog_tests/stream.c
@@ -628,9 +628,9 @@ static void test_address(struct bpf_program *prog, unsigned long *fault_addr_p)
 
 	sprintf(fault_addr, "0x%lx", *fault_addr_p);
 
-	ret = bpf_prog_stream_read(prog_fd, BPF_STREAM_STDERR, buf, sizeof(buf), &ropts);
-	ASSERT_GT(ret, 0, "stream read");
-	ASSERT_LE(ret, 1023, "len for buf");
+	ret = bpf_prog_stream_read(prog_fd, BPF_STREAM_STDERR, buf, sizeof(buf) - 1, &ropts);
+	if (!ASSERT_GT(ret, 0, "stream read"))
+		return;
 	buf[ret] = '\0';
 
 	if (!ASSERT_HAS_SUBSTR(buf, fault_addr, "fault_addr")) {

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
