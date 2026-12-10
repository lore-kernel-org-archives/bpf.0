Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897637;
	b=hC7HCO4kN3LNnxmjNEvIR3+3gtt4LfoCnH2ljzkLczVIK8X21kDSZI2zNrAOFT2SM0oM
	 s74nRND0yRwCiT6vnu6yLpfw+wljhutMGWg8iqkNcikJUzidQPbo64Zxn7Q0cEIpeyELz
	 gzhba1FDiB/YeBbMWmJHYxxwzYvt9nUmLK90IghPaeyl9Pw+AqS61phiHHKDz4ijHYk2n
	 GB8n0zjGMwXSfMN+bhzPIL310JP8QdCjedmUYiofTF2o0FP4kyX92CSmQ9kmIKX8Nb4U1
	 v2epISw/8AC/sjCVBUImbTTtwLe2Xc0hDP0pnIWUEnyPz10Y5nsUwySiSQ1Dw8icT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897637;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kc7qffxoEkJrCD5v935xnU2FauEzkdtOw5hRGB8/8c=;
	b=FxDyg3LknL5Y+1aVITFroUPzWc/dxcgWtD2A7VU0JdCjW2ZTqG8yUVuH1UmMUysVQNWk
	 UNwwvI4qhg8hBfqP59JudZNX1RbP72dIZhUxPFEkqBjo7oB54xCpXgxPhza3iVqQXIfQc
	 oyUD0dkgOv4drVH65iYqbgHBbnQRJ62tIED86+2w78Xg2Vbqx0Yy5iP28qLfkShfj3+hN
	 U02O6hMaqgAK71t/WCpMBOphJLdSbX8G4ZLv0S6qxoGZrS9/kICwA4+6avH46q1RicZix
	 SHrkJcRNy0ZdUOMo2wR4Vuswu3aT9l5aOhwAoT1iYXuzohRqxeuJ2dfOyCF5LnG803g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=EnCFuCgB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nzjl49n4;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCDF606A33E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCDF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=EnCFuCgB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nzjl49n4
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DCCBB1400074
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:13:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 05:13:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796897633; x=1796984033; bh=+kc7qffxoEkJrCD5v935x
	nU2FauEzkdtOw5hRGB8/8c=; b=EnCFuCgBxU+x3v9Day97/yCGhWkLLWiKXabeG
	ZyMtENEob4PpyCNS36VKAS81MnEAlYmgSRLBrJhJDmWtM21CmcKBdMbfaqM6AMYI
	dr5PUcZT0SpMavK5eqm4bawz25wNoCqPXOpkBXNIHEtnxFJ24gSo3o3FiukiPR6L
	gFMYA5V6w2v/Hy6L5KZp/y0XVJUDFQdubjvKOYc95LlUceWu43d7M3uSW+En52lN
	Nx1p6yVmsY30/SQqj9uJ7t/kpuXDLkNpG/AZWw2Qi/ZE67U/hlwSmRTgC2sS/0OV
	/wlUMXyVSHopVsy4NbytY8n6Vg0Ftbm1ozEL5ERw5jOyJs85A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796897633; x=1796984033; bh=+kc7qffxoEkJrCD5v935xnU2FauEzkdtOw5
	hRGB8/8c=; b=Nzjl49n4S4w+x82r8YYBw+9w5hvIOg/gTJpo8RAYy7pdhuUgy//
	QO0M8+52UqmVSHPCMvUNI1DiDxIex4Wh7Rz3AmL6YJDIuHOVGxOr9Fjl0FJ5MOQX
	kRSV+d18AoYSEOpKn7/K0CyUi7A0y9NfPiKCDbVm00N0rFdU2B1yS6AqdQ39o2Ri
	7/1rx9+Cm4veXvhwTHdS44nhruGaEZPNT4iMpKI6a4AE7XqGmjK1wL6DOyz4hH46
	URQv46dtNv1Af0EkBVaM2pmPLfDiA/y9h+FFLrSJ/t33uw70w+e53vGoCbw1W3J3
	UZcvim+XVtQd+sr33oA0xIevSuxN5jk9x2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796897633; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:X+C2ULI5t583EpnHiOXVEOwhtv470bBja6EjIsAX8d75HKI
	RJyjc/bdmPASPsrExMKSpzW++oMux07OWGnQ5cj9QLjTyvgeNYMrV5ji0EZcKwR/
	eDh2mQYDdM/3hvNiPK2c6se9YlGNJfqI4iqHE0+D23TcV7VVRegDIjroD7q4opJR
	ghQsCInauiY+RSnCjndBJmWvG/jwIbA5ZfLlTHiH+FEhqqjQUVevyTRq+TwO2PTP
	FriGGH1ZnQQEsj/iHraBYRZHL93oHvmNpcQQK1nWIBosh1DBi6x3Gp8adMHUySzd
	hMSBeOwQzJdqCxBzAUYW24n6UnWQso2NJ///tjQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:qJuVld9yjV2lrXYbvbfu5UMo0peDAAaKpqNnGVs0Q7o=:pvjl2KobMXlaCc4cjIk818Khv+AkhAf2GV3zmLDkaFE=;
X-ME-Sender: <xms:YXsaayKlyl27wBkqRdIt3pj83mQTpYdLrrobLMlw6iSGlUFv5dul-A>
    <xme:YXsaa-gUTn8r0SLHUKdYh92H1fby0mli9aNvDis4ZnI-6wSck26Q43I1B2IFyy6pv
    u666qmGanzQ3dvTWSy_n3m4SNnMVnWeCmB7Di-Ki3MhC8KVGgfywOJS>
