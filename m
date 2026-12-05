Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441896;
	b=pEE3v4GpBttlzr+/c+eGaPqN+q2mEviLxnX5U38va0zi9nVz9PZgULfxhJrjZdvw/EGx
	 u5e20MclRio6JBOQnwMMzGlo9MGIs694TrbRmSiBK3kxIGQ4YPM/tLK5A9XYT6a6QthFb
	 BsufgwfFf41mDUwdEvZ5DEX3lp/4Vz8IKeBJk4OLq2dTO5MtC8bxV762sbkyRkOrHvds3
	 IH0Y3HRkmcaTygPRWKesywx4rGLW/ADAVATs44w/pnDRw6d9ZbTLH97EYGXElYI8VsD4T
	 UFDUmmmlHzWWN3yVV/AvpBLHHGwuCEDldhqtBkxrx2q8rReBHaAkCS/KM36XRcbhMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9qIdu/N+gG+ePtytlHDobcm99MmoivskkBQcq8m2Aw=;
	b=Kf2cm3RHirgyo6SNhAn/LrL9gkeEZlCE7pb2T3UDEBnY8bBZtNZBdxa5vDJ8xInZQXWY
	 Qc650yUgSXRdl5Z5HRaj5agM4VYSt1gfgKjEcwTKDn8LEKD1XXzT3GO2+HjMn90QA3ZLl
	 ZbWHyC7VMObjDe/u5Mvbdgn2QvMwf+C/sqhBqYR7/v2x9DPLe3FVaiWrwId9pelmEsV98
	 AvvLLgCB8SsTX64o9sReTsvIHRWDtgBIiJ4rrTivCCVBSU8srIutFTb1KqVKA3BGIRxqb
	 xrKp7EBX0M9x/i6LAfor0SwRCwxLUjTgViwiq1wHVPDJtFzHlMZka2fJZ/tkH3EspQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrELF7qP;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B30606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B30606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrELF7qP
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so925195b3a.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441895; x=1797046695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9qIdu/N+gG+ePtytlHDobcm99MmoivskkBQcq8m2Aw=;
        b=RrELF7qP8UlAWKMZBy5Co+SGKpmZsZv1ZY/W2gxexy2bVBnIrv9R0TH6gdV4iIGhGD
         3Agtk8olzkWSasgjmsro5YNEAgNGdD7w/Rznsys+oO6gCHrFHm1fWralUi9MRsB6UgY7
         AXvP+rF7UhyAP3O/Ocf4vMBFpuwi24ASgZQGOJKBXLabPrK3EMZRPy6clWdwJkpIAU4q
         LmHsIpzJZiOkA9hc+2RgVttgHAx35mHkS5Tw4PkTgm8zeyJtwH1XXZmGFVi7c1mjIq/B
         pwheHUKWPDsUE5kWyoUFEvCLK13VF4090RMY3s7cEtUeSzwSizP0JqUbgteKjvJixt/L
         RMlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441895; x=1797046695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9qIdu/N+gG+ePtytlHDobcm99MmoivskkBQcq8m2Aw=;
        b=TM3rh814kGtpcJq4/lzkZptSfGF0eSC8fKQTjcJ+KgklIIzGpucoMetffHkFlg+2ca
         vr5q69V33YAoe7ZM9tAI4QcNxYBrLSFUyqijfeR8S+88LZokKIy9utKxPO/2CYCAzint
         4Y9YHckkPCDqnxUIpNK1dehy9xA7IpVoFoF6hc90U01nru1/rApnTAD25hnhixBRXWMw
         IJnWPnAdJfj5NoHIStjwxXT73KKAxztX4iBHhQEItk8wRt9Ubl//BA+O98Io7Dx7SeJC
         7vCKZiB5ZelPSrLqz+JOu5tvs9s84ZjueCrFJjHLJQJ+OLFneK8DqjVZni/Gg43RYYyc
         Hveg==
X-Gm-Message-State: APuU4Z8joMVZ5jRBIVX1c9mjddRZoEefmVvHpikNJpG+f0r/tKB7gaKY
	x0abNN0FbNedKEMGHx573uiLg+ejVjHof5WK77HnvufWzE2Pvmu7tlF1zKixjg==
