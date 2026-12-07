Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612698;
	b=FRQ9eKd6G/Zi3yeiJ6BBGdjNRUtRW3Wq16TWEnDelXsCctxq6HFnhMjHYTZP/DV4rj9o
	 IqLxH8gmIDL+hpjY+SeyGWXu7UX4hF0mBnRVLU0/PEfcrhLzpaUFwmK3nSBJu6UIkZLAD
	 G5t8PbOMHWWdxKSfOkhWpp2F5wH+cdm5+CeEI7zu49rr3bB3tvK4xam07ijTLzeqlQFnJ
	 G8BhTh/Wz8S9/uSpOpYNbJ8U4H1mm6dv/jzh3ZoUaIpk29vijrhSf57m8QaazTFKxyfV4
	 LFTHiimOFSMTZSca9d2A919ozFp20uAW1hl5l6m30SLMzlYYVjE5Wzr2M3B/4oAv5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=;
	b=GNMCHoyC5a0MSxNHleDOYn2J+DY0soJ2u81ha7ncz7t4JJKlLAflKDyz85G4BHtzNVtZ
	 YMk+Ny5xpOqrhoaEKIOdi+S8g6ew763EI2aKwdMRimbQZT8N+XvWqa0gvTlkzFXTITCeA
	 +ID0Z72rJXt5g7J/rE1Zh54rKBlxTIndIIgSLk5VIW3iiFaU2ewePbJbuqp4vF0F4Gd/n
	 cBgKECeBDS76wDzPU7Xjqc9R8NRa1UBUg7kfw0NRqHjtY3QjKSJYzMmi0E8P3gBDx+67u
	 pYkHE+PauEjY2P8KJRJhZaYQnTre8aa9vQ3EG+8FYfZ+jXjfsn4bWS1QqHzIs/x31Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tjyd5wj3;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E68606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tjyd5wj3
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso18569465ad.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612697; x=1797217497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=;
        b=Tjyd5wj3gVxCYoxYBfMn3AN9qCqi4epUTgEmQq7XS3iuSAN05fQ4X0j+43ShLY0u4t
         NGdpYmF7uC25m+JjURMeU8wIF4j3vpF+fV7Rb2vchFXH+RVURdw2koU9V50dS9pzbX7g
         U5Z6ISfeSnr0vOv4sBGfVotTRGsBXObCZvDg/eIVmK3TFlZQkIJWgqrt3SJ9OUIsJbkH
         DuZayMfN1yfnBMQVb7324O/m/gcDYj4Q9xNiE1Slm7+4RAfikS+xUZXSNRIIYuZL3gD7
         7X7NzcFU3m/g6Z3Nei73G1bNkRgDTKDaSx9AuJ8Tlu4410+1dUTJjwKuU2bTU+adoz7z
         TDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612697; x=1797217497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=;
        b=urb3YYDagIwl8jA03WkutfmML6uOdX6hL43ebMGrpMnF3Mu03lh7UrYbkJsrw+ZnXr
         7l4tdbpB38DMtApb8rsZ9m1EVAHf1yIa9BIfopSxqJIF/xeIDzFsHIis1YxbIfieG+bk
         FXEb093k3Om9h2JgGOXjDhFHXx45gI3tGrKdMnRZjy6s3xUeVpwtVXS1rIEEQKpZkO3L
         S4PDLgeNk33vCT+WvK07c9kEa/p04dCe+OKReCG3nEBYKzTp+3Z0fxKIEquK94pB3hqB
         rvH1JC0AIrd2OXxMC5EHSbdwi/QnkBpV0J9bNutf2alOHRkqEe2xrHShc95emGcrouGK
         spUA==
X-Gm-Message-State: AB4q+uFlvz2joWenUXWTvJoOg/kdeKn4uwLS3zW5gWWTlOgmss0/nPyT
	CdFCf9f/Jaxo2Mi1b4yQMIB9ddS5YLzOn9lZeATLGezESE/5Y9PZtfOVCf1XsA==
