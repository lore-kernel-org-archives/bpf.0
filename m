Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398509;
	b=lvMCK7lyJSc2p+QSvYmXI7Qw8RtgcOTCBAuJky7+KzOEJmvz2J3JRucr8k/RsSsuQn1f
	 WW2HU9x0FqmAxWmkOQSbhMTiJB33RhUSGpZVx7OFcuKfQeYhVeLvvO33zFH7R8JE/34kE
	 4OIfTY5Lbrq5xf+w9c2ByEeSjPVsmz5YaSiASC6Ee8rTUkNHbVUKbchAmT8iJ3cuDy4Q9
	 vtV8HgYuJjSCnPGr/21gtGPu+WdRl/956dPe9q0pyDr2ABHxNiU2wiwq0aQecFiHvmVPU
	 3P2FOYQf21rUm+zoZ5vL2qrYSrXY4Y8FojJFYu3hiUlES6bhiL3BOPOi3zXvO1lk9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5oc7hD3C0jpVY6QB6xz/jbMFTgxFxB13aywSlFSthMU=;
	b=RHWZ81JphNndChmZOWSz3RJWnacXdSEvU0kxYHF+Kk9eTaKzp2BNQ2ba/65SwNXREWgZ
	 ybqEmzYck3IJpNevPASHOdAHEnFV7RNbRZqJosPc9gZm4ssrWCThu/GZhfUCkaPH+NG4t
	 zqPi29Vl+A2AxcRClD7aNiizx1DZuSURTJfcHs4dNXdx/JvEXnNtKJpfxwr2XfmD3Hl5S
	 hv4UseMEY9vy6g1Ly6/cxV6NbQFS6evaQuy68Nio4N0pKIU2bliieUu0w0mSMRBNiI8To
	 GUhjP0uhGq3X46gpIpSgcaNEBj0hgROGP2TTeBwNNrzm/SkSytGpUjPVzcTecbcHESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFGUvRJ5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7E4606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFGUvRJ5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so689227f8f.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398507; x=1797003307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oc7hD3C0jpVY6QB6xz/jbMFTgxFxB13aywSlFSthMU=;
        b=QFGUvRJ5fRTJsixutnKPBv8e62y76vFtUfRAgSBixZ+zyjDK0s5t75ZWkg9SlpqPvh
         LNZkOygU5rWeVp+xA3U/q6zja3sMNf0Mxz7buO/UwRh7PPoXjUtKyKEQpy5nB3Pa+6W8
         pPzfMwv9GltsX9pbqEb5pR0FSo1eNzlS2vpouJSOHrz8PTvm9BDWErlKgV9viv89N6eq
         jxP5JyYU9/JtjbKN3Ebol3PNLy+md5dyLrhxlNp/s5IRNvD/N1Q/s/bsz/GNZ2DCZ7mg
         kM1ifpp6X5uJogVBk3z9p/t3FY70uxx39+FJ7x1qo7aaP79PJvwHwpeTCuF4vittfkiz
         xPdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398507; x=1797003307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oc7hD3C0jpVY6QB6xz/jbMFTgxFxB13aywSlFSthMU=;
        b=sTCC8yFDXy5GM4gprs2cZtcf0x+bMGsfQf/V7NOQdTxOk+30eJ6jyyMShXXLht3xdX
         PD44qnt04Muk/3oXCwatYDLuh2PEN4MpYvH+MY1nJ+gYgDL9LrDG8qDLaHTMJNRVYnzv
         wCqRwVK+DKX0njfykQjxkUueSZbC7EeQ4h0nzBRxhn5jVxNxtju81yksXzZ7eR+1Nx8X
         NBH/B6WOdmZhpwJ5K28u8ryIwF9OC2qrQvC8+VMsaIwVIWccpUhh2ZzZ+3LawppETpa4
         RY0AHyncQN8hH9darB/LEMi/OZdnLWOKF7Z5DS6Lk9XAn/Ro21fDs1Y5u5qVdbko2cGH
         uvmQ==
