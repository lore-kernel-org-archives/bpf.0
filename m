Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426290;
	b=xM8k0XQwBnFeLs0SoNMeUls66Y6JrShfNRkiKV8qGWpz81UD2ydCExJeYINHVHuMWhl3
	 rbmSb52gRKSY34M4Kusics1bFI6Elboqxr9CoJSqg1se4Vqex+ZiIPRjcTZCQoStixlcU
	 RrJh9+pyxkQCq55WcyHOciGPWAE7PzhFZiRLu5vxd643SrB20errabGP9PR2TsbCtyNiY
	 ii+F3MH4dx0lJeyhwuaRL2ykjvenuBL8UROhokVr1uMzbVkKQ2EEXpQrOxnvityTpHN4g
	 2dOEZXqIuRHtNyZ5+OQe+3eW4YnaAvS2wCDqwASZ88LPyWiOd5jGTcD2ymLObORecpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tJoTNbpoOzGZM+Rrmdh3F6kNt/lKVc5PsuSGd++/vJs=;
	b=GU7RphGiP9s5JZTVR16azI9V28FyoTXImOWc44ad1fEkcUJibn0CsYuMXCTN8vOkaTlA
	 uxM1z2mstU8jS38DycxcMKtYu6vnMrZvy85kdTpng528He7bJ+gp519fo89mtC4zBRFLP
	 ZdgDRM4pMShjuhvnRb2cV5nv+oX1cE77R9nvQm9lnVGW1chzxPOtykaAmCOaFfwD25qfb
	 STS3RTLGOVMJApXy6L40hvDuizzyRg4WDHimlBu55r7oW7Jaq58pUsu7ZkXgWjvEzTfry
	 cbebj1rODQ+6Exn/v17o2Y1gcXTPQ1O+42p5TaLy4Tv+tRBiN7aNUIsUgUf/t6eoBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9Op4ZNI;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81139606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81139606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9Op4ZNI
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so1520876f8f.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426288; x=1798031088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJoTNbpoOzGZM+Rrmdh3F6kNt/lKVc5PsuSGd++/vJs=;
        b=I9Op4ZNI2gGEUTUhfznBEWEu1Ran+lTOsxgD7CsrpGU0f7dDB/u8n+nxTGPBX3fyKb
         T9rnVcRr3wGDntK4BcpNh9X4lRUj/qiJuWj1H6ds0LdPXO8q0FaV//0z7xQMjHc70Sxv
         L8J87/OLyU2k12F9JiF7Gjl3lCRQxPVP3xIpFh+hfP9dMDzycC7Js3+xXZzKbgzDEgQg
         WPusp0EYIeNHrtoRKrk2kIWU7D/uYXyWp7x745fpS11H84l8hRC3odtwLiiUC87IZL2E
         bBDVwLPZzisgX3Uq1zA076Qb63kMI0bKbKxdbj+nPR9P4AWj/FoLSV9Dngh6eDQIq3bT
         PwGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426288; x=1798031088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJoTNbpoOzGZM+Rrmdh3F6kNt/lKVc5PsuSGd++/vJs=;
        b=Fxz1MHxSp50pxk2I6TAm096f5+X9WDrbv04If9Sh/fw6XgLjdicEqOLcOMnMrWhAFN
         laXeKKwMyZcpd17gosi8fIblmioR8YBMsIXMYJc+ZSjyEEAIP7YNRLSUe2I644ueAVZm
         MjUBnp6AsPbbQuV28O7uqZOVFbhdJsaG7e9YKRhrgaN7oN4RdXBK2NG3L18u4suVCVqu
         zdJeo4cAdOycQcxnwHblu1ml0CirNvDcM7q8r0Wu53aD1fPiNgMkWOALzl2f2UGWGyaU
         ZuUzPwpjXrB+nXDAzYqUqPDdT4BK8qHmH+KQiFOS72Z+hdoAfUbaC/kEYQhxi60Q3GjZ
         Q8cw==
X-Gm-Message-State: AB4q+uG96N7rI+3cYxWIJwo2pAqgOyMUi6NtXrDJeJs7BmBlak2HtOzp
	xN3b6JJYEWoJ4JBEhfjdR6uWX7+ZyZODyFAnWNJurpq+uftMnftZSQmYeiG63OtD
X-Gm-Gg: AZFdTZfoUNsyMANfjmFIOLGgHmdiw7XrZemch7gQDb3c2Bdkvjk7DC/ujWezvlEsoWf
	LRjANCnTiWLxEwR/X0mNpQmX7BTbAIF3UuWuWtO2pkm+OBdLo9LF9Gah4P386XLfSEcepX9hXLc
	CU56Ddxcvng93fMOSNNsvsKM35OzYlUSGjn5MJk0wi5nVDDhdICXJxugFph4OkY+VY+bzvR5MPO
	jL/m14ZTbzAKOQIrLkVzzlk0VtWi2phUv/nldN/Pn4YPQVcZIpPwnjKU1oCu8PD4jEpDMSXnZg7
	+OjxIMD/FQTJmsQMOPwU14mU5S8hck+O7igydFTvdn1AksNXUexe9CbQvxem6IVEXmwBz/pLFhE
	yRBfvBk5m7/OJ3NVZXVEBxPYUis6P0gzi1WRZJuVg4/V661jOY+7Z+6oWT8y3rTVvCWdSNkrrkq
	Zpk9spRgQ+Uj8WGVGYpMplzU43iHmfoXxq4PSTVjx/6M5dwQ1HWkG3bIKp3xpW1xX0OLQcLu/59
	oH8ZNnzefmkon8tnBc7kBSb15OZNvkzhFPc1q4fJlb4FduwPSr8HaGNke348mG38apevZ0ylFRg
	3PUoaiELnQX162TiUr6HzULrj1txjgV6Rp1LJjn3V3h7O0IjxdKJZUB0vkFIkfawMKqw
X-Received: by 2002:a05:6000:2285:b0:492:cd78:7137 with SMTP id ffacd0b85a97d-4ea7ad5e100mr4265147f8f.8.1797426287638;
        Wed, 16 Dec 2026 05:04:47 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:47 -0800 (PST)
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
Subject: [PATCH bpf-next v5 0/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Wed, 16 Dec 2026 13:16:35 +0000
Message-ID: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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
only way to attach to it. A separate series [1] makes libbpf keep
such FUNCs in the BTF of a module, which takes effect once pahole is
built with it.

  [1] https://lore.kernel.org/bpf/20261216120606.15089-1-a.s.protopopov@gmail.com/

v4 -> v5:
  * Rebase on bpf-next

v3 -> v4: https://lore.kernel.org/bpf/20261208093209.291091-1-a.s.protopopov@gmail.com/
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

