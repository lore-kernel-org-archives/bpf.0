Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926605;
	b=tzi6XabOczNo3a9hBmnA5pDHuhvRJzexk3myR7Thf796PpRD8C6+EG46xQYJODwf//6M
	 AkVZHoHYbcISS4rQxTmCBNwzGfUTeQJdTtHGewn3YL5Y2Ikt+YpvekJQRZj1osrr9+moI
	 8XuaKpvw6YJ6GQunfObVhtYlD6ATDjkbpq85HT3pM23Gw0/3Mbk/lrfH44AsnQmiU32Pm
	 CwCgReCuVJvtPvU1ruQ9XVE51kvNyF6XxIhLrY9ZRXtjfvQk60Ix5BwNo9C+7Vl87ID8d
	 PldZD/IORJ2N4ZfsTuEvlWs0StXKnWpcuZBL9bwVI57bUQ6Kxw5TAGV2x53a0RVVDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
	b=gq2O2PbiQWuKR1TMKYprLNTyhPCoW8uZko95hO9NMUKpfS+4jA+kxEYlVYgzrULmMJg8
	 +ztIB4u94gksTitIgCmSrKPfNSZKlZ9/7vejc3PZoXy+mtffIjBjWpwoqLZYvHSg7IoNF
	 TQfPurZx35gWlvu1rISrGXV3IVpja5kXmO8rwmwA7vr0RudALf/I7lDvJnrKS68TiJHu1
	 7Q1tCWeYiIK7y0lyyEL5hK8960l3vPSNHmNXu2sTQlBpYxYNLdOl661tS5jfORtyJYBlS
	 v1y+wyVsaqzEet2lP2+Est3xWsXM1LzScTNWWd1U3jWDmIjxgD2xMcVxaENkZUqkIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F910606A681
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F910606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so2075391b3a.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926604; x=1797531404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=vZdE9TMpInNg1r0zoq+rwEC90BO7pmeBfTWnPz2wc88paBEFD+DvZtJaz02P1Dame9
         rq18mvqJUcujPY4e3+2cCmg3oO/T1Z8Hz0qrQTFvXaadA/04U9y4bKowrsRJrRXnokGS
         FCT0YLjG4jQ6E0tzxYJAXFteBtcnXBuPdBegsek66zz5Jq4xCajpxY+ZHRHpmekTkiYU
         Y3o5i/FkZX+dQAsGoy1Gq7LDnQtyqQdZgcThE8JP3RTwX8JkVo5qj9LvSA6kBEOAkh2I
         QJ2CGUzDlz435h8/Q9N3PqeqIUfd0pfAqXf3WvagftHln+tnmGTrJK+lyOAD95IKryQB
         OOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926604; x=1797531404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=O2Hc8VI4wDAAHqrtdrJVYT4srCFG6oVMYT/JntdM+Lb3GIJ/gysor8PNe/jfuup5fM
         oYhvpCndMb0u8uG9tOxayBNZ+4m/xlLbEJbEtOvZMz0cU1KbI/bME8XeWrCKl5f0bPIr
         G6HMzC4Rv2hU8MVgDbNQTPc0EFE6F8jlUdSdOsk/J/8DuG6eGGXx8cp7iqvxJB1UOLV9
         C6Z2mpVNVovoJsJdhKFlf5MTeTnRthE/e2aFtKDLZcbuxTDD+1dtTkeeIhzjpquxWqCZ
         lkmWRi7WI+6r+dOnCul1nsE//xY0bS7kts7816W3pVsXDIg/HPRRMc1azbq/pUns+9fw
         +Acg==
X-Forwarded-Encrypted: i=1; AL+hErGxJ7UzTIPBnQBuo4JAUmpl1IJJR07ePJ+yruJDy0i+B1V59R0lscip+9yb6M8AqHj+Xvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmGavO+fEDOifOwZKnQDgR2ksff0OP7x9t/da3Uclb4mj0hL+
	KcwVexKu0FoV5s8wyyJE6W9sS6ib96fZJhzBsr6oiRg8q6/rk1EmiXKR
X-Gm-Gg: AZFdTZchzm6R4DMsiQyvx9kyAibL32U7FvKEmS42ou/R4jreR1Mrrh1nhNJRCwQGUJg
	mXsBwW9KHl/V7+iPaZHsEcvtM2sv+9iFHYnfv+0U8x1v+0vSU+czscFq/OBqT3ckEuAc5HSOzdi
	BUHaoDNq0MULn+sB1K882l+L+sKTekF604vd4cKe/yw23SPmgWjQYK9yCfZdFkBUBdts0FBFgbI
	XWWbRpHCj+pw8gxM3Mg1tJpOoeVfP3oeq3hauRtBDK4GtelmFzCT/CuHulLV4kryE+j/SOS/3hH
	ekLni0fYHjNQvSy48/BVwo2sD50FmeMERFrCJco/DOMi27jOObHwRjsNOS7GaPw2KJZ3xSdWEcd
	AXXMayMqYOcBUzv2b4RnJ5Z3dANLpUjV/Eu3T9Q1a8ipaQgTKYRNLQnwUF9+mK+XmwgmNqjZIZI
	d05PFW7R+v7mcCoaNpvh8Or7/k6nOqaXsTZ/4PARbOVRy/69GFO2f3BG4csiCNAtbrKJO8FUO4F
	P0bIONtEepm+rgckczeUB16fur7jyhBtwgDw3sVIbywCxXpufbhzd4eTVgP0iB1ysplS42/1kNZ
	BziNGnSMqaz36cc7dU/BEVCVKiCa/ezQ1JEL5ZopxIIxz/cYEImQkiyatsjJL5NZzjd/aeYlksm
	zL1vhL2qHiwCmc2OZ6JrBqoAbRGTf2V45yNWVxApM/AG/B+xfpNw+
X-Received: by 2002:a05:6a00:e8e:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8e7c6112dd5mr380811b3a.46.1796926603636;
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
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
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 1/3] samples/bpf: Attach lathist to the preemptirq tracepoints
Date: Fri, 11 Dec 2026 02:16:23 +0800
Message-Id: <20261210181625.434538-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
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

lathist uses kprobes on trace_preempt_off() and trace_preempt_on(). A
following change skips those calls when no tracepoint or tracer needs
them, so the kprobes would stop firing.

Use the preempt_disable and preempt_enable tracepoints instead. They fire
from the same functions, and attaching to them keeps those calls enabled.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 samples/bpf/lathist_kern.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/samples/bpf/lathist_kern.c b/samples/bpf/lathist_kern.c
index 4adfcbbe6ef4c..4c5f25e5a5bf3 100644
--- a/samples/bpf/lathist_kern.c
+++ b/samples/bpf/lathist_kern.c
@@ -25,8 +25,8 @@ struct {
 	__uint(max_entries, MAX_CPU);
 } my_map SEC(".maps");
 
-SEC("kprobe/trace_preempt_off")
-int bpf_prog1(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_disable")
+int bpf_prog1(void *ctx)
 {
 	int cpu = bpf_get_smp_processor_id();
 	u64 *ts = bpf_map_lookup_elem(&my_map, &cpu);
@@ -68,8 +68,8 @@ struct {
 	__uint(max_entries, MAX_CPU * MAX_ENTRIES);
 } my_lat SEC(".maps");
 
-SEC("kprobe/trace_preempt_on")
-int bpf_prog2(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_enable")
+int bpf_prog2(void *ctx)
 {
 	u64 *ts, cur_ts, delta;
 	int key, cpu;
-- 
2.34.1

