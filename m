Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603517;
	b=QWaYR47DpUMosNt+am0Rok4QxGOG7kfHWEYtM/rU+Oli4xuX5woPymUJNDUI4anPkUft
	 /LiHV/u0UqkvSppP4dyqe9QtFNVUEyCJZd9zrqxz3zJ2tfynMDM8xq8XoH0FZeuYzZM7B
	 w+WOz0sMMVZ+/sSQieb7+ynZZW8G1bem8rYU0Wa4MyqgXxlgXyN9f4dYCmQzzkWci8Bjw
	 VYwE1THmdVsTLsvBNcsOC2M+yGH12i2L4mbjshrkXxIOmgt4xW2Zj2SkjukJady09aplx
	 jLikF3s9ub927z1L47RDI+jSxyWQb5FLD836aGAGAhDFwGLNQo1A8tsdQ5hb8nowCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
	b=Mp+kBygg9aLn709JEPp0gaKjibICOLglXE7nHnQo0nBcbD096GNLaomhVXNELOpHJe5Z
	 mETDB/knljdBnqJ7SNMwgvtjK/OtvT+gnKN7gmR8RyEPonAHjnqDORPBOFDDBp1PL9yQ4
	 1ohfRRyJc9NP5cEL+NkUcYOCv3HX23G5gA89jEo7xAnvmeFilUiswvR62W4B5coR0Wkye
	 fh9tahOQlY9qzvLaAZCCde/FmQFByIyyRY1BnNdCD5t2PRySNvs7lv1JMQs1vfqrhERn4
	 z2E1/g4SPJTxo93yjho1Fv+vNhXuIunzOY9cg77Q6Os2V82fQUsEYSPcVgpownWfmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDj1N6sJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0AD606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 04:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDj1N6sJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so8103595eec.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 20:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603515; x=1799208315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
        b=sDj1N6sJk5dKkzbfNzPgGu4k58/a7jDdRc19nzDRtht4w57pR3CL1Wtk1n0CEX6FPr
         Hsev0fYLQ/AsXl4Ya3Fhy0zpZMp9aKn5g464jPYDFkh8lK67XQjSWxFhOaaajdkjS4L7
         jc2kCrf6i6wxGBiClqRDdlRRGgQxzC6MzZeaq9O9bNCJLnOGILjB8QTkMxZN8CmHuBDg
         wzwIEfDfqndhvxdvBShyA4YPnevP/WdpG8Ak4bXKoKE4h3GQ/F/EdLNveB5S/N941QfE
         YsGcQ0gXxkGCA/3+b8u/aN9JqAsahNTR6eL36zlIL46cm/g/KL5ckMQejiT6ROT+9qN6
         rnyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603515; x=1799208315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
        b=egiLfUI6E/smW0C8OU47t9CQWBZNHQzSdp8jJycvDmrkx1xAGtgTch27goZpNVoN31
         Ez+FrYyTJHLrNA99nrVGVAC+C60N4mcWRMhDS3RPpDR2IAUqBMWum2CNZSWA2JUzvz0i
         /jDfvH32d0D8bM4x+Lfj4mgk3vw9a+vVvuJOBGXi9GbeexutCCLCej3xPFqYYW3BfQQj
         KX+rvfCzkPrM5az58K0Qll+XVeOtLyLOGkwHuDpSs8+qxosxNS5rrOs84w1h6HcK1NIh
         qjowKZ92XORaJ/RSDK6n+JR/wVCcbNBQ7AGqdjpjEFBt+dC35CQJ77WKMnGJ5gUXVzqO
         7pqw==
X-Gm-Message-State: AB4q+uHDQRGMh/1LhnLlyj3rXmm+qHF30+F30QumD1kBs2XK4m5Gq5Zs
	MXhlvpV4ACF5XiL0OgLpU00NZd6lqvMPuTNqCykN1OxUMHXDKkq/boRCpHMgPDHUSbo=
X-Gm-Gg: AZFdTZcCj4/7S0srTuZSEL034G1sxJ8g1EIi2BdzpZQn8ouySP2UIY/kiDj3YMivMy4
	8H+RVGkBtWo73IW4KH63reYENnW+DHFYN4WrlxlDhomOuUo2y3A4+BG3Lg26RMinh2UCZ6GqiyS
	AmE/J3Z228nUmCgv9uW8uhccrmgkRobayutxwB01MoDl6oe+AUAWhgBKJxFQmeWwWPNxts2GAdM
	irSvhb+llgBmWIM3WXFqy2owkzC4xYs6vSvMPg44IiRP/QSwbEHEpO8t1iRzJNxt+4fqXG+0sy1
	VglfqxaeJTxFhU+bQk8mH36wPMma015uUWPHJcNFmXoc3m8tDQ6/OiwYHp5/Gup/4ItNb+nBxfE
	KhQIXyGtN8644mfxED0ST1e+xJAxbkZzkiY7aPC99Tk/xuGXxfcHHOoid2ZD9H+66vhSgkwcdbf
	XNXaGp08RgEb6MhctbO+X3Ypq2fq9vDV76MnkWUJ6abiO2aSNjELAynUMwqkLgxvbJtpMemyo+V
	tWKS/2QhpHTkzUjaqKwIalYNESEnsfAYjWuozju87GQd2abTXe4LURPIVfNMsdUCsOycc8MgIv1
	vXf1sI0vpqgq9bq+XncacycdiW7ZpGxBvSsLa+kZgnatVbzOzE8YVk+jZqIeTUse1cd7H88TzMY
	npPDn5cSSm4temd7a1en+wCNTVGyIIQ==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr37907932eec.5.1798603515185;
        Tue, 29 Dec 2026 20:05:15 -0800 (PST)
Received: from localhost.localdomain (177.137.5.47.net11.com.br. [177.137.5.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm55421170eec.2.2026.12.29.20.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:05:14 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	priya13swarn@gmail.com,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH bpf 0/2] bpf: Fix accesses through a pointer that is moved back
Date: Wed, 30 Dec 2026 01:04:57 -0300
Message-ID: <20261230040459.1171-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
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

Since 7.1 the verifier rejects a valid access when the program moves a
pointer to in front of the object and the offset of the insn brings the
access back. clang emits this for a loop over an array. 21 of the 77
programs of Elastic's quark were rejected because of it, and its source
was changed in July to avoid the pattern.

Patch 1 fixes it. Patch 2 adds tests.

With the series the 21 programs load without that change. To reproduce
the failure, set CONFIG_CGROUP_PIDS. The selftests config for x86 does
not have it.

test_progs and test_verifier show no new failures. In veristat on the
selftests nothing changes outside the new tests, except the cost of two
programs:

  verifier_partition          insns
  loop_disjoint_apart         3277 -> 4694
  loop_disjoint_apart_bad     5662 -> 3173

Such an access stopped the first pass over them. Now the pass gets
further, and the verifier adds precision in another order.

Augusto Cesar Perin (2):
  bpf: Use smax for the largest offset of a memory access
  selftests/bpf: Test accesses through a pointer that is moved back

 kernel/bpf/verifier.c                         | 24 ++++-----
 .../bpf/progs/verifier_direct_packet_access.c | 33 ++++++++++++
 .../selftests/bpf/progs/verifier_spin_lock.c  | 29 +++++++++++
 .../bpf/progs/verifier_value_ptr_arith.c      | 52 +++++++++++++++++++
 4 files changed, 126 insertions(+), 12 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0

