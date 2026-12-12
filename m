Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034210;
	b=JT4PqZAxkc0DiVYDWaR5lv52B0kbEnwAPUaXMq0uk51Yc/+92g3njH8UH5c8GW/GA7PB
	 RLumCgjctxwp+gV9hcOmc3vteBLQMVO/3HgmlZfIHjQnkpvYv4/Kr+eoQ/iy8O84xpTSa
	 2zqlJptKTihypm00c0e0t/Trezo5i/GGXUkzsEXfN8K92sokrkWat6YhkyTmw6zewTgLM
	 RW2JsPaS7Fsvfzeyl7QSEZbaC8nWRlRDsLjjCMdw41g26D1LUjEBi1eoQ3rPK96DajyQw
	 yb2ytiQTFixVBSqf1uzLXKN9ekh6UKjAARvevOMrBgEZGy/F+VfZpNwppW16cy/7+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=aX0gyq98TI6oRuE0q553bx1gaJX+SZye7fYczwgjwho=;
	b=WQ3mtmXR/C56HixW8MivPv1juTqqiYo1r+YfHnOizCIBirl8VPUSnusn7GPGxl31gGZ0
	 vwGoSbTYcJencSqWDrJ+Udzm7nyNfBwL9acekrUq3DXwhHrcDFisw+z2xCWJb3JPN6de7
	 cIQgRuIQ1VmIuB0c8qfJltnL91z9Nb6VdV3D5uq1zSVeZD+85s9ASYdtrHU3fLI+CxrzZ
	 QqrQERpkyaWj0PrZHQJZtbZLVKfDCRKYHGNswTU7VTF5etw6lL7uABjZApEUotbe0STp+
	 pwUg4WwqnAmGuo754z8n3s4Zc5MZtQAPNbWDClDSPJXcOhIGLf8TXAOvi0jMdvKyt+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFquJHz8;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110EF606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFquJHz8
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4f5970e3c6dso315545fac.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034209; x=1797639009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aX0gyq98TI6oRuE0q553bx1gaJX+SZye7fYczwgjwho=;
        b=uFquJHz8av3vPqEt7JjfiOr4Kd5jwclNEkLbJBRXe6/YlI4BAPTJG4s6+LEH4RbIe2
         hSZ208HeGlhWFdy4b93o0ORbnqOeO/7Uodi/yhYgWu4J3zW4T1ZHwRM1biBZuej03LP1
         9OjN0YrDP/Sr+I4dQPyIIO+zJEI4Po4ReCYhU9Z+/ia897BZ8ZBbDHRq05AYeb3wXfGo
         tHiK+4Rx1i0EWZlAgsz25WFBeVf+vhrT0ly9LGqVKsjEw9OMWSqaLybWgvB+eB08YdZJ
         /N+umGDb/7u3sDI1o3FkIDO9txRj+0487LUv4JFI0i7g74UPPW8k3/ajfuIc/RQWyEru
         pIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034209; x=1797639009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aX0gyq98TI6oRuE0q553bx1gaJX+SZye7fYczwgjwho=;
        b=PWWtsT4jSfFyOwKEYnHV7pDbimh26pWXUvMlFwCLrbe3eF3xSN1BsKqMhMhJQ8TlSD
         6F/PXWbdKd3qMWxfkrgM3MCq0EXXhiOoPabghnayfT9tqObUk6FUN1Oi27JVdkxxGk5G
         lIGh1Dh8LWqkhd5BvrvpXrV+xlBkPIrO8MungYe9+1ywhxBl2DNcaI5iO7EkHv24lAgE
         ziA2xmugvSzXgQDPPEElv58yumpjgF51gGrmfIRGGBG8zAt8rces/8SaqJQVIIdVy10H
         rU74blLvjYe6RxSrQRiHGDXHw5ofNT2Wf4CJlSjv/iC3pfFoN++4Q6SPO0RERtPyp/cX
         hEyg==
X-Gm-Message-State: APuU4Z8A2ub6BZ2UwerM6Q9BZZdZOeiaV957p+vhZL2i0jjYd0gaY1k/
	5JZ75TJ7rUUoASkVbOtN9ESMAHHaV89C2RtCZZxf2ZK3j1iDTR7l4mWqOa3fXi8UboM=
