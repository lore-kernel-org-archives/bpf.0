Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010508;
	b=awxHv+G+ImMDH4uq7tkMr7xprnH9fXwxsvfeMugpPUDKYH3/A23dRs/sN7XkF9PJhuk5
	 3rHTBDbFT2eDdorZ7WJk/+cGWfkhqEiapJ6XnI4K3/ycVbBg07vcYr+zTgSCH4vK68LDA
	 R5dENuDZQ0tg2kAhgjM4YKYIdvT5EuN6qanilVtGCL2TBSwdQeBiEF7qNuK5Jdd4/qJN2
	 Gbdl76E3/5x4lSaoU9ACHBGDDluA49MrOn4IPrar+BXt4x5eRhpg8fz9xEnKSb0G7Sg8Z
	 84tZyqEeQFbOzw2WNiWJ4+tpwiW2QwPX0k0nDYi2sGbtYZ+LxGXjWndRqaDd7+IxbVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
	b=luCAFy/iVKR87QuUAcEH47dNtHmAv/OZhMYE1JCXXgtfxinRi+MREp/e0QiU+VrkAzqe
	 VsFSNclHLZ09l55joclPDpe5jKAWgUK1EPsuAUsoaLq9wg1KeFihRPpaxk6kLPX3zk/5Z
	 ydlWeSP3A4IU0kJhrrmLyvLDL6xLwP+incf8YKgmI4aS9dJMvBqZ0Q39UPwp927EKlARn
	 SvzuFRe6XqTsT/aVTr6WLxOymUX+PoeQl/u+wG92gsYFNTUrQFbFwnUCFNy8PtembJaee
	 vYB1IEMybGwjghuBcOTGv+HuiuTCOjc7cPsEdQtmTSlMLO9hH26gadEiG+ItzQS7vrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9DA606A337
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 03:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9DA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hFnQZWSO
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso10310387d50.0
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 19:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010507; x=1796615307; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=hFnQZWSO2yMFR5GJB1/tR2c1P9G6ABfngedHwZ3M0kavH5TLLEFMtMBbLLo7tGXgnN
         Jp3AXnt4NO7cGBggOuF0XY2A3ktpcKqbqHVjxLlcdxnt7b4gqYC98S1eentMYxEAZVyl
         Y2t4ANXPIrlGYA3qmpG3ZxkOvIBXXX7llh1g0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010507; x=1796615307;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=1qkKsite+Q9fti3qUCYkb8HcPsFELml12ty7bNDTXnFvcCsd3dxzHE8HJ8YdFqD6Ye
         H6KffY0ljocKrLU7DUQ5ba5T55dTioVXkFcbblBycYtMmQGJyGB7mklh8vIfF++/yul6
         J7ZDFlzmnDTHNpcV/nyTh4JlsUi8JPigkvgJXwusSorgMKWUY+sd5AT5kg8u7AWwEZBY
         gk11h+STMwqZmLUMGwkPg39S+pgJwM+SA5kPb/nqX58Y63/w020zrrgZM+h31lI+ajNk
         DRadeVVrkF2n/YMlj2oU6YXnFNjsBZQVjhM5xkMpsLhAr2LmYke+OE9SxKIqYuvoZsN9
         qR4Q==
X-Forwarded-Encrypted: i=1; AL+hErG4WGukSU2Qsva9AYwNkijIrxFMJqPCX/kjwB3qmnxGL+VzfKD2MWK3oKNtuzaHBote7p0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hflwwBTLcUpI8fQT3/QpYD46cj9lzaeL90QH1kKsx7s55EblX
	u2zzMb9jTPlGN4yk+a7H0xiXIOQ4GRhHpESxtE509GVDNDqCzLMmoh2bQeEG7FgixKk=
X-Gm-Gg: AZFdTZeLvZ8rw3EJWDaPlTCE22L+o8XZtKXcQEKciLOUhr2hDglm3aCFMoHvvg9tsyg
	WGPAwIyt6n3rTc1a7Hg0NYRe/uStmUq7MyDccMUgb8DOwqm13+lJh7lVfZHIalCracD2g1sKhee
	v2j7PzkyKHk5riBmoz2goLWHTGroiuer80jivuzGErbp2qKrvI14QgNfYiRbswYb7vruvQCneBz
	SBNzbnQg1+1cabvrzB41Bgi1AfTBW8GCXdQkZjNvspT4xo/ziXelP9tOtQk//3LRQ+ejqQ+S6gp
	/VOrib+1+npknHFH4mU6lgitm7CpGl1kXZBs3HCrfg706u/XWoU0Rwu0tg0d3RKJTODGgrxLmSU
	pk82BJh5wWiQazZMcXOvUn7oKvCopOeheM5jKNvOdBS5AsB86aWeP7EmuuzITsSkqd7JbdLwqQI
	fMxPKQ75uFDDgLEpXQdUIXgvK6aKhUnoGDxgVUzHdBeBMz8NukAqIn4+PcJMO36MvEhs0CtUwCY
	uvy1mxWrp+uvcypVoXxKvx+p8wi0K9Hz4f648sHKr1DSc+bMpV2hSBhyW4/I3LZsYOPO45DqD4w
	XqTv9yw8p9TTZR2rn3omVG3v79oUc+5kl7ezndOICwdjRecAmnbPEu2OkSDPchN5A7fYN9Yu8RM
	Dl0eUFXwEmL8ch7k76vt4tKctGL9lLCRk3H1qdDjq7tIH3sZwnXv4drgn6tvn9OhnyUBJGbj7Ze
	ajQXsMeHn/cIhPXVkPpQrCcbTq3ABwJxhUfq7+g2lFUwqJQDux+lmYPsZwBeqp7eMr1hyrY2eef
	mjgM2hrABSLy24GoNfvV4M=
X-Received: by 2002:a05:690e:134e:b0:67c:f0d:82d0 with SMTP id 956f58d0204a3-67df42c46c4mr12019104d50.11.1796010507100;
        Sun, 29 Nov 2026 19:48:27 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm14535974d50.5.2026.11.29.19.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:25 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:23 -0800
Message-ID: <2cda204956868bd5e655b10feeddf473c0034be0.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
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

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with "..." followed by the end of the path in buf.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

(Also since we're here, let's make the comment BPF style to avoid the
wrath of Sashiko.)

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..0d9c93d68325 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -250,8 +250,10 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 		goto show_order;
 	}
 
-	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	/*
+	 * If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds "..." followed by as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

