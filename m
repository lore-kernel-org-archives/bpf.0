Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880030;
	b=IjXqmfr96m8PygSiPa744ixNSujATARz0jDCHPGjFYYjLQqK/rwSDYxDm1Z9lc7YGPAa
	 Z0+rlLhxOeLughc5YwV+WcMWfd6WZvRg3UetRbh2f9Ge0v6sG+tKymVNowWl+BAa3iSXQ
	 TjCYMEjY51h4pA1lkJeXc4//u8BV8KW/0wfK9Mt7Lt3ZfdriU8RS2rCxY1sZsxjve2bHE
	 ARalvF0Xd3oSMh7XIw5Y9VuLXWh+/U91o+TuYcl00SIqovBkR08+4qAdXOkV3QFuxgF+Y
	 57FaUnz2KZJBps3RmdDmBR9S2Ff9zWl3+0w39FgSLFHUfKj7uhnrl+wj+17SmV9H0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
	b=GXFM3+X3f2T9kex7m46d/14yH2PZXHHms0XNY4WBph8FHuYRI2LsMHU2cc4P6NCelbmI
	 9/w06P9Vq272igblz/Gx/38ub4C9DfL1E4iB6/7q2kh67QdhD9hAGvZ8/4raIc08GGrWQ
	 97JEj2h1y9PrJQoZAci2tVL2YLE/a5PRKd7fPiAsEX8KwordiAlUN6GIGXz+/yhsdsr+w
	 1UoedYmywLvyUGdhae1TdS1cTPoTL4+Jx4ViNCgQbUOyE22pOejLlf3YMiEGuNB4FMskG
	 OtvJWJJdHStcyzJSIBWG1wXA9lDFlyEPJDjMmpHvCo9PkMG5cTEo1YX/ui880GIdLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnuYzOiz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAF4606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnuYzOiz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so127860f8f.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880028; x=1797484828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
        b=NnuYzOizrQFURhMAxzSB37HhledyFSjWLZuOEqbaD/7jMUtbDhPOO2eFdKJBfwMW0N
         gfYgoer17cV60LVmPJ+2iguHEPcTcpymszbzKgVE/rfwTeEiJxYRwKyGKaHOB7z8ITkD
         1B9QxAcv6cVXZuExe++a0ZoK88tMktZwP26cwxlb/RBkg1sfsxQjp5bct3VAfk0EAzrR
         BvRqajPxbIWmeBflO7KMaB0CjvyP5P+tC6h0UUn4OMoT8uj9BPV9HRwSu7QCtOxkI37y
         HlZ4IZBqsNpSBigVjlO4Os+1ssXkBV4vxmkcnWz4gHWa6FqXiRR624sDUDFqBX4qDhwL
         RNSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880028; x=1797484828;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzJFFZr0bINzmM7MpdDfT1clP3Rhkf7ObAy8zLWH6v4=;
        b=mch/n3Pakma3Rh5fVSeC1PNqWvyEAA7HEuabFDEOLHo9q8ntsVzoE3yFwti7CxU1s+
         IaJl5Up3javcXeWmBpXmI9XIgpEl98kxLoIZO+O9YzRfLZBQ2ruN7Im8AfCNeE+1g4fN
         PPz6ec/C0FiYzIDE9D3pCab9Mnq98oP/jGb9O9FkqEjbrS/ni8+EZffyn1HpiMk5cV7A
         8iwUFz/hDXlvIjRh1B7HKsj7PiaidY8Ux4JJjNgHWX0bXa7B5FttpAlw4O4bKLofqcSI
         k2c0+rXVL380izPtESUL1LKY2hZlYFb57BMzRJ3sAiJLvs95HTvwaW12/Jg3fuav1Btx
         o/hw==
X-Gm-Message-State: AB4q+uH5ESpwbeqepGzmPcAE2tha9OonOQXrtJaCHBt3ITAmkreJs0be
	oypviBaANLv5OlkcvIegzeZKe3yWMCd4PbfIRXyWUXrO0k8111hUi5tRyDk0kY5ffCihoZqG
