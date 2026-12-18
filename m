Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631216;
	b=huKGrUmL2kmeeFS+C/fenvWOXdt5XNqja8x4UTNDa84PgaaKsaW+bEJTbcz89ehK/rUo
	 9y/1E0qyYBe5J57W6dwiFfPOYJRG9ev7IpF1Iq4pl78Uz7MI06BsBDyXs4tkVLWjrbv7x
	 o0HDMKwymD7b51X8dKMuXo/C7dSki08DuH53nL8F5XdhxbWCfux6IlZYMg2GanWHOSWA4
	 hcoFNBV54HEkmf72e3Rhtir3GnQkoLNlswOS/nFtB68Sj/CrEsKmtdMj5jlyfb9YqWQNo
	 HYRLq1lsyNOdvt/zPsf+qDK3VMItVStmNmFtz3zfk33OiNk7o6/Ts0BgASrIFyX1fWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631216;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqpk/mzLpDd6JPQ5+p+pq6oN87bBKKJkiORnxEh4lV0=;
	b=Hg09pHGDx+c9PT67C/oxW0hl69vTNtuqa4Cd+bQ8DOhL2hJwao/VD3Ffz8EEIlzYFLCc
	 kXEumN5IKR1ril5Ia+2aI+3nua++QHcq2eOBXuFtlFuqbtrQjiomWOE3THzZXN/uFCI0f
	 j9dXr4NyynXWGdlXqJaEYGW3bT9+nA7tDnF6RbxSbfeH2cpDBU2kDvSKT9pDCxRFIHL9S
	 Ywl+eV/c5VdwLgo1J1sWF5Bv/4CzDLHIK/oewhGZAvQ9LVk9rmU+BrtMYPQWN0csYUFQX
	 S4rncZwE+zeWNQkJMNHjbc3LMcshuOOSRKv0OfDPy38WULdJSz9dNREfOUw3Afr1TLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUEDFWTI;
	arc=none smtp.remote-ip=91.218.175.15
Received: from mta0.migadu.com (out-15.mta0.migadu.com [91.218.175.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1338F606A683
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1338F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUEDFWTI
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3QgXrBfdm6mxhNB/YJFCxGhOw+uCEeibYJw1e5K1oek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631212; v=1; x=1798236012;
 b=JUEDFWTIk18eZgxyJW/yh/LmkNe92BGULLbu3ZRjeaewD7D+Mxr3TUxJ59KrYPGOqZOEQ6D2
 /tdB4iQoBAu4uPPPbDZmiRLVD/dPZG//9gwkjBG9CDel8iF+IAU6e4GAnjTNcd59sisVUoNCOE9
 pF7FM5hfN9TvR6Hn1etn1Z7Q=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c52fc4992cc7439;
	Fri, 18 Dec 2026 22:00:08 +0000
X-Mizu-Trace-ID: 2c52fc4992cc7439
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:00:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ayWsz7ZLXFtQz3vN@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-2-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-2-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:30AM -1000, Tejun Heo wrote:
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
> 
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
> 
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
> 
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
> 
> v2: Use get_pid_task() in signal_get_leader() (Oleg).
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
