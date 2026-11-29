Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930710;
	b=piwKa02r4dC4d1lJOZ0oGG3HRmoBQfrGYIor/NIO9rPH1/g1AqGflhpicxJjpJCR/vMr
	 1JaaPko9dr2evRA6kGv2AW6PAYvqKv44aitkZEv6hR0C0weAbCLUdvf0fZyXLOZhOomNx
	 U6KszT4OOzhLKJmwpiKRB9Pmv5IacE5I9PtjhHR8y0t/vbGhH3bLLrPbQu1oCyfDPDJtm
	 R+MWftIh/J68K2HeeCt+jGM57uqUTQadNIx4Oy5FeBZTRy423LXEkfn/rj66dBAPHNuNn
	 0Y/+L3Usjg93QtyRzX7iJrZQ2iqUn4VDr0NGjwy59V/8DcEHiwUN899rUgzrP4ggzKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
	b=XyRkGOquob7Jtmu9T5tWu3dX80vwo+g87zCxB19zXQym+Rz4hlbwuJjuo9ekN6jalvw0
	 mmwiIkfDFxmbWWd+cdl9foXL6xmBbKDgGX+XufB14dGs0yRZ5xvilIiPmwHRKt9EH8hPY
	 Izv/Zve9sdsxtf1XcYV9pqJ2QZJ/6xplsQww9d/ok4QVRA8vmbWcQZSKKBQUWUbh8lHU8
	 L5U5Ef9DmVCZaobKo0sOA9tnA+39AKcn+r13oiJFTKRvnyoKzIhKj4pQR7aAoAx4S8W6y
	 wm02D+QFdoamEJUths1MTCWi0K9hRyCmYfmzHNMJp/y3Ho065aX2/Wcozft9C+3xI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B5606A32A
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 05:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35B5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-677d35fd1d2so9480554d50.1
        for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 21:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930709; x=1796535509; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=Hr0nNEgTx50x8dL8ESoE4vJLY+psFieYCebiQxDdTLXfAlauxZ/0qErPicoKbW2KgX
         XBOkVUoVS/EdEjW1XOJ6bBxqII+RUD99G+1V9sXKiaPjG1j9q+GqhMcZvtmLQQzZQ0mf
         /RIKWuxRlmTeJEmzvUG0zBpGBtquDhPPnRXBw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930709; x=1796535509;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=YPq8jF/p1T54MwnBTNDd0e09iNGuVyY7cnFhgnJRG6iLkx4m1OEG9lS7VkSyhnHYcV
         o533sapKd69NG2IJkDTUDJ9fDxJF9u89SJh2hC4m3ZaMB1gsHD6J9pmGKzUFlkhIrP8v
         on5aSStpT9L9eip4Qcocgo9Bg64huiX0Axg53Dq+oetGzYsWpsc+LtpYWfcF/oYLQ1pE
         1jGIiIM+dtITRYEnowpkMCE+RD7mSl5r7cX5tPkKpOBgzmkbVRKEywzTGc5fD3aSwGPu
         cJr129knPtFWoSGETqH980OquioqIi0nWYTrd7UqbtfafVmZIl7bwcVkIJtjo0Yx/VhB
         WEtw==
X-Forwarded-Encrypted: i=1; AL+hErH9uqwxPT8v2IA0iAArme9eu1UZh8q9BliuxG8/zu0ecqq+ZgKsi25wUt6HW9uvl3OQDjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++xkk13SFoG/pnTCrAsJoniAdG8S//Zz9ThogyICOxK2rHvcF1
	7ZUwenXiboJ1waJ1dxOgIUtMZojH/7uzOaWpf37v67P+vM4oE9uLDB9YsXwkRJqVIWc=
