Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000202;
	b=yajGg9ao8r6f53E4zWPPWnwQRkYcT8sAie2eG1vxd2QqAGksUG9G5nrUDhJRUBQUrGHv
	 N93/v/FS60SKNXGOF7xj25nxiUjUWQFPqrYZaqubnmPxqkTzVIJBCkuN+cCtvqKCRAiMX
	 ezTECKkyr0+hGjOxErw3jsDuivqnaOG8/0t1fIPIbP+CQewzrNApGAkkaMkPstZ7kzpsg
	 ArYGPJnfF6JWi8zJbn6I1Wn6hLYJtv4wZHBvYg/z/fdNv3PbIcmmb3VJVMgdhGXff4zO+
	 5mNxYILxY606l8lpIvpjjEC8UJzV3KwMn2BkFWddtlgrovoOvMwGXZdRz7Q6dj9nUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=DZoQ1+3W4VSy5Iwk3NzHFMIJvU8BQH/1ecEpsh07gnA=;
	b=31EQB6/fupAeiQcgI7trOHVzODmrCzyQuRCL8DwXb50i/jy74VUHJlgp69Hw/mHnXz3a
	 1+5dt/tpuhTiogZ8/cP6VLvR3rhJ+nSp6DcVI/xT01inXYwaPetGepKcXU/JhxipYiupq
	 QuEmemWGJswuwu63KLsnxVCTahJSZYkVuobTNBweN068g/SvW3dA1/HARS71LdGSkfyZk
	 sKK/jKQacrCG1fxwINUvnGYdzQ8ek1bh9IKrdB2Z1nmC5WiqIi2+inw1jHQ3SPzdILCT0
	 v1RYNYwGTnhfjzVEiWrI2nFgurfHmWdHeG0A0acmtETuMNWg83ztLmIMs4NlXWKbpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TOQDZGvW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3F6606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TOQDZGvW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=DZoQ1+3W4VSy5Iwk3NzHFMIJvU8BQH/1ecEpsh07gnA=;
	b=TOQDZGvWuy7EvfOU9+Msl1Y/30g7LTIcV7tAqB8f7hmltKDYIdeYrZQ7VRpzInAtOwBxUF
	CGS1x40b6lcMrtd16gV3Pq92SRh/E0HEAWugqwWVZs752MA+XDIFezaAMt3cVa6maG/MXd
	aL3LtK1PpRDcnl+7inPsYMeoJGwbRtM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-492-mQ07QpgGMyqoLQ-I1gio-w-1; Fri,
 11 Dec 2026 14:43:15 +0000
X-MC-Unique: mQ07QpgGMyqoLQ-I1gio-w-1
X-Mimecast-MFC-AGG-ID: mQ07QpgGMyqoLQ-I1gio-w_1797000189
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2D05D1800367;
	Fri, 11 Dec 2026 14:43:08 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B083130000E7;
	Fri, 11 Dec 2026 14:43:00 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next v2 0/4] bpf, x86: Flush branch predictors before cBPF prog runs on nohz_full CPUs
Date: Fri, 11 Dec 2026 15:42:52 +0100
Message-ID: <cover.1796999810.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Hi,

we have recently started observing latency spikes on systems with
isolated CPUs when classic BPF programs were loaded in the background
(e.g. by NetworkManager or seccomp). The latencies are caused by the BPF
JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf: Support
for hardening against JIT spraying") and its follow-ups.  The reason is
that the IBPB flush is currently broadcast to every online CPU,
including the isolated ones that never run BPF programs.

While recent changes [1] have significantly decreased the frequency of
the IBPB flushes, they haven't eliminated them completely, which still
poses a serious problem for latency-sensitive workloads.

This patch series changes the logic for IBPB flushing on nohz_full CPUs.
Instead of flushing all nohz_full CPUs on every cBPF JIT allocation, we
flush only the current CPU before each execution of an unprivileged cBPF
program. This keeps the mitigation in place since unprivileged cBPF
programs reusing stale branch predictors are the real attack space. For
nohz_full workloads that run no unprivileged cBPF programs during their
critical section, this drops the flushes to 0.

Housekeeping CPUs keep being flushed on each cBPF allocation.

Patch #1 introduces a new flag to struct bpf_prog for tracking
unprivileged cBPF programs.
Patch #2 implements the nohz_full-specific flushing logic.
Patch #3 wires the local CPU flushing on x86.
Patch #4 removes nohz_full CPUs from unconditional broadcast flushes
done on cBPF JIT allocation.

[1] https://lore.kernel.org/bpf/cover.1796304466.git.xukuohai@huawei.com/

v1:
- https://lore.kernel.org/bpf/cover.1796391323.git.vmalik@redhat.com/
- Used a different approach of flushing only CPUs that previously ran
  any BPF program. This was deemed as inefficient because it penalized
  eBPF programs.

Viktor Malik (4):
  bpf: Track unprivileged classic BPF programs
  bpf: Flush branch predictors before classic progs on nohz_full CPUs
  x86/bugs: Implement local IBPB flush for BPF classic programs
  x86/bugs: Limit BPF broadcast IBPB flush to housekeeping CPUs

 arch/x86/include/asm/nospec-branch.h |  1 +
 arch/x86/kernel/cpu/bugs.c           | 14 +++++++++++++-
 include/linux/bpf.h                  |  3 ++-
 include/linux/filter.h               | 18 ++++++++++++++++++
 kernel/bpf/core.c                    | 14 ++++++++++++++
 net/core/filter.c                    |  3 +++
 6 files changed, 51 insertions(+), 2 deletions(-)

-- 
2.56.1

