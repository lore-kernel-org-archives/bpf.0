Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585068;
	b=4jbCVJo8L+4cdJo1VTNOY57059rSligRzAD8mZynLwslN5RrpmUVxcjpAvI5pwAKNCuN
	 9yU5dpE/arqwXLhWVJzDqt7c5ILTMEF+EqUDnP2sjk1efJ28toQjRO6sv35T1a6iay9jz
	 LkGcgMx/lgDFS4KGvREdP/GVByEF1KkZKYO9uNkv5w1J9PuWu2nPB9DZcYDD6K2eXn/Iw
	 0sDdeBBASkyHPmBe8pozBUU2niBdklhE+WpnI9GhHag3RrSA+5T0YQhyh4BM249mdqoOA
	 m7Q8Sa71SCAT8nAMiADYLj4H46+Ax+9FfgmhoxbV/kIuTe+odZjdLy5tZFC/g+k5gYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585068;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nhlrfr9HFxoB75N9m0LQatPu61HRlVbPv41XOKSDITY=;
	b=ucmZUKVxFt13pqeXolOSC9VDC9Zk1FGGP+Fxj5aMOx2Dj+wmgAc/qj3vtgNUtqL1d6/1
	 nTMqdOXIeX0kyzmBJVZnjC4MHnhe1MRvvwrQVTpbk175i13ieJcZDPqGebhNj+3pUPyEJ
	 mbr61x9px9OpAMwFQmF+PATe/8WylUd4MyYJoo2KVRVIWuAugpscHE9AucyquMllUNmaV
	 roLgU79iAFwTnqsxFDuVheK/197doWtSREi1MbsKaJsuPZfOqVEXeRpl6zTgvxvWHGEQg
	 pL111jnwCFJ78HHyfheZH36SnDD9f7g0OuhuHnWQ+g+YxiCzZAeuToTcS1WX1zCqBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNZlKcGp;
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB6F606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNZlKcGp
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6cvthWx48pZMMbH13qL5MhNHdaA+mSbmYTpdTaghpkU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797585065; v=1; x=1798189865;
 b=FNZlKcGplBKYWG5tvRIrUIsrKCzaL7Ajaqcl7j2pkn1bA31N1Wtv9ejyPdPND6zCBqCCfaA3
 95pUpCIX8eng7j9OWJz5/reaR9v2Bjv/vLFmB3iy6CgQvSJ2tAesAUGnSpZPOCJ2RkHixgZpNRl
 gamaHSKkiJ4r+y2g01kNg3hs=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f9b353ac8b64c3be;
	Fri, 18 Dec 2026 09:11:04 +0000
X-Mizu-Trace-ID: f9b353ac8b64c3be
X-Migadu-Flow: FLOW_OUT
Message-ID: <6243a59b-6c51-4706-9583-551e3c33e1e8@linux.dev>
Date: Fri, 18 Dec 2026 17:10:54 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, Justin Suess <utilityemal77@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>, Josh Don <joshdon@google.com>,
 Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>,
 sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in
 fcg_select_cpu()
To: Mahdi Alizadeh <alizademhdi@gmail.com>, Tejun Heo <tj@kernel.org>,
 David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
 <20261216200145.99303-2-alizademhdi@gmail.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261216200145.99303-2-alizademhdi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/17 04:01, Mahdi Alizadeh 写道:
> fcg_select_cpu() inserts the waking task into SCX_DSQ_LOCAL whenever
> scx_bpf_select_cpu_dfl() sets @is_idle. On an SCX_WAKE_SYNC wakeup,
> scx_select_cpu_dfl() can return the waker's CPU while the waker is still
> running there, as long as that CPU's local DSQ is empty and some other
> CPU is idle, and scx_bpf_select_cpu_dfl() sets @is_idle for it as for
> any CPU it returns.
> 
> Two tasks that wake each other through a pipe can then keep one CPU
> busy through its local DSQ, and dispatch_one() doesn't call
> ops.dispatch() while the local DSQ has a task. Tasks waiting in
> FALLBACK_DSQ or in a cgroup's DSQ that this CPU would otherwise pick up
> wait meanwhile, and a task that may only run on this CPU has nowhere
> else to go.
> 
> Clear SCX_WAKE_SYNC from the flags passed to scx_bpf_select_cpu_dfl().
> A CPU it then returns with @is_idle set was idle and has been claimed
> for the task, so the local insert can't land behind a running waker.
> What is given up is placing the wakee on the busy waker's CPU.
> 
> Found by model checking the BPF program against a model of sched_ext's
> dispatch rules, then reproduced and tested on Linux 7.3.


Hello, Mahdi,

I tested this on sched_ext/for-next (8c5152f540fb) in a 4-vCPU
QEMU VM. With two tasks ping-ponging through pipes, a 1 ms sleeper
pinned to the waker's CPU was up to 28.5 ms late on stock flatcg
and 5.8 ms with both patches applied.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>
Tested-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
