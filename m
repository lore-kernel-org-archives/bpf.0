Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926600;
	b=gkxp2W/I+GZDYdqLoiaL5m3oGdAVp9T5pkktujjx4KTcTwg2TAGghTAYqkZRtb3D6Oea
	 s6h95UMH9h48mEuL5edOUH16arsf+RbhX2BjBHpAKlFZmCNK7ziptXYiSa9bpVlgJUQlU
	 wd5lJweJNjtsnjfj9AJ7NZBUani3sWcnmjfp6wxNH+TojSwUh+4zBYHz5aDK3OddMw1V9
	 7OAKGDlV+bg5CLAlBfkcMvbsFKQJQojpkWYQba05kAT7y68oJNiiz/0+CowBhKniGumE1
	 /lKmOW4VoJuHU6WLtfQuaQodXEHJ7Hag1fsqWNBv4ZE1vICQDtzKnvOP0tDtYz2eWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
	b=K3DwTMKHUgfSth2evKj9rbvgUUj/+j8IWtHDUGK0z5xpCXppMy1OUiHm6FLbQ46382bJ
	 RrJU5ixcHs9RTMLnjimVm6Rd2/aZwqdXQLOJvzlD9m/TvGa6ERledE0zrIlUdynlOdYC5
	 N1knB0h+EsRWugVJMHGol3xBfGX3aAEVdN6CGy4chFCdooTd1uI68UxSBos5FhFEi6ymv
	 mtxfIgXDeO7KbJOS32POFQEjBcc6gawmtSQAnxOBWcNE8/6nOz7Y90l7j/0tQ/Kk99fQu
	 8BrE/3FkGMe4oTpNZyxyMTctFgj3mouy5h7IVHsTTiUxxRuBt4RKJz7BeGiv3+qddog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB5D606A681
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 18:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB5D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so730375b3a.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926596; x=1797531396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=NN6Z5roB9lYN6IKaLZSdlQ4MHgNK+nyJYWtt/pONNrobrPbVlmDa3uKZ0Jij5J163s
         njzjKkdmAR3LOgtujcz/koApIJ8dSi6japRaPt0E3zf5RCzYQFpBKW8m/YBeTKMysvsk
         26/W7cV/LJAYclzq984h80CuzZNg3eYQqJdUYy8GhRciTf5g8N2Xb6s6htgQQ8U2ad8s
         /fbN406gQl8QFevnPepYYChJxHwlhfAKZxGiNYk4L7D1hCJqCeLchf6kV2X4UIwGzwht
         7dQ5XkYdRevsbvEwFUo9zhpyGAHFrvFqciYq9K3b6FJJUqAjdjAx62TkxTDLYN9g1UFX
         E0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926596; x=1797531396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=ZVeOHedmRaoBNnPjcK3p9uU1BZtaJkodGMLPxtnk67usZPyngtPtY2iFirPedcbPiO
         WQBhfpFstVcemqV+V8wz+4bOzO3O3AfnihJmkrOXkIJ/41QS/dw/vzT9i/VwHsiuFuqT
         UNn/eCq1fetYU6xz69Nev0FcpUxsMeEp07DNFXNiDlz18CUE9dSjDY3gHpTeCnjs717S
         R8mSpxim8qpVPSjnuV7dGPFW/qZdN06XA4yLj5m/20FYHiNh6UCWlOUmvuv7kLR5J4oX
         n/5KZdx5YFmVNUShDpZWbkvEgFQrGoiH+5PN7gZdY60YhRCTZlzmMNG2y3iPyVFc/fV7
         NsAg==
X-Forwarded-Encrypted: i=1; AL+hErGtnTxd6RzwRU5a8yBdW4jM6Ut2MOIij+/3H68Vu2ad2rx/95gR3GgXaZPNVDvpmUOGfL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z96LrnCoXbducJdi+bZNeyylPHB0gUEc0B3xrWcOESz/WQ6/2+F
	EUdPULX8E3V0ZMiZcbf44zibADZKq1sZ+wggI8xgwodGqaU0cB0cNEbO
