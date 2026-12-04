Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391872;
	b=itcpyT7thLnfPaIpfBmjBiIwjPN/R2PbYU4QAlW6BF6+xGdvoZ3A0EQyIEaiQ+8hBRt7
	 7aD8ge1MukK5l7eboQjezcCapv28M9rskw4WIG/XvwqDrl1EIKzLkk9QYJFohJqO975xx
	 9AEgff64idsgwxG2/OiVPS2jyrI0C9vmLuYQqn7N46cUgMlKmH0SAotLzlQC9MUDeSuBD
	 isQO1Fp3OFFSy1K8eaz2zA2rMUz97/QqcfIzO3/lvkv6jaznBH6vhgwC/4YXNnWsbmTVl
	 ZyQG6U9UpHds4NKsbKDGHfELooafEVWD20QmZo+e7MIHGBGFLzJ9bXs493NCd3AoJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391872;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=5LhrQymV59rm1hpUms32ygz+KwOxYb22YVhS12apCns=;
	b=o9ge06+oqtst0eQ+YsmuQb9oHMViOBb5WupFnUkqLtnKZPrMteEoz+rmP4sJp7H57Sje
	 ga7MYEr5g/J546FDCJTtLKteEd9fgUS8HuRlStd0QUV30p8u1ZKCKXrVGez2fW9OensEM
	 RCzZvPad5Ah/wrlMjA54dX+lZGA8RL6hc+YPbW8znyTjGTPdDbGSRG/ZsXnNHHC9auN7P
	 pIbbYX807gF3tfdKgTYkKlLkL7M/M0znkeHHA2YIT65u9t5WYqxRpGJUZvpHTUpQT02Vq
	 6n9oofeM4fiEEMFcutOYvBexiJGj+Pd5SuiRKw4KqR5QgvSvYStQrnRxvmlpjmwdYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BRdx8oAl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7D1606A6A1
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7D1606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BRdx8oAl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796391871;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5LhrQymV59rm1hpUms32ygz+KwOxYb22YVhS12apCns=;
	b=BRdx8oAluo21Zun/TpuMuRBTtEAi6l9F36uz0scjCEmNBF0RxAdTx1VCH/TVtNze+q63E5
	Yiu5MGVAHI1YQ4+uqfYI22luC5iI165bU2GgBgt/dY5Mz8YtJlwaLYLx+ZuSa7Eg+K1U83
	jb+FupNQq7S5YD84yMK0EDFRFX2RLC0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-182-YhxsytgJMIC08pFLQUYEfg-1; Fri,
 4 Dec 2026 13:44:28 +0000
X-MC-Unique: YhxsytgJMIC08pFLQUYEfg-1
X-Mimecast-MFC-AGG-ID: YhxsytgJMIC08pFLQUYEfg_1796391865
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8189D188FE9A;
	Fri,  4 Dec 2026 13:44:25 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8E4251955F27;
	Fri,  4 Dec 2026 13:44:19 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next 2/2] x86/bugs: Restrict BPF JIT IBPB flush to CPUs that ran BPF
Date: Fri,  4 Dec 2026 14:44:02 +0100
Message-ID: <7ac95882a7218a0494304189d4f500fa589a651d.1796391323.git.vmalik@redhat.com>
In-Reply-To: <cover.1796391323.git.vmalik@redhat.com>
References: <cover.1796391323.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

bpf_arch_ibpb() issues the BPF JIT-spraying predictor flush on every
online CPU via on_each_cpu(). On systems with isolated/nohz_full CPUs,
an (unprivileged) cBPF load/free therefore delivers IPIs and IBPBs to
CPUs that never run BPF, causing latency spikes on cores dedicated to
latency-sensitive workloads (the IPI steal plus a branch-predictor wipe
that slows the victim afterwards).

Use the per-CPU bpf_prog_ran flag introduced in the previous patch to
flush only the CPUs that have executed a BPF program since the last
flush. This is sound since a stale prediction for a reused JIT chunk can
only exist on a CPU that executed the code previously placed in that
chunk.

Fixes: a3af84b0fa00 ("x86/bugs: Enable IBPB flush on BPF JIT allocation")
Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 arch/x86/kernel/cpu/bugs.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 4ced10c6ba0d..08eac5cf2c32 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -2253,12 +2253,18 @@ static void __init spectre_v2_update_mitigation(void)
 #ifdef CONFIG_BPF_JIT
 static void __bpf_arch_ibpb(void *unused)
 {
+	WRITE_ONCE(*raw_cpu_ptr(&bpf_prog_ran), false);
 	write_ibpb();
 }
 
+static bool bpf_ibpb_needed(int cpu, void *unused)
+{
+	return READ_ONCE(per_cpu(bpf_prog_ran, cpu));
+}
+
 void bpf_arch_ibpb(void)
 {
-	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
+	on_each_cpu_cond(bpf_ibpb_needed, __bpf_arch_ibpb, NULL, 1);
 }
 
 static bool __init cpu_wants_ibpb_bpf(void)
-- 
2.56.1

