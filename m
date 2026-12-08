Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765305;
	b=HsI8DzkucL4RJP061P0bkDXnhi2HhxPiK3n+Ww5c4bzVvESYWm75vaMeYy2nssyGFVPx
	 B24zljLXwrRpjPIysPdSjlpxqMzZthRU0rVmkn/Eu7rCKP91ytpPCQMckxYA0cqQcniqC
	 RdPoWPYK5RguAemhuDVDUrqHBsBNXtRQWk4V08JFG0aG6jX65bkprP518fGZB8ZQuNGI/
	 sQBcbOsY4+6isUCi8cX5CIBB26NHrtRPmMa88RPMs+2dXP6z4tZ5IXYmHDyWLBEiMK9E2
	 e7z/VDUS3AB+U5ty8gpsS+N2SpxytxCMa2+gp5AUoSOGt0q+EplOTZ9NTmh6WwGZrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765305;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=H4jMV7q61L/FouPqZQEi/2wHdTZmQ+ZJVBAn4i6vtcY=;
	b=cP2vsP/92LT5HIRASgCME9CjK47+dIcnqYpOp/1y3awG83E+J/5zxx9qlLBPuiW9pFrx
	 RBK8pckS21dwH/8h/yxlOToWqKBnj39fC6J7JzRijoqXHyvqXHVODJ5uPIywdcQg686FV
	 W4GI0SFeO0f/WffMw3fnAVyLYdjCgZFdANLIcBeyUPTpdlroRQisycyiY6djAXRpmlaBO
	 XuLNFDVX8pkE9z8DEjO7zJ8sxPa0yaLyspRVT7O6kvkRLtKAk+aRijYOwsay+6tirhZl6
	 W5JG8AlvPGlDrnVZ5SthPUAUbOxVybdT4GwvYfHwAwuDQOoqXxW17HuXzgHEnm4KTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pp/El9ap";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178FE606A335
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp/El9ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFA31F00A10;
	Tue,  8 Dec 2026 21:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765304;
	bh=H4jMV7q61L/FouPqZQEi/2wHdTZmQ+ZJVBAn4i6vtcY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Pp/El9apADluqjSYmdX1BRmdP5Gwj+V2vcMh8lZ/OlakT4FJX5GVk1AU2wf7kufa3
	 aoiE6x6K1BuhKUcb5PNmrf9hZdVq/fJdhZQqD57ZQRSmQKTdOIS1KH7KaYVK7bNBje
	 QRJw+ws/u0GIaDM6pgValEouK3ZlAtYFo7ytS9cJxaHlzfyW8j3NgNxh2xFB8YKb9w
	 lrGJ+EvdEQsELH0KMHYvVz1zmcJa+22AP0NDG5IehI+c8YxE9s2qVqDmhRUVbhCbIx
	 v+ng6xyMUMwYxarqeUJAkywKUJIKOk0wKDRurxKV7aL2O+1knlRrT8kqAH5HePCun0
	 nZqPmpI4/kmtA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D9459780043;
	Tue,  8 Dec 2026 16:28:23 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:23 -0500
X-ME-Sender: <xms:d3YYa7gp5Pb_-KMVNwvYzIQd9jO65bENq7-8ObbZd29aS21d4Dx2pQ>
    <xme:d3YYay3nz_2FUUL4IrmcDnny4OyF5DLBUxaWSR1nShvlte6W5p5RtYAJZtuISikGr
    g47fJpeiM3-rJwdj0DlaMq6bOMYnOumlpCzkopaxT7fEC6R2cMzr_M>
X-ME-Proxy-Cause: dmFkZTE/iz5OJ5E3MjO4hyhU4avW30N0CXw57VdXhScMelOaPAdQdI6+JEcuIukBR0m46f
    MQim625Yjz7k5lPYu8NtQ2k6XKX4Ajvax6OjLbxHvPWQWOGnqp1jm80PzFJzGqRnm8j2tt
    I0DjM2jgjISggwZjU9BxMsfpuK6geqTgk3LUKbSDTRXPZM7vO4aEA4egSR2Xe2KrdKWQtl
    M4j5tOs1KzINV5noCVj3H01stGMGlRRs/71GSMeAIZyAT23pwY71EP6ywG0rO8YfVqx+iQ
    RnUOb4dgLRFmE3K5XsgqlLE2XR1Q2H0WmiXPSLOTTDIwrfXmkCPwj4QkRVIj5FYZr61pkS
    v30Aq5ojFhhu4BwPF9ssvwmApBlif5srUq5Hi3t3HX80bFux8ManLoOWIROKhc78+GSicO
    BhNc/2/4rNggFKFkTIulGQiyUWYXgLkpzuf8xiPFx9oCd40iVLmwtikVyablg94Ht8BmjT
    vTwt7ISUF81Kqqf2Z04DbTbdcvw8LoZLFL20c9YLZvZu1EmyYxOv2wD3Nqoq20r3V0l7eE
    Ca7CSJakSDIvDE+lDSTGm06dptARG5vsXrdoOw1EuT270GSQXVndc5CRVE8NstvxKWRFNC
    BJ4721ItExMih708b/s9MRDNBoJHr9tOW6kAM6oVM8iuAzFOEtu5iAjGbYzw
X-ME-Proxy: <xmx:d3YYaxuLtvAaIcOgUYlPwGtzM__-eX1mWYHI4Juym2rEoKa28N82jg>
    <xmx:d3YYa7OFCmdPrl8G3eZByDuRWvrSs84QvKQtGSNi1o3UvTJww1Ll_A>
    <xmx:d3YYa9ruYvzEwro3LovdK-gQ-kwp80Ww-KVh0k1tV9eRbR5_oFC-Ew>
    <xmx:d3YYawElTtv3hyBnS98RL9eCdeKfZ5tLaiNAQxTD8kzBeJAuy-4NZA>
    <xmx:d3YYaxHqQmt9riWfTTP2QD_UxCGkWIi4oWixjthM4AYUdZfDpyZttkiT>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8D63BF60088; Tue,  8 Dec 2026 16:28:23 -0500 (EST)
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
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:03 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-3-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 2/7] fork: make init_task the parent of idle tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The parent of an idle task can be a stale pointer.

PID 1's first thread forks the idle tasks and becomes their real_parent.
If another thread of PID 1 calls exec, the first one exits and is freed.
The idle tasks don't get a new parent then, because they aren't on its
list of children. So an RCU stall warning or a BPF program can read a
freed task_struct.

The stale pointer is older than git, but nothing read it before stall
warnings began to print the tasks of other CPUs.

The fix used here is to make init_task the real_parent of idle tasks.

Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/fork.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb2..23f1022189d67 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2719,6 +2719,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 