X-Gm-Gg: AZFdTZci0rjY0PcQMm1Orr7cpusyW/bQjP6qYpPSdM9a51ubc2ka6P3PCrZETxNALYo
	fTRKbQwuvOQAAWFXsam1J/era4wV7vnxIoetdKOHHPTHE4eXE3VocK4bMmFWSmisk5qiMwj18Ky
	qOyOv/K0IOzsc6vWIytB3bAjIBmLYbaoAN1Pboa6dwQE3KyBxZ6VNyHOSBm2tbRZa0WxruCc3AP
	SnphFjUX3WqUf7qFUPHRWYfvum5xGCmk36WWBvEcwRLJwYDfd13DrjAjyxawO/gLBABMwzvRrV6
	BrGt+QL+K4rBcZ2pUyHqtv49J49QYjU/1F5EFPO+twCaqpq5vWOT+1OXApDqsiEm3fMRhprT1lO
	dWzZ11Sl29KFDWGup5ERYhPiHOIseDrYJyGj7+gWjGRdCEOEMoxLFZBAGztjKY5PMSNHo5UV3dX
	VwCQl8cD3E5f6itpw+UhOOWxO/9CAdTTcFgaQF1PIr4loC4W0t+JEoWEquvSDJpEp0wNRf4l1AV
	UlAgm2ucZvlCsk5sqmFgmeK9wwspkKzjU93CHr1Ik5PM0l5EJVWf9IOYcCQoqOskYXo8aR1cUOb
	oDY+WAzUFSxWpT6Yx983Fu3P/a39zXCEksA1+ZFG7R+Kt0j7I/A/ZK6OKHbkOsjn5F979RCMr1h
	jb5G2ZxjrhyTWbPfmlbvNXkEqhDnz/CY8Uo1jLCHsZoVPCKH6Ag0kVlLScUyzmhIFKM2MTe9pKu
	DPDmSoOVbuRrlo+NK+o2E18iP3YrMz8zKolh3xPlC+I93uRfS9hHolSx+pVwQYbidLhR0VK9q50
	sqK5+SjtE2g9OmGWF4Bv/0=
X-Received: by 2002:a05:690e:1248:b0:67d:b995:a5c3 with SMTP id 956f58d0204a3-67df44b55admr11563028d50.70.1795930708932;
        Sat, 28 Nov 2026 21:38:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13560645d50.2.2026.11.28.21.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:27 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:25 -0800
Message-ID: <0543b8377d56713b74126cb9d4916e0a19f272b5.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] sched/debug: Mark a truncated group path at the start
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

When another reader holds sched_debug_lock,
SEQ_printf_task_group_path() builds the group path in a 128 byte buffer
on the stack, and writes "..." over the end of it in case the path
filled it. Since the previous commit, cgroup_path() keeps the end of a
path, so a long path now prints as its last 124 bytes followed by "...",
which suggests the end was cut off when it was the start.

Let's have task_group_path() put the "..." at the start when
cgroup_path() returns -E2BIG, and drop the suffix.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..b5ed9eeecd49 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -935,15 +935,15 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 	if (autogroup_path(tg, path, plen))
 		return;
 
-	cgroup_path(tg->css.cgroup, path, plen);
+	/* An overlong path keeps its end, so mark the start as cut off. */
+	if (cgroup_path(tg->css.cgroup, path, plen) == -E2BIG)
+		memcpy(path, "...", 3);
 }
 
 /*
  * Only 1 SEQ_printf_task_group_path() caller can use the full length
  * group_path[] for cgroup path. Other simultaneous callers will have
- * to use a shorter stack buffer. A "..." suffix is appended at the end
- * of the stack buffer so that it will show up in case the output length
- * matches the given buffer size to indicate possible path name truncation.
+ * to use a shorter stack buffer.
  */
 #define SEQ_printf_task_group_path(m, tg, fmt...)			\
 {									\
@@ -953,9 +953,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 		spin_unlock(&sched_debug_lock);				\
 	} else {							\
 		char buf[128];						\
-		char *bufend = buf + sizeof(buf) - 3;			\
-		task_group_path(tg, buf, bufend - buf);			\
-		strcpy(bufend - 1, "...");				\
+		task_group_path(tg, buf, sizeof(buf));			\
 		SEQ_printf(m, fmt, buf);				\
 	}								\
 }
-- 
2.56.1

