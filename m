Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143996;
	b=Og9zszYfgZ/Rg2pIeHpoMo5YiDWCzYdsQ/yhFwGs1X5YVSjGaQWv0oW9riuIDsyLHtiC
	 9tX11GutyHwOQSEsFqp92ssYp+sUipLAaISfWvvhkDxj7vJr8AOkfhC27d9sJ30bhyPzm
	 6E910pM/DvNik/uhkqbdEm4jb9QyilQ9GJHrB8z9wIugMnX5g8MpQpO3toZTpgEHLcnrQ
	 axuDFgs8yq32eEkCNlJoGHiEYtFbFVlZDI7AcEZEA5Z1wdpPo6vRRq7Dm/xJI/SyRr+xW
	 VQo/tGkUcquK2J4zSgnyptbGBhUvfw3zHH0VDluwQr5x0ejoPE6Xo1+x6GVXe7t5h/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
	b=RalkdvHFZOioL1F6M83sA2cf7mKivVUfCKVjXJOB7ZYStP+DaMuo8P/C4gXQVHwwdYHh
	 0eQeMggZ8xAAIFxavEy7bHNiyOInjp+dxjfae1zaLMTweV2uCP4nnxaDfbHaEmzsJv6Eu
	 dtS7uS5GJEDK018wTRP+H3U+krlcUbFN9DkBdTrp8mjtmNmp6Z5z14K549nSs1oY+Clgk
	 HkJFQGpdSDqA4DWmz6sjJ+Mj6AifQOTlXqkLSPK3Q4XThSVPpdgqb4IK3QTi0Tk5RDI1I
	 Eyes7T0Z2XvPQqL8WS/BMcrIKbds68kN5vnjVrlaszVkTfPkcJzUEwfngH8AMv0RqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CkLlIf7j;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55768606A338
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55768606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CkLlIf7j
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1081508f8f.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143995; x=1796748795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
        b=CkLlIf7jbJQP4gJHvzEuGvWvCayh0FBE7RsWlWTzW8I5lwYXt0lv10tJ76u7JDExbs
         ADcxb9SH5tcoGO2VO2G2j6gT1PtxMSGea1xpLOebOGB9GSlAo4nTjdCnXeWH9oveMr9e
         if/eUH9jyLFzqBtu2t2A2L8ibcQ9gZu1Wp4K7s6qhNmzFtGZUREdJlh7MPX51sYfVXog
         +rFuD35x6AjDud/mJgfFhFoxg7lkNNE7QCZAAcVPJZAIK1b1M7RhLag3ezV+oLakgfaO
         vLAMwuaVTESbkNcLuh5IOO3qSCd4mDGA1zcPA8qr630P/rr0TaTSylAeHZb0jkUvelE0
         MScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143995; x=1796748795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
        b=vTQjbTfD+QKGilAL8UeEMXB9xFo/w5dNLAudL/XNdeIZ6QXOCUAJ2yRKFsya5NpoG/
         FhIIQIjidbNzw+SBx3mxtCupNt1VVPHIqDkixNgxmaxcasGe6mosboxq3wKClqBkHMWH
         H29z3UD2OwemMl13OtUYsBryU/KBiYWVvX0KYg6AUn1sDaNvmDdGrMmcnrJkv0Nv6S2x
         RwKLeKdVHfpJXsG/AqU3Bt2rRYKXak2fx5xTj/gUMbYQo1kfRWYxfPVr33f4NvVbMP0N
         Kax+M4obi1/Nq5T7wNNAApMZcuG6d3q4LKGfmUb9FOXVV+45jqmEQPibaovRVk+Pbe5W
         aLzw==
X-Forwarded-Encrypted: i=1; AL+hErEUYSBunCFkqCoe3tuENl4vc6qXDtfMbYkVO5U/VLPECeKUqbrKfFFUaSnHDF8iFnIJXSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uMIIKjPl6GV/eJLDi2CDn9kQfYDxrfzJAU/c2/u9rWh7ve28k
	PHmHUuv53Jb9o7AMM4i/gmp2uhl3Jo0GaTYn6A3XvA/qtBkEl+Lkbsl2RD3ajW+YY20=
