Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010505;
	b=EPflNH+m4AZjoEf7A0dvppONOnkGB4VVroj+oL8oC8bI8yrFJgBZfP6oFdsMZKTDHtAo
	 enZlQIoaZNX6fXH1kSGgEwcz+KN507LqxrGXSf3/xBU8rIqRR3/kNKGFzL/r38/3lt2+F
	 H4K2hsLMbrWtW6bIq4ODthb3t7fJsYFX3JLM7J9jgZpNKmqqzk6zJ5L4lbwbqikjIbqQp
	 rctrHqcNiXpmTS8XOlKdF064Xl7gwzEJhk5ONojlNKHr9Zzsf+BYi/5OP0jXMBREKPQNv
	 6/n1k/kYY4hQjXm/bRI3nmURibi/mKK9NuE8dNnQnHbNOO6zmbCsompuRxdhrqg1NXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
	b=3YwNM0rt4Q+ybef+3JTsy4d2G1GgGxiukM8+C0lk39zc4ccCgvoem+j/3HSmAaa6LbYt
	 7VDA98026Qfx3mSKICdvSK83P+x4FBBiE1OiTBlDGg5RHvmThv8bwy7f63GQn48p9GcNc
	 hPSBqdLenSKhE41xHGLWzv+0dhZnJVsdvZ9/DdirNJH1iFzKCdNkFRSKGabYffflePoDp
	 /3/Ph3sF8B17e3FwGEmIIQC+DfOnpFfPvi0mS6aegmTILNWgd1uf8M6gueKG6S7Iq5pOA
	 5anUfpCkBaQDtFvYSYX/gnIqIJ1z/gsrRtnMd6/NbXHILG0bCEsP9PRX3qtJoKWoFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VzllPFP7;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA92606A68D
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 03:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA92606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VzllPFP7
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db0791748so11185947d50.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 19:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010504; x=1796615304; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=VzllPFP74alCgi0zExQxxrJXVN95y2tfdUEgAt6sVVPF3hf+Jy15VjkLIirPTVDEV6
         V9k2LNoFRYmkjvoDE+q7pGnKSYbbGbL82xM6z9ss1rNdRgROWxGJ83bdveiwu57nbGig
         Tkwx2SiYEg1VDaB20QpdQOsi/zCYSe7hcoeS0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010504; x=1796615304;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=Fj5Qwr97fVc6YbJ2PdhtiZSwIELcJtlMr3oXD18G7Ju4CcygZDuQzYg2Fzj+ohhFHf
         AODdVrVuxVbfjz/RWuyItc+4sm7hVxXywMb60viyGRe7lHNAbKeLaRK3l5HRUgjQMoeQ
         ZK77wYi7jA5M+oomyZfq4+zqxJlTCSd/0SDB6M93/QTnBoXxe1Y4TuoeIuCNVXgV6X9v
         uEw27GmgXVKIYUHf0khdkyek0pqfy8uKF3vitL7+3dGueL1hGfxYkhjJ+rzIYNeM1Y2F
         a4l5cp2UCP5pr0sVnZFFwWHiP/aeN3O9H9raiRJzTDoygNCxuChX28+xoOo0VO4guRmx
         Qeyw==
X-Forwarded-Encrypted: i=1; AL+hErF80mqvseKyFcdACsjJU5AOWaY7ArI7jTmoQDnZD3ihMedwg/E1bSVMC4gejSAkmiL6NRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WQ5eBxQzzxt4K4RWRUOwkffUc3BqBlYPZHIhYn2QqMVzMSJ3X
	tpHQcxwD4o+y6QkT3VxSZDKtQ6fMgvZAwtpBhcu3dWuW9Ymj8e47HDs5XiP5jKhErjw=
X-Gm-Gg: AZFdTZdcyM+f4yppSj33VrCzvMjDe2/PsU86PD4JYH5c1KfewrsF0r0NVAZ5oym0H9N
	FZLP31x41HUOl4TV2FkiIRosvFMN/aYNjNoKzQfPYOmcnGNMsI3BWpgiPIfTFoeLFScWGKDXsf5
	oTQ6MPANI8yw/vpmqsakDCnsuhlGaemOlI/+hw9oyafKOxdzdu6jjF+5OKTwbHb0qB0NNDqHPTQ
	H/0Ej78rPMGXZT74FqYp2zgijwFL2/DmtdCZ8Pteiog6OhVO+PkazFZLuUC1Gubf8UMP8O7ZoBM
	ecmnNlFTRKqimPwN6l+AQWEEZMTwkyrW+G9SiuXWB01TkrycxqCBF8U5NFXPuT6QOU5x7VBZlKm
	o44IPkK002uPgPOjXJUOMNB6xbNw5U3n6q8cv4g67QtwkqA+WLjEsWMuNDXUT6p/Qph8gIjv2D/
	Wdb0vzLHEOCcjh9JDpMToNLxEsO3szbjqA5n1un1KT4xpfbArmG/tGZfbmwHygGFzlNcIVx5yTp
	Hphk7mmiZVzkTwgNy1pAEIRmwIQnLOAm1+WPTSSRG5h0UDk7IIibvCCCTTGvPYDtTl28WF7VSQY
	t/oXkeOrUJ9pFjMr3PeN6maDp8gdHjWgGYvs+h7yUWQ1VIKOIr5R3US2ORZwO2+HF5CIbLgN100
	MqpkEpvk0KL3JxaPZdiNlXV9ZYB7IHfErKpLES4mTHXwEKQgma4DK5AZm7zpjQLh/tTRyU4Rl11
	LhDMEPDVjD9uD+lyvhQkTp8lxWI28oDEt3KDAhtbxQOOIy+zgG99G05BGTC9YQ9xuTnTZrX3lW8
	o35W2H8PJnKDYdNGCYiWGRFC9ULYBlJuabcFJNB1M/Y
X-Received: by 2002:a05:690e:1512:b0:67d:e867:89c5 with SMTP id 956f58d0204a3-67df447ea91mr10534581d50.92.1796010504166;
        Sun, 29 Nov 2026 19:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33105fesm14625602d50.7.2026.11.29.19.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:23 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:20 -0800
Message-ID: <e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
 group paths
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
path which doesn't fit and puts "..." at its start, so a long path now
prints with "..." at both ends, which suggests the end was cut off when
it wasn't.

Let's drop the suffix and leave marking the truncation to cgroup_path().

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..328db4809780 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -941,9 +941,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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
@@ -953,9 +951,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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

