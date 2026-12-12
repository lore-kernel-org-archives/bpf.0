Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797055853;
	b=4D+bVm3qoDBsXn2w6Bq4VukUvBtdZjewlquUz4r1zd/hqR4+pv6SgG91qEU1fLE3sO2E
	 11IEVw2auW0sFrunaxKtTl9ntT2CXSXibtZGUaREz5gBhVKrhD/lGsX7FkN6cMBXLf8TH
	 PM909eMcnaXY4fU2/CRryZHteP9OWcgGG0dOq6Y6fdPehsbft6L9oxukw/7zB7Onyy5ru
	 Y3FRgWdaudduEZm9GmktOCeW7F2694ELtUQ+QU1fmtch16jDXBAoRLm8WWHvBGWg3Z9GM
	 JmHh2YwsQ2OuZ/QkP9MVZZtZFMNerWLv3ZZ/vn+u5Vmdg4+8lSZwZRmquzwMgQ6gHow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CVkAQz8jlffjhI2n3J6TCdweV40vM69OqN7r5Dsln70=;
	b=qkayN4lqapZ1S5tLh9nYOe4UwQEqu+5z3bax7kAGdSCV9Jw3BXGXIEBSZ6+2mgflLZfl
	 3YNaHL6KWVMX6MkubW1ckFwG73rMtsSE1R85YMh8uflayzVaXqsmZ/8yyruvs/rA9kBWa
	 ggt0hIfEub/t510k0fxypn+20cMX7UEGyddYQFxbHOfpMulS3XlSpg+6/MDgm/pEdU9Js
	 0dyF2Qh1qJ4PBZCV+NajsLaGNr2Nv/ZSGklicHVJoR/fMU25inZSe4rrziHNASfEL3o6p
	 anq6iSTR8U05Q+uvJmpbMZpff7t2fEv2xsjDolELlIhCy/ehyQc9UpxHMWbgE/oY6gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfJhNt9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B76606A327;
	Sat, 12 Dec 2026 06:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfJhNt9W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797055853;
	b=G3xwglJk3r60TB60pR63hyYiExMzYTf+VrGOXPrExBqEISqdl8cRD1/9J1oBPQlk+/M2
	 C1NvrGupu1tqD5oHer3roV1xqpZ13j7F8svazpGg4NQ1uh28Qo7LElK47fCv44vv8Yzr2
	 6iMuJfZcy4MH6wItw7YkS50FWBqKL0zpb8Bl5EfYOWumXVmxzZRLsvBNv7BZE8k9xL6IK
	 fEU5a5HX8mOvuMVeEsebzp/jdvTZ4o4BN133BxRjGFbFJLB5UNOBZhRUGnDsh7f2J6KYz
	 s29+FH7ueDr2/NzktYAXV6GZ06I2gSHNhxHEvCtJccNKDKIbGymyUIaB288MhZYQt0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797055853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CVkAQz8jlffjhI2n3J6TCdweV40vM69OqN7r5Dsln70=;
	b=oijC1IL7TIpACKZijez3PJ3gg+2QQayQyOZCoidk3a9qjwszYS4kqKB2E1+PSYP3FaAw
	 cbsJW4Dq0nRqVfF3NlkpO50FhiPcSD6xVsflKzMYuYg9qdMUOlTZzy03y6eGRskxfLbmi
	 fq3CHrf4GxuMxsYugrbUVAzLjbKtNSf7STe1o9p73TWqOwOTzzFR77NLgDTrCdRP59NRv
	 jKnhFQeKcneZzFqQ8xuypOmCsSARp0Dkw3zycvoq7OdSdWYNZZ2LoZ1aaNaAHrR6UDkvv
	 y6jN4FxPHFRGj5uD4/Gwjw/yDYruoZnfGRI5qJbPNAgNMnJJnQWIcC0thY/fePrJAtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 144FC1F01562;
	Sat, 12 Dec 2026 06:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055853;
	bh=CVkAQz8jlffjhI2n3J6TCdweV40vM69OqN7r5Dsln70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SfJhNt9WXlfUQjrHZPhJdtDNjIVcx+UUD/7UKK4NSUv/W9+IFlNaJ2u0W+oEGZPz3
	 Gwb9Ard//FTs8OPtKtHYHt8Pc+JWxPKHcOohyLAaSJ/puALseCQPOuvt9BQKULmacY
	 C7SkoXaf+B3GDIxJMj/4ovWM2yWVaijU5vULCydaKDruQrGxTvl0jC1fhNQ1rlZlZo
	 x+g1z7lwv3XvYcf26l7jU7FVl4hKQ4fIkFEoroisucggVIES9SfbOsmuV9/b7oY5Yv
	 4QkJu534VPpts/r9laofm6d4EAngzLgn5hW1+1Ofz/mO7F2SLiwZrntgDAXrkR21fF
	 gimRaSkfSeP9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9832C52CA0;
	Sat, 12 Dec 2026 06:10:52 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 05:56:17 +0000
