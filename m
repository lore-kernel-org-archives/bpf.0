Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261243;
	b=Y7R0beb+tEvPzYlOqe/keQjUgbLNNJ2lULM/az1XwDT2gqvE1jZ6JahPCRqlAkFnilxF
	 1e5MWBDXtiQmQrBzDaoxTJEoYS4BaD4ktutFvw3N+YYjBMZN0zDDVd+d3crImk1Ct7cTd
	 3SyZCt4nfjQOdNAbmAOsIlPN6mWDax7BfUB9GitkYhcnXj2+uW62kO+v42o+1CkqqI/RF
	 8BBYANgs6iFY4zi8pcq+An2/GnvIJ0LAhWUcvrwSkLz4JT+1HnqnfSZIkcf7DmhtjnZ34
	 nbrPRlni6axJUpOhAuas2Oz3stnpJwrE485/4YCspNp83dRPZF3iK5NIoX2i2hzVMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QHyT+YwxG4qEOlLZQm7GijgiXiyqifjeDAQs5EwBjM0=;
	b=xsnbfVkzhgRb3OHANI/RS9PmiNU6sx2NWK17Y5Ji8jjYW+Dn22AE9gfMw3pSzzanqyFr
	 qR3eTWkmdllyOAJDzusXtrULeY30PhqpbQO/x83hBTwWfOJG6aau/EeLD6/TYXh/LDIzi
	 KVy2KV7bM3Qg1jVzVzG4XtekESUZhmn6Ytj/PHTud69Z1tHpkK8TPPXB0MrUsKpgsmyTq
	 PjixpCDvEF+dfEKLcqo7vCdDaAisM78p2N4p75fdpK8i4y7qBghb2Jqb5c5GyQjNLaV1j
	 SYH2KFWlp3+1/gGPGlOxg+Z7pg6cCtl4KjcDGEJAd+vm7LnAgzqSDi1AOOfPZFsnw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxhAwhXo;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58192606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58192606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxhAwhXo
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5573119a91.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261242; x=1796866042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QHyT+YwxG4qEOlLZQm7GijgiXiyqifjeDAQs5EwBjM0=;
        b=IxhAwhXoeXp0+/CI9JwutDu6PgSqRIrZXhXOfTRh9cWwpy5c5pS46A0IRxt5sERt2X
         8OQRqOx0/2V0uVu0O72dE6cW/2UxyMv7n8MbPa+TQCVlEvvHtKh1nocWKSGV2Qc5qtmu
         o+2X/5A48/35ax+BqDFbU8Qfk+TVYRpQNPgU2eKZCeee5I68Uz/su9uOygBv1xonMuIZ
         fLcl80UZhDLbCDBn9AsHd4823k82JcqSNPMrSYiZu2359j1eaeuR1BHdfnEuf9L+K7gV
         qHKytx+8/Ph0pqgqNkIjsiVgi8q/r6+UmfUA51yK/1k4mnXvcupsig9boGOn75/2cLuv
         WLMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261242; x=1796866042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QHyT+YwxG4qEOlLZQm7GijgiXiyqifjeDAQs5EwBjM0=;
        b=Hc6aDiqjUWTbpVEE7+35BpmEzEzqJTyGHIafYCiaH3BbSmZ7VVekWHDVblUEB48Odz
         sMYn5eW6nzEC9be61E51z/odlvV3ZnSTussh5rGDV5il+OrR95/cmvcXP+zUhwQ3unqx
         c3EmMZkttm15g/tIqNyQ2Uva+4ZG+3LJpT+V+iE9htry8uZOxR9+vhjctQdGbp7D8pKA
         1kQrS5L/oJpgbdnfnY3u9yyYOn0jgqMr1Om6X0rgADghSbCOz+DapYuYO071mfUpNnDx
         f6LpCmZnU9GlBOP97fej71ksFhzSZqrT4JuhtY2aHj5cb03+GjgtpAtJdtTwnlBMZ5OI
         8d9g==
