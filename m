Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795542;
	b=rmqJcgJ10TQgPTE5rqnVpbcjhnh1AY81/X4/necC32ACQe5Cufnyi/4poUftBIAALEkX
	 bKLTV2fUpbpu9fyPVNMkBrb4PVEg7cm/bRwhsZGkbb3Wfc8GluwPTb2+gKty3NJxTkSon
	 +gJ+l5YjFO7LPQ3pTvgiH7bqV7NXtT/8yZQvp6I4EoAqV7GunjZi1rBak8VUH06dTyaxa
	 05wqTwI6Ccw2gtCnVdcU+UN//+5F7X2cPXEoOBRE0wZ7HjhqzbUbQXEAFV2mMQwheY7H8
	 HDu2Nv270RmsYTTU8YTUPXD24rkVy2DEKWK8fOaDL5AsAv88OsF1/jmhaS3mLqGw2Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
	b=GL/lajG0i6LFRFagFzXCaJYr29rFbK6XMXG1ErMkgwnd1NE+tChmvlvzCgKHbPQgiYCD
	 BEcj+fP9uYLfioyZ1IyC10SMFG3FF54nu4hwqKabePWGQMn4kDY/19czMWPXXv68WdOiG
	 qcQUeFa34BJhxsSCn/kMvCHCLRsoDpafMcTdHeSr+LnS34OD+hNBag7diMN4UATlQSNJH
	 QZSsZmyPtI/ZxR++l5sswzN8TuqdHpy/qYWuG3SNdKlbG3MR658bc8DrTweLhfaHoh/ts
	 YEGSkl6M1XrjhXXQKjL6AFJdXC/wsZTAClgoEIuxSUyQc3FB56Yu/sbpBFKFaRsGCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT+ATzJ+;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321DD606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xT+ATzJ+
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so588240a91.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 11:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795541; x=1798400341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
        b=xT+ATzJ+jkgFIVdkPhDhfdfl2E3Fec8Q3n6+GLvPFtikJF9oXroG+kaRZ5UzgYwHQu
         EwpgxSo/9unlbMXdtcHs4tNF0XFtmRLl/rNFlmUe2oZg+0gR/fE0KZIrIemMZy7P2z2/
         UMWQ10wbZTuOhsv7W3hkfapKl4tXf468ispLUymGllrUb5/FJzmrleatl2oCe/JVNIqN
         GBGGPO8YrnzXi3kF3EJeA0o+jkcEzV0pYV7Vtie5QWhe8SthtgQGY37KNxFh/K+6RILX
         7giBqoKAigoUJt7mBmSQdizfpkv3xmcTKeP2Ab6sSCgPtNHmGPbtSj3q0g5zKe8NI+WC
         rCvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795542; x=1798400342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2oxLVx/VGSYx71wZ79zxdhM5v3/JG+bqgCfyoboQ4=;
        b=sLGf3REQuug5XQhIRHQ5jcUkmzNdSOt/HwcZJDYjz+ptsx7iOaXIlxBqw1TnZoj8+J
         WtUlyroFmFy4ynW3p+9s9UKEauPsCtcD8EY4oclgjwPcEqsFjQHpS6tWxbOrDg5lD1xv
         1CrkZjCPSIJvEHumHjRSTqtRUniXUJ8ysCXIdCJJG33d4ko8P6/12ukezqhBe55fCWPF
         jBFqjlSFqHB5Wmht9jx4Tpp2v/8WabDsEisgUbqSwzZs2UGJbRXdyfRTFrrJI2YIl+Aa
         ECYtr7ptGJeUm4U6FbBrFWO/j4nXRQc4VjPAcKx5e6pHKm0DX07JOs2mOsCwLjJjKRD+
         0R1Q==
X-Gm-Message-State: AB4q+uEz3EGMnXjeXIfJ46E3KdZDpFcpymPo9XdaoJUSnnfWiGsqwD8m
	R3r8ocSMWWpBu1kLAn9cDDGljMHEGEjiLS9BxfvllymH1pWCHeUFhecm8WE54m8w
