Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797055853;
	b=p6RjR81+adhpOHDIgcHoEJuuvbspCRkBiGvCMcE5N9q4cvvipdQ8EWtSp+9+E4u1Nyub
	 Xa2LpazJAWnAaJVTnZRJ00zMlaxBIWiHtHF+RD/IT3FuF7trP5qqp4eObajH55dELFMxH
	 xUYEscQMQ2NbN6j+04+Yj7ps/DH9xjtpwxvMhskGElBAa3e2YumAv8BGkGcKRPvCJ5pHC
	 uN2LsalsdIDXWPS5KPuaUIQl0o1Q9XHgN/WbWjqSZ1ilNIU6HetMRR7sS2A9dj+jU/oLP
	 p7+0nou68L05okMCQPylgCVe5k6DmeK2HZOWg4Q16jqZVXmukXo1GIOEjbe2tRd6xaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055853;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kWPe68iJHsQz9FqBJ+1bL+kpg2p7rmsaD7fUyjYBO4Y=;
	b=R1Vvn4Qt3Xw5j6JO+qQvjC0USTguFIkY0M/mktwBwjFXHCt0z6r6HEQyHUq0cKEHlTu0
	 g1aRMz3UeNX0RFedJgK+A7GrUg5q5L5XXjTCLBNy8DzMGpOAQi4U3q16cs2ODNf3Iz+sl
	 67TKdK15owqbMOL6srntUPl7GVVqmOVeQp8wE2eLJtpDsqp7+GNcY45Kxy0VIasVJfXEv
	 Gq9M/SshAiXu1iI0V4nosPcSjHHBwdhKb1n6BmiAQaWwcW0FKdvqLcBsKm22fSVy/t/T/
	 mxtJQdRvWxClF0nuMloVywdIbooRmd1dLIE59I+hHKB8gbtwBvOMBnlQ8tnmbv0viOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/NhgizG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C97606A31D;
	Sat, 12 Dec 2026 06:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/NhgizG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797055853;
	b=BWUmVCh7RLgd1tE27NJ8GTNpH6GW7UadGMLf661z38jZ3fHgZmiDwwr2zA8GU7axS4zc
	 u7dcIotlcq+iOs0PNcRKqZBhgN4vxCz3HA0QXyAW5lgM1dWg37zV+fA9b4ygG6+ecHIky
	 p4FsOxeSUjmpglVmEAUzCjuagWcRilJU6ZTH2DVc5UYmyZM8vZ78LMlATP9RrklkUQ7pU
	 NU8FCdjY9J6fQV4qSeBtOY4Q75p84Tw9Q+KTi063IkMDXRsAHjnPlRtSMUfRXXdV3yf/G
	 Vfz3RFwLfle8GnD2Q/LhU0c79IzwKQEYwIOSrHoaYeg3EjdyhRvC1ECP1FBke/yxIHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797055853;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kWPe68iJHsQz9FqBJ+1bL+kpg2p7rmsaD7fUyjYBO4Y=;
	b=Wcvu2ZCmLJS6KHxlG308ke549g9vQYnzSIuym5Q3ZGQAIGmJASJsUaY+YSTcfUxJeX3z
	 uEYkOFjkKMRS8nKRRWzhXT4cd/XQObWsLGiARCvqMrSKKVwHcFcgeYj4M9HzYVKDuaP84
	 AT42fOfCst46APVNUoSuh9h44dBwQBJetHIf7E3Tbflj/xnoyGssGuv9VK5TBclaZb3WK
	 +R7vHJXh1eSd+mIfxtCiPf2AHzRh0dGsZk3iMWY4DBUkAW0UYoO1izYUGOIP/ep75862M
	 MtJ0/V6IH5wnXhXJbOB68fPhPDr/aBqpQB47dOw2Txq1oOA85a/ONIk5R54pE4vPyMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BFAF1F00936;
	Sat, 12 Dec 2026 06:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055853;
	bh=kWPe68iJHsQz9FqBJ+1bL+kpg2p7rmsaD7fUyjYBO4Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X/NhgizGyv9SN1Ex9rIZ4ym2E2AYGK2rE2kU7pVAGjdrb6tjCk3fQUNmcfq1YooGo
	 mPBSi86Ah1eCsKW27Ersdzp8HqE4RdL3ya8AgWUxYyVvynuKZ2J64eaJCAomtlS4lB
	 df+ABlBfsTrXteybgA7mHt6luF/e8R7CxJWu6HS+XnLzrYAjCItxpPkogehzf3ufo2
	 KYpebShx5cBLyrKVnt0JMjbpfKLlU/+uM6sjVPScPZzTHCwspQoY/8DlwMStmL2HhA
	 yiNlrJVi17L0ppo8JPkDv2QYeY/lVexgIMNUNujGauiPt8i7iduu6LTUqLLTILtCNl
	 EHHx9QFz4Yn4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BAA552CAC;
	Sat, 12 Dec 2026 06:10:52 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.18.y 0/2] BPF memory allocator fix for 6.18.y
Date: Sat, 12 Dec 2026 05:56:16 +0000
Message-Id: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAADiHGsC/0WNwQ6CMBBEf4Xs2aJdSVP8FeKhXRap0UK6aDSEf
 7fVg8d5mXmzgnAKLHCqVkj8DBKmmIPeVUCjixdWoc8Z8IBGo0bl5+HuSBltFRK22FpqjtRAHsy
 Jh/D6yjowtbb1G84/Lg9/ZVqKqTS9E1Y+uUhjQcKxX6bppgrf/x9g2z7w7uRNoQAAAA==
X-Change-ID: 20261212-bpfmac-618-2c29298c43c4
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054977; l=1131;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=3cS4+rKJTAh/TKPojZFb7mkb8adSRrVpGrfaFsX9aM8=;
 b=qHIYwGnTKkIqeEatjTauZu1Qe0IipL3h3z8ckv21BxM/uL7owmoIqjg9AKVkVV6EBBo3sWc/P
 Y8M19xY3ew3DCCxj5QCqmMQ9Q9WBXlCDfCb3mwGsE/zQI3tXyAkR3+Y
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

This backports the fix for CVE-2026-98789 with the upstream helper
split it builds on. Without it, __free_rcu() can return the Tasks Trace
callback state to idle while free_by_rcu_ttrace has been refilled, and
those objects are never freed if the cache does no further bulk work.

Tested on v6.18.67: allmodconfig W=1 builds of kernel/bpf/memalloc.o,
base vs patched, no new warnings. Under QEMU/KVM, the upstream
bpf_ma_ttrace callback-progress test leaves an object pending on the
base kernel and passes with both patches applied.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Alexei Starovoitov (2):
      bpf: Factor out __do_call_rcu_ttrace()
      bpf: Fix objects stuck in free_by_rcu_ttrace

 kernel/bpf/memalloc.c | 57 ++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 47 insertions(+), 10 deletions(-)
---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261212-bpfmac-618-2c29298c43c4

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


