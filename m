Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864772;
	b=HOh3v2tHjVmJKrdkUjs13MyBMjoZ9TJ1qJh0Wj3gZS81PE546XWsz6vwq/VY335/Oxho
	 1XtsqKmDDmaS+9cvEfWFT31G8FCgptvLaAz1OMvrZdTaSD36cX313+57OZs9N/UVRjh7S
	 +hQ4j0THFF37L4PS9Algd7P5Kex1rfKy/mKgnyqRaG6DbDlTBfVXoTviUnwZODykHRc1O
	 Y3E724/Vy/EfEuDGz0Qe3YXNq4fXAjlPJcxBFtRxw/DZYkp1OepJx/BIeL55rR95Boexk
	 1OILyCG9Y1sdwAmVbSRC9edzdSiPhBoHOZuCdZ36QGLUzcBumE9h6XsC+EHgPqFMrvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
	b=QpdBew+MR6WawYT+Zyhg50SDVbv3trL7Y3VazfGksIlTlXk2syIJnbHJ5ehgP51G+teP
	 4LssnPk/WauT6PX+0kSXWSF0LBkK10YryAgD5beCVHyUAV3A6bL4gOUogLCeZvlniCSPo
	 wDV0qa0Dh6hLTBfCCy8m2TUrEMzG5EOEz8jHzEUSQAXHrKWMi28DujXWyD6FSmGT+yV2g
	 0Gpp3kLtaWx//eU5Uky7KOcmSKqETS8aAvR9WTTBY9fK7EvtlAdQ4TC0M9ZzmQtG+j6uz
	 myMm63RhU+5+WSS6NVo6ZdTtPA42IYmPS1w5cMCJ9vgS05Bazyzmp7v6xesyYzEOItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12013606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 04:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12013606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so838278c88.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 20:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864771; x=1799469571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=0UiR+XdQ1uI9CxUGOLczF+8lU0EwVLa+FhmRxCb6d8LcsCmVFYtBSZdMbl0L6MxZnU
         CyPM3PhHxpZIZHNaVHSCDiKhU4N7C16/FA5XjV+ND+St3g8/Cf0JKb93NXINzk4YnkV5
         EKp6SHOC/oc7ZBEr4qzRC5GykBSclLpe1F91S2yOClAUfK4Tg5C/SI1RdC9hLkEomsx4
         N6ANkxcCyNAswSWcPfck69cOnn6VUyV9LdLiDIOJZjXfJqP0GbcUPymYmICOeVmBzkRo
         lTwICBMcHGp1kbnw1cGdb7iErsT0atJgLjjQpWTsHyVRNjsKeioTfuSSbqTUhDeOVlmc
         2iJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864771; x=1799469571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=wmR8X9lGoosZy0OHqsfU0tvMZlf+TE0r5T/3vEBAVuZ/E5aL9djy62jgayBEdWoh3g
         Q5zAgM57/7F5k58zZkewL11x380t+3PJFVD7BaXzOV1rQ62IEiVlgtZyJ2GmULhKKWVb
         o4dUR6wRt2IFx0zlSXZfWOe7+Xac9VfYLlkcrVtpuGUI9ocAKZp5I2XvRZMUgwJCYWyy
         Zrr31kEipr8rj2qofZWdRyVshK04bk486eFB6zQrcjQyNTg1Kkdhpb/t8jwu4EWRJx5K
         WmX5lmRI7KTDFY09NHXTuVERkLh+s0NTGTAMqPc2MBtToE56Jkz9I5FOs7u9VGi67VAL
         Zmlg==
X-Forwarded-Encrypted: i=1; AL+hErETNwzYbjToAmtMPSi+y/+sxGlVJcWF75RjByTeFgFwB+ljh7XViWuesf8ObQapwqxei8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uETG5qz9OGLzrai75mQyu1Epa/bnWc7qqlWK94WECWv+oKtIPnL
	EekceghbLbR+bx3SywidZcOvcC7+a1K2BG3/vh9wUJPSHZ22DhR4wJHc
X-Gm-Gg: AZFdTZfv4qyUtZaIQfpvOiL+umM/awSf70p+xHDa6G13psZKx9WF30fZ9Z7M93vuR5l
	Tb+5zJspccqaaUpiosOeoQH3HkH342T2mYtej4gooKIR4C2rkBadXHRLdyNVFhoHWDWOX5gzf7w
	aErMurfb1IDgBfOBjSOTMeLxb3UoblFPYWEIPmMqhQ/cmAqR+nKdftNZM11qSWmFTs/ew49WNPL
	4zi6UfW+4e4KT1l3cw1f2BqCYKZ7wzP7OQNuKUhNNfig1kAxoCX8WsNTjr5JC0GWOETZ5Gsba3C
	Y/m0GceiAvCvfaHNlqSz7bvHe5JZxO0uqUyWrvpxDB8kFZmBaSGp3WYANS3wC9gj1ce/lJsXdht
	I5+MVQz0YnBEWPI5CkZoMg0c4oh2StnPfVxscUvyWhBQFt88wWcw/+7mJHV0OMPcNYH2A5LY2Uu
	l7LN+c2Qcq2m3zNSXo2FmVakWEflnIE1+0QDbFKNWYCNIOA2MLJ+AHypdCISpP+7e+G4FX3pZQJ
	I3r3vnQegsXBH3OTL9ubtrhAPB5DMgfBGLpPSgZdXF4MR8Ccm45aOw/f5TaYF7IQAIG2uIW8Uhg
	qa+OSJmMI8lUr4+J4x85PcMlw3MEy+6J7qvIssjZIr1F6NY1lNsKgTx5qTTBSEsupwwumd5DhlC
	tusziD2awBbeXu29Oz4Gx+SZdhZ0=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr51390823eec.26.1798864771039;
        Fri, 01 Jan 2027 20:39:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 0/2] bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:16 +0800
Message-Id: <20270102043918.65126-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This series restricts fallback buffer types accepted by
bpf_dynptr_slice() and bpf_dynptr_slice_rdwr() when the kfunc may
return the caller-supplied R3 buffer, and adds verifier selftests in
dynptr_fail.c.

Patch 1 validates R3 in check_dynptr_slice_buf() and documents the
restriction in the kfunc comments so buffers with independent
lifetimes or incompatible packet-invalidation tracking cannot be
returned through a dynptr slice whose verifier state does not track
them.  Please consider patch 1 for stable kernels.

Patch 2 adds 9 load-time verifier selftests (6 negative, 3 positive)
to tools/testing/selftests/bpf/progs/dynptr_fail.c.

Verified on bpf/bpf (204d9a62039b) with GCC 15.2.0 and Clang 21.1.8
W=1 builds (0 warnings), clang -Wall -Werror
-Wno-compare-distinct-pointer-types compilation of dynptr_fail.bpf.o,
and three before and three after isolated x86_64 QEMU KASAN runs
executing all 126 dynptr_fail subtests via test_loader.c (120/126
before, 126/126 after), plus a separate BPF_PROG_TEST_RUN check for
a paged non-linear skb slice.  Full test_progs and non-x86_64
architectures were not run.

Jingbo Fan (2):
  bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
  selftests/bpf: Test buffer types passed to bpf_dynptr_slice(_rdwr)()

 kernel/bpf/helpers.c                          |  10 +
 kernel/bpf/verifier.c                         |  70 +++++-
 .../testing/selftests/bpf/progs/dynptr_fail.c | 205 ++++++++++++++++++
 3 files changed, 274 insertions(+), 11 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

