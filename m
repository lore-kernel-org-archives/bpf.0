Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840775;
	b=AUTsQ3Kdm1frDwg+on7/IWJxKr/hGhw+ALf5nFldLirSA2aeJ2BDqIAaeBEFPDuMRrEk
	 sE8jYK2VOUA53x3gDquTMDJA+qiAh+DBfU4YIknkfI6yek+EvQcA2/GAa98TwuZLsISDF
	 PmoEXQGWSXJhfEW1wqzQAMRmD3b2Q/kONne/jteHJCNm6dE7uiUoSOwuk7Gz+VtMjsUX9
	 fPPnk/K8Xxo4ajUi5NzSOdVTucF3Fn7tNUAeaM6qar7jTQXENqFiLunSjBnsOShGFV2tp
	 ufb3imEZ52rbH7x4bGyPCDtDu3xlDOyZ2BWMdIssH1pPRP0wOm68Ea5t/KC+aHiT+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=5G8/y6y2ZEHcUzqNIPSZ86uHICcpWPUYHwqe8GhmbCE=;
	b=EmsOieECI5TxBj2mZdazIaT71jNVR9Pv7wuG9oo9bXsQmVVF/0ymK72Yxj6znWdkCfOu
	 w0PNZn/qSN/F6F8iUGfd5KtavMyUiFafgs8obzHWvaqCVUFgRsgVzVW/Sqsh4csGEDebS
	 FBPEkkXTxzMx6S3FRsS+hFrt3gGEJJsK8OAQQ4i9DfgO0eUdD6JnBvmx1NejytIhQgQdV
	 9g8mENR4wiNjjOrmFCSAaVcYqzlCh89XISWp+o+LeniwzLQWtavf27R+zzaMRyxLb4UrC
	 IAr/2dCNGji6GD7DkYBK1A568wdLp4AuLovjwWEtX8aFNDQwcm9w1kWL3aDY0m5oYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="b1/kZAUV";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0C8606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b1/kZAUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796840775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5G8/y6y2ZEHcUzqNIPSZ86uHICcpWPUYHwqe8GhmbCE=;
	b=b1/kZAUVm3vhXqoh4MrzEPvYaGS8923Bv8NZY1vUm6m9luvwilnWs+NGKuwzUgQJvgZoE/
	OR06A/uzMHJbgJqO3lLkjAC9BEXQ/gAR4ooqewv3c4dYEBaqVQos04OL5IFzs8f2Aj3z6s
	irGZJ/e9JZ2tK80ehM2RbKfzTw7AO/s=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-633-Xt_vzRcMOoiOFeTpA2D2bQ-1; Wed,
 9 Dec 2026 18:26:09 +0000
X-MC-Unique: Xt_vzRcMOoiOFeTpA2D2bQ-1
X-Mimecast-MFC-AGG-ID: Xt_vzRcMOoiOFeTpA2D2bQ_1796840767
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 627C61932072;
	Wed,  9 Dec 2026 18:26:07 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D054E1800240;
	Wed,  9 Dec 2026 18:26:04 +0000 (UTC)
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
Subject: [RFC PATCH bpf-next 0/2] bpf: Read user floating-point registers from uprobes
Date: Wed,  9 Dec 2026 10:25:59 -0800
Message-ID: <20261209182601.2492487-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Tracing tools that use BPF uprobes can't read a floating-point argument
or return value if its only copy is in a register. The uprobe sees the
general-purpose registers in pt_regs, and there's nothing on the stack
for bpf_probe_read_user() to read. On x86-64, C and C++ (the SysV ABI),
Rust, and Go (its register ABI) all pass floats in XMM registers, so
this blocks, for example, float support in the eBPF tracing backend of
Delve, the Go debugger.

Add a kfunc for uprobe programs that reads the current task's user
floating-point registers:

	int bpf_get_user_fpregs(void *ctx, void *dst__uninit, u32 dst__sz,
				u32 offset);

It copies a byte range of the task's NT_PRFPREG regset, in the layout
PTRACE_GETREGSET returns, through ptrace's find_regset() and
regset_get(). The regset getters handle the current task's live
registers. On x86-64 XMMn is at
offsetof(struct fxregs_state, xmm_space) + 16 * n.

Legacy perf-event uprobes and kprobes load as the same program type,
so the kfunc only reads when the context is the task's user register
frame, task_pt_regs(current). Kernel probes get -EOPNOTSUPP and a
zeroed buffer.

The selftests passed in QEMU (TCG) on x86-64 with normal, noxsave and
PREEMPT_RT boots, and on arm64, s390x and ppc64le; lockdep was enabled
on all but ppc64le. The floating-point read subtest runs on x86-64 and
arm64, and skips elsewhere. With the context and interrupt checks
removed, the kprobe, kprobe.multi and interrupt subtests fail on x86-64
and arm64, and on x86-64 a kernel probe reads the task's x87 control
word. A Delve build using the kfunc traces float arguments and results
correctly on x86-64, in both optimized and unoptimized Go programs.

As a follow-up, I'd like to add offset helpers to libbpf's
bpf_tracing.h next to PT_REGS_PARM*(), such as PT_FPREGS_PARMn_OFFSET
for the nth floating-point argument and PT_FPREGS_RC_OFFSET for a
return value, defined per architecture.

Disclosure: I used an AI coding assistant for research, code
generation, and drafting the commit messages and this cover letter.

Derek Parker (2):
  bpf: Add kfunc to read user floating-point registers
  selftests/bpf: Test reading user floating-point registers

 Documentation/bpf/kfuncs.rst                  | 11 +++
 include/linux/regset.h                        |  3 +
 kernel/bpf/verifier.c                         |  9 +-
 kernel/ptrace.c                               |  2 +-
 kernel/trace/bpf_trace.c                      | 80 +++++++++++++++++
 .../bpf/prog_tests/uprobe_user_fpregs.c       | 73 +++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../selftests/bpf/progs/uprobe_user_fpregs.c  | 90 +++++++++++++++++++
 .../bpf/progs/verifier_user_fpregs.c          | 41 +++++++++
 9 files changed, 309 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_fpregs.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_fpregs.c


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.56.1

