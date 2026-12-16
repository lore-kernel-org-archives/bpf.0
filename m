Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451336;
	b=Qp/AyS6Nt6oRz+08g97VgfP7GU5EKIVGpYg+3CBNiQ7BSgc8JW+sVJ/Pl2acEXSS6uQ5
	 aePrzzOwuPWADBAXBv2PbR36n/4/4p2nsbU8k4gjupljXOi1Puesw+FjfzQr7kg8qUqoa
	 CG9F1VV481qo/XTbFsnSDdq+Jq5U4wlMtnsdtSuOowRCzp5szLTgg7KK1Jk9DH2Y2At+V
	 PeRWaCd2HePClWfS7RA9W4zaXkqgRM3ldbZf5KbniXvBprILNlgfrEp+ClCluQuWFjd6o
	 kaI6+ENgThWc9tG9hM4ukDH55AJz7zMYu0S/dPNJrgsRZ83J4kgsqgPgjHpr3Tbgh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
	b=mL437RwUFn9FG2PDPNuhlMHZ04zTdlmPMAA9jnL0zG3AewiZXgQV64o9wFqbr9JQxgAI
	 lBkzBVEL9VeiaZzG4h6ME7PyoJ5bB67x0edo83dLlOY2puev6fWLozoa6gF7ZlMB2lpcA
	 RLjULncJW18kkOwO9RT3J4S7cDu0jnafurUKqlPLgsdoA/NqA5HnnEpDiC+W6gD1oTvux
	 KXvETJAWrtIpP0eS+xN+B9tAC4uQMmXTjeUF68sZ+SlsZGNBIRZ7cHMXWq+gZVZpZgIzX
	 o0jqSoqPW+XhWBOVjtJABvR1Cma0tXwDqe+b8FtR30cJrchyQ+VVXBirZmGZqQs/i2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr0hoP3l;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE29A606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 20:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE29A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr0hoP3l
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so4565885eec.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451335; x=1798056135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=Lr0hoP3lzhCyKv5El7N6Vwcqb5NuxQxuIBul5Ewq5AzSgn0zGjYdsA2eSxxCFWacSL
         zMhWt3X7MnkaGhl6Mj6pfQ+zx/iYdCrKFfFkpZABgYv9+ccLmIUutZqP0MGUO8OQLnOs
         eYCu/vrqtAAk07liXLi1iBx+buZQcgyRBYsNoZuY8WukSfzdM3qMY+uF8bQ9zfIliiWL
         sa9ZkRqll2JYoDUfBeA9iJ1aPdzAaGqQOTkfKji4i1yPqlYkXN/v8HqGcemX06c+G4h+
         QojozNJwPh0X+YFwTmyoni/DtjB08QXHlzaU9J19/XUNy3aemPcU3nR5dDHK3Xw6yp8j
         AHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451335; x=1798056135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvaBE3Z4mN5Qyql/H3Vh6dKJtGe5cRX10Jcb0PsAJl8=;
        b=HClOgfCNM/0vk0PpyfOyYrv0jQWNejTr/6RDV1xwZ7GXrrGmRygJFWa6GQEl4GKzY4
         cSdHt8WqTXtWSG/Z8Tx26Hzhc+clQ7I7RellBrwp1i9n8uSkNTMV7VwqMVdQ4eP1s5ph
         sLXYT4J8DFPYZLE+e8mXT/9101hbhma5IqSFW7e+ceus0HSPmdkNVeYfJwWmkYgja7S6
         3+g1yv9VTsVupUMH7Vt5X+eVahrKQhf77TUX5zq7qFLCg1xYq1ouaAQC8GfgW0t64v85
         WMaA1kd5FxPB2W80/YLxTjKkpnFaMrd3WpsISOJmVVD8OzZdTRU86jHRZ/Da6GMoT5EL
         h9OA==
X-Forwarded-Encrypted: i=1; AL+hErE/J7lUvnu5fmFPOfhJqLQgLaj7QzcG9VRxDfRebYiSffzDcNA35XYXHnv5izxb9hojY5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4P+f//e8z1+LBAVpjgtCaC79k7sBZt53ttb/MwFrsHZryAt0o
	hUaqOrRDw/6HIsBrsQsK4x+e88YUn2yFP9saTi+NK98MA8e1pbcocmjH
