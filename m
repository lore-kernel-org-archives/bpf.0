Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294750;
	b=AFHAXRN/NiuIXzv/1UUv085KjV5IvwxWNdg4+CGU8rRyqHDCIOw50LwQG9tZwmbTppvp
	 dgqUeJL2eqsh9nA8SIJyd+wKHWq31ko8VDIcvwCfeX3gMZQv2MWcdGGGxIOzRNmjuHR9N
	 hoECsptUiAGYTAuf/Vk+poTXOtNJOSY4K2FG/+qp8grMgV2g1DnyABApHa/KLxSJr1uC8
	 UyfkeTYcVpFhiZF7euCAbRccjeOVKTzNnDNAV/LfAMolw8a6BghniN2whsVX5DouDS9qP
	 /8ikIRWHc1NleCAE2cn3jWLBkIQbfAybDJsdZJmFXSZZIU2rs3A6wsw+1xVIpHXQmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
	b=LKGnyvgky4W9J37ExUxV38PlzWMaVliVLR3hiOq07LJESVcVetEwdoqQJLI3LMNYBGt7
	 U5T9u9Q+m/T5uzeEfqNrhA7xQk2gxQldOp+k7tWPuZtumbpAp+xwQ5kIp/rjG9lWAUy2Z
	 UqV/bCHzxjvGEn6q4WK2WHtRZVLIJVgM0t9ipmP2M4/gzSWfb3HZVsrZm1cFDLN55jmZ8
	 MHRrJZs1Zffiijh3wtolP2go13MwNGa3o5jnF77VhVPtBvvbkvE3h/I84UFMFUO9+X8j2
	 c8zsokStI5Rm7MCdq8R1p3+OJpbM1MeFHh6lMcAlae1/D55k2/psln3oAvD+D+lUteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spp50K3M;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424C2606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spp50K3M
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso32606295e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294748; x=1798899548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
        b=Spp50K3MYNPMkB71SDiGLkhnZ9f369L/n+8pzI01nJtS/TWHktspkrV7WE3oAzgl5v
         pd2na6828MdaXxdHR9hVcPCRed6yurl4jcc6PoYe4ipwLR7+YP4aLYo64NLsM+0SnVUs
         95F62BkpIXLVlyBdRLGM3g5gmaU8PRPyqxBUZrEdI9zviYhiwatcyegPi24ZpoTJOPjv
         q6hJTKjsi04L3fb7Mchk0SAUOnF52iTAkeN36d1vfz4+VmIvPCLc1lnkp0aHg2s+xRMZ
         +yycP3If32sMMKsiy2Jo/eEeOxDmvt8JcAFGRnhEyWlZUfArHemnbkCFkmLcaoTA1js2
         XlvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294748; x=1798899548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
        b=GBD0uzlFFYamUcRfoXPseNDbZDRGA+ikRMtiEenmz1tjpzIOlAMUev5xpESzv1BELO
         3eoAbMQMIQXkqQBtcOUqYwm77odWc7KjrusG5GZdQWvbPPL6nWpmn5IJLd9WrCmMBr3Z
         Kuor204ypbLjv5b9sUlX9zKUtUTuPxed5lsCd7m0/P0xChnIx38NKYMyrHn2u6S+YvV0
         mP270I/RlMAvqT3yOaXKbJ86quvcqCD5Og6c09XKt+fWFPH7+KoePSczzPUnZLvwgvtB
         3PGzyrtvcL0nUs1/3xYC56FEj1f8zAjNz65Ty4iMJzDPB8nxqPA+0wENRlHO0+Q51Jiq
         OAVg==
X-Gm-Message-State: AB4q+uFINE1ehdaSYWm6GDwYQ063ZAjfQFTYc4xtzu8ukX0m+t7AWWqF
	jCxsdOklKPaGeu1TKQFTVVC145nYcqGGQhPo62qegKlNVMi9GJJRldvdw0IYTYI7
X-Gm-Gg: AZFdTZctxpFpv78w7qQnJyONSFPRB+FcltRLkE2inuFfyWxj0J7ni9/KJUvp7duc9fk
	cqo8F4Tb7gXdnVLvE+B5lh1wSp71cRNRvrCELWnrAkV4cn9BGw9CK34oOHKMXz7Vq7iE+jTrxzL
	nNuKP6CgpaquyqjSRCtKPwGKEb7u8zfjpleGt2qR/4GqP/8HFdUu9nQakNHgG7wlu2+zihoEOGi
	1WgAtrdNK5h82WuM3g9vaZCW4EISEd7CtR1GskI8uKgKiZPzCpZVjNforl1ctR+48dAEDfPfbtu
	60wh3KIZevd9taF46ahZs8QNwHlfPcFUzorxleCSD7BrfiYrEVBFPSBlNdBRiS4eZPTDaRgRH8/
	e7yibhGY5JBkjKRcyKF/f89kKNEXnwUWM0qJMN9zCiyT9+T+LHAOD5wPUKJDGbVm08Eh45nwm35
	DFxYU3wqH1v1IH6/3vIN0J3+VuyncPZCDwvkdovbed1XM5pVoigjc2OGvBl/knkkYxfwMolM1Ah
	NUyKa+v8eZ4pnwVqxCpu3keJpNHPZDnOf/NONLo0e1ToagDiPovDqK24P62al5ZfkDYp50zVdb8
	5ubtfb+X+UxlKuraOBbnzDThr8RDNZ3wG+u61ju52KjAD9RmaiRSdrXZ+uFJd4F8bHOjEj8aOfp
	NPlOOHJdoMQYAB2fvcNkczHWmm19WjApMg6Rc6yOoYBbl7e+/zRb6l5cGIg==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr224188635e9.9.1798294747619;
        Sat, 26 Dec 2026 06:19:07 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm280785555e9.10.2026.12.26.06.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:19:07 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf] selftests/bpf: libarena: Fix flaky asan_test_buddy_uaf
Date: Sat, 26 Dec 2026 14:18:51 +0000
Message-ID: <20261226141851.255364-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

On a busy host the test sometimes fails with -ECANCELED:

  run_libarena_asan_test:FAIL:asan_test_buddy_uaf unexpected error: -125

The test writes to every byte of the blocks that it freed, and each write
prints an ASAN report. With PROVE_LOCKING the 18352 reports take about
105 ms on an idle host. On a busy host they can exceed the 256 ms limit of
may_goto. Since the commit below, the kernel then cancels the program.

A free poisons whole granules of 8 bytes, so write to one byte of each
granule. This checks the same shadow bytes in about 15 ms.

With three VMs on an 8 core host, the test failed in 16 of 75 runs before
this change and in 0 of 75 runs after it.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c     | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
index 3266a28f53d7..9c95fc790312 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
@@ -99,7 +99,8 @@ __weak int asan_test_buddy_uaf_single(size_t alloc_size)
 
 	buddy_free(&buddy, mem);
 
-	for (i = zero; i < alloc_size && can_loop; i++) {
+	/* Each write prints a slow report, so write once per granule. */
+	for (i = zero; i < alloc_size && can_loop; i += ASAN_SHADOW_SCALE) {
 		ret = asan_test_buddy_byte(mem, i, true);
 		if (ret)
 			return ret;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

