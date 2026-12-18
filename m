Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585228;
	b=L4ia/BArJKKOdhIeOxemSnShmfeT5SWczG16tUB5ziRK32ZK2TYMbgZOIzOnbW4Y07r+
	 8z3f9us96XmLvuILDyGU4S0YOMXNcB1bOhUQ3ZGpdDBuhsBo4TzPzi7JyrkQL4VDDzrmY
	 ICvCD6qCZ5KZDcyTmZoNEJJdA57y7wNeWKs4n++7FBYzNb21l82D6EzsRnbQxA3Xb9PnY
	 Y+aVcrvU8Oew8hmliJZgSvCE6VRaNCb4JinoxNxvVkuEVpv+htkL5+dVmC6HiPJFU3edg
	 qby/AJRUrHwrUmSNYB1OLz2/Z7dSkfXpP1L0XApxqhFNgGTkjdx+xZWWpRatCsY3Zbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585228;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=opK6KF6Foej8ZTGuqtdCcNrFk5O7N9wzZ2pjJ9cRBys=;
	b=HHLv78jTp89I88n9v2m84mdmI7QoBkQy+f2ygnK+eI2xSFN7/wTiCaM4GD8TQqrvm6XJ
	 JYAVxPjvJmLc0vC+A9fpq1xnq7TXbFF+PzT26w5alcio6fWebE+XWdwOoS5utH7eK9YjC
	 +jf23rZWYNwgTBYN/U1DYxipatsskgzYoDGCYUycL5ngMXcnfPozs66K6Jueu9zSbSLZN
	 UpD0TueSsmlsaIKwBj9RkclAJGiImvVpp8+JeZy2W45k+1nNrrmbA4Er4o336YSG3/LEW
	 U9NpABGOaFG+gDakgPYaXvwk5ugrwBRxzxuujrL6ie3Obn1/RAYeFmi6EopucRKT99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tkNLFhOO;
	arc=none smtp.remote-ip=91.218.175.252
Received: from mta0.migadu.com (out-252.mta0.migadu.com [91.218.175.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC21F606A687
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC21F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tkNLFhOO
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=opK6KF6Foej8ZTGuqtdCcNrFk5O7N9wzZ2pjJ9cRBys=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797585225; v=1; x=1798190025;
 b=tkNLFhOOATMS3axXhlhyPtoTDmyno+RE61v8x6UphY8ciFg/8sHa4wNCqTND9JzdtPBlHjQp
 zLxFlqymFsThAQXAjSJ69XRFBr4Bn3mJE5dX96KiUVGqL/hg85yMKh/YIfRzjRBxWLcV+07krXJ
 VVDlwg0oUVSOYZSYASg0IFOY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a947ab31507cc76;
	Fri, 18 Dec 2026 09:13:45 +0000
X-Mizu-Trace-ID: 1a947ab31507cc76
X-Migadu-Flow: FLOW_OUT
Message-ID: <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
Date: Fri, 18 Dec 2026 17:13:40 +0800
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
Subject: Re: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed
 cgv_node on cgroup exit
To: Mahdi Alizadeh <alizademhdi@gmail.com>, Tejun Heo <tj@kernel.org>,
 David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
 <20261216200145.99303-3-alizademhdi@gmail.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261216200145.99303-3-alizademhdi@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Mahdi,

在 2026/12/17 04:01, Mahdi Alizadeh 写道:
> Take the node out of the stash and free it in fcg_cgroup_exit() before
> deleting the element. Also drop a node found in a fresh element in
> fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
> put a node back into the element right after fcg_cgroup_exit() deleted
> it, which the commit above mentions as parallel users recreating freed
> fields.

What prevents try_pick_next_cgroup() from putting the old node back
after fcg_cgroup_init() has installed the new one?

If the stash element has already been reused by another cgroup, the
xchg would replace the new node with the old one and still hit the
"unexpected !NULL cgv_node stash" error.

I checked that disabling the CPU controller succeeds while flatcg is
running, so the cgroup itself can still be around when
fcg_cgroup_exit() runs.

I haven't reproduced this race, though, and it appears to predate
the patch. Am I missing some synchronization that rules it out?

I also tested the mkdir/rmdir reproducer with empty cgroups. Stock
flatcg exited within seconds. With the series applied, it was still
running after 1200 cycles.

Thanks,
Tao
