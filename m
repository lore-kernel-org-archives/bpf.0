Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000218;
	b=W3ySQvtWpCJVf74ZwVQBzxgl3mrN1fljU2BjwzDZSKTkMUvQdsehXE4BoQTRtDH17ncY
	 ZQIpijM3+i8E6UgBDoEGEgUAi6ZVB9OBihCA57B54JCgqZ1Jb1iTNqcRRnKZ/mc4WnEyq
	 0ln7KW1I+XWfNySrcHab0ayepK5V9c3AzNX1ZyuU+kPaCJ4AqiJm7Ea95AsXcpymYo9Du
	 K9MBL1JepQXlUZvF7kzJQP4V9ZM7BX/1lM3SbR0wLF1nzmqY3kWLtF69/G+aFvwMRm4FS
	 dL3x+nt2rFwU0XrFzP4gTh2cSQY9qllRd5wmD0Q7PfZqU3d3QO8B4pL8BybA7UZhdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000218;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=C9Eoj59YtQglZiLIzRQGbhvMnQo03dGQSykPpByhzx8=;
	b=WjeybqgPnBfE3w9zf/WcX8IQaJ/pwIxw95eRABa/2uDV4/H3XXoy3Lz+gcEnZdduH486
	 FwQHXzZ6RugxBH/smfPtUTWJnLbvavSvYByE1mqtVgZsakG07DQBzwtIojkDoCTJwEamu
	 5FFGhoVut16VAtwQr2lQq2/CD0MN8ZVEBPn1Iz3iIvMgfu50TS9zw6xNWioVlDoYA1RvF
	 M4xCuiPTzE8Op0Rl3wfmDxGLp7sx4oUB55qh43ozWpa+8irdApshQAX4ck+RtVRMR1zpG
	 8LHwO7VMO7IGc/Xv8wFhqx+w8XS6JqXfjdrv1+L9D+DQeQGPp+kCsaRBwfX55r2Sxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cn7f1Dru;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB7D606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cn7f1Dru
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000218;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9Eoj59YtQglZiLIzRQGbhvMnQo03dGQSykPpByhzx8=;
	b=Cn7f1DruQBhYTEO6y7PouuYwEfNLU6JFJnurdV3oJAO+jf7Q4IMZ437liVkotvAvAp9iq5
	iplBtHhsYKZAD+UCXSnQA6i7lYIOLRseY2g1q8Q7Sr3HZtP9iq6t6V8miiammpMGO+7/dG
	Yd5SVCTiFEyAi23RSWjR9JL0yN5+3p4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-36-jcqApY9XMCO50_X_NvmMww-1; Fri,
 11 Dec 2026 14:43:33 +0000
X-MC-Unique: jcqApY9XMCO50_X_NvmMww-1
X-Mimecast-MFC-AGG-ID: jcqApY9XMCO50_X_NvmMww_1797000211
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 954371800471;
	Fri, 11 Dec 2026 14:43:30 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1BC8330000E7;
	Fri, 11 Dec 2026 14:43:23 +0000 (UTC)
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
Subject: [PATCH bpf-next v2 3/4] x86/bugs: Implement local IBPB flush for BPF classic programs
Date: Fri, 11 Dec 2026 15:42:55 +0100
Message-ID: <3c1faf2bd1b1d66fbbbc1d67db2f612824a66efe.1796999810.git.vmalik@redhat.com>
In-Reply-To: <cover.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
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

The previous patch added the generic bpf_arch_pred_flush_local() hook,
which nohz_full CPUs use to flush their own indirect branch predictors
before running an unprivileged classic BPF program.

Implement it on x86 as bpf_arch_ibpb_local(), which issues IBPB on the
local CPU only, in contrast to bpf_arch_ibpb() which broadcasts the
flush to all CPUs via on_each_cpu().

Same as for bpf_arch_ibpb(), the hardening is only applied when BPF JIT
is enabled and the BPF dispatcher is not using the retpoline sequence.

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 arch/x86/include/asm/nospec-branch.h | 1 +
 arch/x86/kernel/cpu/bugs.c           | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/arch/x86/include/asm/nospec-branch.h b/arch/x86/include/asm/nospec-branch.h
index 1abeb9af000b..a1d52fc13e88 100644
--- a/arch/x86/include/asm/nospec-branch.h
+++ b/arch/x86/include/asm/nospec-branch.h
@@ -444,6 +444,7 @@ extern void write_ibpb(void);
 
 #ifdef CONFIG_BPF_JIT
 extern void bpf_arch_ibpb(void);
+extern void bpf_arch_ibpb_local(void);
 #endif
 
 #ifdef CONFIG_X86_64
diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 4ced10c6ba0d..5355078da285 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -2261,6 +2261,11 @@ void bpf_arch_ibpb(void)
 	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
 }
 
+void bpf_arch_ibpb_local(void)
+{
+	__bpf_arch_ibpb(NULL);
+}
+
 static bool __init cpu_wants_ibpb_bpf(void)
 {
 	/* A genuine retpoline already neutralizes ring0 indirect predictions */
@@ -2351,6 +2356,7 @@ static void __init spectre_v2_apply_mitigation(void)
 #ifdef CONFIG_BPF_JIT
 	if (cpu_wants_ibpb_bpf()) {
 		static_call_update(bpf_arch_pred_flush, bpf_arch_ibpb);
+		static_call_update(bpf_arch_pred_flush_local, bpf_arch_ibpb_local);
 		static_branch_enable(&bpf_pred_flush_enabled);
 		pr_info("Enabling IBPB for BPF\n");
 	}
-- 
2.56.1

