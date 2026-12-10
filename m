Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891859;
	b=pJhnhNYQ/68lca3o0IHf9tWiVsHaASY4Gs3NhJNzv+VOxcQwGqSdpJiAcAX7j2+JGsin
	 JkExZlMxRnsFrCBg50vHTzUX79obxY0tBTKUMOEK2U3Yy/FdgjGd+pMKFrwLM9cnBNbEn
	 EAFL6hi8zmCpJjAmS21Q1iWju9tPmOMq4YabjiZauxyY8DFwucsg4fg6RSYiGV7Mx501v
	 Rfq+FMR3wIH7hhxNU02+GUtcwCJSpQlnay/BJjljz1HbxyY9lWKBa5ZqTLRUAsjax/Jhb
	 P2Po0OlCeBC44oDA08eSdx/CuX90/bhK8CUtQ7atx33o61QfJaz98CShj5DofQIrhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
	b=tSluhVIm4PKhx7wsy2HcYa6tVpZNmvEHQisdgesdXOSvhdZkyOnlyq1SMNFxI97IEE9T
	 X6V58YFHsAvpGm4Lt0KsoUs3Ggr3fmaI3f0Avnilh2yd7dW+aBriDJqNA1FsD92FGh5WO
	 udfpVB/U2hmNF8q1i+BNcMp16trWiC3o7BoOxI1G3If8Z7FQUqpQm+XIpwoByaLyJ6xfu
	 dAYU6D3kVcap91KnyiBb/gluitPSK/BBx9sinp9OLyVgfYZeR9tuKA9V4e6GDlXIeAx5R
	 dhmXemyeDSl3xX9yobQaQw96502PPESNrdCWD/JC0RrFxKDB4WCH/cGrK7iFJyUgpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E79C606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E79C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1253517a12.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891858; x=1797496658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=fJ+XEdiXJVjzOihtL4/Zman4R1YA8zJqy/kxpgcLSPRqRFIqmQs59PorwRXF0D8ifY
         PWdXbXe7j/36FLV/6r1ACF++ofsXro+4w/sTotm4VUSsOUxxe7ZxlowRQ5sFSeLUA/Vg
         jdL3DuBF3O2LHQ9gLNLfIYseT/vBi3H159YC1cCjj+CSC21WKPQVckkclbcOT7jyT0E4
         LgOcQXMVuH1RhFRkbXGJ3HC+tX8JfDcPELT0oIgdGhebabRww2Q8nPDkRZvEmwKlhcL3
         rebLYkhPt9RtPSyfQNGsilKs+GzDHi7aPUyj1+4nrAPqYOYoRNJoNIDTD58qF0Lt0/n2
         Z89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891858; x=1797496658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=gzqiM8jtBna4nVff2PAFyakEs6afiLE8uJtMv4HWbMNyXBFTDv5ZfCyneFdkh4aAfq
         AMypgTjzo01b+hTu0h1pTCs/sGeRVmNPDRFljKGCThticXpt19CMVUfQUXXeF3iytdhC
         F0TKjUxaII9NzTRbQl4qi81GsJfgTFFyjKgVFMfpFgZjqwzoqtb1d1hVG/RSi5FyOtuk
         eFrTTStU+79UjNluCtc7Z6dDDBz0OK3tkBgWLb339UF82pwPVukWs+kDo8xVff5tidGb
         Fx8KchdVi5da6xwoe1rwHr+bYSXMGzjrTScfm/BfVcKOqLzWhB3wE8ll2q4Sbb2kCuTq
         VaNw==
X-Gm-Message-State: APuU4Z/Vcr7mXYoe7yXyXHKiaIzXMUOoD+vFKxLw/j2xgfl+DyByqUId
	EUjlh2eb+OXdbGJe8g12b3GGPdV6iD4UY9v9PpoekkVissvOS30wDB23jl+BdZ3HK8N+9A==
X-Gm-Gg: AZFdTZc92PMXjvwXy5F4Jxp5gVe03BTUEzRvYQ3peGxZd8Cf39BswNQ6cBf8t0/kFeg
	jdTrK3p9BRNENrpy/tLwELYw2lgeAHXA8k550U98sSPmhPGOr2+3EIxqoyYHXQLDVigELu1xulI
	YHcnBldhfibp7vQB9yOd7+V+74DnSdRmu86UZoge4W23JEkMGbipOb9by8vwzpi47k9ctGg6GmB
	N/fqcBHbvu3XLIvmbKm01cK5y6ERSzYB4N1XNtDN+mzA1JRiTRUUHMA6i7XMQ99HjH77Gioc2DC
	IeHRCzUcpoUIHfnT/bsPR7j2PF+s9MUdT2P7Ol0jBlDAqWvp5i2htBhbpDmCWhJyT0en6nPsy1h
	Okk49YSEglxSsUHyBv0UGksJVTA02VGTVtxlUc5DLQezOt4nxSXHZKoNrBEZc6hR6CC+UTK8GAV
	R3pnLy27mX8PKV/JdIGm9yH2KkXq6X32rZ/6ixwQuWlFA31w+ehCtvLwRjV9sCxlf6/eGgufopY
	YpdC4zncmltJ56S63hWS+M7Cgdbf/2mKgmwEVaQrg5+9GmkbkZi2grYhxH7u2Mq6KQz+aYECDcS
	BWiWp47jX0aYnE8FkBHeZxOKSua2n3AKTQ==
X-Received: by 2002:a05:6a21:497:b0:3e1:549d:eedb with SMTP id adf61e73a8af0-41c536cd643mr5925361637.0.1796891858359;
        Thu, 10 Dec 2026 00:37:38 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:37 -0800 (PST)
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 0/2] libbpf: Fix CO-RE integer type matching
Date: Thu, 10 Dec 2026 16:37:22 +0800
Message-ID: <20261210083724.1489-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

This series lets CO-RE match equal-sized integer types with the same
signedness across compiler spelling differences. For plain char, whose
signedness can vary with compiler flags, it requires equal sizes and
plain char on both sides.

Changes since v2:
- Handle integers before the general type name check, as Andrii
  suggested.
- Limit the signedness exception to plain char. Plain char matches
  neither signed char nor unsigned char.
- Extend the kernel CO-RE selftest to check both explicit char types
  against task_struct::comm.
- Rebase onto bpf-next.

Tested in an x86-64 QEMU guest with Clang/LLVM 20:

  ./test_progs -t core_reloc,core_reloc_btfgen

With the v2 matcher and the v3 tests, core_reloc/kernel failed because
unsigned char matched the kernel's plain char. With the v3 matcher,
3 tests and 158 subtests passed, 16 were skipped, and none failed.

Codex assisted with implementing the proposed matching rule, extending
the kernel selftest, and running the regression checks.

v2: https://lore.kernel.org/bpf/20261204065906.1256-1-denghaowen59@gmail.com/
v2 discussion: https://lore.kernel.org/bpf/CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP%2BQ%40mail.gmail.com/

Haowen Deng (2):
  libbpf: Fix integer matching in CO-RE relocations
  selftests/bpf: Cover CO-RE integer type differences

 Documentation/bpf/llvm_reloc.rst              |  4 +-
 tools/lib/bpf/relo_core.c                     | 42 ++++++++++++-------
 .../selftests/bpf/prog_tests/core_reloc.c     |  2 +
 .../selftests/bpf/progs/core_reloc_types.h    |  4 +-
 .../bpf/progs/test_core_reloc_kernel.c        | 15 +++++++
 5 files changed, 49 insertions(+), 18 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
