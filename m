Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371924;
	b=fiZdVQlZlAUPJIglduEi6N7BSL6RqnTtLjcN1n011r1umEtht4Nb6+/ZOofRETIH3dJz
	 6LRCCHOBzANpOHPg+60i4JpqrQidZ9o0L5wAakOnHgGOjCTtPCYnXUvXODrmUcMpEa4Q9
	 +82WzEPKTJLoYyYZX9c2lloh2BQ/en1J0377crBs1HtlYVpas7BaNa67Z0uTKGXh9z3va
	 HChNYKGYNAd4ULYkdiTGl4Jnokrdjp9PfjW58co33NUGsNbFGwcg0s2Rv//3RXLLWh2XY
	 gbXmESuqOg7pMj2+9ANS27wdOQe50E1bo4DoQTto8gLv7S7A696WX2vOt2uR330g0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
	b=hdOjdAzX2bcYY0vhitfs5cAXBq7GZf3+XmFuuED+6FLsUKKG7L4IlgX7ByqUUM4Bej+M
	 CDlU2KYCLqVNWaSt2eZK7oJ+gy39QsQz2xMCcJtTkvWmbTL5P1ifzVEAmIiMHyVI85/kt
	 sA2SPAJQ/Tv1vWbYiK1cFQEjLRgXQsoMOmzAi9dwats77JosBomiQq7HVIPXFeTlmdG8A
	 wnNr4Mlkr0OvDBRmLZb6+uwhWzKvCJaUJkZWwURN6m1UvWBQoV1yorJylIMTM/Lq5336d
	 7FTTy8S4T+kAzVXmscE4p6GZudZn9UevHBlDFUh8jLQcgpQFeUIN7Q1kiGywJqwwshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F173F606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F173F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b023d545d6so11538131fa.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371922; x=1797976722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=gtIqNcoD2pXfpYtCL/6zoqTAC2iGyYIM3nmZ9FyBubKmepJjFa55Ioe9PUv1FKi9o2
         aEza0H2qsmx/+XIF1/BrUn63nVz/7o90EANFJwmuoB/9nTPS6UlWi1EEzdOni8V6uV1w
         k74t8tneGlTSEm2cMSdlf4nuGBeLJEJ1VAdiaU3NYn4DM/HU8vnWF6b57L54q3B/NgWQ
         Qq4ORKwsdc5j7OwWT8TWmFsNyH5KjnMrmZ7AdmBEoRa7Uz5PMjlIyo60Wn/Nt4TxigcR
         m/bn0+LlHvvIfm/CZ5L88hLEKBX9e7ebBu4sOYOkV6Ffi552PXxHEIWb4LlWMwVsK/yw
         9dWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371922; x=1797976722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=itnDVuJQnCFPtiU0ZP/Tb11P7roSJ15B6u/IvhkNqtMqxEOFuDzfpRiKWfrpmWFYVE
         Xh3FHODcXpTdcT+v7YY7FfVcUeCbxtBChMQ8FtUX8oBy1bVW6hH/v/uUJ9VbP+A1AXDS
         ajeGbjOL+SIho04/FKdf5wCrF0FrAWcGdKEj3BqhIkVCM89+JoSTQeEEuvC+PwZ0fgt4
         2Al/Go5R3OtSP05vptpKZYKxCfBm+7oywk4vn5I2x2ovA7M344JLxkDwsinUEiiyt+cu
         4ybwJJDaWf3wYPjuyXjsIWPFT9cQ3l/9lpNXqB1sdQmOGRhD76+Lz2sv+eTWqa+++WcX
         Wj0Q==
X-Forwarded-Encrypted: i=1; AL+hErErVHSXkTyun0R2LI+UcKTMzzN0BOXUsLZwqzs4oNJn0/yynNAd4f+4PIinS7RgMrWTfRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZBU/0lmQlO9qfdnm20cS3IHDV1JOF5JKu7V81Ss+aVYW8sQF
	W6OHmj9eFree0Echh64eQ56Is1Qvk5wsKJbffedzkgAW/UrnHV6sVXcL
X-Gm-Gg: AZFdTZdDqXfCUUbZxfAtiDx9P/5luPhAGtXseozvLcYF6v0hgnJnYVzMOFlPjsjBJsK
	RbTIzawyF2qKt4WumUrVIlyDdJHHv1rdUNsIlyM+AAWEzm+DdKuMp8LLHjgN0F49vw9PYysV0VF
	zmkxH5YeImnr2PxiBg7kublmRqKTTJxprkejEqY0A2QKUaqs/KXulZ5GAxKUQbn5AU4bE1NICkE
	GUnN0bKMZVxW4vNJpDeYKdAhvASu1uhdwWWuIOsisGqZvjmacrWMEdUBmrL2d+540wQYHCxtSVw
	47VuB8Qk3k/AqVpnccEM+2ji4rXdUmDPaldadc2EgXihvG0M9NVCG1VmQj91Veyu0Kk/FTNaSEE
	wb5AeOutkZt5sSlvvj8/dVCJ9A3qs+BAB91X+IXVvhHq0naQXJGlMrSbZQK4cb9yMtSCd0cKxzD
	ai7BBwNAqJJV559L2LbATN79G8qpZ5JVRyFaEsMZ9ENqNAz80sYRbNzKNxYTseWvKP1RTE+TS8/
	uBgzYeRC+TGmdF8mqHmDKMYqsyMscOzRTPIbcRdjvsd/cKDOxELAfF2tzTfvTsAkO4wX+G+uXys
	iS1AGMvlPRtwrYpUPImp7M1E9Amn+ZWMZENM/C5dHU61pV0rt6VN/TqhlQRqVokRHT5HtY9wige
	bnSaL9kQFt3INJ5DqoEPXoA==
X-Received: by 2002:a05:651c:2103:b0:3b0:3d29:b7d0 with SMTP id 38308e7fff4ca-3ba07bdb7f2mr220851fa.9.1797371921880;
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 0/3] bpf: Remove uprobe_multi breakpoints from forked children
Date: Tue, 15 Dec 2026 22:58:32 +0100
Message-ID: <20261215215837.43356-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A uprobe_multi link with a pid installs its breakpoints in the target,
and children the target forks inherit them. The program never runs in
those children, but every hit still traps. Patch 2 has the child remove
them at its first hit, as perf does. Jiri suggested this in [1].

That only works if the pid filter accepts the target's own mm, and it
doesn't once the thread group leader has exited. The target then gets no
new breakpoints, and with patch 2 alone it would also remove the ones it
has. Patch 1 fixes the filter, as Oleg suggested in [2]. It's a fix on
its own, and patch 2 depends on it.

Patch 3 adds a test for each. Both fail on bpf-next.

Links with only return probes still trap in forked children. They have
no entry handler to return UPROBE_HANDLER_REMOVE from, and giving them
one would make them sessions in handler_chain().

A forked child calling the probed function 100000 times, on an arm64 VM:

  bpf-next      75481 us
  this series     188 us

[1] https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
[2] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Odin Bjerke (3):
  bpf: Fix uprobe_multi pid filter once the thread group leader exits
  bpf: Remove inherited uprobe_multi breakpoints outside the target
  selftests/bpf: Add uprobe_multi pid filter tests for fork and leader
    exit

 kernel/trace/bpf_trace.c                      |  27 +++-
 .../bpf/prog_tests/uprobe_multi_test.c        | 145 ++++++++++++++++++
 2 files changed, 171 insertions(+), 1 deletion(-)


base-commit: cadbaaefcdbca2eaa437ea4b3b94bc821d146690
-- 
2.50.1 (Apple Git-155)

