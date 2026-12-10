Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942163;
	b=wiLmLkLX6w3n6VvjWuUVhuaZmmL84xDDF9jgcC/227BlwWmRPZVKr5xEfRmG60J6yoCX
	 /S5mRz/Z/6BTpVgIgpg3yXHH+AWzTv9jqdsEhYyO0w16riL2BTaegzGeoq839AiN6gzZ8
	 Ev78Oz2Dj7SAqy/CXn6OvTvjc+pDvu3Bcdl8m9h7F+umAp6JSnrm2qRcMG0rbxYsOfcpt
	 JeN/pvmhTIXk46+2QeuADfQ4s9+R2ojAQo3KspwysXGJpwxiJTkot6DWp6w9YsDQE83lZ
	 sERL74YF5W8c52DgMoXxr6oZoJlzBIx2gX3iJscaq5iTVjNXObL1xwRDhnTUXlZGzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942163;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=D466rJSmqPJY4MxTJxeCcyo+zv737qzgw736Z/s0dDY=;
	b=kKLdaccI2MmqwZ3NAmC+DUWTjJbbzm8KPB4mKiCgzCo1W0doG3BCHCIY09fiYg9+RQ0r
	 j6elj/GPci1JhquzH/PT/VwKcrLCvD1lvIdqBy04+XyEOv3+pLxlAOX+sO06Jz4f5LnZY
	 mUb/23VsSRW8zcHXnaKuZi2Cr7KYW+kAUd/ZFBhkfD+YrZ1fP3jm5NgTJoc58NlWzZMBH
	 I7a9EeECg12Wi9dZT/3We3B7M/001VqMbpU9h+m2GQ70ogf+oi7t6xxFXjkqKsMrfoWBb
	 ObhqjsqBf2nEaz2M2s7JbJlPd4UDOkx0okLTf3CqRA1IFW8noAzSbARi+GUqhQBPdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WPLdcBiD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5404E606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5404E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WPLdcBiD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796942162;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=D466rJSmqPJY4MxTJxeCcyo+zv737qzgw736Z/s0dDY=;
	b=WPLdcBiDU/iGkjhOPlbcBbnxj363XuxHQx9kf52QhLCpqkOmERTVvJUkkU1rQHBVHxHh/t
	Hqt7dMU6DvcmIBvUY3S3JWszh7OrRmom3dHAeVMl04E7RK7Gs5nAmJtS/D919zv6BknHvz
	DAjh5QAS/ROVCO7cYCv6q2hKDmvSpCU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-686-EwUlEzKHMZ-u34y_kFYzIw-1; Thu,
 10 Dec 2026 22:35:59 +0000
X-MC-Unique: EwUlEzKHMZ-u34y_kFYzIw-1
X-Mimecast-MFC-AGG-ID: EwUlEzKHMZ-u34y_kFYzIw_1796942157
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 862F6180035F;
	Thu, 10 Dec 2026 22:35:57 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 17B211800BFA;
	Thu, 10 Dec 2026 22:35:54 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com
Subject: [PATCH bpf-next v2 0/2] bpf: Read user floating-point registers from uprobes
Date: Thu, 10 Dec 2026 14:35:51 -0800
Message-ID: <20261210223553.2612208-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Tracing tools that use BPF uprobes can't read a floating-point argument
or return value if its only copy is in a register. The uprobe sees the
general-purpose registers in pt_regs, and there's nothing on the stack
for bpf_probe_read_user() to read. On x86-64, C and C++ (the SysV ABI),
Rust, and Go (its register ABI) all pass floats in XMM registers, so
this blocks, for example, float support in the eBPF tracing backend of
Delve, the Go debugger.

Add a sleepable kfunc that copies the current task's user floating-point
registers:

	int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz);

It copies the start of the task's NT_PRFPREG regset, in the layout
PTRACE_GETREGSET returns, through ptrace's find_regset() and
regset_get(), and returns the number of bytes copied. On x86-64 XMMn is
at offsetof(struct fxregs_state, xmm_space) + 16 * n. Only uprobes can
attach a sleepable KPROBE program, so the kfunc always runs in the
probed task with interrupts on. bpf_wq and bpf_task_work callbacks get
-EPERM.

On MIPS and C-SKY, the NT_PRFPREG getters don't save current's live
FPU state first, so the kfunc can return stale values there, as their
core dumps can.

The selftests pass in QEMU (TCG) on x86-64 with normal, noxsave and
PREEMPT_RT boots, and on arm64, s390x and ppc64le; lockdep was enabled
on all but ppc64le. The floating-point read subtest runs on x86-64 and
arm64 and skips elsewhere. The bpf_wq subtest skips on ppc64le, where
bpf_wq_init() fails without cmpxchg_double. With the async callback
check removed, the bpf_wq subtest oopses x86-64: the getter runs on a
kworker, and kernel threads have no FPU state there. A Delve build using
the kfunc traces float arguments and results correctly on x86-64, in
both optimized and unoptimized Go programs.

As a follow-up, I'd like to add offset helpers to libbpf's
bpf_tracing.h next to PT_REGS_PARM*(), such as PT_FPREGS_PARMn_OFFSET
for the nth floating-point argument and PT_FPREGS_RC_OFFSET for a
return value, defined per architecture.

Changes since RFC:
- Make the kfunc sleepable, and drop the context argument, the offset
  argument, the verifier special case and the runtime context and
  interrupt checks (Alexei)
- Return -EPERM in async callbacks (Alexei)
- Test the kprobe and interrupt cases in the verifier, and add a bpf_wq
  subtest

RFC: https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

Disclosure: I used an AI coding assistant for research, code
generation, and drafting the commit messages and this cover letter.

Derek Parker (2):
  bpf: Add kfunc to read user floating-point registers
  selftests/bpf: Test reading user floating-point registers

 Documentation/bpf/kfuncs.rst                  | 11 +++
 include/linux/regset.h                        |  3 +
 kernel/ptrace.c                               |  2 +-
 kernel/trace/bpf_trace.c                      | 46 ++++++++++
 .../bpf/prog_tests/uprobe_user_fpregs.c       | 80 +++++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../selftests/bpf/progs/uprobe_user_fpregs.c  | 86 +++++++++++++++++++
 .../bpf/progs/verifier_user_fpregs.c          | 54 ++++++++++++
 8 files changed, 283 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_fpregs.c


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.56.1

