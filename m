Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367573;
	b=VC1XHnWzS7bRAu3c8wi0YRdoVzslZ4U/7dNgZREbs3XLof92mJWfshtac0jABfuJ3tE8
	 YDDM6RmWNoEVxmG/fbE2trknw8IDi8MEiaqE6fPEAwYsywCmomwydgCPQK+RwMCCSkHpw
	 oQCsYxzUQQIGbylVteCZuPEV7tNpEHMscZr1wrWsm4Pd2ixGikKvtC02tVbv+TZWwkQsF
	 m9jat0s2NYrKVrwnUOoarEhFaOvy2ITbwgbjVIJ3WO28/XpSV5Jdqp5F0EgRxefQsLPRv
	 AS+lbnaEIIeh+1g7AfUj+QJAzh7hkdU0pTz0ILOdYMI8vAhPeWW2Lc5isB+dHuZWvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
	b=mY8g6AZddo7xD1wXMIPNAfaoLkRtCH6oQ1cEM55iTHiwsv3vxQnVXfqNvtq9PxpG7c30
	 ueF/5YzaBkB6eMF0VqcsFkODziyWPk3NE/XvXz01Q0ctbNSMI5z7MqBu+uetjR2p+0+42
	 s9As8qAB/FrovQ3XI0iCALEKrd7Dtihz3dM5+xuPdFjU+Jd1U9XQkFo1yCw2Myw3J7dwL
	 nmSQkt1yYEWOvODJmpOZEsvd3ajuAL/hvefJqrTtrSW9Qkxw0tviqFesjCtVeesXUULCy
	 EZrCF1Kuob7FhUzH4dgIdx9MIekUyrCuCnS5zBcBltFBgO6MOM8SP9pyOaiKNm1dFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqg8uy6v;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB25C606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB25C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqg8uy6v
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso296315a12.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367572; x=1796972372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
        b=Fqg8uy6veRVQ853V6THesw6zzgSXbmWqLWjce4jYCBXtMkRoySm6fJOH3nkgjtgKx4
         4G0mLw4Ct/B2Chb9jtNHw5bgm5+2rkcLCeHSaSshwG40TKWwFpuahmyMKCmwxY1UveGx
         0zZ2DZz6tNrmkCjljq9amEjqasthUx3odnVflcjIQ+eNtb4m23wiDjO4ncFyaGUXYgW2
         qS+37tnSvMfwkWguLTV2GROtYdwnx06/pEiifjxxs2RXC50QiRr97fkO09lu0dKzRs6l
         5SRjttaTp0VAOyKxRzFZ+XJzBw5lmn404zCYEvXNsalE9InCCZBqjl9FENpwk9+qxPOD
         8A2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367572; x=1796972372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
        b=eqlkQYyAlTasjPaQrcriX7PgnaR/cqh6ksx0cJm0ftLvsWWuQImRirCgpOPS1VMuMk
         q+vRekbze09jE6pwg+ODqBqOgMTrmM1QZF1UlVe6wY+Fe9SJ72JD2RZcfoZqqRTriIpI
         h19HrlTL47s8toDxdxSxvAwRMPH2sl61qCMnjySSHFV9at5xiFjRQpX+ddN7FliL5Ii9
         IxKdHyv9I6U4dVdG6CqPDLcqsYEpS8VpATOeGvL/EGr0L016L2d2K5xtpMbzWxzmdxGB
         0bAyld0KdPWPJ/gIEAIqpLRc3Bb+GkICkUKofd05eIhJ5m4yIHAPdakPTOAxC24ErmU9
         3OTQ==
X-Gm-Message-State: APuU4Z8cBFECpjpxggHH9UO/qaa1BEOjSNzg+ynWezENM+nfZJKygcgq
	2E2OpnHSLMjNTmDPfyrs5s/S7+gHSKyozCGh/MjSwLQ0EK2EYwIqsOCX13Gtmu9oxfhK2g==
