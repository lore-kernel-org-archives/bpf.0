Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585479;
	b=0LuVyVPyPq9bnYeTj8Diaf8s1UCHyynoCU43a+B7iUhX5CLwNEOIV1LKsDXwVnbWMPUm
	 jDynIfQsGjGqtnk8FiC+bYekWYY8Ryah6nK9kDPV+aMXBcEGZ5BX5gVWCckqQpzQP5YYT
	 tQtta+kFTpvOLB2RdW5xRAcbLxpOY9f/wjjg2PJw4xUKkQKOTVNkIHDMwiX4QWaSjZ/9z
	 BV9LKE8VeTgKBvUsjHCqs6pjcLKrQDaURLjqfqhmyZ/i6X5xR+EGzG05WPLWc2BkCxgbB
	 rvBxpOdBUla3fs+tKq121nNSp17lykLwX0oE2Tm3vtT1L5iCMmSkpRQ/iDF3W2SiBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585479;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=dLrv0kSPVGy+xBVGk0ugB7WLVcSg6p//RFKHuyfxc8w=;
	b=ZzS/kEjXAZsaDmB7SvPAAyyzUTJXUjMw0PD2iiZpN+HqafZjKYegTguc+WToNtTsSHYC
	 qCay4bl1VvPzD9lslhc/7b5x0sLFG6cDxAUj75wlINW8kGaJRbXtPf3OSTt9lWTcelITY
	 geI+D3Yn28HUTg43LtYWjQDKjxn/tz95JZ+c/sFMigFosZvwHVPOnjOVsG0TfvmfJ/lRQ
	 xgkzc9Mk/uOQIB60fP/RdMlQhrEL4o/4tchmAvY1QUDqnQzdi2Kx7IHJRxRscFMaNzBY4
	 7sIHB93UQNV7zTbsz6L+aPnd6xvLCpuZb05JDhAfG9JhwN6rogV6lE+NnWWjDBsg1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DGrImubd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D49D606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D49D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DGrImubd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585477;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dLrv0kSPVGy+xBVGk0ugB7WLVcSg6p//RFKHuyfxc8w=;
	b=DGrImubda2nwEReLkR9xYCFeeWF6+CeyYMd0ZdIIjt0HjXWi6bA6wgbelT/V22yxw3ZE1i
	RkiTStsDQl7hIS+N7ZxTf4hFai13O4onH2dWdxb9sl2zWNy1UD47p0sLQtqVTMrzE/BQrt
	+hzGXZto8MPFO/cXhWPVnVolwmf9Tyc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-137-ZPk3LxOHPfG5o3Vm5Ml8hA-1; Fri,
 18 Dec 2026 09:17:53 +0000
X-MC-Unique: ZPk3LxOHPfG5o3Vm5Ml8hA-1
X-Mimecast-MFC-AGG-ID: ZPk3LxOHPfG5o3Vm5Ml8hA_1797585470
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D9B2D1800355;
	Fri, 18 Dec 2026 09:17:48 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BAE311800286;
	Fri, 18 Dec 2026 09:17:41 +0000 (UTC)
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
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next v3 3/3] bpf: Keep one cBPF pack allocated for systems with nohz_full CPUs
Date: Fri, 18 Dec 2026 10:17:10 +0100
Message-ID: <d08927e670e6bc5f8292a2a90cd2847e455da0cf.1797585110.git.vmalik@redhat.com>
In-Reply-To: <cover.1797585110.git.vmalik@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com>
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

When the JIT-spraying mitigation is on, we track which CPUs ran an
unprivileged cBPF program and flush branch predictors on such CPUs when
JIT-allocating a new cBPF program. If a fresh pack gets allocated, all
CPUs are marked as dirty and will be flushed, potentially delivering
IPIs to isolated (nohz_full) CPUs.

To avoid undesirable IPIs, always keep the first unprivileged cBPF pack
around on systems with nohz_full CPUs to avoid the all-CPU interrupts.
Note that this doesn't affect eBPF allocations because it is only
applied when the JIT-spraying mitigation is armed (which makes
unprivileged cBPF use separate packs).

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 kernel/bpf/core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index c9069337bb46..a089253f63fa 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -20,6 +20,7 @@
 #include <uapi/linux/btf.h>
 #include <linux/ctype.h>
 #include <linux/filter.h>
+#include <linux/sched/isolation.h>
 #include <linux/sched/signal.h>
 #include <linux/skbuff.h>
 #include <linux/static_call.h>
@@ -1245,6 +1246,8 @@ DEFINE_PER_CPU(bool, bpf_pred_dirty);
 
 static DEFINE_MUTEX(pack_mutex);
 static LIST_HEAD(pack_list);
+/* Never freed, since a new cBPF pack interrupts all CPUs; for systems with nohz_full= CPUs */
+static struct bpf_prog_pack *first_cbpf_pack;
 
 /*
  * Held by the readers of dirty_map. The map is cleaned before the flush,
@@ -1375,6 +1378,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	pos = 0;
 	if (unpriv_cbpf) {
 		pack->unpriv_cbpf = true;
+		if (housekeeping_enabled(HK_TYPE_KERNEL_NOISE) && !first_cbpf_pack)
+			first_cbpf_pack = pack;
 		/* Any CPU could have run eBPF or a module at these addresses */
 		for_each_possible_cpu(cpu)
 			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
@@ -1439,7 +1444,8 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
+	if (pack != first_cbpf_pack &&
+	    bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);
 		bpf_jit_free_exec(pack->ptr);
-- 
2.56.1

