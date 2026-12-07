Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680037;
	b=5sYl4c6byOW0/Xvgv/xuI72/IVG89K2HjPcImoXbKE1vKSMIA/gBPTr4Bf7MCfk9wYZb
	 itqfmI6OeqcDoG6o/aJPmtYXuuBvKpcKJ8kGeWgspDbKGHtoLHjyhdkwNTuTeFRtNLmsE
	 EaYWWNcw8dkecv82NSYiQu3OqPjXmzhj84r7ZontJcGBaobzhowIUXzBgQLg99l0lY4jH
	 yDpVTrPuG47DYieLWIPqz/lF9oA10kI+6Qdl4Eob4LlzPb+qD71sxz9iO7//B3xcrxij3
	 QJ3MIN6H047JccFg7kDBsrvUDigGG8jhQ6mM/3UUHd/Cgv7pd88I7OMe11AGd2d9Fpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680037;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VH+/WYCrB853QNYCoqYxBIleGITD8fJ9CJrVI4xRfcM=;
	b=Qch5CMS5k8q6RkZhAUIq6HzEqHe2gWLzrGtw5sKwMZHoexqCk4JMlYVbCtl9g+awdiJx
	 Q9oCAcOuc1v0ApTPY6wMqop2jVQSJsEQ8pgCMM7ClbPnBJvHV9n6cjOL6QzfdOE0kjTnw
	 nHm4Lbew0xbQ/PgB6Omrra13rhVayzrabkZgJI84egUZIhqeuGcvK6aypdwx/3tI0QCMN
	 8eqb5BjrKijx4ByqsHLeInDlO7GTma/RUs/oK74TfmtEcam50hdnppIAFe+N32X9D8ZbV
	 28n6Kuu8jUDUmoCzXDzh1QTVlFh4jY/HASHk70952GoxmVueV2QLInM8cTpDG6Znkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsnakV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B73606A33C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsnakV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B79D1F00A11;
	Mon,  7 Dec 2026 21:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680036;
	bh=VH+/WYCrB853QNYCoqYxBIleGITD8fJ9CJrVI4xRfcM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=SQsnakV4sFKNS9OOOhnGVLUxGk5YZlh3ZCf2KfYDIpReG0YFyniO1wve0msvBcYmZ
	 5VZzmFUInWqPsaPAJRaoRGXKmJCXxU4ruHe7ZocW/vzv7mF68ExEIZ7yxt9UkHHHtK
	 0ykLrxL6xSdIIE+HunUoZ8wnwIus3r6CaFbALsA5QcM4Kg2GVtvYbByKwShZ5dfZd+
	 KSQhf9XwiGKUhHm1YJc6QPgj68s3A50sLwzWZWzrbw2csMkuly6rTwf1mwDA90iE6O
	 TCtBfEcdOdEglB+Ggw0zuta9Q3fZzk6ksU0PPC9L1p5236gki+/ZfpJAPAksMhpmnE
	 aFdrOLGKVo2Qw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A4033780043;
	Mon,  7 Dec 2026 16:47:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:47:15 -0500
X-ME-Sender: <xms:YykXa7RQH6U1QpKlKbBVDUtXbMy4LcEHCR9IweKbY-p4zjENtJ3byA>
    <xme:YykXa3noVcqUwAoQGt_LZj0KFxqkSSNaCxghYr6tHuonJzWl4LJAbIDo0XhmiFF1Q
    IwdnuBa0ARSYrho78NTHBjG0Tm-GB1wUvF5MBqg3ilHayPfoA-2u0o>
X-ME-Proxy-Cause: dmFkZTEpnKPBEjegt+j4+JNPnoIfxqV0hcmq/JO/nQv2Tgt8WO26Ku4JWaY5+plYjow71X
    cVjyQVJtcB6WJZm2ecKbPrMh9YIISFdhJ4kyuMmgtvzNT5DL6gV8fHol6IXu2esdqlvYXZ
    z1Pw87jHr7xWT63yTKxDFlHJ1xyqQN+Yvorq/XNQFN5hzAoEn2QlCNMrWpnFbf/6GI4+fy
    NYp7CtPoGwOnIyhZdKSQArKejaJ/UncSJGVcyRVtxa5YCZP07+ACK8YDuGXeY1PgBw8mw7
    6Uhfyy4M3zvZmLah7Z8v+8ahAH80gYiqK70V5n56ibRWWiloPUQa193B9Mc6L3wxOFcSQU
    XKflvmbotYZkaFNGgiGGOCPS+6N1FUqs27DFWej0X7/9GMKWoJSHs1ZA4J+H5JGpj9DzG0
    LfXxh2HtrSyIKZKZaqCk7bd/CWW7CDc7NMVFoDSN3o6wBZEJnr3OtqvEIk7wgHJB2+Zxs4
    Mvq3Yzb+i3ipiENgmIr0zb9Bc2d1/MxhPkYtSrmlksr4AGtFvYaLGBpz5QBCrb3zfXF1Qw
    TXoYJeGrPPsWaZuD+puUEUIrFTQn3bmm+nk47wwZo8a8s7yYz2fu5DezKOPxpifIHATq84
    Q/XQqXBF7dqxS3jrcfLtE02TPJrGHTeTtk11F0kUE+7KzHSvsaNgcPFfjYzA
X-ME-Proxy: <xmx:YykXa_8KhRsTe5BPRk1ORo6mMOmqUZy1j_8hwQ0vmnNb_fnbdVwYIw>
    <xmx:YykXazb4X7JEseopB94bunrnmuhKBUbSFmToreN9Az5DgCNGslZz_A>
    <xmx:YykXay3JQxcdeyzt-tXEmr6aMhbE4QeCxkpshCaKVIVOzRLhT24N1g>
    <xmx:YykXa81Y6SRlvzmsT2PItVM5gWoyUZXADGhnSdJmtU7-X8jHCpGg_g>
    <xmx:YykXa_5sMldUU-iFiOUcK3Ye_ckV5eAwVhYAv9qDQf2ZXO1BZeCBS3eU>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 73D9FF6008B; Mon,  7 Dec 2026 16:47:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:55 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-3-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The parent of an idle task can be a stale pointer.

PID 1's first thread forks the idle tasks and becomes their real_parent.
If another thread of PID 1 calls exec, the first one exits and is freed.
The idle tasks don't get a new parent then, because they aren't on its
list of children. So sched_show_task() or a BPF program can read a freed
task_struct.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 000afd2450fd2..da45d00472ab7 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2709,6 +2709,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 

