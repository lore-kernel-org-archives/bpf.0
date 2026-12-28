Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496157;
	b=e/Phm2GOEiRpJHHAbI3CSYRj5rXSJ5zI5DRlbwEO43TbmmCpUBEGRMHpXAeKTT0CZPqm
	 1XF2shnc+iT9nOFXB1NyS2cToP7dydcnpHjYEwHooMaCytZyHrshgATjek0JkHo99rTkZ
	 SgEpDjan57hVsm5dO59rKXoYLl0lS9UgcbruyS9+0u+502nipTTGh/3ISFNtIXyDs1Wuu
	 3Kg+aBjgKE3baX8wvMYbgxlQXun8jo7i0OaYg1UYg+nQN/2JrXRbDjk4XYfItJGAOxlfl
	 Z2rbsTDKAe/bnA0/Mk/fFa//RkLD99Quhm78WH2bqSI42y7pG4RXtWSAaM4yZLyeEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
	b=mAqGb94bj/prA05M9SjdOOpVRBWBGKw3qWr2Ty+mO7RD36y7YwGmm1ClMAodoO7shrZz
	 JdmdRTzysBGhtLFMs2xD0ApwSufqDf/RhplsbCIzoQJzYjhdv7FlB19L439xgUR3yC3Mf
	 fn4DG86NRM9r7pVy+sb89AFTtivEHU5QYOTqPkMQ5Hmj0ZrXBL2ZIxyZeBHTe7ugn0qfz
	 SoHp3bz2leTli0XZTtDaFnS+qweHwoJZtC1JeKTzXZAHs1lW4ufvrY/mnml6+4OOJVslx
	 s63eOqBxa5yjPEM536Ku+zLKHKID718JjYAjGr6mGrHXESGpH6LdVzMNbD7rJvPPZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLX67tIl;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE5B606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLX67tIl
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5690bc00e9so973938466b.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496155; x=1799100955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
        b=WLX67tIlOfwwQT9HzxeImNpzIiY1bCykq9fPlXM0khuK4IIGMpB+BAgV50DYXlVIj0
         JunnC+2PxfXOYLRHDvgDRsAPuLVTzj+udwOvzr4ZU9TCCdJB0ZLoGTZm9LOCvuQ+9Jwx
         WzkOknY9IGAsZdm4DUPLzscjAaYaeEk5zM2t6UlX3W2ACOOIS8+jAiJ09L/5wk2mTO2/
         66qJ7oiMdq2GOn7RuzJDQYKrR3OYP9STv9CY3+pUAJ0kUqL3laLBpC+Zue9ZS+BB6QHO
         JwSBxZ0TjjGamUH0IZmvCkuy/Ju54O3guAtyCuZG1+qnkSKaKXwisXfiuVe8yVItm4vc
         xdlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496155; x=1799100955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44MzWPTKs7I6OslMB01UzM42yXQyZUdTRtACXo1eV3M=;
        b=OKbmTVawYn7YSWVCq0CkJa83OHAiGrSTscclHmnR6hCTUqb3C9oHyF1q+KoxHrnJaf
         Fl1HDz+JBHiuuLUQXcEoxlmEl0LNla9q9CzO2IT40zg5ki0FWp5ifMvdMdjdJ5wch1AB
         APsB6VMsT3+ziZi0ioBiT1jbaMC4nSU975hm7r8MxoBZWD3mqMBx8DsawTb/0CHf5aEh
         Ld3EhAco4YBMuaEZzuR6xEUjeYy2du+LZ1FOfr8pJqUH8rkw4KIIaeyRQmk/DhdJJERM
         TH0AkkniNdSNvnAj0ASixEXRDo2JDNdZllD7daqrUuTxciQJv9mpBTdfzD+7YZTyx1Ow
         NTMg==
X-Gm-Message-State: AB4q+uEj1eExcqavo1AHlwhwG4TdcnwkuwQ/IcUlYXDUTvDNO6/eKmuW
	8npsX6mylaAD9XHl2uYdWniZV6LNqPK5q222czd7IdNutu1oWC6E744XC1PLUs9NnPA=
X-Gm-Gg: AZFdTZdz86hZpL7qvDMWbwiLmx7CWUxAzhECeD4UjoE9rvf1dxABTlJXula1rlk0K8R
	8K7LBDPDEHLmWYd0Od6NLIMK2li0G8y44/FCYh3IvVPXcjt8ZEkFAFnVKl235XOeZpWsYN2nF+4
	k3c/h32cF33xQVqeS4S7CgEr/qZ+oG9VtV+nMVgNK4u1H9wV6hZA9VmBtRAEesnDWPTJ5kpybVV
	ATybqCS8BbsjxAplMBxQhfdVzcLNikXu1sGviGLYDEvyDddUOa1YMTk/E7UleSFTrtuvqbEqhS0
	Xd67Z9MVavXROUewcvqEzt39pTS6/ZAy+JGT66Yjz2wJ76gqcDzObeslHqXZsLlRSuiGhL8xtkT
	eDSjQqw0vIHxBcEo4MFMsXPC7L9fjGYiIq+QtdMLY4Va5dEEatrHGkIiA6lD5TeR1yewt6UP7vQ
	r0zniMkZRZYQ+MfIHlaRZr0ZWD0MuNLE+ORkLuQQGmGiHFfhXEKQ+/68XOTI4AS3+lGIWe2xgJd
	PGI1aPQNY9eCUw/ihQZ1uyvKlMKI/kkBxZnDG1KOJp1vgrORo6Emp4PmpNRYfHKYD+0hn0YrV25
	aw7z3hS1WvDzSlsUdMckM6dgx4oDRthj1DYA3YJzJDUYYu8QZQCLRFcAol2OlLca+owVdlCnHWX
	pNTG8LorVrIGubN9bJqJUVKzdi4aef6qOzhrhmxtyKh5FnTuffHF38yZjNvVWptS0Qs94O6qbM4
	B3mjg15eKLrYGHGGW2lTgcYAgXTYHlk9As3zLGS70k
X-Received: by 2002:a17:907:608d:b0:c55:8a17:785 with SMTP id a640c23a62f3a-c59ea80ee47mr1293474566b.32.1798496155018;
        Mon, 28 Dec 2026 14:15:55 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:15:54 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 01:15:45 +0300
Message-Id: <20261228221547.711994-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes two cases where the powerpc32 BPF JIT computes a
different result than the interpreter.

Patch 1 removes the merging of a register MOV with the ALU instruction
that follows it. The merge misses three conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU only, not on
powerpc32 hardware. Reproducers are available to maintainers on request.

Based on the current bpf/master, see base-commit below.

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1