X-Gm-Gg: AZFdTZcHUFvN0tdtUPOBOMEbtEjzgcOaKOe9ZEQ+jAX9H3QSUuAD4gENFXWJbv7Nffz
	s1YPH08WHatEpQxQCdoD7hPb+HRmnCTJFMYEKDY6RAZWJi9CQe4e1AM09kD72zv1/vkCW0xvddh
	u9o40xjbrWzaie4ayudJEMhf2XRy8pgmsLm1fUOkMK9zDImHhnJWBbxLz5N/N7x3tvco1hLR+y5
	7oJPwvwZNCfFNiBiK0QWUy9z5F6MOWjvQUDz48hR5fN0Z5mP9OQXgCLs2bbmt+wbpYrI+oP2RLY
	AP7irPjGG8/RbBd+rRkmRVndRj4Q+fZWVEUJ9f0y3b9WEfrp4kLMIetHQ/w9i00tI2yD3r51lMc
	6qejPLSOukHeug5eOKox8hhzP7hjYwL9ojyycxRYbo1wefniFN6zNly5pXB3MN0l/7NCPylqCdG
	S63bDiOy6//cMBY2BR4VpCS6tOeFlULFCyDGTKDKEyfS4W2Hhxs85gHDVW6/I/Ui50naiVLn6+x
	uhhhNiOBl1rtz1RkvBvb8fxNH2vFBJAMD4qwCcWSTrbP09VVLekNDZbAhIY3252YINTynq/KOVM
	uI3OB7fGlfubJjrMTxM6W6N0y23jSqxLeQ==
X-Received: by 2002:a17:90b:50:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b5e060527bmr773752a91.27.1796367572040;
        Thu, 03 Dec 2026 22:59:32 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm846019b3a.16.2026.12.03.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:59:31 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	deso@posteo.net,
	dreamer <dreamer@dreamer-R7000P.localdomain>
Subject: [PATCH bpf-next v2 0/2] libbpf: Fix CO-RE integer type matching
Date: Fri,  4 Dec 2026 14:59:04 +0800
Message-ID: <20261204065906.1256-1-denghaowen59@gmail.com>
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

From: dreamer <dreamer@dreamer-R7000P.localdomain>

This series makes CO-RE match equal-sized integers across compiler
spelling differences and fixes matching of plain char when its
signedness differs between a BPF object and the kernel.

Changes since v1:
- Target bpf-next and split the matcher and documentation changes from
  the selftests.
- Follow Alexei's review by accepting same-name, same-size integers with
  differing signedness.
- Extend the existing type_based___diff and kernel selftest fixtures.
- Put the opening delimiter of the multi-line comment on its own line.

Tested in an x86-64 QEMU guest with Clang/LLVM 20 using:

  ./test_progs -t core_reloc,core_reloc_btfgen

On bpf-next with only the test changes, core_reloc/kernel,
core_reloc/type_based___diff and core_reloc_btfgen/type_based___diff
failed. With the matcher fix, all three passed. The complete filtered
run reported 3 tests and 158 subtests passed, 16 skipped, and no failures.

Codex assisted with adapting the patches to the review and validating
them against bpf-next.

v1: https://lore.kernel.org/bpf/20261202141620.366-1-denghaowen59@gmail.com/

Haowen Deng (2):
  libbpf: Fix integer matching in CO-RE relocations
  selftests/bpf: Cover CO-RE integer type differences

 Documentation/bpf/llvm_reloc.rst              |  3 ++-
 tools/lib/bpf/relo_core.c                     | 24 ++++++++++++++-----
 .../selftests/bpf/progs/core_reloc_types.h    |  2 +-
 .../bpf/progs/test_core_reloc_kernel.c        |  1 +
 4 files changed, 22 insertions(+), 8 deletions(-)


base-commit: 988a2b6378e65021d5d1e4a001f5005f5bfbaa54
-- 
2.43.0