X-Gm-Gg: AZFdTZe/nc3yLHjkf9ETDVJ3yDxhz9lVgAi5OmV15IXsDh3AR7tnCNifyhroGiNIar0
	Z4nEASIJOYgSqzSnxlVKr++4SweY5Aau261QZu27SiLjbldub+silaBCCzlmJnlo2DFYKlK1nAH
	05GxuoWkJpSIZYKYbQ+ibU2sJ8L8XpdImqh+WRxvJbVVI4ZqMS511CPnwyP3G9ODx/tGaWHOhGs
	C27aQM56dHkk0I9VtuSUG27O9pkOf8Iz04Jj2IMdRRmCSSMNOH5TNzva4Wen8x1fABcbII0hvOf
	0AXayEcBTyhguq9kzBfIIQSl4SuHQX2F/mHjHQCYXDDGq+DkB4Gpjf/wo3cizSYGlm4qsH1Z+Xc
	3eFfsyCcX73gxm1ebDBuJb/acfCUZroPsVq5PmSsVaCMb/9yQqaUHMcqLyEQBquDQQVPlqYEyr9
	i2LORkJasQKhXqXl+0OJdd7Z7fq1rzD6ZH87yf/HvvYIR/mbaHL8tsSnoTo1ygEufyqba0qOgY3
	9ykpQ5BDiTWEXYkz54NbH2Zudu6EJQEFlSO86U7jt8Gd5+uxs10Gtz4B2DDelhprYy8a2gGnriI
	1Xztt4rBZb1YrjqK0E9ax7JAUyV4cps5W9wIcPFkRBIt7/rgXZDbKwkFxCx7ZmLnRWO2gDzsOE3
	KYkibdJdzcdWo6biJFB+PsYZLrWfR1cvElGssxRSrse7MtxEa4h3VjaBvKIxmjqFxgI/k2dtsHg
	==
X-Received: by 2002:a17:903:388e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f1ba281417mr64051855ad.16.1796612696885;
        Sun, 06 Dec 2026 19:04:56 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm40766255ad.52.2026.12.06.19.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:04:56 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 0/7] bpf: Make calls of subprogs cheaper on x86 and arm64
Date: Mon,  7 Dec 2026 03:04:47 +0000
Message-ID: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Programs are split into more and more small functions, and most of their
data is in arena. JITs still treat each function as if the kernel could
call it at any time: CFI hash, ENDBR, room for tail calls, a load of the
arena base and a full frame.

Most subprogs are only called by their own program. The kernel never has a
pointer to them. Use that:

  1  x86, arm64: load the arena base once per invocation
  2  x86:        short prologue
  3  x86:        'call foo; exit' is a jump
  6  arm64:      short frame

The other patches make the code between the calls shorter:

  4  x86:        return thunk for ITS only where it's needed
  5  x86:        one insn for two, like lea for mov + add

24 calls, in ns:

                                  before   after
  Icelake, in tail position          102      34
  Icelake, not in tail position      104      47
  Neoverse V2                         34      21

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (7):
  bpf: Load the arena base once per invocation
  bpf, x86: Emit short prologue for subprogs
  bpf, x86: Turn calls in tail position into jumps
  bpf, x86: Use return thunk for ITS only where it's needed
  bpf, x86: Combine pairs of insns
  bpf, arm64: Emit short frames for subprogs
  selftests/bpf: Test JITed calls of subprogs

 arch/arm64/include/asm/insn.h                 |   2 +
 arch/arm64/lib/insn.c                         |  12 +-
 arch/arm64/net/bpf_jit.h                      |   3 +
 arch/arm64/net/bpf_jit_comp.c                 | 195 +++++++++--
 arch/x86/net/bpf_jit_comp.c                   | 307 ++++++++++++++++--
 include/linux/bpf.h                           |   2 +
 include/linux/filter.h                        |  25 +-
 kernel/bpf/core.c                             |   2 +-
 kernel/bpf/fixups.c                           |   5 +
 .../selftests/bpf/prog_tests/verifier.c       |  35 +-
 .../selftests/bpf/progs/verifier_jit_inline.c |   4 +-
 .../bpf/progs/verifier_jit_subprog.c          | 184 +++++++++++
 .../bpf/progs/verifier_private_stack.c        |   2 +-
 13 files changed, 730 insertions(+), 48 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jit_subprog.c


base-commit: f7b94a6f83119a5f09b236234fc5be1ac9a63255