Subject: [PATCH 6.18.y 1/2] bpf: Factor out __do_call_rcu_ttrace()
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
Message-Id: <20261212-bpfmac-618-v1-1-d9ed5ce01370@certik.com>
References: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
In-Reply-To: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797054977; l=2484;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=fanzV8W39CZzE6npRUp5TBlc1QsGKsGA+/VeP6gK6nY=;
 b=ck7PQxaoY27o/TOsK44FHZQH53AjEdgQPMW8GPV85TKC0ZYZR6Rx/cGgvmVzqHhRWQkaUGY+w
 3h7qIU6nXOEB7Juo1CZc0WXup9JIMDaLc3rcQDhK7oAc7qaYIR9YSt3
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Alexei Starovoitov <ast@kernel.org>

commit 47f4f695cec1eb82d961fdb466cd7c99d2865b7c upstream.

Move the part of do_call_rcu_ttrace() that runs after
call_rcu_ttrace_in_progress is set into __do_call_rcu_ttrace().
The next patch will call it from __free_rcu().
No functional change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260930095920.601738-2-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Applies to 6.18.y with context differences only.

Tested on v6.18.67 together with the next patch; see the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/bpf/memalloc.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/memalloc.c b/kernel/bpf/memalloc.c
index ed69c895cf865..2ae1cad68f8d2 100644
--- a/kernel/bpf/memalloc.c
+++ b/kernel/bpf/memalloc.c
@@ -309,19 +309,10 @@ static void enque_to_free(struct bpf_mem_cache *c, void *obj)
 	llist_add(llnode, &c->free_by_rcu_ttrace);
 }
 
-static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
+static void __do_call_rcu_ttrace(struct bpf_mem_cache *c)
 {
 	struct llist_node *llnode, *t;
 
-	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 1)) {
-		if (unlikely(READ_ONCE(c->draining))) {
-			scoped_guard(raw_spinlock_irqsave, &c->lock)
-				llnode = llist_del_all(&c->free_by_rcu_ttrace);
-			free_all(c, llnode, !!c->percpu_size);
-		}
-		return;
-	}
-
 	WARN_ON_ONCE(!llist_empty(&c->waiting_for_gp_ttrace));
 	llist_for_each_safe(llnode, t, llist_del_all(&c->free_by_rcu_ttrace))
 		llist_add(llnode, &c->waiting_for_gp_ttrace);
@@ -339,6 +330,22 @@ static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
 	call_rcu_tasks_trace(&c->rcu_ttrace, __free_rcu_tasks_trace);
 }
 
+static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
+{
+	struct llist_node *llnode;
+
+	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 1)) {
+		if (unlikely(READ_ONCE(c->draining))) {
+			scoped_guard(raw_spinlock_irqsave, &c->lock)
+				llnode = llist_del_all(&c->free_by_rcu_ttrace);
+			free_all(c, llnode, !!c->percpu_size);
+		}
+		return;
+	}
+
+	__do_call_rcu_ttrace(c);
+}
+
 static void free_bulk(struct bpf_mem_cache *c)
 {
 	struct bpf_mem_cache *tgt = c->tgt;

-- 
2.43.0


