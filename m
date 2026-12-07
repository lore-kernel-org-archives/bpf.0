Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654219;
	b=hIbIRvQqy5wl6HjTYqTOQtUogQmhFIhcgGtod/QAEMVOwVGZL9eZ9lSoUB5AnLx0Vv9C
	 WWfaPygZLD/FdMLWeR7EKItUTW9KuUkhKDH8iiE35sJc009ow9Qrb3U/8n4XD3XZuuytl
	 TuZr9v+TfPVdBO8ijfgd3ZrhjELGCHXGNtwSkWL/unK07glFnqJEFtcgpLLA+bjOAXz8R
	 UwwSXF4fAHmqiPVR0f5uwqzqsmmGeFW6TK6TnTCeCnEpCpPkB18ucJNXbDTJI41W7LACI
	 btIojglg7rT/s/VMetCAJIZGTbu4ndrge7spq587L2q7Rt604v01XOiGhOELNvR+Jaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654219;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fcL4rdkt0Cbxhuo5iABgcszSHedBwl7F2jlNJcWvlIA=;
	b=WRB03wBZy29T8+yf/v5kwQo1OJvja4pcSJ2LHxDKBXvRwTZWRQxkX8CKeXsJnnUtlOhy
	 tXwvdA9FgWMro2ifvdjPV6OzF+Ykw6v3IeWHs37iZC4Y3buNISdVHxltQqtFk5E67Hf9U
	 Ktz2B2mpzdgT6y4kF8wXHWEJP9avtFE6h5XiFKHymHI18jtu7MdsbrMX4YhKmeoOZj/TW
	 D3zmtYrg0qVtXi+EA+Fn5U0405DqCjobWxYSEMp5qSvO1hwDk0ap3PuRLSyi0zk9ZPhpk
	 TlbL9COHMnmuEgVXNV94GeTYTqskPQMs4l7WWqy1ycojFWtvdCUzQWPfv14k9SC7wnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qtZBSxEo;
	arc=none smtp.remote-ip=95.215.58.70
Received: from mta1.migadu.com (out-70.mta1.migadu.com [95.215.58.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F6F606A339
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 14:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F6F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qtZBSxEo
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tU/sU0BSiXDoV/4utsrifERUntpSOJUzFmhcZO+ziKY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654214; v=1; x=1797259014;
 b=qtZBSxEo2l03n2OKtMynC6PdUvbpUQzZv7wRdtUkoS0MZP03eIJPVM8ohMW+etpve7is/bHV
 jhAd4gRc3zNLtdHsIYSo7tilQYyGV294JbfvjvtpEWuTWRRad13QbxNFa+H4Q0+e8U0KSOV/zNN
 JOfuivWWdljOp6vtJXGyWCfg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5df9f425b3a60e7;
	Mon, 07 Dec 2026 14:36:54 +0000
X-Mizu-Trace-ID: a5df9f425b3a60e7
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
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
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] bpf: Add log support for perf link_create
Date: Mon,  7 Dec 2026 22:36:30 +0800
Message-ID: <20261207143634.40150-1-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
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

I'm planning to add syscall common attrs support for BPF_LINK_CREATE cmd.

This is the third series for the plan, that adds syscall common attrs
support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.

Changes:
v1 -> v2:
* Update the selftest of perf_event link_create in patch 4.
* Drop the change in kernel/events/core.c in patch 1. (Alexei)
* v1: https://lore.kernel.org/bpf/20261202153739.57959-1-leon.hwang@linux.dev/

Leon Hwang (4):
  bpf: Log invalid flags and target fds for perf link_create
  bpf: Add log support for kprobe_multi link_create
  bpf: Add log support for uprobe_multi link_create
  selftests/bpf: Test perf event and multi-probe link creation logs

 include/linux/trace_events.h                  |  12 +-
 kernel/bpf/syscall.c                          |  22 ++-
 kernel/trace/bpf_trace.c                      | 143 +++++++++++++-----
 .../selftests/bpf/prog_tests/link_log.c       |  33 +++-
 4 files changed, 157 insertions(+), 53 deletions(-)

--
2.55.0
