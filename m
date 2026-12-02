Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245471;
	b=TBxBn567FylajQCeBOeMa5DwejKbmJP3jibotJzfwiQJrEyvm/ezzdhU0dTgp9cBwvEX
	 ZOdNaD0aRN1Cyq1AduLUQzKChKWisAOj3HfHY9L/pGhfp+swQWssMSbB4BoiF8JAQ75rM
	 V/ZMJmOa6kiXHmes6Ul/PBhl9ViNq/sbNKVBNQNFdl5TMGtdML1IsqH28vaXjxyEH5SUV
	 IHa4mQfK9zyX5rxFfqh0sLDXwe2+l/mGA9DSC/xmrnn0p1UNKxVS94cvY0M5PGqYlUz+5
	 rRu6eucFYXhp8bQufoiRmGNnDNqa9TSkzZLRDcomdSTSkTLrML/TkDhzrr7AoX6hhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
	b=cHhKXtCyDhokOqTZZfzGEGyMPPnoYSckaydbxAVpJ3Atl+MAoTD+wIVdupXwh7hpdt/u
	 CAu7nQubHYUCIng5lJ3s/5a16DycftX3hMjk/QHpulPOJYmAzmfTWcrhFcfkfp2RWb668
	 KvWZSG9PJ1UzkGytrY2zCdfxqxXUoaHXeehh01/g5VRifTusj8b8+2BquNsyOmbw9zNeu
	 uq7C7zy4HMsCzXzrOPesyx0KB8DXQpn7hX+3NnUt/ahHzjZvHB5QP6iZbVGIS2LjGfTzw
	 FHOAmoEI/b5yte9Q2cuNzB4LNmut2MPGnehUEZgjW3ZPY+KQWMICNMx2fhizaxEEKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MBmSsxfF;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E908F606A6A5
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E908F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MBmSsxfF
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4a7de733fa9so14021091b6e.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=MBmSsxfFpwbm2aiO84xDMNlwi49lsrX0M34Mjll1TFECpB4FmSWOfWUpcZMAAsHjBS
         QEcKLmPbKkEx5VhyRhumSOEMknl32647iFEfZ0wXBD3D+Ll0oO8Rr36+rAUw8BuRuZXb
         8k6N8wJFDPL6zXDSTh9ciFIGX2JGEwTJ0Oj4lH0so+H3j2Zl85EiWBbiDbCsyNG1lm2/
         E250OLqOSyQgsB+fshiRFnbcrbajzOQATFC3GGjd0CKmH8avwE2wQMcorGWDrib9lF2r
         uFFXhYwuXYR12qnVJSqhzVHRcRKFCPYKM8iy/qPmKzkSTEFZgM6kVwBQYL+lZO1mckvA
         lrww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHnL7s+IVP0ZADgBvFglEHSMzNuXb1BSyuk2ajrQt7k=;
        b=tcoWsAhGbBCSek9l+MWnev4n/+mshBwma7FaQokF4KX6s3hUCs6vILDaPGytGRmmE5
         MsYnHEC5lK8RdZvbe1lwAknPfrmPOXcXXjDInVPpihHwdCd6Aj1iiqc+uiWgIBZuccNU
         z30/zgf6LmfmCSMQAuPiS7wq+1npI/q4Qb8hEVjgujcuWIyROw7+Tq5CAisPJ+Or5mTr
         w12R9Vo/Bg1Etsgbv6fbVQwyXl0v6+yi3oHEJp1pJ6I3mPGfleH3AAvgC7wzwnFvqwZM
         9Ne7utTj0lwQEG17sdZ3OVxAdAqbRPKWj/9G6K8EPLeZ+Mzc2P3xu9tlHGhmMulsHhSp
         8fwg==
X-Forwarded-Encrypted: i=1; AL+hErF+B893vrPfmHu26aZTz+AAio0FZ6+XwalmL1BLTeU8fd/0hyKRBLlO2t7z0BmukhyuoN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CPDu0buf5ThsFp2GxQNYFXhBdw0oZl2xwa5Fp7jCshzpy95bp
	UdYp4atE4F/mwMNjw4O1xGBvyqfU3T03UITDrtyxE5LfYoplQhBbRca4ruRGPRl3nm4RBUTzqYZ
	O4gaAgRSK1Q==
X-Received: from jahl18-n2.prod.google.com ([2002:a05:6638:8c12:20b0:619:b583:7fd])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50a1:b0:55b:f8cc:aef1
 with SMTP id 5614622812f47-57a0a930345mr41085290b6e.15.1796245469513; Wed, 02
 Dec 2026 13:04:29 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:56 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-7-bgardon@google.com>
Subject: [PATCH bpf-next v4 06/17] sched/psi: add a tracepoint to psi_avgs_work()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, 
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
monitor memory pressure.

Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Switched from TRACE_EVENT() to bare DECLARE_TRACE() (psi_avgs_work_tp)
  so no pointer-only tracefs event ABI is exported.
- Added include/trace/events/psi.h to the PSI entry in MAINTAINERS.

v3: https://lore.kernel.org/all/20260127024421.494929-14-roman.gushchin@linux.dev/

 MAINTAINERS                |  1 +
 include/trace/events/psi.h | 19 +++++++++++++++++++
 kernel/sched/psi.c         |  6 ++++++
 3 files changed, 26 insertions(+)
 create mode 100644 include/trace/events/psi.h

diff --git a/MAINTAINERS b/MAINTAINERS
index d4ef52c5594b..8bb61211b7f0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22397,6 +22397,7 @@ M:	Suren Baghdasaryan <surenb@google.com>
 R:	Peter Zijlstra <peterz@infradead.org>
 S:	Maintained
 F:	include/linux/psi*
+F:	include/trace/events/psi.h
 F:	kernel/sched/psi.c
 
 PROPELLER BUILD
diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
new file mode 100644
index 000000000000..838dc95c3401
--- /dev/null
+++ b/include/trace/events/psi.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM psi
+
+#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_PSI_H
+
+#include <linux/tracepoint.h>
+
+struct psi_group;
+
+DECLARE_TRACE(psi_avgs_work,
+	TP_PROTO(struct psi_group *group),
+	TP_ARGS(group));
+
+#endif /* _TRACE_PSI_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..d89c40902492 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -141,6 +141,10 @@
 #include <linux/psi.h>
 #include "sched.h"
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/psi.h>
+#undef CREATE_TRACE_POINTS
+
 static int psi_bug __read_mostly;
 
 DEFINE_STATIC_KEY_FALSE(psi_disabled);
@@ -607,6 +611,8 @@ static void psi_avgs_work(struct work_struct *work)
 				group->avg_next_update - now) + 1);
 	}
 
+	trace_psi_avgs_work_tp(group);
+
 	mutex_unlock(&group->avgs_lock);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

