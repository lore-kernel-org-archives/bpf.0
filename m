Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890911;
	b=hh24D+Xvnz8CfndeMmr8oP78hSia6woR8QZL7hDppotsDIED05mNmyKBB5hjhgqZ5BoU
	 Y8ppgOUM7AcKwoejakJdun8I4NPZF5mpmmu3buvqw4ISmelkcAuV4nYPVckIFjlVNZPrZ
	 Qdz+VCDuAJiuOd1k7TKFRyoi/NIYzhPwT/ERFlEkxAMDrSgfTeYM9XT70Bc+QLopplqCK
	 az3QdElZZwvuisJXS7ltHu/wU/GxM4sU1TFQ5gZdKswrnuXIdJfRMnG7IBMehUhVQnB1d
	 G1CUx/XkI0kM3vjv9YhFSB7tjL3wb7WHDZqyGLWzExmrix14WhzDVqznrasXmuLJ57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890911;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=6RpSw699EsdablA4y3x67RiHgw04oFi0lj6noIjDoss=;
	b=WiXR7kJGFqsc/yNZLhqDcnhsZWDCuWT3LJoZNOalHb5zfP66Z1oESuPLIFNUuA0TGxZg
	 TCllwyWUYoB5eoGCLVg8cxjl+6nROWtSD9y/0Hm6xXTYXmSILLtJ3kv6VIe8+X+Lg8Sd0
	 NfvWTPeEJ9kVbgAf4HKg1EIFae8mTyRBg4vfVbm5qePSp5xDS6zD18m6ssL8eWubjepff
	 VScfms7Or8a94oIAvYu7xiFqu8sy98/K7GHQeDRJz02AlPd+KKO3Xdi3+Hn10poGNtF0b
	 uGBpinfRKZcSFA8qTf3OupeeAGug1cdf5f6R0ycrnF/Yfo/7CpQW7n8yT10wRG/aiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KX+Py6n5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9483606A330
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 22:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9483606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KX+Py6n5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797890909;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6RpSw699EsdablA4y3x67RiHgw04oFi0lj6noIjDoss=;
	b=KX+Py6n54q4ohBkScrRdnlP9pCchdKL3cVPmC4qzyX7lMRxZgDbhC7lunhGlzSCbf6DN8O
	HxnNHoe4Irj57sgWuKTOItFNM1v/CWx6avCf3Qo4CEqAh9TtMsOPe5vNufGoQyN137zqd3
	7NJQ7RAXXHsmZJ3Y3sAjsMgKcGOX2so=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-tklXiOJQPDmpq1JRHYYUAA-1; Mon,
 21 Dec 2026 22:08:25 +0000
X-MC-Unique: tklXiOJQPDmpq1JRHYYUAA-1
X-Mimecast-MFC-AGG-ID: tklXiOJQPDmpq1JRHYYUAA_1797890903
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7E2DE18003FD;
	Mon, 21 Dec 2026 22:08:23 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DA188421;
	Mon, 21 Dec 2026 22:08:20 +0000 (UTC)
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
Subject: [PATCH bpf-next v4 0/2] bpf: Read user floating-point registers from uprobes
Date: Mon, 21 Dec 2026 14:08:17 -0800
Message-ID: <20261221220819.3618546-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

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
regset_get(), and returns the number of bytes copied. On x86-64
XMMn is at offsetof(struct fxregs_state, xmm_space) + 16 * n. Only
uprobes can attach a sleepable KPROBE program, so the kfunc always runs
in the probed task with interrupts on. bpf_wq and bpf_task_work
callbacks get -EPERM.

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

Changes since v3:
- Go back to regset_get() and drop the allocation and copy (Alexei)

Changes since v2:
- Read through regset_get_alloc(), as ptrace does, so getters that
  store through typed pointers get an aligned buffer (Sashiko)
- Drop the memset and the dead CONFIG_HAVE_ARCH_TRACEHOOK check (Alexei)
- Order the bpf_wq subtest's done flag as the ksock_wq test does
  (Sashiko)

Changes since RFC:
- Make the kfunc sleepable, and drop the context argument, the offset
  argument, the verifier special case and the runtime context and
  interrupt checks (Alexei)
- Return -EPERM in async callbacks (Alexei)
- Test the kprobe and interrupt cases in the verifier, and add a bpf_wq
  subtest

v3: https://lore.kernel.org/bpf/20261215160747.3000160-1-deparker@redhat.com/
v2: https://lore.kernel.org/bpf/20261210223553.2612208-1-deparker@redhat.com/
RFC: https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

Disclosure: I used an AI coding assistant for research, code
generation, and drafting the commit messages and this cover letter.

Derek Parker (2):
  bpf: Add kfunc to read user floating-point registers
  selftests/bpf: Test reading user floating-point registers

 Documentation/bpf/kfuncs.rst                  | 11 +++
 include/linux/regset.h                        |  3 +
 kernel/ptrace.c                               |  2 +-
 kernel/trace/bpf_trace.c                      | 39 +++++++++
 .../bpf/prog_tests/uprobe_user_fpregs.c       | 79 +++++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../selftests/bpf/progs/uprobe_user_fpregs.c  | 86 +++++++++++++++++++
 .../bpf/progs/verifier_user_fpregs.c          | 54 ++++++++++++
 8 files changed, 275 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_fpregs.c


base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
-- 
2.56.1

