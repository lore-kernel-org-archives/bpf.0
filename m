Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600242;
	b=VjnnZVYzp7pw/TK5TSOXOP+kJraBaSgXXF4GO4aNGv+E/YE6F0uGZ8i4aPSipjeJsx4t
	 Ad8RbcpPGh6thCPKF3If5XS3VKBZMNnu5bJ2zOJZE1s7nNFijSr2ZkXAafao39wAr1Kb/
	 wFYvAwKJw5egGj+81r42+rfG9RrCKpD0sD69AwTZTCKmESU1JnuN6HMRFxZ1rTWqrgSIY
	 B6u1cFcShXpCmaDQgz4YW6QtdgIwTwSILD9iyp8ODpXTOQ1GYm0f469FO6lKt3D8DT9NL
	 NeEkKqtuzNL+k33AzmEpqGAC+/kA1o6aAQY2IYoupEqRWh6v7vnhkq0yPhz6MDL3rJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600242;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zPdOCKbufM8RTGxHGG87Kb/SGeym/MkxOIFg1V3SqQ8=;
	b=qx8MQ+UIXcH3LfX4PA5qYTfMXAN6O/vPSM7KbkNiM8rgbjsNVLpwYWm8ErNMv2tIkrWX
	 GIz+Re+E1EBfIW0Snj0lDb+N/T7g2ROvHXFoVC3NdRzizEPWM5FGwpWymjsxP2dhlbb1a
	 7tR66GU/1ziZqZqhTy1FnCJGq87IUxWL1Jo0/ibf0nrt4iIjdaT9Qxl/Bq3yRBbdk/+WI
	 HFTRJfVs1GxHX5ZocGkGSyTVm1MN3mntD3yc9I/JQ1PHIMAk7r4dPcB5JUgBraFeAPwZU
	 iUWNjtZVyw9tkb0C9Wn/PrwFVM/1bvSj/taWojh1Gr5pchuEBYPBPkgM1Z1Fa9mFF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=USFZjI4D;
	arc=none smtp.remote-ip=91.218.175.7
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD03606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 23:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=USFZjI4D
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f67LDzUJRTPxaVm0x0Vrms9TvbXFuIB1TiqSLg3E9L0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796600238; v=1; x=1797205038;
 b=USFZjI4DhWZHOxfHXlzAY7JpUWh6sYQisezbmDm0D8l0aVCqRbREdQafyNlrn6ZugcL2Lba8
 xvvvFNd58ieiWJoCkPEfpMdc5cu01FicBNu3V0cNPuCoBBs36PO23N+1MXbg9b7WDFRmf9ii16O
 9tNYuQspdB+AivE4zGnfb3Ao=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 959655b139f57dda;
	Sun, 06 Dec 2026 23:37:18 +0000
X-Mizu-Trace-ID: 959655b139f57dda
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 15:37:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Josh Don <joshdon@google.com>, Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, 
	Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
Message-ID: <axXpDb8UmPWEXZAm@linux.dev>
References: <20261202210415.517651-1-bgardon@google.com>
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
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>

On Wed, Dec 02, 2026 at 01:03:50PM -0800, Ben Gardon wrote:
> Note: I am taking over this patch series from Roman Gushchin.
> 
> This series adds support for BPF OOM handling and proactive OOM prevention.
> 
> One might want this to:
> 1) Implement custom reactive OOM handling policies with smarter,
>    application-specific victim selection.
> 2) Add greater NUMA awareness to task selection.
> 3) Create proactive OOM prevention policies, which terminate tasks before a
>    kernel OOM is invoked, to preserve memory QoS.
> 

Hi Ben,

Thanks for taking this over. I have been thinking about OOM problems for the
last couple of months, as we at Meta are seeing new challenges with userspace
OOM killers. Let me share how I think this whole problem should be solved. At
the moment, the motivation of this proposal seems very wishy-washy, i.e. "one
might want...". I believe there is a real problem for which a modified
version of this proposal is the right answer. Let me define the problem and
the modified proposal.

The current kernel OOM killer is conservative by design. It acts only when
reclaim fails, and then it only knows processes, not workloads. This can keep
the system in an unusable state for hours and may kill a random process of a
potentially higher-priority workload. To cater to that, many users like Meta
and Android moved to userspace OOM killers (oomd, lmkd). These userspace OOM
killers can act earlier, and they know the workloads and cgroups on the
system. For a few years they have worked well enough.

With the push for aggressive overcommit, they are reaching a breaking
point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
allocations, and stuck behind global locks like cgroup_mutex and
kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
reliable OOM killer with the same flexibility and high-level knowledge as
userspace OOM killers.

More specifically, a reliable OOM killer needs a CPU guarantee and a memory
guarantee, and it must never block on sleeping locks or other shared
resources. Only the kernel can give this; giving it to a userspace daemon
would be hard and messy. So we think we need to go back to an in-kernel OOM
killer, but a new one:

1. A dedicated context. Today's OOM killer runs in whatever task hit
   the OOM, which may be a low-priority or CPU-throttled task. The new
   killer should have its own context, a kernel thread or maybe a
   workqueue, with high priority and access to the memory reserves,
   and it should never block while it decides and kills. Today's OOM
   killer stays as the last resort.

2. BPF for the decisions, to keep the flexibility of the userspace
   killers:
   - when to act: how aggressive the trigger to kill or release memory
     should be;
   - whom to act on: BPF describes the workloads on the system and
     picks the victim.

3. Workload-defined actions. A picked workload can say what should
   happen: a cache can shrink itself, a build or test workload can kill
   some of its jobs. Killing a process is not the only answer.

This series moves the policy into BPF, but it still runs in the old
contexts: handle_out_of_memory() runs under oom_lock in the task that
hit the OOM, and the proactive path runs from PSI's averaging work,
then from a bpf_wq or task_work callback, and then has to take
oom_lock. Under heavy pressure these are exactly the contexts that get
delayed. The watermark policy you mentioned is the kind of policy that
should run in the dedicated context.

I am working on a prototype of this. The BPF side will most probably remain
same as this work. I would like us to build this together rather than in
parallel. Would you be interested?

thanks,
Shakeel
