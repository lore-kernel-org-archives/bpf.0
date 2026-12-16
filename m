Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423692;
	b=FCJEqdbHFCNH6FSKPihUOTMrqKj0OtLWnbC2mcxA4KtpeamX6h7ucYTkKCrGYTdTFZQg
	 rvGpkEVuPWngUyeF6NCDZt0vEFJLQYAfH8ivDWGQT/qp2G0XzfqWIRzKNeNrINDCbn+G9
	 D53iHZZoOMq0ZUBoIlbbLuRZ23CIzfZMp/jLAxCHfIYo2Vvm/pP2qC/f72xUMNVMu0frv
	 9wP1F3e/NiqqSxmltJsPO3usqLBUzu1ICK2G6dzC3PnG+YaVHfpmtmAY8QJI1ZmAjm0hP
	 RgGbSLFNtRiZws55PcyVm1yVrOEJ7LKGPqZ2NAnDmiLl3QtXUQqZZ3E/wocOpJiREAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OzOoZf2LxY1YkmB3blUzrgFI0nSxRofxhhbE9GUVOM4=;
	b=HCaWGCPyuaJ/YEq4KlqkYQFg7P2qsUSzGKvJZcEpIGSbEBjClSyudLOlua2b4P/fXtMD
	 uvJrCLWZds4V8tOCck8qsGqg8/XNcp+CIRXEoP9RZLi3KSAehxZ9OKevgqP7oY4sGY9O8
	 /eIVCOb58Z05qEVeoA40PL4pmu7C1JWSVu0ygNDhTKjW9s9rIR+6N2zAgzmthk9YmrnSa
	 KILFNKvKdxRAGju3DHDRYfl43fIY4hBKOBgDOjx6ykRDgvlrKYFYKfTRrjgiFvHM9t0w5
	 xF40FHW8IitUY0ZyEaLLGPyHn0gE14eOdyNoeNbqm+jxJDmF2FzTe1m8Nu987TEWHvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcPhEkLs;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098C3606A336
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098C3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcPhEkLs
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55eaf398dd6so12449391cf.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423691; x=1798028491; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OzOoZf2LxY1YkmB3blUzrgFI0nSxRofxhhbE9GUVOM4=;
        b=dcPhEkLsTODuYKkYrSloIm22v8ZjTXzpPHtXi63L+Ttxj6KD4zVMVvyaTVnJg5On8V
         e+2LOZFiDj1mLJHZ7Igb2UevmhbA26bDEN21B5ThnmZgbzJ3AcY/r3eXWXUCIB8GkRjv
         jfg/lRbLThw2y84u3Kv+D8ZYeL4GGShJ40L5qRId2mD5jfBQhnLWTZjJTfcszgIyIMcE
         MJmTJ4xfz1pVSsOnw7Wc5dkrjVphWZReTPE0+vBBQ2kC4b2kRBvvJefCsmw26abcj2Mh
         1kwqrGTrHxAq4XAuTJVH+1BFF9o8IZOO1zw0m6O6hm1LtmDkyhOAiOeLZZ7bGgeXV6be
         enkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423691; x=1798028491;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzOoZf2LxY1YkmB3blUzrgFI0nSxRofxhhbE9GUVOM4=;
        b=S/LkPt1hU/gVKDnAPU5pz+YCgMft6gchzXZchdw6E8xyivR/krvdPnHfW6tiIVbwHx
         KT03XS03pJbJTEkJldZ8dUZ1PuF1jCBNQSgC5/EGcRIfWpOpjY4xWK11X/OR8k7YFqFl
         6nRX0eTES9+JJVSE9EiSWgPBMLNM4989zcAgzHLvPZcR8NB+rMpnZVsXDaEua31b2fo2
         n+yblvWqL3l84RTwSvHDLOXDVYhizLmI/HAxyz2A9eax7kWzWuq/Na0hmf/WG4ArwfBB
         EHtAe5Nc4pGnotKhBsOIXVKW/YF1dhkkrf+TLua4wY2FxNO2XcQr7XCH5tyZT2gXsfCc
         xJ4Q==
X-Gm-Message-State: AB4q+uFlASBoYo7EghSjTujHfiZG3dvbZHWUD1K09jU0k6TQ1wy+D+4G
	Uy1NG582NA2snpmPE0zNv1rBZK+TlKJiQbRH05ajEodwtl+0CZR574uv
X-Gm-Gg: AZFdTZcZA1ktR6V6elQvQU9DNBxkntvXUUoraggSyNkj36UeJM8nmKN225RS0uNSMIQ
	KULnWuR0JMltERmHhCl48JKzGiKv8ladoiE0jNcknZaNFUJQFj+79gDO/umGM8UjITpySUVr9p3
	CN2X88EVaOa1m4hddFheNR5ITqiJnerjzNgO+2zubJCBwtGP6yDz+CBQEIyoBA1b/2yZfnXmsVh
	oCFRrAfnnJqcx7GwE6mok/pd4HhVMqzxXY5BDryXacdQ4AdIR8qqqjbX5BXMUDDxqZLH62iz/qX
	Nsx6AJzmJ0fDC3gsQ8x9xF48kejRuCRhMKIe/d1UGMHpfZbv9Dzc+iutDlobXIrC//wavmoGZ3t
	fPydeMQyZMMfpzvHykbocrPsw6mj10q5Uml6e4BnIEngl7bHIUjeuSrom+TILJd82pyTXGWEMZi
	KWXtmArYuih/O4X20tD6YNillGySJZe4NNVRMhTWYMuzLv0ZiC3RtcetLGw297rNzrAZxLho81q
	S3P127Ijq7OQBVBddGqe7jcseNjiXWYwySZa3zolEQmLsouyREzez9awF/4womLBElNPQe6WfGo
	YOFxyhewZecbuK6BFAPaeEtw1ry2SM3uy5yRAP66EWo11KZbOQ9c80r+QmQ2Wg==