X-Gm-Gg: AZFdTZcy7nandQ8VORd7l+PJ2hshD6tWIvAvCi6GnGoGRIdHAdwhLAglEySONnOz6Xr
	Xz4OQmDJrauAetd97pnU+ZDdBbc3UE7bYmrrMKP9DH0o5qGr/5/Ihqfb6LvTkRdeRuTc0PdQeRz
	OpUo3YRgonFO9HxZYgn5bTM3Staj5vmRSigfyfBWokT02lWCYqrxrNGpzPr8KuYC3oIjSwmhRMI
	DJFWaU7VVW9gig/Cvr4N2eKm4VdwTbYSpDWYnCyQVcRWm3uAYrkHbUj56lwymyb3OxE1us527YO
	yC8Sl2LcVPl5xp7lWigmgIpZl/pmNlujed8yDoVKYxANPmgym/nkGRN8EGnUMIzjR6cdDgbjSaU
	b16aCsuIBxcXFU+MQlOsotz0+dz9XNLu9X2ClCh9eWoWYOi4k+DSOxc6KtS7Jfqw0x+xHIRsTTT
	k90YRcSze1SEG7ZXol/ZMtOK2Ds3vsp4fyH23RmLP5MYriIxFS+/J0BbbBO6a9R8PcFfNjg/Kk/
	hfV0+szSg7CEgeKz06OOWtxzmlR2xje7YVHNXHaWwdr1jxTyWAJ91tOyoFY/DyBuLV585ExMvsE
	3NB3sYoIxyr9F1GCo9+JuoMKmLm6l00AlQpO9z2CzIYV4ZBbxN7+oKf1wEaV4WWLoyCWqgsqsWy
	QCubshJ8H/Vbcl0bboO//lAtx0lQ24zsCAgUbmsB2K21mRGZWxqckamToxbAw4mA0LhVzYWMhbw
	==
X-Received: by 2002:a05:6a00:349a:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e66894c7camr2420567b3a.9.1796926596441;
        Thu, 10 Dec 2026 10:16:36 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:35 -0800 (PST)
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
Subject: [PATCH v2 0/3] tracing: Skip caller address lookups for untraced irq/preempt toggles
Date: Fri, 11 Dec 2026 02:16:22 +0800
Message-Id: <20261210181625.434538-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The irq and preempt toggle hooks compute CALLER_ADDR1 / get_lock_parent_ip()
before the tracepoint or the irqsoff/preemptoff tracer can check whether it
is enabled. Where ftrace_return_address(n) is return_address(n) (arm64, arm,
riscv, s390, ...) that is a stack walk on every toggle, even with
current_tracer = nop.

On arm64 with FRAME_POINTER=y, IRQSOFF_TRACER=y and PREEMPT_TRACER=y
(tracer = nop), perf showed arch_stack_walk at 9-11% of cycles under
network and storage load, almost all from trace_hardirqs_on/off.

Patch 1 moves samples/bpf/lathist from kprobes on trace_preempt_on/off()
to the preemptirq tracepoints, since patches 2-3 skip those calls when
nothing consumes them.

Changes in v2:
- Fix issues from the Sashiko review: keep closing an open irqsoff/
  preemptoff section after the tracer stops, check the tracer type and
  each tracepoint direction, keep the lockdep rcu_is_watching() check.
- New patch 1 for samples/bpf/lathist.
- Link to v1: https://lore.kernel.org/lkml/20261210154505.50598-1-s921975628@gmail.com/

Yiwei Lin (3):
  samples/bpf: Attach lathist to the preemptirq tracepoints
  tracing: Skip CALLER_ADDR1 for untraced irq toggles
  tracing: Skip get_lock_parent_ip() for untraced preempt toggles

 include/linux/ftrace.h          |  8 +++--
 kernel/sched/core.c             |  8 +++--
 kernel/softirq.c                | 11 +++++--
 kernel/trace/trace.h            |  8 +++++
 kernel/trace/trace_irqsoff.c    | 36 ++++++++++++++++++-----
 kernel/trace/trace_preemptirq.c | 52 ++++++++++++++++++++++++++++-----
 samples/bpf/lathist_kern.c      |  8 ++---
 7 files changed, 105 insertions(+), 26 deletions(-)

-- 
2.34.1