X-Gm-Gg: AZFdTZcTGiM3575XUEYWh6EQIvmB3ck9/Eh4WVDq20wYEzUHWaJVMSnVrlqLqAL/8B7
	ZAI6nZvJ/+DwoOJOcgrQ9ie+80uWKtYkuoCj9/Rhx6NOzki/vmxBSsMUwFlhGNUOoB6Wxy2c6V/
	Jb6Bx02jwCEw1TKp3TSWzMYDMmoMRNIg/z3uOzlu7b8pSCQXYtcIkAdq3bUX0zFSbdfwf9HYBTb
	AQcyLz4O+6QfBFbgFM5FhMzqeliW975bpT0+S/jsiBnGt5L9d7oIquvm69Aw5s5NPbxinJzoEG9
	cDHqcOCOPhXYydey3YkjJpFbuCSH4YzFA9uUnsdZZIA6ouR+ybwyzP+x0AlMG8JJIoxo0IxCflp
	QcJTGRmHkw8DAncQhWIv3rVADpwEWc/dtnw3B94xaxnzPq4cYgyaKzy1b4oyKoT0wAZpTlcjFbv
	urGiYrSlz/NW7HVXnXu3hvfetyiMXYwDrtSxoNJA8paNJmdPxN6v5pdNKBeOHiURQwCS8l2O5Se
	Yv64goZk/q0yAjRXTWPTyGJh9rKpF8U015XUKjZUoCxH3qSBGkqvmU6i0ryA2y9518La6gTjSZ1
	2PMFlMjNMO6V/NP2zrCjA7ZoAalr7XDqSUxDbdvf1/0pAFcQwNXvepVpjsbSRlpKyukWjAltOiv
	9cfmSbI9K2k9jzUpRCrZolFfpKGJ6+3RbsgGv0Ud+7pRu802l7ZfrqZLDm1vrEtV0BEFKSfucq9
	wN7GTcjUuH
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr3920222c88.24.1797451334627;
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:14 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()
Date: Wed, 16 Dec 2026 12:01:44 -0800
Message-ID: <20261216200145.99303-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

fcg_select_cpu() inserts the waking task into SCX_DSQ_LOCAL whenever
scx_bpf_select_cpu_dfl() sets @is_idle. On an SCX_WAKE_SYNC wakeup,
scx_select_cpu_dfl() can return the waker's CPU while the waker is still
running there, as long as that CPU's local DSQ is empty and some other
CPU is idle, and scx_bpf_select_cpu_dfl() sets @is_idle for it as for
any CPU it returns.

Two tasks that wake each other through a pipe can then keep one CPU
busy through its local DSQ, and dispatch_one() doesn't call
ops.dispatch() while the local DSQ has a task. Tasks waiting in
FALLBACK_DSQ or in a cgroup's DSQ that this CPU would otherwise pick up
wait meanwhile, and a task that may only run on this CPU has nowhere
else to go.

Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
A CPU it then returns with @is_idle set was idle and has been claimed
for the task, so the local insert can't land behind a running waker.
What is given up is placing the wakee on the busy waker's CPU.

Found by model checking the BPF program against a model of sched_ext's
dispatch rules, then reproduced and tested on Linux 7.3.

Fixes: a4103eacc2ab ("sched_ext: Add a cgroup scheduler which uses flattened hierarchy")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4922..e08b73fb02 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -315,7 +315,15 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	bool is_idle = false;
 	s32 cpu;
 
-	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
+	/*
+	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
+	 * the waker's CPU, with @is_idle set, while the waker still runs there.
+	 * Two tasks waking each other would then keep that CPU's local DSQ
+	 * occupied and the CPU would not call ops.dispatch(), so tasks waiting
+	 * in FALLBACK_DSQ or in a cgroup's DSQ could wait indefinitely.
+	 */
+	cpu = scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
+				     &is_idle);
 
 	taskc = bpf_task_storage_get(&task_ctx, p, 0, 0);
 	if (!taskc) {
-- 
2.43.0

