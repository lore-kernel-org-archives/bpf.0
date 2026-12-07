Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659834;
	b=H0s/FvGkUM+pvCIvB/lubYc4OimaQ2ErI3ikUqbOtWQ7IWNkV1keP0rEpvpzrhmMdPb4
	 UTt1s68giEHCaWjDlTUSb3498ZLs95G9dPMpUf66NO3ds0/GH63Mgyngt2Dvh5adywbsl
	 vHLKR5XWJVI8k5Y/PYu+vnhp+B0pWJYIPAivNa5qjxvoA3nw8pqmXNdELpKY5iSFMkVWx
	 4jpkzLabxXp1J5I+BJfOQ2hYRIWaePY9nWixdF4brVv+fgILwhKpAuuQ0gyZfMSaWypeG
	 jf6JfimF71h0tP8dgmMK4p9RRyxFd8ljrFNafokSdMFYQB8bjvaOWG0mDHiiDsLRBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=50JTsZeeAJbJKZzaedfWIxf2Dwy/wJcKT3FDgxi3W4Q=;
	b=e7pqqA97M/X5J9RkaPxV73FeytTuAsF1i1I+e8WUcdG/z3XVkcdebxAytBzoFVWIj9vJ
	 E5/iL8JpwO1CKsOBuwjWBGaHAcNN8M8l3K+YXAPMmVvi4zdZIWru6Bv6rwzLCwiHI7aBr
	 MdaVD2IOBufWIRJfUijNJ5R4gWjoQQC5NVCwchIFaDf0os54jIV1nQXor+VFNozSwA6XY
	 E74tVy9q1VM/SxqlvhvyPS5FuUKzg8AHpOXmrpbv2GU/lYQ9DD1FEFGm2DhkKWrpqNcjk
	 wC47F5ikSfcZs+PDGLZC9bkan0sLHXrNn9ilSzL42vi/hNaGauF4Lk1pNBYTFVQbs3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXt0CNbo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37CB606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXt0CNbo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so37322985e9.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659832; x=1797264632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50JTsZeeAJbJKZzaedfWIxf2Dwy/wJcKT3FDgxi3W4Q=;
        b=GXt0CNboQvqziyHuJKclc56ZuFo2m2NvA4xT5JIWL18+67cpBQqP0gg6mVqhvnVTXZ
         bEJVBOU3QTzU4cOn1jvDunhwjp0lv8DdcRzrnQl4HLCd/PeTW3HRH3GD8QFtEJgPf5Lx
         RbgRmomJT0S1Tay/QGvfziob0v1FWj6wzfs2dR3jA7f5nyZLFnfYhBjqJK7yBAqQxXA1
         6lMIDAVvJdct4zb5PR1oAjMIR9f7AtJumgKKacCiqhta6z2TCBWvDV7595APotdwI3nq
         lTYhNKIhBFFGeEcXHH5gX+lyiD5PxyRn8PD4Tb4p2Cb3vq+lFrBLe7m26Z/1iNyyYtzJ
         leqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659832; x=1797264632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50JTsZeeAJbJKZzaedfWIxf2Dwy/wJcKT3FDgxi3W4Q=;
        b=w8UAEnF6T4L7l8FjiNrw6vJ3yId7vvA8oxxuHvef0beRI1u2LWcp+ePr0Ns10qtcm8
         Qb//VTLKey00MD0BiO0P3Pe8oygel6pVrWe8Y5Gt8cvE1u1QpLK7JjPMF2c8hfEiNVvT
         6Lmy4QDWtFrJ9HvpnyjWuxCAGIhSTKxuCUrpZz0ekjGgZ/KLAnlzmvuhWjK2SxBVE+P7
         VtOAf64jJA8notoKTJ7mufQi3PJ4qpms/du2zF/iWyOTMMcMqLdK/X+Myc0wa3TIK7R3
         yrT6pQn5Y6TsligXWh4yYX6uYa3UexPqp35Gb9VgiFz7o4TVRHC31iNyq8grGUu2trHG
         uUxQ==
X-Gm-Message-State: APuU4Z9u4U891q11dPegy+OR/OxLt327S/Q9d+0NPLY1Acrqfsrqk0wL
	3v3Npvlfd3pvEktt3Sn2knUNbeDERng+SU1fXPoU03XtFv5MqhU6cwqDTHzyBGVu
X-Gm-Gg: AZFdTZfy8Ae8lGtScanGcFJt5fFQpNVxExUP2kqlgBZl0q/4QmSQfbIx6GzbdAARpCz
	stdLyJ+JB16ncPL3Gl9G2twxGYBf0zOOoQhYHZGWHfD0NSev0xCpscmWnw4KyUlOAReZSVaDe7j
	P2/heUfr2D+7SGZFmgJbiIl+dM8WfpKqwXzS4fpC2nHuZ3lrQvWQtks6l8ZD7Zprn2Xr7lQQiCT
	KcsvOG+TOQTEAFXwEj/HcEKn9ZtZVGsDLXrwNkANpFVeakHE4GEF7Sp3Yk7VPd+HG7CRCyzNG3m
	4k5Wl24A2kySLnT7KLjpvO1e2+JQ8UgODalTcRtn1Hy6PAYdfMuRs/+MAjatKWT6mR9Amw1zrLF
	X1YfeV60AT7drjnRw72po+zxPj2itoymKJgcv/knTPk0kno6+a7UQRkPmrT8as5TNHhy90x8A28
	M6JsAbz4tRZoK5EH5iL2Tsns0O8lcVpNg6ypVS90hBZMgd2oPJvbeCrMWBVE49cTeLoeLfBXms+
	CEO4gmnXZdwCpX9hdzC8O3UGhzJ8cBCRJgY2Mm58clMn0dzanY1mw+i2eEFyC3rJaRu2MV1ONhT
	UOPCVgB2I+yizgo5Ecv0bWZL3soiMU/trjfg+xJzdmWWgI0=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bbeb8d0de5mr206997255e9.28.1796659831975;
        Mon, 07 Dec 2026 08:10:31 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:31 -0800 (PST)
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
Subject: [PATCH v3 bpf-next 0/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Mon,  7 Dec 2026 16:22:18 +0000
Message-ID: <20261207162225.83915-1-a.s.protopopov@gmail.com>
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
them. Patch 5 tests the kernel and libbpf.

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

v2 -> v3:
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
 kernel/bpf/btf.c                              |  46 +++++-
 kernel/bpf/syscall.c                          |   1 +
 kernel/trace/bpf_trace.c                      |   5 +
 tools/lib/bpf/libbpf.c                        | 154 +++++++++++++++---
 .../selftests/bpf/prog_tests/module_attach.c  |  20 +++
 .../bpf/prog_tests/module_fentry_shadow.c     | 119 +++++++++++++-
 .../selftests/bpf/progs/test_module_attach.c  |  26 +++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  10 ++
 9 files changed, 341 insertions(+), 41 deletions(-)

-- 
2.43.0