X-Gm-Gg: AZFdTZeQNKPr5hyU2NYsfE8FsTqsOQkqpX0PrA9ben7KJQtsNzdHJ/DA3AWyqitVUa4
	ZYaHOlw3OjMCiBM8dfF9ktXsd4JQy1FDUbrx6GQeugYkr7osrDOYsb32jPkNBtWZRaaW+B3D67V
	YpVQ2nCgV9mQ0m0XyFbVA94dw6LNsL0irzrs+/uqxMkrYudOxiZc+l9S3ndyVUKiiw9CTP0ZaXs
	McH2r0+kua3Um2SrTxVUKVQrQWv0yVzwfC/6HbmF87Wlw48/s+vrMUnlvr7lxVyjFQFekYoqXMu
	J12mGOmhNloazbRZbvPHl1yCuAMCILg35TXgSzaRUq5QAEx3V89V3Kt2u3TOJX0Jq1QipDX5+Nw
	fmfkhPfF8VrLoQ3hayAi3QaPv7ZrQR7gFtOL38VfQ91Pt3l9ikm3KbQj4B2lsLfP1W3JemEaekz
	/tBRbRyODmgnFvl2HgqX+mftUzjWuUeb4hGz3FruthgI6XSYqthgW4e76HbHBQbNhf6/cHQCLPN
	D0MdkwOiJjQDE2hJNbWO4v4yHOYL7Ix5qQHsmbXvMd9JEm3l+bEpwFB/IaEKAaMejUjL0pXHxWo
	qCZpeE7/7bqJWUXe0YbBfn9XQEfKcynHQTHg+4kTshg9EwonKWaGNIL6ODXIm3ISfLV6wCdea6s
	oGRGnkWEYp1Ch1Dc0cyhcRTdAqdqVR0lYoeO47367fKYOdLK5i+X4OmO+PYUYZXwH4MNJctktK4
	A=
X-Received: by 2002:a05:6a00:2e95:b0:878:34d7:69b2 with SMTP id d2e1a72fcca58-8de2f09bd4dmr3044342b3a.57.1796441894754;
        Fri, 04 Dec 2026 19:38:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm2742012b3a.34.2026.12.04.19.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:38:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/7] selftests/bpf: Wait longer in parallel tests of libarena
Date: Sat,  5 Dec 2026 03:37:56 +0000
Message-ID: <20261205033801.1046411-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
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

The threads of these tests spin in a loop with may_goto until the other
thread starts, and give up after BPF_MAX_LOOPS iterations. may_goto is
about to get faster, so that's too early. Spin 8 times longer.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/libarena/selftests/test_parallel_bitmap.bpf.c | 2 +-
 .../selftests/bpf/libarena/selftests/test_parallel_spmc.bpf.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_parallel_bitmap.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_parallel_bitmap.bpf.c
index 017add229bef..a0fba6994a19 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_parallel_bitmap.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_parallel_bitmap.bpf.c
@@ -9,7 +9,7 @@
 
 #define TEST_BITMAP_THREADS	2
 #define TEST_BITMAP_BITS	(2 * BITS_PER_LONG_LONG)
-#define TEST_BITMAP_SYNC_SPINS	BPF_MAX_LOOPS
+#define TEST_BITMAP_SYNC_SPINS	(8 * BPF_MAX_LOOPS)
 #define TEST_BITMAP_ITERS	10 * 1000 * 1000
 #define TEST_BITMAP_NSEC	(50 * 1000 * 1000)
 
diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_parallel_spmc.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_parallel_spmc.bpf.c
index 5fa96eb74095..e04920738121 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_parallel_spmc.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_parallel_spmc.bpf.c
@@ -17,7 +17,7 @@
  * and operations are wait-free we just spin around the quiescence
  * point instead. If we time out, we just fail the benchmark.
  */
-#define TEST_SPMC_SYNC_SPINS BPF_MAX_LOOPS
+#define TEST_SPMC_SYNC_SPINS (8 * BPF_MAX_LOOPS)
 
 /*
  * We track all the values we retrieve from the queue
-- 
2.55.0

