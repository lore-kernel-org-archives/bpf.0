Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721620;
	b=RwoVe/q0y0EM30MSvUn0CbxOz1b89wwQHpSFhIx14VdBcIl0A/+AsWJ7zmQKakXcSziT
	 8ZmnZE6C/asI5KmXZcDrcAjRHbcG1H4VNuCYemV1gR3Vq1QAynSNPCgC+gmTI8NfXN6oG
	 OfGUKeoWgfE2gFM+w0VndbLqaz4j6aASVQSJVv5b62Ix5pEAMbFaC+ObrdPly2KKvOdwO
	 WCxN31xHrckmRuPfjgjRjwrVCtcDvFLZnfPTStY6DeGhhk8iUdjWADr9ZD3/zxY8YNuDA
	 W5Xb4qwtme6tp2P870NNdqN+zmXzzL1iZHICqHeE7iAX7KKM6lZy3N00lscbVFMKGDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kGRDOzKfi6qeurF/DUjm92DFeAB5eLhiWzNe7hK2gQ0=;
	b=gFeUUqxdDiD82v4jQVkyCMvaRvGyCf5BwTPj6b9uIrlqiNtvHUDPj0Un0NPrr/as2znD
	 jhaOxbWIfkHTmYXfmpZ9MuYoERmU8vYL0doozI/eB2JRxPlJm7slKdOsOHuRThrSHqdvS
	 WrGzMI3VKO1mKfgjGGUcLV7DMAiNwb5SXMv0vOtXgpbi4Cb9dQH22cZQyEjE1QPIzsWqx
	 yWUnB4paz5EVyocr7uloF21DNpgqVi94uzIKGPQAU/0ea6eoZg3qfoyZbaskKDkttCdfH
	 p/sUBk9nP+VJ5uhHITQPBICc/1aTjITYJJNgJpIwGgjYIGmdhRA8ZUesVCupbREzo/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2knCRGl;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01794606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01794606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2knCRGl
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so355222f8f.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721618; x=1797326418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGRDOzKfi6qeurF/DUjm92DFeAB5eLhiWzNe7hK2gQ0=;
        b=m2knCRGlXqlo5fsMFu3fY40yVHQd3fYFDT3NDpxfzKZlDQvbiVjexaNg4bxl7V5UpG
         Q9wr8jvqcx1ejxwSNa9Gn7I6zgAisWYAAd3NPkloxU+QXRoeO9Qz6LAOuWW1bQQ2pBKb
         77dOpiwTurTjzSPmR/QLL+UwcIKD7T4WW0CoB4k+bpxHbaXMdHCjV8oVYY4fHkMXJ3eA
         xAROfJXPDAxqBkiMiMWU4SMzy74FIIW22LhNHe8GtL+13fbQXseEr0ftsheaAx6aRrd6
         EW/RnnRJfltU8g3ZWFzDQbkLaLHWZzrTdt5b9+/gbzy3uIb/gtfsFVfMc6LmqOQAFxZN
         n9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721618; x=1797326418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGRDOzKfi6qeurF/DUjm92DFeAB5eLhiWzNe7hK2gQ0=;
        b=BU5Ch/OquzzQTrtW1CTMuSxORMUjJ4kHpowicP0p34aaxPucrUBdNbB/d4S4uTm+7s
         ZJcY0eWvxJ1XjdQHXN2AGN3DQRYslP6aHelbVyqgfTfhqZh+d6wZ1jwUie9jKTu/91sx
         VVCJCZFLV12R6Z/w57BZ9+0oA2IUAJlIYNBPVw6zmIM1a1m10tUVYwzxyp+X5qo/8k6F
         2SwBIoQfC0E6JvbYVkBTAvFpTbtdE06gDr2qtnsZ0fwgY0vxbowbprJOeIWvPwVYK7YL
         se/c+oT2XJ+pR/0jRWPcUlq2g6Olt8GyJDCK8HNsQpSbeWREE69gPfSKqBrjvQkRCvgJ
         sJNA==
X-Gm-Message-State: AB4q+uHOWZ27aHb7y0Nf9WrI2BevSHpKaY6SHhps+vDIFjca51KRnAKW
	kEOoXkYOHGQqXKm/6UVGBYadfEYtwxjx1wvMTvo68tdEUFDbHOqZgZuk3MXUbVwY
X-Gm-Gg: AZFdTZc+0jozqsB954yucTLmCfRurvQdN/+mXLPrPYk3XaCL3+BfoOrCCdrjNwx/vav
	X7BLa5qDafOg6Z/sZdq6B2KjT0Qo8pG3C+XeOJYMZcSwFgl5ta8ZKcSbhmJ1XpfuPYkhpc2zO7b
	imbnCkOzQCbjAVu50dY2i5DWoBL0/pnNuotayOMAAjlkWTEuIvK+vOWW/2MkXJMq6pyFti57QLJ
	DZYspmKSsmfK1Cdq3UOYgvK+GzBZ+wVntLyBPq67yfS0VYtp3jw6rHaHCLyCaHO6LwBxqDyvRaX
	R4TFUx46eO7T4Mlumgu6qUSBTbLYrm+LHa2zSeFTOtXjSKIvien53B93MMq9qPpODV1gJN2Tpah
	WTIplG/y1wZoPTr5uKc2MLayiNarprlrnhSi7rLdv7t+odj3GscFJNZw8ZM1pCNuqjPOfzk1H7M
	0o5FmtHk37yBPZdqSJqEFKO5O0pessIMyvmV99ttWRZ5Qpw5Uw89s+Rxwu1ySt//lAVHMkAsMC4
	1LdYmmIfTxVMinWEXr5mN1T8hWgCbfCRqFO2zF+FkukKCbUpex+jsRepe6tdStcCRwjNjMY65mI
	9XoHpmzMTx0wrb5BOLSbNH45solCTUE2jz5dVusvg0g7bjQ=