X-ME-Received: <xmr:YXsaawmUlQOqlqiPkA5FXbZd11o3pWR47pfbRKTelvu_oF5-I7O-iQTNRzZOXT5yvMYd14X2KfA>
X-ME-Proxy-Cause: dmFkZTFJA6IeHi5Pr/eGGeCK0X/tcWDJRVRZ2gfFQHxwOhc9oCjKG2pI5cw/IPy/39agqW
    VdAVLD5HCDmn+q9j1eZ2kUzs/tUaIsxZ660+9BlmXb8YBnpEzQ14JitbWkuRWAGwRPMaL2
    eAamJV7xmrAm+59SFLzebo2zGQWTENHsl2K/O5iD+DwvwQet1HnQg9dktq/hFUTTkUT4eR
    IjGAp9vBMYrvaG/cJFehCXC0bsynn4bHucDOrjE9FsJJ9lGFKWVNjEebDeDQeDxxYACBQy
    DmIEVSeBr/C67bi9tKJlntBlSRRp4DBiI2GMtiv7LTYmqKgIOonLgfFdWYogKYZfDFy6J+
    j6xcReIFPInLqGlU2KiSRLG/QNiK2ZBUtU8Nm33ux/DF6ZtjiKCQeJBzG0vgthQYNDOY6g
    l2ah4b2tGn1ySkAwI3IoZL9l/z7KkbkBqGi1q9QjcZpRzjBgcZRCH6at5o3Vh0ySCeWQxF
    /66JuUdC4W5G8N/m5GswL5YDNV1R8v1n7ZHqPsPIb4mfsPsu0BG8aCesqWKgDC6dUy+raO
    EeEsDAG8/6u3Aaqfet66LM2ESqmrmgySnQzaqwem+PX5FvL5soshPz135ez7PMFFlkZmwp
    dlliWXUmrGE735lCd3kQCUPbCt5JP84n0NW4KK2boQwy/CDaQYmLrAi/BCeA
X-ME-Proxy: <xmx:YXsaa1W0hnZLNHdWVXjeaq9qQxo8baSpYqWsN87wUEQSGHgNmECyYw>
    <xmx:YXsaa9v3uZzeWAgZTwlTD__m1wI49xBlDxl9AQPuidR6yzHVxuPTxQ>
    <xmx:YXsaaw5YWgGdu-5XlD0LSyR0SL4UZfSHGlM3MQ7lT1MhwHr800xNKQ>
    <xmx:YXsaa4SQ5mG28s9HJYJCAz3ozq5mwWcq10UntgSRVbtMFWCH0PhfDQ>
    <xmx:YXsaa3UP7HykdcCG-E6aiqMuHIq_ADXldrqq6ZLcifKgVnaWjfUttB_z>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:13:51 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>
Subject: [PATCH bpf-next v2 0/4] bpf: Allow syscall progs to find and open BPF programs
Date: Thu, 10 Dec 2026 11:13:39 +0100
Message-ID: <20261210101343.753227-1-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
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

A signed loader that runs as a syscall program cannot pick its
fentry/fexit targets itself - it can neither enumerate programs nor open
one by ID.

The use case is pwru [1] under shirudo [2], which runs pwru's tracing as
a signed loader on the target. To follow skbs through BPF programs as
well, e.g. a Cilium datapath, the loader has to find the programs that
handle skbs and load pwru's fentry against each of their functions. That
needs an iterator over programs and an fd for attach_prog_fd.

Patch 1 allows BPF_PROG_GET_FD_BY_ID through bpf_sys_bpf(). Patch 3 adds
an open-coded iterator over programs, bpf_iter_bpf_prog_{new,next,destroy}(),
for syscall programs only.

[1] https://github.com/cilium/pwru
[2] https://github.com/shirudo-dev/shirudo

Changes in v2:
- Patch 4: drop the walk count from the bpf_wq test and publish only
  new()'s return value, so the result is a single 32-bit store that
  cannot tear (Anton, sashiko).
- Collect Anton's Reviewed-by.

v1: https://lore.kernel.org/bpf/20261209103133.599935-1-martynas@pumputis.org/

Martynas Pumputis (4):
  bpf: Allow BPF_PROG_GET_FD_BY_ID from syscall progs
  selftests/bpf: Test BPF_PROG_GET_FD_BY_ID from a syscall prog
  bpf: Add open-coded iterator over BPF progs
  selftests/bpf: Test the BPF program iterator

 kernel/bpf/prog_iter.c                        | 94 +++++++++++++++++-
 kernel/bpf/syscall.c                          |  1 +
 .../testing/selftests/bpf/bpf_experimental.h  |  5 +
 .../testing/selftests/bpf/prog_tests/iters.c  | 79 +++++++++++++++
 .../selftests/bpf/prog_tests/syscall.c        | 44 +++++++++
 .../selftests/bpf/progs/iters_bpf_prog.c      | 99 +++++++++++++++++++
 .../bpf/progs/iters_bpf_prog_failure.c        | 82 +++++++++++++++
 tools/testing/selftests/bpf/progs/syscall.c   | 16 +++
 8 files changed, 419 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog.c
 create mode 100644 tools/testing/selftests/bpf/progs/iters_bpf_prog_failure.c

-- 
2.43.0

