Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064719;
	b=QfYU+t7Lotkt/ea2OlxDiUYyvZktAzsjWEIq2Mf92fjP9LJt6vojfQ4B0tHpYICgmvci
	 xWwuhlOrX/g2xuEhAC8H8wkyeqkeVOk36r3H424wEtzmyKWo5+fVZRPdX4HoI7wfRHYiH
	 74mYXobsNumbWyRp1irhF0NThGuasnmMQF4Fsc+36dSqUjP//4gWcAsFXhjt/Fmw4HqNr
	 cQamYK+tZWvp9HWDaLv44PpuhI2rrNddcqi7MiC3SykIvJV1IJwHW24fgdj7vdNjVcWk9
	 U6vNsiIKHS8ATjxovv9q6QCUBhzqg/UU2Wp/t1tZjYdnWnVwavUsRF88eI78TInynlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064719;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=PJX+RXrT4v2PyCBlBT4gKqKUaoM2ghoPrdL1IRAj028=;
	b=UcXhNRODUy/grwqkigkJ6ZXJ2uTeBA+DYmj6jkQAhR8XYBLRflUGfF0Q5mct3Q76VUc/
	 5NuwwsIzLAuEG5qeLjv7X6HIUyJolOvGW3h7vjPT+y3lJZHTt2SHvdtTpZ98fKoOuAZSm
	 Irsm0LFVYmiHOOJUJcepH+CNYPNRTuT/0G1hHiwoXjnrq0AquCu1MKkAVJKmmcQPXnNuh
	 lpWThsCfUPLKvG4SnlU8fg/Yz9lSdmfmuKYSs2UrYj5+KIJzJVI4K7pI4MP43ke4k0Rbh
	 fNnxIsTXWTPaKEeTw4dheJExeZUKuMNXdyFuY7LPM8z5MVTb4k9zMKbKOIX95skdJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=bWO9qZ4f;
	arc=none smtp.remote-ip=63.250.43.98
Received: from out-2uec-a98.jellyfish.systems (out-2uec-a98.jellyfish.systems [63.250.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E8E606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=bWO9qZ4f
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmfwR6KBmz2x9B;
	Sat, 12 Dec 2026 08:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797064700;
	bh=PJX+RXrT4v2PyCBlBT4gKqKUaoM2ghoPrdL1IRAj028=;
	h=From:To:Cc:Subject:Date:From;
	b=bWO9qZ4fHQRQ8k9P1HFAOcdtVk+Ux1XCQXlCs8bGtdO8UJu/TeN7uEZ5c291n3zQO
	 v9GS67mjXuO0UOwK2Lm4q0clUXHuglGgrCoCWD1qcPe7obmeqX8krOZyK516sCIZY2
	 pDNqFY+eXhQmcOe4Exu+vqoNb9YayZQIPju9WG2cXUnLOP4o2q/AODnlI9Ia8OEJml
	 n7bAbgNwZdk9Hap3z5oTzaY1EgE0WhRBEpbmfvAy2mziwwcdKY8EAerzQhzngwedxP
	 s/9td3rL9U0ZmphPINxThFlUx3oZbyRCP3AnFqhg55E5BEKhTQK4K8V/6uRi1z8eRv
	 puZV4FweotY0w==
From: Tianyi Chen <hi@tychen.cc>
To: bpf@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	ast@kernel.org,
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
	linux-kselftest@vger.kernel.org,
	yatsenko@meta.com
Subject: [PATCH bpf v3 0/2] bpf: Fix RHASH batch cursor loss
Date: Sat, 12 Dec 2026 17:38:04 +0900
Message-ID: <cover.1797064657.git.hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

A concurrent delete can make an RHASH batch lookup report end of
iteration while other keys are still present. Return -EAGAIN when
the traversal key disappears, just as we do for a missing input
cursor.

In an x86-64 KVM guest, the concurrent-delete test failed on
unpatched bpf/master. With the fix, all 17 RHASH subtests passed.
The five batch subtests also passed five more runs.

Changes in v3:
- Rebase onto bpf/master. No change to the kernel fix.
- Wrap long lines in the selftest and move the LLM disclosure out
  of the commit trailers.

Changes in v2:
- Add the batch tests to the existing RHASH suite.
- Carry Mykyta's Acked-by on the fix.

v2: https://lore.kernel.org/r/cover.1794379108.git.hi@tychen.cc
v1: https://lore.kernel.org/r/cover.1794056839.git.hi@tychen.cc

Tianyi Chen (2):
  bpf: Report lost RHASH batch traversal keys as EAGAIN
  selftests/bpf: Cover RHASH batch cursor loss

 kernel/bpf/hashtab.c                          |  13 +-
 .../testing/selftests/bpf/prog_tests/rhash.c  | 191 ++++++++++++++++++
 2 files changed, 198 insertions(+), 6 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.56.1