X-Received: by 2002:a05:6000:2903:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4d1e236050bmr26400734f8f.7.1796721618119;
        Tue, 08 Dec 2026 01:20:18 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:17 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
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
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v4 bpf-next 0/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Tue,  8 Dec 2026 09:32:03 +0000
Message-ID: <20261208093209.291091-1-a.s.protopopov@gmail.com>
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
Content-Transfer-Encoding: 8bit

A tracing program can be loaded with the BTF of a module and the ID
of a vmlinux function. The kernel then attaches it to the module
function but with the vmlinux prototype. If the two prototypes differ
the program reads the arguments as wrong types. Even worse, if the
module function takes more arguments the trampoline doesn't save
them. A tracing multi link has the same problem with its IDs.
And libbpf makes such pairs itself for "fentry/mod:func" and for
module globs, since it searches the types of vmlinux first.

Patches 1 and 2 make the kernel take the FUNC of the module for such
an ID when the module has a FUNC of that name, at load and at the
creation of a tracing multi link. Loaders which pass the vmlinux ID
keep working and get the prototype of the module function. Patch 3
makes libbpf look up the functions of a module first. Otherwise a
glob for a module passes both IDs of such a function, which are one
target now and are refused. Patch 4 is a minor fix: a glob for a
module also takes the functions of vmlinux which the module doesn't
have, and the kernel then refuses the whole link. libbpf now skips
them by the symbols of the module in /proc/kallsyms. Patch 5 tests
the kernel and libbpf.

The vmlinux ID can't be refused with the BTF of a module, because
pahole and resolve_btfids dedup the BTF of a module against vmlinux
and a module function with the name and the prototype of a vmlinux
function is merged into the vmlinux FUNC. The vmlinux ID is then the
only way to attach to it.

One case stays open: a module function which pahole leaves out of
BTF and which has the name of a vmlinux function of another
prototype. pahole drops a function whose prototype doesn't match how
it is compiled or whose name has several prototypes in the module.
Its symbol is still in kallsyms and the module has no FUNC to remap
to, so the kernel takes the vmlinux ID and uses the wrong prototype.
As a follow-up I plan to make pahole mark the functions it drops in
the BTF of a module, and the kernel then refuses the vmlinux ID for
such a name.

Patches 1-4 have Fixes tags, however the bug is old and needs CAP_BPF
and CAP_PERFMON, so I am sending this to bpf-next.

v3 -> v4:
  * Look up only FUNCs of a module first and keep the single loop
    over the types in the glob (Andrii)
  * Reuse libbpf_kallsyms_parse() (Andrii)
  * Read the symbols only when the glob matches a FUNC of vmlinux,
    take only function symbols and check read errors
  * Drop the fentry subtest of module_attach, which can't show the
    choice of libbpf as the kernel remaps the ID

v2 -> v3: https://lore.kernel.org/bpf/20261207162225.83915-1-a.s.protopopov@gmail.com/
  * (new patch 4) Skip the functions of vmlinux which the module
    doesn't have in a glob for a module
  * Take the FUNC of the module instead of refusing the vmlinux ID (Alexei)
  * Name the function btf_remap_func_id() (Jiri)
  * Test that the prototype of the module function is used and that a
    glob for a module skips the functions of vmlinux which the module
    doesn't have

v1 -> v2: https://lore.kernel.org/bpf/20261204154705.1411391-1-a.s.protopopov@gmail.com/
  * Refuse the ID in bpf_check_attach_target(), which logs why, and
    fix the Fixes tag (patch 1)
  * Don't search the module twice when it has no function of that
    name (patch 3)

v1: https://lore.kernel.org/bpf/20261203172617.1137735-1-a.s.protopopov@gmail.com

Anton Protopopov (5):
  bpf: Use the prototype of a module function for a vmlinux ID
  bpf: Use the prototype of a module function in multi links
  libbpf: Look up the functions of a module first
  libbpf: Take only functions of a module for a module glob
  selftests/bpf: Test a vmlinux function ID with the BTF of a module

 include/linux/btf.h                           |   1 +
 kernel/bpf/btf.c                              |  46 +++++--
 kernel/bpf/syscall.c                          |   1 +
 kernel/trace/bpf_trace.c                      |   5 +
 tools/lib/bpf/libbpf.c                        | 130 +++++++++++++++---
 .../selftests/bpf/prog_tests/module_attach.c  |  22 +++
 .../bpf/prog_tests/module_fentry_shadow.c     | 119 +++++++++++++++-
 .../selftests/bpf/progs/test_module_attach.c  |  20 +++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  10 ++
 9 files changed, 318 insertions(+), 36 deletions(-)

-- 
2.43.0