X-Gm-Gg: AZFdTZcaNiL6R/H/+rpYGj1Bavixcotr6yo905OBR48DZL74zC1q7SwnaCc7nsVbvNw
	is0J/9Oqu9WxY25GktZJzWa9OfdhWO8/1LBo8IcyWwwOSUwBQmdEZ360u9vIdNSLUNFPudlea2a
	mx48MlUBSVz3MIv7uChmtHRqNYo4/9mAkUWvgny0buMLUWGVE0R4kUrA6JumPBxc7zcxRzk2FCb
	ltuF6zwrxWKnPVEIvQI7QQA894DhjbMReu3mD70OBNKxKSJlQuLnQSZOeW9g+cv2LnjTc/oZP5f
	PGR5kQMnOiX5sRtbv8bjW07dgm86sfQN3LEjFcXI/3ipTZ1HZr1QNBwldWoELQJJPYIp9dmtb0t
	0jXr4li3ktjor7z1Q0vyByXk4/DLFxnQ7RzXQsK4Yedn+dPU7Tz8/rjFSCIRNADBXbf6QOb+Cws
	zVYQnIB07mmZzqtqwdNNKJOka6cJeIXlBbRXlj9NLXKcCHT8wwnP6JGqynku16kiLryyLsofwef
	yjDcFcbpbOLeXsVTZNYIVVxsIXxvZHWtZ52SHJU7QQ8zSy9JjT/pbAwanpy5NNjBgQcZib7Mn6X
	i0zRbzRwIqHP1nL7K2JXU4BpGm8KnEWsFTazEyuxpqGdIPUkTgcfHXL+dcMbwX7UVjbS
X-Received: by 2002:a5d:6e12:0:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4e045d5d726mr7099171f8f.16.1796880028010;
        Wed, 09 Dec 2026 21:20:28 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:26 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump against invalid BTF
Date: Thu, 10 Dec 2026 08:20:11 +0300
Message-ID: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running "bpftool btf dump file X format c" on crafted BTF files found
three ways in which BTF that btf__parse() accepts crashes libbpf or
bpftool:

1. A FUNC_PROTO return type ID past the end of the BTF is not
   validated; btf_dump then reads out of bounds.
2. A member whose type has no alignment (an INT of size 0) after a gap
   makes btf_dump_emit_bit_padding() divide by zero.
3. A reference chain that comes back to itself, e.g. a PTR to itself,
   makes btf_dump and bpftool recurse until the stack overflows.

Patches 1 and 3 reject such BTF in btf_sanity_check(), patch 2 makes
btf_dump survive a zero alignment, and patch 4 adds a test for all
three. Patch 4 only needs libbpf, no BPF program or kernel support.

Only crafted BTF triggers these; BTF produced by pahole or the kernel
does not. All BTF on the test machine still loads and dumps with the
series: the vmlinux BTF and all 97 module BTFs.

Testing: each crash reproduced with an ASan/UBSan build of bpftool on
the base below and is gone with the series. The new test was built
against that libbpf with gcc and clang -Wall -Werror and run outside
test_progs with a small driver: without patches 1-3 the first two
subtests fail and the third dies with SIGFPE; with them, all pass.

The series was written with the help of Claude Code, an AI coding
assistant. I reviewed the code and the tests.

Mehmet Rıfat Özkal (4):
  libbpf: Validate the return type of FUNC_PROTO
  libbpf: Don't divide by a zero alignment in btf_dump
  libbpf: Reject BTF with reference loops
  selftests/bpf: Test libbpf on invalid BTF

 tools/lib/bpf/btf.c                           |  73 +++++++++-
 tools/lib/bpf/btf_dump.c                      |   4 +
 .../selftests/bpf/prog_tests/btf_invalid.c    | 136 ++++++++++++++++++
 3 files changed, 212 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/btf_invalid.c


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

