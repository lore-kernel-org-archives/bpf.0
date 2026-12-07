Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622658;
	b=iFZOeytpA5TsL288riGK91seMoB+9ruV269GAKS7B+88B9Go8CZ1jm7b+goEnhoPp9cM
	 9oH47gTXCCpL0xdpp0tg+CFym565xClaXrcOlf+rh9RvRJByrEX7TpenQo2g0uzYlQPRc
	 WMG6t/L9cGTeHqi+zUGZmw2a3JrURfkdPsSoRDn/3O2lh2mdsxKlFApQeuQ9ufyjq0oJB
	 8X53kEM0OfdAhS1agb2h7EtK5RekwUo9S2HOFRPUgfGxvx48GFeWoVh5/yJrEBgmr4Spi
	 78bPA2gShCeveuxD/iSwJsYGE00pugQ4M9LWmjNjxmrTFVdr+p/0O420ibwcxSgNYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=/lXpqAFYMH9Cm8P8kpMUFk4J+EGnY42qljUGGnVsUMY=;
	b=a7W2RHws+TECn+hEhlbDMjJSetRw6R/i8Qw5PRgR9PlyUkJimq7qrjiuEvXDv+h4tg1Q
	 /HT+0ew2KX6wahfb7BmZRCVWcRYk/bQMF1YewtzRSW6vmpjKEH7FpaTl8rQ0mU9uzTiNy
	 x1psNBXIF9GMFRcIj6zdGmEbtbP6/bqDT7HFMWGimpmpZd1QA3Riub1ux37RMdaQMaOoC
	 smtzc102/GG30BHQ48YDV1MyQ7ZEVssB8rhZZ0nPvNUd5b5jMFlmDk8VKHTCDkXt2vqhg
	 sA19SK0ZHo/VyZq7C9AjgadGHWmqoicuEaaYas50d0HUWKFwXqL9bMfpnZ5O82RmBAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sitrlKh1;
	arc=none smtp.remote-ip=95.215.58.148
Received: from mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B00D606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 05:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B00D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sitrlKh1
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WieVATFapXi6O4QZrwKLR30nCafLFxuimwETNQU4g3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796622655; v=1; x=1797227455;
 b=sitrlKh1N1hyUue5wHYL+6nQEzbaKfpZ/FrAAIBJ7h/2xRCE1x/9gGYfl705OLJjrNCAp72z
 92wqfZpzbj2WwCZ4XKXcjHNxxIKhArM4JR4uWsRY1a2MaIpvKAuSgjwCxIL2vSXHYTcnupThIMo
 ryIYXAFB0aF+napAM6hCMLZk=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ca28878d419c579;
	Mon, 07 Dec 2026 05:50:55 +0000
X-Mizu-Trace-ID: 3ca28878d419c579
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH bpf-next 0/2] Avoid tasks-trace grace periods when
 releasing kprobe perf events
Date: Mon, 07 Dec 2026 00:50:45 -0500
Message-Id: <20261207-wip-bpf-detach-kprobe-gp-bn-v1-0-8aaad463796d@linux.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADVJFmsC/x2MSwqEMBAFryK9ngYTP4G5yjALY57aCDEkooJ4d
 6PLKqg6KSEKEn2LkyI2SbL4DOpTUD91fgSLy0y61K3SpeFdAtswsMPa9RPPIS4WPGbp2VTWoHa
 tVo2lfAgRgxzv/UdP5HGs9L+uG3HqmVB3AAAA
To: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jann Horn <jannh@google.com>, bpf@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a kprobe perf event that has a BPF program attached waits for
two tasks-trace RCU grace periods: one in perf_event_detach_bpf_prog()
and one in perf_trace_event_unreg(). Kprobes run their perf callbacks
and BPF programs with preemption disabled and accept only non-sleepable
programs, so a normal RCU grace period covers them. The two waits cost
about 20 ms per kprobe, which adds up when a tool that attached kprobes
one by one through perf exits.

Patch 1 skips the wait in perf_event_detach_bpf_prog() and patch 2 the
one in perf_trace_event_unreg() for kprobe events. They go in this order
because patch 2 alone would replace a wait that patch 1 leaves short
with a full normal RCU grace period. Patch 2 touches tracing code and
needs an ack from the tracing side.

Exit time of bpftrace after SIGINT with N kprobes attached through perf
links on a 32 vCPU VM, kernels without and with the series alternating
over 3 rounds of 3 runs, median and range in parentheses:

  kprobes      before (ms)        after (ms)   change
        1    189 (183-203)     164 (157-165)     -13%
       20    883 (822-942)     598 (566-610)     -32%
       60  2344 (2264-2435)  1514 (1432-1540)    -35%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      bpf: Skip the tasks-trace grace period on kprobe detach
      tracing/perf: Wait for a normal RCU grace period on kprobe unregister

 kernel/trace/bpf_trace.c        | 6 ++++--
 kernel/trace/trace_event_perf.c | 8 ++++++--
 kernel/trace/trace_kprobe.c     | 5 ++---
 3 files changed, 12 insertions(+), 7 deletions(-)
---
base-commit: f7b94a6f83119a5f09b236234fc5be1ac9a63255
change-id: 20261207-wip-bpf-detach-kprobe-gp-bn-73b7e4d6215b

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

