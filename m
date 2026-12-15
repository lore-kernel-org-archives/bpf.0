Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.119.12.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353390;
	b=WxMn1uLHNtj67yNhPMZGBlMbNkAoRGkVK2M9wpwMb49Zc8rV1HSQVuXx8DDKYJpXiCAz
	 mXrKlpbvuXStJpwlKafmCXv8L+u1Mng4oYbqoSZyHZxnYhLT9OF41iNtYN0DOHCgXcb+F
	 Avt21LbSyi8206PJ2rGLynddMq2p9VscmJG5ra7mO7og7dFjnt8MkhTfhuDsEtpT1v51J
	 6D+eAKdZccGiaAU3J3pefjGgndGXMVUYOCgU6HUKOkoguYjz4ASRuXDs9fLEZ8nSmS1gX
	 jKzv261dR+rPwGaTpf9tS/yPxhFJpq1Vrp3MLBEJBpvZd10srOkKh4JVGMSJHrEjgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353390;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zQUbfVpE7ZO0CL4TX2L1WuYnsEBV87x6lcyJdWwdUSs=;
	b=jCcPbxhF8c9SrtyvBZqPJdY/Ip+XrPhlBADOAiP+fehFziw/mBUBwKqUbXqKoiJ2LXJe
	 20HQDAwVAumsIguwlEXmaN3pPvWBxk4VLCXRU4tsSB3qAwcsQr7WnOw8Oqfbg9pIIEMqZ
	 AT+9EjOJkCeKPkiSv9msE5bhrmB1d6JT+ZE2XjYxhntdXeifn9Kg5rjNmBfgOIvPIys7H
	 uhRVZ367eS/evD1V7xIsvarwP9paWgAYbFdaA6TxnplPREqhouAqZpeN74V3V0nRNOAhU
	 LeEYSZnJeSwzNCdIb5b9xYA+SNrCuUmd8HHFtM1qHCP10q6tA0MDg8bKp2rKF3E2IWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maze.io;
	spf=pass smtp.mailfrom=maze.io;
	dkim=pass header.d=maze.io header.i=@maze.io header.a=rsa-sha256 header.s=dkim header.b=svQGYeTE;
	arc=none smtp.remote-ip=93.119.12.212
Received: from ender.maze.io (ender.maze.io [93.119.12.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD8A606A326;
	Tue, 15 Dec 2026 16:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD8A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maze.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maze.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maze.io header.i=@maze.io header.a=rsa-sha256 header.s=dkim header.b=svQGYeTE
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 214842B8E2C;
	Tue, 15 Dec 2026 17:49:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maze.io; s=dkim;
	t=1797353380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language;
	bh=zQUbfVpE7ZO0CL4TX2L1WuYnsEBV87x6lcyJdWwdUSs=;
	b=svQGYeTE4Jx5+ppuUv0uw1jRIPNnElEeBCtxyDTmfFB1Adh5MBmwVBZrvKIWND7wbTyKdB
	lWMseCsRcupHuspL9LuNQFjc/f/JGRfIHp+Q0ttSo+1/pbw1KpXRh499bqzlknnxOIFsUr
	NyyDbqYO3ecgR/Uwda3DpvmEb5xKR4AJHh+pGmif8QI+3o0t1QU8E4loh7VtEos2m6QFXT
	fVnDo11xE2Sy/lWXPYsSV/WLLaW5JOyWg3TwfkxTdRgIviSKIB+yftAtMNWjol3CpwweB0
	ZjZhC7Q82MzQzFs1kl8iE2mSeqyPn0LeI1RIpIpAAn8YfLxGSUc0OFBBlIbXGg==
Message-ID: <c38806ca-f061-4315-955c-b42e101105e5@maze.io>
Date: Tue, 15 Dec 2026 17:49:39 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Silicon)
Content-Language: en-US
To: stable@vger.kernel.org
Cc: bpf@vger.kernel.org, Eduard Zingerman <eddyz87@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>
From: Wijnand Modderman-Lenstra <maze@maze.io>
Subject: 6.1.y: ld_abs subprog exit backtracking fix (CVE-2026-98085) missing
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

6.1.y has carried commit ee861486e377 ("bpf: Fix ld_{abs,ind} failure
path analysis in subprogs") since 6.1.183, as de1055e7f9e6. It does
not have the follow-up 387b1baefbb7 ("bpf: backtrack_insn(): Handle
ld_{abs,ind} subprog exit edge", CVE-2026-98085), which went to 6.6.160,
6.12.114, 6.18.57 and 7.2.7. I assume it was left out because it does
not apply: 6.1 has no backtrack.c, no bt_subprog_enter() and no
per-frame backtracking masks.

6.1 cannot hit the oops the selftest was written for, since it has no
frame index to underflow. It does still have the other half of the
problem: after the implicit exit that check_ld_abs() models, precision
backtracking walks back through callee instructions with the caller's
register mask. Below is the verifier_subprog_precision selftest
ld_abs_backtrack_both_paths (from v7.3), loaded with BTF and log_level 2
on 6.1.194, x86-64 in qemu:

   2: (bf) r1 = r10                      ; R1_w=fp0 R10=fp0
   3: (0f) r1 += r7
   last_idx 3 first_idx 0
   regs=80 stack=0 before 2: (bf) r1 = r10
   regs=80 stack=0 before 9: (20) r0 = *(u32 *)skb[0]
   regs=80 stack=0 before 8: (bf) r7 = r1
   regs=2 stack=0 before 7: (bf) r6 = r1
   regs=2 stack=0 before 1: (85) call pc+5

Insn 8 is the callee's r7 = r1. It is applied to the caller's r7, which
moves the mark to r1. Here, the walk then reaches the pseudo call, gets
-ENOTSUPP and falls back to mark_all_scalars_precise(), so this program
is harmless. But if the callee sets r7 to a constant instead, the mask
empties at that instruction and backtracking stops early. The caller's
r7 is then never marked precise, which is the unsound pruning the CVE
describes. 6.6.164 handles the same program correctly (mark_precise:
frame1: regs= ... before 8, then frame0: regs=r7 before 0).

Since precision tracking only runs for bpf_capable() loaders on 6.1,
this needs CAP_BPF.

For 6.1, the simplest fix may be to make backtrack_insn() return
-ENOTSUPP for BPF_LD | BPF_{ABS,IND} unconditionally, so that crossing
it always falls back to marking all scalars precise. The alternative is
to revert de1055e7f9e6 in 6.1.y. I haven't tested either.

5.10.y and 5.15.y also carry ee861486e377 (since 5.10.265 and 5.15.216)
without the follow-up, but both are now EOL.

Thanks,
~maze



