Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617008;
	b=0Xlz9OzeXatGlILp43NYRhC/41JY9CuHXx3aZ+BcEs9ov+X2NKDe5y3igrwDVhi9yGXs
	 IUxBK15dtn7xSULt5jylFQpLAdKzTANMBhSfKuggHxvOHs3hRc3ZnVivI5ZXNEioB3wAQ
	 auxtjaJGvXKcBgNiLKMLRJm2xwikCDAzWsFx2P/MLqPjoax9uua2Nk4260z+QIpGg8Ewe
	 U82wJXp4sEYUgmFPzvi4EcDXIoRgfLEiRz6k0/KhdOOxJRAS275/8diqoU+rFDGEMBWyg
	 dmyxGzlv+86OT1865/YFuG4qMqwOlMoZOIC8+AWtnKSR5TX50abOvo0qfvmJ/xu4dKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DtIxw//7/KRRtgAEbAwsv8a0bL9VRXyULy+kcePudt4=;
	b=luSL0uxtUUw2c7TfIWhOfJivJVwqEK7Xi6brtgqMqRo1x3WClmINEUZD8g+4VZeFSSet
	 U0nHtPWgOn/iP7/CSimOVS6XGC67LWTJZKApST2Gx6YHlmVkKjH/myI5Bowt7R+ASKcoA
	 P/nBXDZh3bPCjaYksFm/kZ7ZDVCrFA8vK9vf7AsEqZeNTKVAj4i+xE0jElbGI7c4zoDiV
	 +tAj0d4um7hUlH/U4HF2+djXH361DpTfB/Hf5kfzADL/sAAbULRqdl79XJoC9MMGyVyWz
	 p/teNevqgOOeRR8dXkBPAd/uFCyU+/5vdF42C+9kF3FkQNqgNPjrapv2tR79XXpjq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tR//JQWf";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7454606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 04:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7454606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tR//JQWf
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ccca948203aso1366257a12.3
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 20:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796617007; x=1797221807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DtIxw//7/KRRtgAEbAwsv8a0bL9VRXyULy+kcePudt4=;
        b=tR//JQWftjUZ8aBBIFSQamMRf6HQ61014qKCZrda+k7QeMqRGPnksuxyQPH+O4+8IU
         xZnZvZJil5U0/lPJ+01AA5HRjUi5zv1XMFX0DObDhSgsIDGwNucaTNWNNYXbk77NG9cp
         /kicBX9kRjGQd1doj1TCXzr3L33B7zcom7+M6MKUzgraJiAOJ4htIdmFkWiszyFUmk3W
         6d8BDMYIoS7Int19czXo3dGgCD2jKgNcZq3uBYmfg0SBG6pUKSIOu9FWZXeWnOMPyEL2
         tENZAWdf3Vh25OF2UVufufGuENr3i8N902JdjtXp9cnduszqcI6vMnSaSENqDW39FdD9
         3jew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617007; x=1797221807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DtIxw//7/KRRtgAEbAwsv8a0bL9VRXyULy+kcePudt4=;
        b=gPEL2klItOs+myoUVj+M4abD9G2faU5LEOVWBq16c2Cmh4ZeS7ObJQPjYxMtP3qr+2
         ECOzW+0Y3sOfx7th1yXjTqguDddloEFrVzIaJBx+EGN5+f3KHs4odbDrVsE4K+nyWhZi
         f2AeD/TOWxDd8xjuSnUqaBr22XgVhEK6T2XIgNPft9kXDd2Jgs5ExNBObs+bWioI8xxg
         4t2EaPIIBCWuYSnF7Vpf+cCYKkway5Jhiqux0jxZAI61Bor/aX1wY+ZvhqfZzcErqrUM
         k+2uB4Uegi959ygbP62vAm74L/wDtLwZ7um3k0Y4PdQcL04HNp+ACZsv4VKvstZrBpxe
         p1lg==
X-Gm-Message-State: APuU4Z/YJpIaan6TqPhcJvbDA8AtYpBnxY7/LXXFeaVoXv43AjtsRIIW
	IQID39Gs2ggEZNEDI2CyIwI9NikEITS0GHW7T7fHcnGonkTi7NP1K8qr6gK71w==
X-Gm-Gg: AZFdTZfz+wxWI+ad2+iUnsJCZOlS6R5bkgvSTTgy6zS9r5tHl0/+hWaj0viszKRLNMx
	8a8MCjbYfGRtSneYr91e8h/53m3uiVzlpMOHoNz5j17G8qgOHGIcb9OHyREEwZUfwvkj2p8J/xC
	7akEqjtP4sSLX7s4zavaR14zOg/bupA1d2y28xn3RhCdnmNVKVfXdb74qK1khL0RAJTteLbCUBQ
	n7ALr6PeX0QQy/DajxKs76b7yysNvbrZL9JJRqrekbT12VDP69vZs/V7VlqHpV7Zc6rASJ7v/lm
	AadtG29LCq9D8U6lr8tvq2AtMexKhikd4Dv7Aby/9261lNaNMe9tv5v7VK0hUzdmEvYgVHX+soC
	60iUI3CZ1uhUD1iUrH4o8tTfCwXelgA7c1jxOLxuD5IkBO1A7uLXxKW3MUBr/bcg2UraKy6ykSB
	VD0iqUAVHM05kaMMXWC+LCBI2r7vmxas71GOW02qgtvz1otU43JN4+XEsu+nNTI2ALzeVVOhdyh
	QyTyRFmKWKEC+WKLfSsyh+l05raWgGi4+CP11a3bSbQOjPVAEqakU8I/q8MRiMDkxsN6Okd6wo5
	lHirWFEx/SKWg21gcMqI98MrZWl5irT/DBZLbMmGIEh9lGjqx3VYr+yJkJTD8zxkbz0PLcn9DDG
	Rh7/CHSf70mJ3mfxvDwiTQlVlr0HakAXyFxJbnhHJ1d3n88keP4Ox/Y4/49SQRxzM+pDA7bzKM/
	Jm
X-Received: by 2002:a05:6a20:9e48:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-41561e35957mr8407817637.43.1796617006611;
        Sun, 06 Dec 2026 20:16:46 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564738sm4154077a12.6.2026.12.06.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:16:46 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/2] libbpf: Bind the arena to programs of a light skeleton
Date: Mon,  7 Dec 2026 04:16:42 +0000
Message-ID: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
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

libbpf binds the arena of an object to all its programs. The loader of a
light skeleton doesn't. A struct_ops program that takes a pointer to arena
as an argument and doesn't refer to the arena map loads with libbpf and is
rejected as a light skeleton. Fix it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (2):
  libbpf: Bind the arena to programs of a light skeleton
  selftests/bpf: Test that a light skeleton binds the arena

 tools/lib/bpf/bpf_gen_internal.h              |  4 +-
 tools/lib/bpf/gen_loader.c                    | 52 ++++++++++++++++++-
 tools/lib/bpf/libbpf.c                        |  6 ++-
 tools/testing/selftests/bpf/Makefile.skel     |  2 +-
 .../bpf/prog_tests/test_struct_ops_arena.c    | 40 ++++++++++++++
 .../bpf/progs/struct_ops_arena_autobind.c     |  3 ++
 .../bpf/progs/struct_ops_arena_light.c        | 18 +++++++
 7 files changed, 120 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_arena_light.c


base-commit: f7b94a6f83119a5f09b236234fc5be1ac9a63255
