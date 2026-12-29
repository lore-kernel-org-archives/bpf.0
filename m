Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503324;
	b=IkHvT+PGc9UgWCDvOLGezDsGaBitYq6Tt6Nz0OyBY4yMoqyNQmOMX8PPpMzloKMjQMBj
	 /6SACincs1slcsbP61NUeinivZHJ8TfaEDf5d1qrZ5szMJBnR7M0y6bdduPOUUTavaIG2
	 wjwgb88jFxIj4EvN/k9NomDclcUWcSAr5Opz37O8kX4nOcnxmRRo85/+HW0c5Yk4WzJhP
	 BXZVNLS+7vSUyjzZviahPnTsOxIWsfANz4f/qMQNgxx9HBScZWc+enbsAWCwVK4zq0Nvu
	 Pu1/L/km84owwVjSJHjM/EGhV4hnOeISTxFMgDKaucLWLUWWu6jj2jVqS+E2HH4YVKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
	b=FEO4amI0tBUT05kIpFreSyFlSYXZ124J0O99APDVRiYsmfHr9SIIwdsJ+d2J3toXzh/U
	 0UylrxseerrUkjJiXZ3gnP213Aq+YOguB+CLBbFtOCKJkAgCSUiy96CioKZoaQOFhh2ei
	 RZFkol3uLzqhXjT6Q80S4MiwAxsjH1YHwTsxBYQkrck9yPEkgmM1xjnOOnjX51NxhQtcU
	 pdoChuORInEZQcvr2xYedte+yRhaQ5pSK2sG4GgSiPnXjvWFHM1NCyQRKPp4hsyXdIKNH
	 b7uVauv8NogOHnxp+7JZoq9sPZKAA1Ltp3zv6BPGTEABFovLBeGUCZ1v40AB00gOzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opmicsvl;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EB0606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 00:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27EB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opmicsvl
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so8102803a12.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 16:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503322; x=1799108122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
        b=opmicsvlgEIk1ZWTb+6g4qlO1TPsHTih5Zraiitr4RRUbTdlOqBhOyvI5tW49pZr8Z
         1nILbQU02m2gUJRlIgujF+NDmgQwBiTIA/1ZdySSrstMb2H8ae5CqEHGvIC1ylxiLRpU
         f3kivxMcGZDnpJljDl1N85zb8R2GeAVeOv2NZVSEksejJBB1QtmOaHJbOZf7ZUlJN3Kw
         JZXYVGwl0gyveW8xaxtubzni4XysD9HZa3jzT9C5yCn9LAti7bxCpkLqktOYg0BFNPiB
         CcCLBjc28J4FLgBIqN7YZ0Ad5wrLt1QXuz7lxn8HnWUY1LDqEzQFDDSiA2q0P6nXCkML
         gkhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503322; x=1799108122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHdxPzKcvukEsxQilOpL7lBe2NgFe/FQGeJoagFds24=;
        b=lcOusYlIQtaMGoaMPl4wqjsM4ozAvPlKJ675rcmrvC/EXk+sDoMDFok9vYg4ti7QhQ
         6+1rUJtaT5jFaut0R5jgP5K9RkEEq99jPxJUk1ZIlBrmFkvNHdm8AF0U7Hy0zAHKgTsa
         hMjhiXcgen1YJk3VJ6+NwUZcXOPeElHI6nI4eUHjeTAc85YNkkdGhOGa5WR8+eOMbeQc
         ZcciA8dht9oUy6CdA30nfB3tGJbrDMWJGRWHpWEspugZQUMcLiUzLoPDXyQKG1WPhazx
         lhapO6oRYc1h4j46/YS+dqK3CN2Xr0GdmKxw9VlW1arFEFE3F1F5dXP1zcenR+lcCBoY
         Hu6g==
X-Gm-Message-State: AB4q+uEqHJBAx6QSTa5o47r74lCq/b5HYV15kAI+daCUregrEY0YHLNZ
	Y0pL1EtQ/HPbdPN/aXN8R/KUN1lOk0QYLlN/lApAP1d8CMjs0ri1QId4w3eOuUKALrg=
