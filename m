Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459274;
	b=BEaUudOUKaL0v5QaEABqCBzFY0zFrIt8ATJkyF1LwuP7zyHK9H77DYWCbERDgia8jSgN
	 N0fUeRSIqqUDt3HBs8HYdhUxQ2KQoq1dGST7G0ybyoNpME5BhYRnHvmdhqDi0DXRTIfMO
	 f+Ivv/8MFBgUADiqM+wv9xxvbi8WbBzKEgPuwRzyg44WHhm9errAwf5HW/tls+mm6O3y3
	 6E21A80xgkaCE8PcCGnpZCOMn6X9RAokq3inC2NNT1QXByJsv53fHNrf+p4MFpYB2RW0z
	 hWiWeFWVDbv9Yvz8Hgn02jPnufNoGoY+qTHexHiaDaajnsub5TAqm2te9nev/hqPO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
	b=OmBMXbSejTX0e/ym/SYLXFrhZT6ro5+Rcd6puqx69pfHIwbuX547UU1nK21V5o/Z8D1r
	 ynVAcckx3OaZbng4hW2HzhT7L4zSyCxD3LgaGl7ixFUlFMP1gk0FKX4X6100R3u/7UGkn
	 4orctvhmIxHM979TwYbQU3KtGmHZjtdsLMdwcC/c1bgznGaKK7O6RlCpIruRC6GVqo9jU
	 YL64dTJVReDEtM9FDNAvvIcZJoIkunIkL21KLvp252jjn2o7Duha9NHVZQIypT5vGuEhy
	 8c6s0ksswOXiFVbHzncdmB3sCE3mjKwJtT8Md62vj1oVtoBsllnH3dq0tvWY5Ua24kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY3M6ZcW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E97606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY3M6ZcW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so48964125e9.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459272; x=1799064072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
        b=NY3M6ZcW2pdb7F1yrPB8D4VTbZrD2rC833eoWj+dBxmF5KAazVN6AeGctMmh3ZrPJ2
         Pkdj+UuHcmLi50gcf/rbVmFplhD8PLv2ScPH57PvwQDeYa+CgsI4DZ6EvMpo4dwIe/iq
         AAMaosr7Ahn+gYSCoTJSSljyei/D8d6NvhzgCMeWpEarGLQxFoD+nul9kdx7p3cjsvZS
         mAYo+buS1e8Q7QyhFLoy9rG52FE2WpTWiIaNKAPfkRbMf5EBefp242RkSshRn3yETybO
         QkfcQdabQNiXjZrUCd7BFpGlnpFhInStmQ1muZXnbsiNOkACaOE1DBROEP2Iqyf1r0NJ
         2yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459272; x=1799064072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNT9VwjAxNokW38lorp/+25GDWU1GrQVPFznaCutX4U=;
        b=H3Du9cv84qNa1X4SBqWRlPPqYmplFXugIrjRJyz97zq2Si7jsYkFAE3+q/VQlb23nw
         eJRomc6NNN5Y03X6GxBWajgkOmTLDvI1HefjdvEvI9WJQN7I0Ctnz6dd3uIuiNOY8rVO
         4K3PrCNUjtxFq7ybWxvcwyAJ2vvaqQKwxagCkGUhn0T27S/8VdBNNEM7HAodGuxy9yPD
         pHtONefOu5HhwqSXnXj23jLODpwvkNKpHKD8YkuMBOfh+HSymgjlGAKhQGOc7PyE4m8a
         2fkukASPHpLsBwSoXTwmbiq1oSO9ScFOEne86LFD6OZGfaF1lqfAG1VicMpnrk3Jbi3b
         3jtA==