X-Forwarded-Encrypted: i=1; AL+hErHn4Pwo44YfUSt8ylvKcnvx2radhibRdRN9EfE7knL9+nGNccpugFyspXyRogFEVEcQjfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcr1sFynrMqSKkY+0oFxhDnCuea1zoUIdn2inr3j6pS7QtoBt+
	4RMPNIFBCfQ4nGTTZnNztfXPmzUAV9dfH1e6Ou7H9XStCXQihV7aFqRi
X-Gm-Gg: AZFdTZdSGxpOoZynrChwYt4R0wJTzMgFtlo8thb/TWOR4unODgl4n6c4UNw1Kt75aoV
	4M7A1Yg+/MhixU9QqFL4SFDZsg843j3w1OQknPTVmqy1iGyoRE5zEn/yoIcsfhmkk9/uO+RM6T5
	lCnpjuTZeDpTiIujkDKDBKyzEYsxTPusRmjEpkfyhmTNm/LljCcvmbyXV7Z451zGdlgq7F2Vnr8
	nRdB1/48hmsblGHJO0GCIsqKN013tkdQXwkVxRpWoql9mZBhzURClNPvVFQx7NlOXUchRT57S8H
	NF9rUG16RE3ZHrA4N65s/KMDz531wEc2QXITql6KzqVYVhuvMW3CR+yL+NthuUKAxNqDXFU2U/g
	m4CTDd1pAZ1wMnYVgYXFEhGbOc4ppSfgxbOowS9qJdPqUUyt/Gv3o9YHSi2jOqV/nzrjjhGBfFf
	nTKQQbmE9H0J5VvamABaAwZVDqGSl5f8M2bcScBM9vDv+9qs74z8gM/roU52dJJL/j6XVPlWnuh
	3UJaBnnzpnqXrAUgw6l7v1m7EuW5MPBQRcrlSsu8kEY+bmYN8Hpw53yITpdHTcEsqfbIDh0qshD
	ey7SBhVd0z2mg0mzq5uiRQt842JA69eLhkv6RMJYkMf7iWS4PpfY24H1pLGh7ruPtKxn6gLJA6v
	Gy0W/U2gdrFQzU0uW33i8wA==
X-Received: by 2002:a05:6000:603:b0:49a:fbfd:92c4 with SMTP id ffacd0b85a97d-4d1ea69e2ecmr4820380f8f.29.1796398506657;
        Fri, 04 Dec 2026 07:35:06 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm5874897f8f.39.2026.12.04.07.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:06 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Fri,  4 Dec 2026 16:34:49 +0100
Message-ID: <20261204153452.17096-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

System call tracepoints protect their probes with RCU Tasks Trace
only, but switching a static call to a single probe waits only for RCU
and tracepoint_srcu readers.  A preempted reader can then call the new
probe with the old probe's data, and crash in ftrace_syscall_enter() or
bpf_trace_run2().

Patch 1 fixes this by keeping the static call of faultable tracepoints
on __traceiter_*(), which loads each probe together with its data.

Patch 2 drops what faultable tracepoints no longer need: the static
call update and the grace period snapshots and waits.  Patch 1 alone
fixes the bug, so patch 2 can wait for the next merge window, or be
squashed into patch 1 if that is preferred.

Tested on v7.4-rc5 in x86-64 KVM guests, with the test-only hook below
the --- of patch 1, which also has the reproducer for 2 -> 1.  Both
race sequences oops in 3 of 3 runs without the series, and in none
with patch 1 alone or with both patches.  ftracetest: 164 passed,
0 failed in all three cases.

With perf_syscall_enter() as the only sys_enter probe, getppid() takes
153.6 ns with the series and 153.2 ns without it.  With patch 1 alone,
whose reader path is the same, another pair of builds measured 155.9
and 153.7 ns: a difference of 2.2 ns, against 0.4 ns for the series.

The bug was found with the help of an LLM, which was also used to write
both patches, their changelogs and the tests.

Andrea Parri (2):
  tracepoint: Always use the iterator for faultable tracepoints
  tracepoint: Drop static call switching for faultable tracepoints

 kernel/tracepoint.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

-- 
2.53.0