X-Gm-Gg: AZFdTZcXPbPoOhWGTDC/2Gx7o9Lewy+wh5mGnSYQAcZ11ttlJoYm5D552WOez7cC9jd
	9fQjvL7mBXSdIOcpMb6vcDPkUMdZNMI54dDuxpD6XaxDyLlwTkXiz5s5CLAFXXFCjUq/98vBtXw
	HFqL3PWIA4IyosquCLGFpld5rH+xIaPcJS0JPTpmO2eB72SG5uNBV3GLpM02D7my4cY1cKYMb4f
	nJEfEiLa7JCe5igMgmg+BJpx9Fpmy8Ey5xsGbblY/QUWRFJa9I0m6IWjPkIEmlqyihzt3AvSl1y
	C6ckUGftkJf+QMhqKUz4DPXk988L3QEAdRmQPdZmnaD8RzXLfgbXZaAyUEregYW3496wXL0Qos2
	jylW3rPExjNPSwZWFAKJY78lEpKSa1A263BB/G3ApgQGaOQSJQaw71DNz1BgvUWm5DrTI7RSJyW
	4bV+woho0a+HcZ+N2kgSnzOnJ7cUi0EmHLBc8sK8XtnoiW+gTlJBGxSzMT/oR6cAyrSHccPUN2l
	y0Dw0bkkovvsKToHOceYOl/W4a1EZ9x152YXs3sjK1RSyGS8XX2FfnuukMQHerPub+uy30V/Qj7
	djjobm43tPiZGQSa/u60S1SiAe0MtDAeSJ6UM8+iZCbzuEIA1YNEIc5/u9seom2OUlqkch2rJw8
	R/hJDttvL1yxSniK68MhlJ1n/h0f33I9sbWS3Z+5+2IamUpGp5yqxgq1a6DE=
X-Received: by 2002:a17:90b:5107:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3b9b3c23eecmr3401824a91.48.1797795541512;
        Sun, 20 Dec 2026 11:39:01 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm7880637a91.6.2026.12.20.11.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:39:01 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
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
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v3 0/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 11:38:43 -0800
Message-ID: <20261220193845.4016153-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A read of 1, 2 or 4 bytes from an 8-byte scalar spill gets the spilled
value only when it starts at the low end of the spill; at any other
offset it gets an unknown scalar. clang -O2 emits such reads, for example
for a struct passed to a bpf_loop() callback (patch 1). This series fills
such a read with the spill shifted right by the position of the read, as
Alexei suggested in his review of v1, and keeps a constant 8-byte spill
whose low half is dead.

Testing, on x86_64 with the selftests config, bpf-next 6eb627effe3d
with and without the series:
- The bpf_loop() example of patch 1, built with clang -O2: rejected
  without the series, accepted with it.
- test_progs, test_progs-no_alu32 and test_progs-cpuv4 -t verifier:
  only seven groups fail, in the same way with and without the series
  (verifier_ctx, default_trusted_ptr, kfunc_uninit, kfunc_uninit_multi,
  private_stack, tailcall_jit, zext: they need bpf_testmod, which does
  not load on this machine). At patch 1 alone, verifier_spill_fill,
  verifier_trip_count and verifier_equations pass.
- veristat over the clang-20 objects of bpf-corpus (all projects,
  239104 programs): the same 233325 programs load with and without the
  series. 24 programs need fewer instructions and 29 fewer states (the
  largest change: retsnoop retsn_inj_*, 6646 -> 6430 insns); no program
  needs more.
I have not run the series on big endian.

Changes in v3:
- Move the change of imprecise_scalar_spill_half_dead from patch 2 to
  patch 1, so that test_progs passes at each patch (review of v2).
- verifier_trip_count/spill_64_bits_fill_32 is accepted on big endian
  too: it reads the high half of a spill of 0 .. 63, which patch 1 knows
  to be 0. Expect success on both byte orders, in patch 1 (s390x CI of
  v2).

Changes in v2:
- Drop patch 2 of v1 (a 4-byte spill into the half of a slot closer to
  FP). It lost the equation of a 4-byte spill and was costly to verify.
- Replace patches 1, 3 and 4 of v1 with Alexei's diff: any fill inside a
  spill is the spill shifted right by its position, on either endianness;
  a constant 8-byte spill is kept when its low half is dead.
- Put the bpf_loop() example in the commit log of patch 1.
- Write the three new selftests out without a macro (checkpatch).
- Drop the RFC tag.

v2: https://lore.kernel.org/bpf/20261220081215.3950615-1-priya13swarn@gmail.com/
v1: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/

Swarn Priya (2):
  bpf: Fill a narrow read from inside an 8-byte scalar spill
  selftests/bpf: Test narrow reads from inside an 8-byte scalar spill

 kernel/bpf/states.c                           |  3 +
 kernel/bpf/verifier.c                         | 33 +++++----
 .../selftests/bpf/progs/verifier_spill_fill.c | 73 ++++++++++++++++++-
 .../selftests/bpf/progs/verifier_trip_count.c |  7 +-
 4 files changed, 100 insertions(+), 16 deletions(-)


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.53.0