X-Forwarded-Encrypted: i=1; AL+hErH2x/zvKzWSb50B7DrzFLsA0yUioR0sKnhsF7L3oy9EPAUlzUI38EsT+tKKlBzdBYvaLsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhWHMaj2cj4dRIjXNeixDmI2YhkZAn0AJItI0xK8ADL3TQPhx7
	JVntl+cNTx5It3vA1FVI+KChSM7wE23+u6mFTT0A/NjQNxz+2IommxqO
X-Gm-Gg: AZFdTZeAvgOMUzA6KNJvvwSpJl287slqjS0RC391CsMwioNaM7adHMG1BLUIyY7e26l
	IlkSWGMkgcwCyjTa/yzColdv8sq7qs85T69f3S8BzxufMIYlIVLoJzwdNWsLEPuUa3OXpqmPdfk
	g2kNFlEcf8DjUyjdBe9WL5HnQCLy9HGjUf1Kekcc7oMswzPuXckFiyFLtJIuxC9c7BCw4H3HBCu
	VVXBzki7RtPYJvcWyp9+ZbafcpA01MbkJY7TPi0OxLUfuSZF7DMavsH2/SvAmEKOx10GEVbDZSX
	vAivPIJGewPNHY+zgeKpWzVE24br/jQf6eb826goN2YoR2bPhI7J8Qvts3po8LgBXef8zDxFbHy
	Z2vzM/BDtc57dZuDcVX4oslVPkwHrHoAK8ajlv5YeNmmuYWgCDGRF/u/yTkyw51SD8TMj+HCtYG
	V0MYIXeI5K+wS1X3b5KILp6QjnmsmaqxCxXJ0Tn+zsMZieigUFcbrStKNQNOHlSzAYW8hgJGXni
	rysy710dknwhm0UGt29kXkN6EgHIIk/AB39qOh0klY5goitReHscKx9rYDEbXyswUOkWOCiN28t
	KU6EBMjrph8ABs0+grUHB0+/vRR81WPIIMoaSCzJm11v8wuHTDk7xFVWOXjKZG1crrv0NM0tLgM
	qwT8DjMQiekV4BX8xkYtve34QmHh7P2OB4ZxyEp60TMcwjzpKkOZrATsbQH1kaRxAFgvTeUlidA
	xG9W2jSLjBJDpmU0hCvEML3cOj5q1sXfTDEhFJCiHTPKlEOfzXAw9SNqY24oVY0oY6GXs+44Sy0
	64E5CSquvQE57LQ+HQzrcUF
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr222880765e9.19.1798459272328;
        Mon, 28 Dec 2026 04:01:12 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/4] powerpc32/bpf: Fix signed loads, division and BPF_PROBE_MEM
Date: Mon, 28 Dec 2026 13:01:06 +0100
Message-ID: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

I compared BPF programs in the interpreter and in the JIT on 32-bit
PowerPC, and some of them gave a different result.

Patch 1 fixes loads that extend the sign, and patch 2 the division and
modulo by a power of two. Patches 3 and 4 fix BPF_PROBE_MEM loads from a
bad address. There the program gets a wrong value, or the kernel crashes.

Tested on a Turris 1.1 router (P2020, e500v2) and in QEMU. On Linux
7.3.10, the whole test_bpf passes. On Linux 7.4, four more subtests of
jit_insns from the BPF selftests pass. I built it as a small standalone
program without its arena tests.

There is also a pending series from Lukas Stockner [1], which fixes other
bugs in the same file. With both, another five subtests pass. The two
series conflict in one hunk of its patch 6, in the code that patch 2 here
replaces. That hunk is not needed any more.

[1] https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

Josef Schlehofer (4):
  powerpc32/bpf: Always extend the sign in BPF_MEMSX loads
  powerpc32/bpf: Fix division and modulo by an immediate power of two
  powerpc32/bpf: Clear the upper half in a skipped 64-bit BPF_PROBE_MEM
    load
  powerpc32/bpf: Add exception table entries for BPF_PROBE_MEMSX loads

 arch/powerpc/net/bpf_jit_comp32.c | 82 ++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 30 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

