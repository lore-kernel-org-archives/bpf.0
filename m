Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713758;
	b=Q5JpaxcKFw36HxfS1hmIltIC0jDA3cgoT9T+OM43q94WVXTxGXz9hMVWjyBWzyHpFr1T
	 O13Xilt5mxf6vH8K+VL7Q6pVQdHmbLGycdIlP0cVvHmw0nl2SDFeyOivlAjQOwLDFZzKj
	 W3A9eoKBUU5GI2khnb6IrM0wc7MVgsJNGnLwN/A3EzKK0gFfj6BPvtrH3OEuYl8UwfI7G
	 Ml1Qm8hC10Fitljul7fh3rKPnBG32BfPzJmHTEv7RSIFJfnEdB6pphURLGv+RFHgp37me
	 eQmOIoSpbOGmVd6IFURgp2nghzN3D8rAMJxcHy7m2Zs5qMIVyn1VUTqYiy7VcKQz8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713758;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
	b=L/eGYA83tpYZp1phG0a+eWR+3kzXo/HbUemqZFc0IrJReveTK6Y6rS5GYMrqaVZ/bQNS
	 VrmwbXnzFJUcHr6d3p0vqtBL/RqR0WYYgsBYM7jdosrmDv4va8VMoN28oBjUJ4qekQEcD
	 wljBLlfRd2qQ4hdjJVUTYAENbyOJb/IKTQo2Wwep2jz8UgMxpsyPRyxi+bdN24N5nZ+t5
	 Ca1I4OkZqeq0CARrysrMqFLrt0KRVoajM8czQHK0Avx8gYIEumh+E2ZPDnFh81J+vVy4O
	 a9YId7xRS0lRLHJjmZ5GTPSUMEna5oEMkWwBgvMbc0Q8HTvdt8aix1DMvFZlFyjqt/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882A9606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so6549276eec.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 23:09:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713757; x=1797318557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
        b=A3PUPhUzsGC01Oms6wQTTthqmB8RugPQf8zd9tuk/xPgpfMziS36scBjzP/bQUPRjh
         xKNh7Onn1sxVdCOX3dz3912iQ3QLbGBK+onM38HA8t2ByElgyy44k9uXGCuYQ9pa4X21
         h8iLCwJQKRtVTDRs0fiU6GW64EbDSYXHd/VoAfT6MiJiWn3cKtWa+qBT5pIDPu/gYw70
         X3fzTZP+QHUJ86tQPyxdvkEU+9Iy8f973FsNRAOKFOBGY2ylUnviEeiqcB1/tXfbVNWd
         ycfZ5+fFDI3hQzDFfZLQdqsGrYbVS5vtvJGsP1PaZkIUayl0+PC/lvmNWpiJhScS929/
         TugQ==
X-Gm-Message-State: AB4q+uFeyTzWqU8plLkKq8dJ8qsdYI3XGTB4z2ngSbawwJgRkGI9LzWC
	duKdxP8JfDMlFluZixZPhy90UOJVHF9puxQZ8NiPBe5OCkl3cPCQm4xhEsugoQ==
X-Gm-Gg: AZFdTZdEhUCBzO9D6rSZGK65O7A7wEJSHDNjLEmEr3zV20xNsJ6PPB8aWZB1+gDP8XQ
	mG9Yx4wlHL7gNGOdW1Ula53dexJZjaIXONW0RbjWufYaW7Ou3LNqmm4yayekJvcv7pDuzvavl5w
	sTSoKxWn2cO59UTHVzHUUKkONo6Txq56QOAQhMcMFPsrKWqn8ShQuCT9Zo8wYyUDIPBgwkOJMnN
	SB3UsPAt7o+Nn1yJIiFWyTnji1xMATGwaAS8pkU0taW6wN1EFIYDu1t0cWeVcZ7rbxwmK0b/Vj9
	/Tx/8vlkhd4WSARR/z4oP4G55f5P1Rut4596iOc0GRTHoYq7ltIjcuzuPNHkHLUd/tSkanc4Ebg
	XH9TPWP4OqYrbKQH8rw4fR1/4y7Q2s3M8AJqpEzJeK+SM9pNOqYUA8RH7SP7R2Nm4K8GAxZVf65
	/B9DI4kOVZoum0BehDcvhcCJ/4f63U1/J6tylHv3twbrQircvhoPZEiNCmZK8M4mZyhrIwJCHlw
	U3s1se0qABbJDIFlsojEirj/ygwqzRgoF3I7AgaUBqso77Bb7o+TliDBYHM5GPMCBBs4gToGyaP
	dIkyTkTRaFOPPYgDFPX/Jevje3tjQZTt4CY=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr14552774eec.34.1796713756616;
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 0/2] bpf: Back the full raw_tp context in test_run (OOB read fix)
Date: Tue,  8 Dec 2026 12:39:03 +0530
Message-ID: <20261208070905.128385-1-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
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

The verifier records the furthest ctx byte a program may read in
prog->aux->max_ctx_offset, but bpf_prog_test_run_raw_tp() validates
only the program being run and then hands a ctx_size_in-sized copy to
whatever the program tail-calls.  A caller that never touches ctx
(max_ctx_offset 0) passes the gate, runs with an 8-byte (or NULL)
ctx, and a tail-call target reads past the copy.  With KASAN and
BPF_JIT_KASAN:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff888103c8af18 by task ld-linux-x86-64/104
  Not tainted 7.4.0-rc4-gf7b94a6f8311 #1
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

Patch 1 gives the copy the full size the verifier permits for raw_tp
programs (MAX_BPF_FUNC_ARGS u64 slots, zeroed) unconditionally, so the
guarantee no longer depends on the entry program's tail_call_reachable
flag.  Patch 2 adds a selftest for the zero-fill.

v1: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/

v1 -> v2:
- Allocate the full raw_tp verifier limit unconditionally instead of
  U16_MAX padding gated on tail_call_reachable. This also covers the
  freplace-extension vector.
- Fixes: tag corrected to 1b4d60ec162f ("bpf: Enable
  BPF_PROG_TEST_RUN for raw_tracepoint").
- Allocation via kzalloc_objs(). copy_from_user() skipped for empty
  input, preserving its old semantics.
- Comment style in test_run.c (multi-line comment convention)
- selftest: check a[0] too, and enforce unrolling portably with the
  paired "#pragma clang loop unroll(full)" + "#pragma GCC unroll 12"
  pattern used in verifier_trip_count.c.
- selftest text made accurate: the 8-byte run may read zeros by luck
  on unpatched kernels. The empty run faults on a NULL ctx there, so
  it runs last.

Pragyansh Chaturvedi (2):
  bpf: Back the full raw_tp context in test_run
  selftests/bpf: Test raw_tp test_run ctx backing for tail calls

 net/bpf/test_run.c                            | 18 +++--
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 ++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++
 3 files changed, 95 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
-- 
2.53.0
