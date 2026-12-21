Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845145;
	b=YE5JnZH98XuR2Fj3uNEq1mDjRY+X/7cX932HD7lGjSwHM/e2z3LqB6Eun0XbsP+HEf+L
	 IJXX1aOihKv27eJRtUHGSPXIi2TtZqHoOY9Jh50tknkJdm6sSN8mlGGGVkr7D5n2NAasu
	 +290Sn0q5fwO7dZdvW3cNbRN8cXmcHIY8VuLyqWWH+kl5fYIaFw+BE0M/V82RYXwjlErQ
	 16WDm2LmwFzkUrD5jPCuQB6XJ67NjfIn5si2rm7+Z70z0/T4o2V96PTctkkpSazkXbgeb
	 4SBI5Gv28GKnTp6bZHqr+xWEb3XuSoYDI2ggLWHlS33ueMweJA5XqmiyrhyKCY1Gm0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845145;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=C2AppP9eIpc9PQhMtbOOF5nIP+nALtr0makDiVP9vWs=;
	b=vka4CWiihH2k2DdMsx1h8EFp3U7mV5yuwPe9qZOjWYc/50hYz358mAbEYXiqFxD4SpMy
	 ComNyYp9H7b1+tZvD63tXsUTS/IxBunsxBZERPeeVpwrej5jGCn0ofoVtORDdeFr8DNcw
	 UZFw8+nHQD2DoZIT5Wgm36uiHzq2R+919A++Z1T5d3jvrMCUPNLJ4Q8zqJ52qx/XyAvdG
	 yNZX59p7JiyJD3vx192vecM/erh4V5q5lbthMA2BtBAKfVVI8naJyRCNyDWCadbVqk/uc
	 m2QcMnyJObnqpNfnf/4BPR1EtvjZ9bWe8TFLAW9vEsd8AohGAecKTckG+JloUyL1ASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GihsXLT+;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4629606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4629606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GihsXLT+
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0bA+bu1MiRK3SIBU4JTYEvlpQBc/c1vOOHM5mjU6o6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797845143; v=1; x=1798449943;
 b=GihsXLT+Q9s/waC2ndbfzLBgIZ9mhMaQaBFuv900xmL6nMRWpAppgMKprvcVqs6skVnkn7O4
 yXSyde4KoHSyOPpofSZhIccOvOQ2TBnzdOMKfHs5LZJN34HzJsU0PJhwFgYSXA2OjYwDt3QOLpA
 KitGJDxvgR9Fnm0tZFDh3arI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8b4375e97a990668;
	Mon, 21 Dec 2026 09:25:41 +0000
X-Mizu-Trace-ID: 8b4375e97a990668
X-Migadu-Flow: FLOW_OUT
Message-ID: <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>
Date: Mon, 21 Dec 2026 17:25:16 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 JP Kobryn <jp.kobryn@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <shuah@kernel.org>, davem@davemloft.net,
 Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>, KP Singh <kpsingh@kernel.org>,
 Tao Chen <chen.dylane@linux.dev>, Mykyta Yatsenko <yatsenko@meta.com>,
 Leon Hwang <leon.hwang@linux.dev>,
 Anton Protopopov <a.s.protopopov@gmail.com>, Amery Hung
 <ameryhung@gmail.com>, Tobias Klauser <tklauser@distanz.ch>,
 Eyal Birger <eyal.birger@gmail.com>, Rong Tao <rongtao@cestc.cn>,
 Hao Luo <haoluo@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Kees Cook <kees@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jeff Xu <jeffxu@chromium.org>, mkoutny@suse.com,
 Jan Hendrik Farr <kernel@jfarr.cc>, Christian Brauner <brauner@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Brian Gerst <brgerst@gmail.com>,
 Masahiro Yamada <masahiroy@kernel.org>, Willem de Bruijn
 <willemb@google.com>, Jason Xing <kerneljasonxing@gmail.com>,
 Paul Chaignon <paul.chaignon@gmail.com>, Lance Yang <lance.yang@linux.dev>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Barry Song <baohua@kernel.org>, Geliang Tang <geliang@kernel.org>,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, cgroups@vger.kernel.org,
 linux-mm@kvack.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


2026/12/19 14:41, Alexei Starovoitov:
> On Thu, Dec 17, 2026 at 02:55 PM Hui Zhu <hui.zhu@linux.dev> wrote:
>> arm that claims something userspace cannot do.  The workload places a
>> victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
>> (112M of file cache rewritten continuously) and a one-shot 64M anon burst
>> C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
>> pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel
> No. This workload doesn't need bpf or an agent. One write is enough:
>
>    echo max > T/A/memory.low
>
> Then reclaim skips A as long as B has pages to reclaim:
>
>    shrink_node_memcgs(T)
>      mem_cgroup_calculate_protection(T, A)   elow = max
>      mem_cgroup_below_low(T, A)              elow >= usage, skip A
>
> The prog gets the same skip, but only after A loses pages.
> That wait can help only B and C. The cover shows no gain for them.
>
> Tejun asked for a realistic case that user space can't handle:
> https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
> Pls don't respin without a workload where the prog beats a static
> memory.low.
>
>> Patches 1-3 are Shakeel Butt's base [3], included so the series stands
>> alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.
> Shakeel's newer RFC removes the call that high_policy() defers:
> https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/
> Then patch 2 has nothing to hook.
>
> pw-bot: cr
Hi Alexei,

You are right about the workload. Let me say what the measurement was
trying to answer, and where it falls short.

It answered the question Tejun narrowed to in [1]: "what's left is how
quickly and how often the protection gets adjusted." The three arms - U
(a userspace agent writing memory.low), B1 (a bpf_wq poller), B2 (the
in-hook decision) - run the same policy on the same evidence and differ
only in where the decision runs, to isolate deciding at the collection
point from merely running in the kernel. On that narrow question the data
holds: B2 decides within the pass that steals the working set, the
out-of-band arms decide after it.

But that is only one point, and I leaned on it too hard. The measurement
assumed dynamic adjustment is needed and never showed it in the workload.
A's working set is constant, so one static write to memory.low protects it
with zero loss - better than any arm. Beating a dynamic agent does not
justify the hook when a static knob beats them all.

The next version will cover both points in a workload whose protection
need changes over time (idle/active phases):
   - the program beats a static memory.low: a fixed value over-protects the
     idle phase and starves the siblings, or under-protects the active one;
   - the program beats a userspace agent: the collection-point decision
     tracks the changing need faster than out-of-band polling.
Only the second was measured here; the first is the premise I skipped. I
will not respin until that workload is in place.

Thanks for the pointer to Shakeel's newer series [2]; I will rebase onto
it.

Best,
Hui

[1] https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
[2] 
https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/ 