X-Gm-Gg: AZFdTZeYhmqQ1EVyyf6hZjUPbXNqH0rPF+X81Alwe9MJoGjE1xnYVjrPfNxc42z8ErC
	KITvY9qEiqAiFuxS6/n2I8XkxT4qz92PXsKGC0QqlmvbaV63pnKL3mryGDu20bdSJVl59Ofg+16
	VcAuFDGiK+YsNGvcskOxgEs8tf7Y4m3/mVaIrEH0vEtNtimowYTUDGXkZ86c0WXbPWrAF22MAVl
	R+5AHA0lDHypd313xS2aHQHDdm6H6uqdZHWui4fHbzoWjZuO0X8HAo3rzgVMBMRvgFFkqt/zu10
	aWudE1lKjzkOE+uclJVdSCTfXsjEiAdPx6KubTrqpL2pwSQmK3qSUW2aufN2MfL44FmofhrR1gw
	BuQ47pS6QEvpYuBuT2QdV6tPpo3CdXg+WyQye+lozApPiVIMCKuUp+HDw5I5j5g5pt443Xqmjge
	mcXu4Za23RqxnQBErusfNAojsy1qUdDJjcmLWj0Pjz6iZjsXXwDxBhKvhO4f0v0br42Vz0DPAsd
	7aPm6Uq5MpLgS3lJMGcL5Mn6+tThn1Sm0dB9fPOtplz+aTQAoY5gVuAT28Fss793ut9Aze4D5tQ
	LjB3sPmits8NWGY4WUC8ZJAVJAGNNyvSSgUf/wh8S/fHNlnLHJDi6SDfWGNPKmvFP8b4irtpLrH
	wGH2iPO11lH3F/m/4QAwy87oBBpws7U0BFc+Z7kF5JMs5MgwvMVaXfFOGeg==
X-Received: by 2002:a05:6870:9721:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-4fac71bb50fmr4105446fac.62.1797034208938;
        Fri, 11 Dec 2026 16:10:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadf53dbcbsm3315757fac.16.2026.12.11.16.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:08 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 07/12] bpf: Fix kCFI failure on bpf_prog_report_cancelled() in the interpreter
Date: Sat, 12 Dec 2026 01:09:41 +0100
Message-ID: <731448e50e88676c9e860a27e216faa3922b28d4.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2941; h=from:subject:message-id; bh=98FC97pcatH386qoLi08+w2EAm0SHX4vL0H2auZOOn4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT/RxduoPJxPuCLuSve3M9YdSXt9S/Vs23/P2gusfsiOk L3l0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJ/rjIyrJeY3abR1FB4tffdxH63z+ /rn5SaGlec+3v+yzWGWdG3PzH8UzOq4kzabr5Y+sgP8UfzS+cvlM44sWuj+Py258kKUzb94QAA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The landing pad that ends a struct_ops program calls
bpf_prog_report_cancelled() when the struct_ops has a ->cancelled()
callback. Such a pad is plain BPF and does not need the JIT, so the
interpreter can run it. The interpreter calls every function through a
pointer that takes five u64 arguments, but bpf_prog_report_cancelled()
takes a single pointer, so with kCFI the call fails its type check.

A sched_ext scheduler with this op, loaded with
net.core.bpf_jit_enable=0, triggers it:

    s32 BPF_STRUCT_OPS_SLEEPABLE(init)
    {
            while (!stop)
                    ;
            return 0;
    }

The verifier adds a may_goto to the loop. When it expires after
BPF_MAX_LOOPS iterations, the pad runs:

    CFI failure at ___bpf_prog_run+0xe0a/0x23e0 (target:
    bpf_prog_report_cancelled+0x0/0x30; expected type: 0x9e4709a9)

x86-64 and arm64 select ARCH_WANT_BPF_JIT_ALWAYS_ON and normally have no
interpreter. riscv64 and s390x have the interpreter, CFI and sched_ext,
which is the only struct_ops with ->cancelled(). The failure above is
from an x86-64 kernel built without that select.

Define the function with BPF_CALL_1() and declare it with five u64
arguments, like bpf_user_rnd_u32(). The JITs call it by its address as
before.

bpf_prog_report_recursion() does not take five u64 either, but a program
that calls it requires the JIT.

Fixes: a45322f9fdc0 ("bpf: Tell struct_ops when a program was cancelled")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reported-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/filter.h | 2 +-
 kernel/bpf/core.c      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index fdcfef533762..4d56c5803440 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1595,7 +1595,7 @@ u64 arch_bpf_timed_may_goto(void);
 u64 bpf_may_goto_slowpath(u64 state);
 void bpf_may_goto_clear_cnt(const struct bpf_prog *prog);
 u64 bpf_prog_report_recursion(void);
-u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux);
+u64 bpf_prog_report_cancelled(u64 r1, u64 r2, u64 r3, u64 r4, u64 r5);
 void bpf_prog_cancelled_to_kernel(unsigned long ip);
 bool bpf_helper_changes_pkt_data(enum bpf_func_id func_id);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 5067aea52022..ccc78a41e92f 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4227,7 +4227,7 @@ u64 bpf_prog_report_recursion(void)
  * that has ->cancelled() gets the call, see pad_reports() in pads.c. It runs in the context of the
  * program, with the locks of the kernel code that called the program.
  */
-u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux)
+BPF_CALL_1(bpf_prog_report_cancelled, struct bpf_prog_aux *, aux)
 {
 	aux->st_ops->cancelled(aux->prog);
 	return 0;
-- 
2.53.1-Meta