X-Gm-Gg: AZFdTZcoU9LcR2ocVPIN6/i2MB8r2y8SVTqON3jreEuOrf+Q+fuphtz4G8irR3n0FnL
	O4+UNgzQ3hIB8gPd4QqulOVtwlijZF4BeJ3hBDNlhUQDj5370kNVsnbG0L/C7FhNNEO8fAE/L1S
	DVh8+Dg/cma797h62tLxttKZQcDnoRt2LsFAnjg9arew5vRy8VCzSvwJYOya0zvwZSC54NzCYy7
	WukQwSZHDbIvY/rSbZ4sWHRbN1OyN3+nr+hFzdXieDG+8IA1oOIM+KGCCs2mUpBXbmOQJuFo4eF
	+b8bR2cxowIrLEw1GJMV6ygdTx7JirbPFchd9C1NbzHfF2TE8SESdyMeHyyNLGi73rHLep4v95f
	nui7+4YbZkjP/OsIspbiMEfMjhSOt14jOeoh2ZFM/r86rHggV6MrpIbq+yWZ9NgxOcrrKUVwEeD
	hHdwjT6rJSWrVpASld7ss6S+BFVBs3AtcAozzv18MtLwNd1uEwk+tFiUnOXKbmMCEz2tNvdPf75
	DqU3DzGs+xy8Ea538gTjsBFgRC5pT8aDD6XRCfKMBwjj17Ev9/oGUsLrzGZj1ioI3yMZK4Q0dzQ
	EiHr9LK0u1fEsdpaI/dNaLtLW5eLyvClIoanz1dGw3AS7VvX9yC+OO6ueRCKj7+0TxfjBcHjZv7
	Jv2vTM3MkUJNTjqq84GCJ
X-Received: by 2002:a05:6000:2c0a:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4abb1ab5d1amr76776291f8f.22.1796143994593;
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 0/7] powerpc32/bpf: fix BPF-to-BPF calls and instruction folding
Date: Tue,  1 Dec 2026 17:53:06 +0100
Message-ID: <20261201165313.413960-1-lukas@lukasstockner.de>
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
Content-Transfer-Encoding: 8bit

This series fixes several bugs in the 32-bit PowerPC eBPF JIT.

The current function prologue/epilogue assumes the calling convention for
main programs, while generated calls follow helper calling convention.
Therefore, patch 1 makes it generate a helper-style prologue/epilogue for
subprograms instead.

Patch 2 and 3 are needed to fix the additional arguments in subprograms.
Currently, the fifth argument is not being loaded in the prologue, and
all of them may be overwritten by register reallocation logic when they're
only passed on to another call.

Patch 4-7 are for the 3-operand folding logic.
First, the code wasn't updated when MOVSX was added, so it currently gets
folded away as if it was a regular MOV. Patch 4 adds a check for this.
When the second instruction uses the same source and destination register,
the current folding doesn't work because it will end up using the previous
value of the register, even though it should have been written by the
first instruction. We encountered this for the case of verifier-inserted
zero-extension MOVs, but it also affects other ops. Patch 5 fixes this.
Additionally, several ALU operations currently don't handle the folded
second operand correctly, so Patch 6 fixes them.
Finally, Patch 7 prevents the JIT from folding instructions if the second
one is a jump target, since the jump would otherwise target the folded
result and incorrectly also execute the MOV.

Testing:
We found these bugs in an eBPF-based CLAT program on various WiFi APs,
where it would trigger kernels panics on PPC32 hardware (e.g. Enterasys
WS-AP3715i with Freescale P1010 CPU).
While working on the fixes, I tested in QEMU on g3beige using small
reproducers (generated by GLM 5.3 Flash).
Afterwards, we backported v1 of this series to v6.6 and tested it on the
WS-AP3715i, and with the fixes applied the CLAT program now works fine.
A WIP version of this series has also been deployed on several APs in
production without problems.

Lukas Stockner (7):
  powerpc32/bpf: fix argument passing for subprograms
  powerpc32/bpf: fetch fifth argument in BPF subprograms
  powerpc32/bpf: mark all argument registers seen in function calls
  powerpc32/bpf: don't fold MOVSX into following instruction
  powerpc32/bpf: fix MOV folding with in-place operations
  powerpc32/bpf: use src2_reg for all ALU operations
  powerpc32/bpf: don't fold MOV into jump targets

---
v1 -> v2: Reworked MOV folding patch to fix additional issues
v1: https://lore.kernel.org/bpf/20261122194205.218543-1-lukas@lukasstockner.de/

 arch/powerpc/net/bpf_jit.h        |  4 +-
 arch/powerpc/net/bpf_jit_comp.c   |  8 +--
 arch/powerpc/net/bpf_jit_comp32.c | 83 ++++++++++++++++++++++++++-----
 arch/powerpc/net/bpf_jit_comp64.c |  5 +-
 include/linux/bpf.h               |  2 +
 kernel/bpf/core.c                 |  9 ++++
 6 files changed, 90 insertions(+), 21 deletions(-)

-- 
2.56.0