X-Gm-Message-State: APuU4Z+wR8QSivwY0T4AqAzTorYvy/EVkSg6aKwHGlMUPIxnXyTHqgtF
	Sz3dBr76mzuUiPlWHvpSJ/AaoCCrSc8ZazsLb2etUlHB0LuO6vheByAH1I0jVg==
X-Gm-Gg: AZFdTZdUAJXUOLkbnvt98PigKjYiaWuSRgUlgdMLOEP9IGHYzFCPCcjTnK8d5IsuAvr
	dj3cWYFvr2njLJM2W9ugQvPGfG0E3/mfyOYRJuj+CLSb0MXX0nkN3tnwgX64TC0aEytfVXN1jSX
	pGXzxt9+hiSRL1rABpqETFvPubKRY/IuOasR+fLbbl2pJIzOMCRAn4/yisbO9ZmyxDXNJYqAI/m
	Iti+G1mUD1XyAXWKD0mnZhCrXu2yYCCnoB06lyNk/0QxHAPNsoIwNjSfShifAHC4eKCO5LTlbet
	+I9tx3w8FoVOVord06C2FXuJBaWtZqmb8P9imGVLgDv13h1BNMECLMD0DiW6r9F6tzL8cMAqbY3
	rnC5viSS55b2sfc+srU3Sph0tHinGjvysrLIzN7TsN3/29gDY30vLc65HrK0ouaEaRY4PiI6oTX
	v8mY56sXUCr4C57qJ8smMnWchEb/JuT0nUO6q5OOyVTFCCY2wwu2qAsO2sJpM7F2V49kU7BWi76
	hbEEYWzhbaoNFeVvbsdFUMkdY3R9ROaWbR7jlUZXbvf7JJxj6nx7Aet2kngtj6H00SRZbsJbr6V
	bJ9T96sUlx6m1NigCMzxRtrWlzYH2MfcpuGLPHhwjV1YR4u90+gQDrMnk9fsELsPmjO1oma615i
	KVaHVzeiRWxHYEyPz1yxIUx5GQ7bNxEMYSReYFboGdWXbwbjoRICOoZDMpgPiEtjivzcIsCwLNA
	==
X-Received: by 2002:a17:90b:3d92:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b41c8e1711mr34369457a91.15.1796261242255;
        Wed, 02 Dec 2026 17:27:22 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7a9c6f9sm1596057a91.17.2026.12.02.17.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:27:21 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/3] bpf: Speed up loads with entries
Date: Thu,  3 Dec 2026 01:27:17 +0000
Message-ID: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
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

Follow-up to "bpf: Share subprogs between programs".

The time of a load with entries grows with the number of main programs
times the size of all code. Patch 1 cuts the work that each main program
does over code that it doesn't get to. Patch 2 checks global functions
once for struct_ops, kprobes and tracepoints too.

64 tc programs, 5K insns each, that call one common function:

  copies 0.42 s, shared 3.26 s -> 0.52 s

32 kprobe programs that call the same 65 global functions:

  copies 1.12 s, shared 0.71 s -> 0.10 s, verified insns 922751 -> 28990

Verified insns of scx_lavd 54574 -> 46541, scx_rusty 12697 -> 8703.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (3):
  bpf: Limit the passes of an entry to the functions that it calls
  bpf: Check a global function once for all entries
  selftests/bpf: Test global functions that are checked once

 Documentation/bpf/verifier.rst                |  20 ++-
 include/linux/bpf_verifier.h                  |   9 ++
 kernel/bpf/fixups.c                           |   5 +-
 kernel/bpf/flow.c                             |  25 ++--
 kernel/bpf/pads.c                             |  34 +++--
 kernel/bpf/precision.c                        |  16 +--
 kernel/bpf/verifier.c                         | 119 ++++++++++++++----
 .../selftests/bpf/prog_tests/share_subprogs.c |  32 ++++-
 .../selftests/bpf/progs/share_subprogs.c      |  68 ++++++++++
 9 files changed, 258 insertions(+), 70 deletions(-)


base-commit: 147acc591553f6b9b64d7d895e32332782e2a798
-- 
2.55.0

