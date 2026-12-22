Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973775;
	b=XFvG8Kdl/DfhPRqGTX+LCnVDjEzE55Zk3OMyAF9+nwyq/06x1vAwvvz3xXRCiGxjV5qm
	 kR6Z1I8Y5d/toUDUrziFVQp+0wH6foNLr62TDxRWuJSjeHsd4gG7XCU+IaqEvRSOrusFb
	 7FUumb8s6UbYEgKd+u0ewSW68Y58ydLo4A5AJAwJef3rQxpbfN4dJ93NKEw90CeXbAiaO
	 CjgEzkoeSS4L+7YQVy53rZqxKcjSzAuA2tprymYUrkDR7tiMXFcg27dGMVFwPQi1tPMd/
	 yFh7qm4cs0DIe6JuZyXAOAGe0BM639HbCepX9fauxn0f2S0/g2ra0xwxSD4DJ9x7qVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973775;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z50/uq2ndXkh1G8vFslXVZiMe3V++Xh2ayMvqy+x+7g=;
	b=2xLGo+PiAW+hY8fGXjm+cKbdgt0AfeamT2fT1ImffONdSKRksymEn4qfu4i/UgjLFkar
	 0piBd6K7WEav/X7orBtwr1FL0acCu3g9fX3DKhymqopZuxYI74RGjl9HGClWp7FFZmYAZ
	 XDVQmZGKVmI9jHDncN3ppKFFmn4LokW8JQvOljYTP/3CWC9qIpwMAkToZPD54gg4BRcWi
	 ENM8SLIUcWbYf2GA4VpOxt9gmOwSSANF65+LtswnZKkuPswqLWrdohZENnDmFT3OChB8J
	 UXdOsQldFiej+/zWDXxwT00TIdTPMEqMh3LCEdLFVAaTvpNWTPb4cACe2ACm4RC0+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OY1Os75E;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF8E606A336
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OY1Os75E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797973773; x=1798232973;
	bh=z50/uq2ndXkh1G8vFslXVZiMe3V++Xh2ayMvqy+x+7g=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OY1Os75ElUZNMbpmkOpNz8GaNeGDlA4j841B7iV02uJkcPfsFznWFeH0T5sdOin1i
	 i6pVEEDJeAcFVNLGI2rvoHG58ExVOuTaul84zzQzkyrkohN6fcN6SH4bS/w+6OHLiJ
	 UEtuneWavClmBBIQ4vx00ob05kwCWSNeH1gKA3F/at42jS33f54YHTD6dr54MrHCrt
	 HrbZJixH5T+JXEnF6HlTivLV3CaiYFYmL9U1r0tUVxCMdBmzYWzZFZq/vlTBtiPXut
	 teoUvkz3a5JyhiBQpiyyViJ/o8TdVEihPER/LDiJfO8alSjsWcO+OmNotWkwYABpaf
	 Ak+tBoMV88WCw==
Date: Tue, 22 Dec 2026 21:09:29 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [PATCH bpf-next v2 0/2] Normalize probe instructions in xlated dumps
Message-ID: <20261222210905.43708-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 8b9aef1a3881d0acc3f65ce3702d1929868aabd0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This series converts signed probe loads and arena atomics to standard
BPF opcodes before returning translated instructions to userspace. Patch
1 fixes the dump and updates the existing cmpxchg test. Patch 2 adds
signed load tests.

---

v1 -> v2:

    - Combine the signed load and atomic fixes into one patch.
    - Remove probe atomic handling from the disassembler.
    - Update the existing cmpxchg test in the fix patch and drop the
      extra fetch-add test.
    - Add before and after bpftool output to the fix commit message.

v1: https://lore.kernel.org/bpf/DNOFRTY0DANQ.2U5CAKMQS3EGH@gmail.com/

Vinicius Sampaio (2):
  bpf: Normalize probe loads and atomics in xlated dumps
  selftests/bpf: Test xlated dumps of signed probe loads

 kernel/bpf/disasm.c                           | 29 +++++++-------
 kernel/bpf/syscall.c                          | 18 ++++++---
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_zext.c       |  2 +-
 4 files changed, 65 insertions(+), 23 deletions(-)

--=20
2.56.1


