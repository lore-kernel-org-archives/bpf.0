Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000228;
	b=nm0hjalmOJh6iJdYhjY9eJzVpfaygxvt3zU0IiMU9/KcYMd23BiHwGyLVeEK91ATAs2j
	 kHk84CAIYDxQhwev5AmwpFk1uAe8SGH7pdelwbTIRkYaJTeckgyEr8+xhYl4K/ENovP+r
	 DPCPrcUDwPghmYEQnC14SvvMLekaGjujVGUm+RiePJ3ZFDkSoNge04xCDF3HKhzaIURuN
	 y0+d5TCiZBSEOVWqsc+BvLtMqeqOpWyqz57cTSqz6ZgzSgYrW35xS1JVdYtw6QdSxEeOl
	 UKKzA3SLIgS2MGyXZtpBJr2Tw6GeSwP3dNBNaLvPOjV3PZaROX/fajfzz0Rb2/LywMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000228;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+UjKQYauARotJBN7hJYur2oX+sIzFSpgImDBgMhWu50=;
	b=W/FsqKD/CIphzpXvC3PQNBXd/aQM/ozjGg9XToAtNbXH9sPs6mX/aSCwy5syCBOF4wGN
	 EQcvng3tDaIh450G18F7DPwbAjl2HACcK4ws0XyhxYfLNybKiOJb8yl0FEsNk5HcUy3T2
	 HtJoL8SKuZrf/KBu/7a3uxwQ1vecPk2/CftGeIXUlEstr9JvqyfGI2Gxr0PUyr0rE5SYa
	 u9JVt9r2nxSR6/K7M3hsF+auYHAihzQLFKf5nJWnv1K+fb5ZIRoIMtUxzazZeApph/hq0
	 9fxApy53eDMeYTYD1YR3VBKqODtZUP4Hdo315XxdzaC7Zlxf/PA/r0Ej5JuRV56gs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JRUMwGkE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC6606A335
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCC6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JRUMwGkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+UjKQYauARotJBN7hJYur2oX+sIzFSpgImDBgMhWu50=;
	b=JRUMwGkEOI7kmBFZ/HGFzlzkEBVirmLf40pMnLEUcnXXotrnOIXPE/QFpG4gyJGJ9RKP1S
	WiqTxV7bBTFDg07eKk4TWzwm2dHaMzYPymCkY+Q+hjNayLfZlp22OFXH5dZjPncuTRP3N+
	AZ7pPHPjBeSLbJOk/3SzzqMkg94uX6Q=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-31-w-f7awEqOKW4Lw9IU2wikA-1; Fri,
 11 Dec 2026 14:43:40 +0000
X-MC-Unique: w-f7awEqOKW4Lw9IU2wikA-1
X-Mimecast-MFC-AGG-ID: w-f7awEqOKW4Lw9IU2wikA_1797000217
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 44CED19560B1;
	Fri, 11 Dec 2026 14:43:37 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0087E30000E7;
	Fri, 11 Dec 2026 14:43:30 +0000 (UTC)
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
Subject: [PATCH bpf-next v2 4/4] x86/bugs: Limit BPF broadcast IBPB flush to housekeeping CPUs
Date: Fri, 11 Dec 2026 15:42:56 +0100
Message-ID: <474fdf75ca65ef2f28a6b44814744c945a563867.1796999810.git.vmalik@redhat.com>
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

nohz_full CPUs now issue IBPB flushes before every unprivileged cBPF
program execution. Therefore, they do not need the broadcast flushes on
BPF JIT allocation, which may cause undesirable latencies on nohz_full
workloads.

Limit the broadcast flushes to housekeeping CPUs.

Fixes: a3af84b0fa00 ("x86/bugs: Enable IBPB flush on BPF JIT allocation")
Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 arch/x86/kernel/cpu/bugs.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 5355078da285..6008bdadffd3 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/nospec.h>
 #include <linux/prctl.h>
+#include <linux/sched/isolation.h>
 #include <linux/sched/smt.h>
 #include <linux/pgtable.h>
 #include <linux/bpf.h>
@@ -2256,9 +2257,14 @@ static void __bpf_arch_ibpb(void *unused)
 	write_ibpb();
 }
 
+static bool bpf_ibpb_needed(int cpu, void *unused)
+{
+	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE);
+}
+
 void bpf_arch_ibpb(void)
 {
-	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
+	on_each_cpu_cond(bpf_ibpb_needed, __bpf_arch_ibpb, NULL, 1);
 }
 
 void bpf_arch_ibpb_local(void)
-- 
2.56.1

