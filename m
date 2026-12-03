Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328812;
	b=cVFFttmM+W5xURXecO7j5M/Yyc3ITy3r7D4apC3eICK6Cba/uTIOraeoCqkS54lVvskU
	 dWYwNMJ+p1gEyNGIEFISHd5edXIucPcH/lwJyVdi+UgGO8HSSaaQId9S2lNJfdLYN+mO5
	 oJfBO/bWrOXlEWWvO/Mh0EMdntxyvkkzXE7teUvOSuDCVMcVRCw+bDaLjLo0qb2nlBamT
	 S/OH5VUiKiNH5c4o5skl9f6CFJG2YKo1OXnS282Forj6iXyi11PCoKHy9VqMgkR/TefMH
	 f4IxOUG+B0AoZ0gUwmMd+LieevDJBIzv9+XNsJbcpfLMoKFP5hlgNz1w3OQaxWXd5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Toxc//Ev2hbK/wQMXHLe/i7Q63md2S0x7PFXe7yaq84=;
	b=KZ8GAAlQYH1GUkGU6yPttntZcuZv8gpzGpm+OPd3RYphWEqsQuVEdG4+gmbZ5AP+UKpV
	 3r+1wysv6MyXsS/FbWAy/JN80hNQMoc1MTid7iSE+Vpy8YLdR/Dwg0evvDR25b097d/Gf
	 sxOMW5JmFTfrE0Tlc3IQgn/pqjkDlefNR/lmDxJuwDNb2K/NczroXlYyYilmuyNfZpH3P
	 SnguR9QdQaUBT00BNQ19Mi8WGyO7dNLs+Hp/keF46zdnQj4P51AXMd0fc/zIg8OIAXitN
	 0OhPxZW0krq1y9TiaJx+84I00jpYDlCRCePTpMW8K9bIqbIjb2OVxWIUvZSkMFHhOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxTCi7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7917606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 20:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxTCi7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D814F1F000CE;
	Thu,  3 Dec 2026 20:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328811;
	bh=Toxc//Ev2hbK/wQMXHLe/i7Q63md2S0x7PFXe7yaq84=;
	h=From:To:Cc:Subject:Date;
	b=ddxTCi7ZPcAQtjFh5Zz5HvDoJ+//TtAjSRXqptx1meJeT+hRbCh7eFVpm55olgyf1
	 YX8QY0V3KJIQSqFOZHQjuPryZlLNZYCdOwD3WNZPhKwGCnn9usm+ZkfRRVl7GpRC6G
	 11y11Qy1g+Y804qs/2QJ9Xr9mtbtiQfs8yRo+d0j7hpI5rbMXftbIvBID6MUnqdaj2
	 rLmyT51llnWGoBYGivTXj/UsR9puG9Wzth45ab1y9AM3LrEgpsSTXnS5ehJCPQbus1
	 OxyxQXqUsx8irgavVpoVBWZlt87hap/80MEG7wbW1+J9ofDi3mU2EJKlZ2WJsLwcGJ
	 x5IOgsoQkazpg==
From: Chris Mason <mason@kernel.org>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	juntong.deng@outlook.com,
	rhkrqnwk98@gmail.com,
	mason@kernel.org
Subject: [PATCH bpf] bpf: Read the pid ns once in bpf_task_from_vpid()
Date: Thu,  3 Dec 2026 15:13:28 -0500
Message-ID: <20261203201328.28379-1-mason@kernel.org>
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

bpf_task_from_vpid() dereferences a NULL pid namespace if another CPU
reaps current during the call.

Commit 50dff0061552 ("bpf: Fix NULL pointer dereference in
bpf_task_from_vpid()") made the kfunc return early if current has no pid
namespace. But find_task_by_vpid() reads current's namespace again. A
program can run on a task that is between exit_notify() and its last
context switch, and release_task() does not wait for that switch:

    bpf_task_from_vpid()               wait_task_zombie()
    ====================               ==================
    task_active_pid_ns(current)
      is not NULL
                                       release_task()
                                         __exit_signal()
                                           __unhash_process()
                                             detach_pid()
                                               thread_pid = NULL
    find_task_by_vpid()
      task_active_pid_ns(current)
        is NULL
      find_task_by_pid_ns()
        find_pid_ns()
          idr_find(&ns->idr)

The fix used here is to read current's namespace once, and to use that
value for both the test and the lookup.

Fixes: 675c3596ff32 ("bpf: Add bpf_task_from_vpid() kfunc")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc5.

 kernel/bpf/helpers.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36d..0f4a709682406 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3076,13 +3076,16 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
  */
 __bpf_kfunc struct task_struct *bpf_task_from_vpid(s32 vpid)
 {
+	struct pid_namespace *ns;
 	struct task_struct *p;
 
 	guard(rcu)();
-	if (!task_active_pid_ns(current))
+	/* A zombie current can be reaped at any time, so read its ns once. */
+	ns = task_active_pid_ns(current);
+	if (!ns)
 		return NULL;
 
-	p = find_task_by_vpid(vpid);
+	p = find_task_by_pid_ns(vpid, ns);
 	if (p)
 		p = bpf_task_acquire(p);
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.55.0