X-Received: by 2002:a05:622a:90f:b0:560:2999:ed58 with SMTP id d75a77b69052e-5603ff69109mr30436641cf.46.1797423690764;
        Wed, 16 Dec 2026 04:21:30 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:8::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm18451791cf.2.2026.12.16.04.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:21:30 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Subject: [PATCH bpf-next v2 0/4] libbpf: Fix feature detection with a
 narrow BPF token
Date: Wed, 16 Dec 2026 04:21:24 -0800
Message-Id: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEWCImsC/1XNQQqDMBBA0auEWZuSGVtts/IeRUqiYw3FRJJgL
 eLdC3bV9Yf3N0gcHSfQYoPIi0sueNCCCgHdaPyTpetBCyBFFZJCmcOL/cObGMNbYlkrNubaDyV
 CIWCOPLj14O5g50F6XjO0hYDRpRzi5/gsePQfiZd/ckGppOX6Rn11rohsM3E2py5M0O77/gWzh
 kaOsQAAAA==
X-Change-ID: 20261201-token_narrow-1370eaa8df31
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423688; l=2748;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=1ji2RblNOiiy3TRNKXKummchK/hrNm/r3DAt2KCgR9w=;
 b=HW+clMtjNWGMP6Z8Fl88wZiEARcmeZQuinLhN1Qv+2CfDgO1UEBqyaAGJNOF/CuHJNJq8BhWb
 FyFfNEnyjcZDBY7t7JY6IuCPXTj2iRMQ6B01/EVLKle09t2fchhnIBg
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

libbpf probes kernel features with fixed program types, for example
SOCKET_FILTER, CGROUP_SOCK and KPROBE. If a BPF token does not allow the
program type or the attach type of a probe, the kernel ignores the
token, and the probe fails. libbpf then marks the feature as missing,
although the kernel has it. Examples with a token that allows only
CGROUP_SKB programs:

- The FEAT_EXP_ATTACH_TYPE probe (CGROUP_SOCK) fails. libbpf then loads
  egress programs as ingress, and the verifier rejects the programs
  that return 2 or 3.
- If unprivileged BPF is disabled, the global data and per-CPU data
  probes (SOCKET_FILTER) also fail. libbpf then does not create .data,
  .bss, .rodata and .percpu, and the programs that use them do not load.

Patch 1 adds per-CPU data, fd_array and arena features to enum
bpf_features of the kernel BTF. With patch 2, libbpf does not probe the
features that are older than BPF tokens. With patch 3, libbpf looks for
a feature in enum bpf_features if its probe fails with -EPERM. Patch 4
adds selftests.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
Changes in v2:
- libbpf: send names if BPF_F_TOKEN_FD is set, not if token_fd is not
  zero (Sashiko)
- libbpf: with a token, FEAT_PROG_BIND_MAP also needs ARRAY maps
  (Sashiko)
- libbpf: no warning if the token does not allow the ARRAY maps that
  global data and BPF_PROG_BIND_MAP need
- libbpf: make feat_probe_token() simpler
- libbpf: per-CPU data probe: no warning and no kernel BTF read if the
  token does not allow PERCPU_ARRAY maps (Sashiko)
- libbpf: after a temporary error, read the kernel BTF again on the
  next call (Sashiko)
- selftests/bpf: skip obj_narrow_percpu if per-CPU data does not work,
  for example with the JIT off (Sashiko)
- Link to v1: https://patch.msgid.link/20261215-token_narrow-v1-0-be792d64622b@meta.com

---
Mykyta Yatsenko (4):
      bpf: Add per-CPU data, fd_array and arena features to enum bpf_features
      libbpf: Do not probe features that are older than BPF tokens
      libbpf: Check enum bpf_features when a feature probe fails with -EPERM
      selftests/bpf: Test object loads with a narrow BPF token

 kernel/bpf/verifier.c                            |   8 +-
 tools/lib/bpf/bpf.c                              |   6 +-
 tools/lib/bpf/features.c                         | 142 +++++++++++++++++++++--
 tools/testing/selftests/bpf/prog_tests/token.c   |  87 +++++++++++++-
 tools/testing/selftests/bpf/progs/token_narrow.c |  24 ++++
 5 files changed, 253 insertions(+), 14 deletions(-)
---
base-commit: 617f6be55d5f83894951ac07db56d576d8c7781d
change-id: 20261201-token_narrow-1370eaa8df31

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

