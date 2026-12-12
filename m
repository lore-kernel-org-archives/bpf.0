Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797042069;
	b=34pNb2eUtVHgmbz2xiInQhAMmE2NInLqMkOWS4UB/tUFchDRjZCCtYZ8UDfEyMFNUhs2
	 9ipeF52cprQVdorzRvkDO49/c8B3dn6WwUe9WofAMh+6hSoEP0OEtn7W3rFgj8T1IxEav
	 u37KRXyrLLnDmtC2OifFw8eI3KYfIQcLpyONnag0tyWBTxXzhNTLFL8BBZeXyUvD6Af08
	 +q5N8W3IW8ljqx4A6uOFsWhbpPiUicFy4ZLl/nwd3YqLvhIFpea+0Fc+m0d7kUA7ImrgW
	 R8iwQ+kcr7eGknrtMcGTaQm2g0Q8rHy0E1Lq4oMfBZLfHMVCZrMt/0HxZPhM0hq/5xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042069;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nkWkLt19cIeG2HEHQWghfEiaGvkHAdwzf5bdRBooOCI=;
	b=sEPH1bRKTN6QAn8jEIhQSJtwrMv3QreH8oVsx/Oi+uiJ3pzjYDtiRxAbbkDocNNQdF0K
	 +Z7IZwh5tA4HpzV8yj8e2MUYf/JuRhhb+BpgPvSfUT82mZevs2fP8qqqWtPwWwd2z3EJ1
	 lrSyxGspAV6jMUZMuZA7h+ImCpJbBpzUuc5wqbtYr1DjYMvZuTzgT1wSjirZeWL+ESSxt
	 vwXXHwmv2mRSH2JTEX7tpeE1h6Pz7C8b7Lc3gUvDQvZlc1xWgMr1Vr4M2G+RxVqEC+PHR
	 YWcDt4B1bgY3YeWi6eewMPOPlMqMzTCivCRn8M87A5a2bq2mRLnpUEDbEBpX9/4FeJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXd2W9on;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9B7606A31A;
	Sat, 12 Dec 2026 02:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXd2W9on
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797042069;
	b=Gh7KDbA8z16OCtSKr6N/4zeekPjegGk32ZTbo2jbUkZUFTVdZAybB89uyrldrkYndmDi
	 ttIfCaptoUKca0GZhD4yqr3wKB2ntAfJp+wmGcOXc/REHCCG7cW1i4rh5BcL/ma8KzNkW
	 0ncR1GJd9RbFkfyfU+1Zh5E+XHOCrst/wLVMsyEsqDjs0dwdtjMmbCysgs/tUl9M8SzpD
	 b4+RDYrZD4W2qJ3mFEhj8ECvGSw5pd/CMKSWmV7vTrfeAvCh0+l90PE/CKqpiI0ap6Ba/
	 R+mmgSsltV8zELff3iBjATppIeTc50jarF9XTLVEFwERYmClbmFzwQRWNWkMa5wM0Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042069;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nkWkLt19cIeG2HEHQWghfEiaGvkHAdwzf5bdRBooOCI=;
	b=pvKtPzieV3ewHAO0VbNS87dSP/11TUaOLckqeccRnMQPQiUqvyTq2t6hzIVozURAXfry
	 56kvSkZ84JkDQ7OSuRJx5LhFHGgBuOw2jM4ITzuZQOTLRJEzy2tMrfl6CEapnsV9VnAT3
	 X6emL0zNOI1YyPAp9i37CICo6FhVHh7KTnGsVq1MKvfRqT0ye54ggrODa0L8FJxw9WM8j
	 O+IdjLYWslHkjdM2b9Kb0UJoTWE/mhSiTOmVAWRahbhnF7f/2VNJmFDOczky4AXIVseJu
	 pxhFkr1vDo0YsJ1vzQepCi6ouLEOQG5txSX2P5kmdP0V7EvEVhRYyfHbJwYC2y/fD1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B0641F00936;
	Sat, 12 Dec 2026 02:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042069;
	bh=nkWkLt19cIeG2HEHQWghfEiaGvkHAdwzf5bdRBooOCI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kXd2W9onk9EH5q4b1ajWB5mduUR8ao+XVseaMhy+psg8naZKtBDqOkIvdgmhmX0vr
	 BRZFiL9LfnqOVbz7VpTvx47iRSKf7ZbSwjpU+X28oqviGJ7vCVXMjEkVA2dZn6xu+l
	 z064B8BZk+TVpHoc6FGTDbT7hSIT0iXfdntj7nBq15tYwk1lGG63FfT9Qw/1x0VD0E
	 8UejcF17hiUjxsQlevHfL1vGqiLuEeuKH30253nxIlQIv43COditDPWFCxchia7pOw
	 Ope+lgmExMHteFEItTngh/TTm7oYZpqjzHYM8fNvXRpLC0wFc8znGRVCSzfUMgZm3I
	 Oe9N99vrk+Uqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DBE952BF8;
	Sat, 12 Dec 2026 02:21:08 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.18.y 0/2] Two BPF fixes for 6.18.y
Date: Sat, 12 Dec 2026 02:19:46 +0000
Message-Id: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAEKvHGsC/0WNzQ7CIBCEX6XZs1SXNIi+ivHAz9ZuY6ABNJqm7
 y7oweN8mflmhUyJKcO5WyHRkzPHUAPuOnCTCTcS7GsGeZAKJUphl3HmIhRq4QjNiYajpsFDHSy
 JRn59ZRdQPer+Ddcfzw87kyvN1JrWZBI2meCmhjIFX2K8i8b3/wfYtg/lO5XBoQAAAA==
X-Change-ID: 20261212-bpfjit-618-ce1a9e478e4d
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041986; l=1374;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=64ORYK0R5MKCTpeUAYm+ZZmlRhhcAzmSGRR+Oo8AyoY=;
 b=wUivq+yLGehVXt0yYlcLy1owqWlBF3JaMoPL18Mll0RZ/I5THhJM8L1kjXKVxzB1FIA0EN/7k
 zgZBuxYYAHODwZpNDLtrfAuXQvncDAlJ6TtEvYLjS6dVcleZ/AgKxQa
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

These fix CVE-2026-98816 and CVE-2026-98813. The first rejects a blinded
jump whose offset no longer fits in s16 instead of truncating it. The
second takes a reference on the map BTF for the hash map's allocator
destructor context, since that context can outlive the map.

Tested on v6.18.67: allmodconfig W=1 builds of kernel/bpf/core.o and
kernel/bpf/hashtab.o, base vs patched, no new warnings. Both kernels
boot under QEMU/KVM with KASAN. A 32,772-instruction program with a long
backward jump triggers a KASAN use-after-free in the x86 JIT on base;
the patched kernel rejects it (ENOTSUPP). Hash maps with graph and timer
BTF fields are created and freed without KASAN reports on the patched
kernel.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Alexei Starovoitov (1):
      bpf: Fix overflow of jump offset in constant blinding

Kumar Kartikeya Dwivedi (1):
      bpf: Hold map BTF for the memory allocator destructor record

 kernel/bpf/core.c    | 11 +++++++++--
 kernel/bpf/hashtab.c | 17 ++++++++++++++++-
 2 files changed, 25 insertions(+), 3 deletions(-)
---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261212-bpfjit-618-ce1a9e478e4d

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