X-Gm-Gg: AZFdTZfNuFDmCZ/t/nYeI3HNbi8wI54LMIRWAKQLXmuSqZjJsHUcimCP9DRZxIO9lna
	EPOR7NHERxw3UMRu+JeMWf9BoSLxK2uGbbkJ7EjAG0YVS7AQNXXjIMSu0uah7n9h/017uWDrxaF
	iVjcqZgL3qBtxyxLJcuZuOAragdmzDPOPK1/nFDXQs2QsNVpwX7NqBbRbyhrdBugz90Xh5DRPtw
	0aYstyysrSJSKIAfaIZmhE5pPcefcgE6yN9lSqiyGez0fVSXXwYeyk95s1tyuzMhWoASsrLGgGG
	e6Cq/dn0RfDKjpHiHzSn45zOhVITxW914OCqFt2aLkOwrZYESgj4MvSc6MfWer4iX31B6TK29p3
	G44idtzZPGmU4z1k2t+JZWgCfHNcwTSuswmGhGXFMY3gZ3vH0+xWXP9DBts0CcqRL3xuuTfg60k
	tHzwczGmESZbzoS11jsHXOT1iJ0iAnsroGS1R1v+uHkmtRIY2ClYtuYoL6KlJ702VMkrW6xfTqo
	Z3A+UxlF3VBQVgYlzzhdREzK0Qvh0VYLk7S7R0pNSJEEks2a7TNDHZtjIKaJ0bv4w9luOGPVs2P
	PmYMUsDmkmzEiHVAcG+P1TePCR/7AUidaEP447KfU5bE/eAy4bjesUsBWOHEkDvl6SwpdXuTidy
	YNb1vVZZorfJyo2LXRpP8uxqwgk4lefxSFkvA/WXidVrRJSoNDnjXhx7bYVk2yUd3EK6BZuat/z
	B9Fg0uwGmOKecAmud66gWq0VMdS5RFzFisxkeShkb8
X-Received: by 2002:a05:6402:501e:b0:6d6:a9fb:d5d7 with SMTP id 4fb4d7f45d1cf-6d6a9fbdc3amr6479312a12.23.1798503322546;
        Mon, 28 Dec 2026 16:15:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:15:22 -0800 (PST)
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
Subject: [PATCH bpf v3 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 03:14:58 +0300
Message-Id: <20261229001500.742424-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228230655.733979-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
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
that follows it. The merge misses several conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU and, by Josef
Schlehofer, on real powerpc32 hardware (P2020, e500v2). Reproducers are
available to maintainers on request.

Changes in v3:
 - Both patches: add Josef Schlehofer's Tested-by (real powerpc32
   hardware, P2020/e500v2).
 - Patch 1: note the real-world impact Josef reported (the OpenWrt unetd
   MSS-clamping program becomes a no-op and tcp_in_udp_tc writes wrong
   checksums) and that the fold also miscompiles classic BPF, which never
   gets a verifier env (bpf_convert_filter() emits BPF_MOV64_REG for
   BPF_MISC | BPF_TXA, reachable unprivileged via SO_ATTACH_FILTER and
   seccomp).

Changes in v2:
 - Patch 1: drop the changelog sentence claiming the merge could be
   re-added with the three listed conditions. As the automated CI review
   noted, those conditions are necessary but not sufficient: some
   emission sequences (ALU64 BPF_MUL by a power of two, 16-bit BPF_END)
   read dst_reg directly, so the merge was wrong for them even when all
   three held. No code change; the patch removes the merge entirely.
 - Patch 2: unchanged. It is kept in the series only because it applies
   on top of patch 1; there is nothing new to review in its diff.

v2: https://lore.kernel.org/bpf/20261228230655.733979-1-utkuerol71@gmail.com/
v1: https://lore.kernel.org/bpf/20261228221547.711994-1-utkuerol71@gmail.com/

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.34.1

