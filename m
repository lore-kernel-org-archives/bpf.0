Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921849;
	b=cCr7WVIcYL/T1Msl3eXSPM65RVbEG2lFj1byT0ZkKOH6SFddpKTFs2EqGeFVAWSAxI34
	 uPe5h5r0CjTMT4lnie8ybx7TZZs5wUrBrbQQD8HJkwqECM7CQ4gI8W6jNC5Nv2aSQHpNh
	 ub1i1XaY3mKp0jSNpFMSD3+agcaO8IGc/4iipby0EuMW3FnE1l4oafSZ/mhHY9bvV1UQu
	 VFB17U6t/ELd8iHyfwJ7CVz76FZm+mVx87LCrgyEj5qjCtXOdOd7EjrX2kJvsKN2MN7lj
	 fqa6725lKuzKpG9aVdFxSO6smvBE7spRFtx/PvIdpHItDRGXRqPBtIS7phabBQvoXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921849;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CzaiHFmZHjhbTQNS7zeyxHblhxAfaFP1sQwUGXWyVNc=;
	b=pCjyMou0WRP/3rxqiV4v3QKpc9XcarpMBqNkFJxrtHdRZ/YAfkl4GUx0hxca73pEYB58
	 cGww2IDOjUaWgrjL4zZ7z8BPBTC0XFUxD1y+PSbRv6u/a7c7e0g0OB0YKT35PX77KOt/0
	 xvE55JrVNNn6bBmJuE2pKSsGgZGu57MuwGalYwUZwKISskmPC5WgJSvov3qo4pRqyU9xg
	 O2vVRgZ2t4xqPXTm4o6f4vtmYZ8qdiIX/0RcQbGMtpw9qOKvheVLz5EM9F/iGIL6cKAjr
	 e6QKYw113soQNpBvepnyUgN1cVeZB24WxZSVMHS436q3ywD1t6HnowpEpidPHNs2Ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5C9606A680;
	Thu, 10 Dec 2026 16:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5C9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jlf4Z2vx1z1c1jf;
	Fri, 11 Dec 2026 00:56:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id DCDF040576;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S2;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH bpf-next v2 0/3] bpf, arm64: Reduce instruction sync IPIs
Date: Thu, 10 Dec 2026 16:29:56 +0000
Message-ID: <cover.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgD3LZXt2RprosU8Ag--.18013S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZFW8Jw4kJry3Jr4UCry3urg_yoW5tr1kpa
	43Zw13Jr4kWrW7t3sxJ3y8WryfGw48t345Jry2q34Fyrs8AryUWr15KFyIyrWYkry3Ar1j
	qrn8Kr15GryUuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0E
	n4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8
	ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU0s2-5UUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
program with multiple subprograms can trigger this synchronization
once for every subprogram during loading. Populating a struct_ops map
triggers one broadcast per callback. Freeing a BPF image broadcasts
to invalidate text that nothing can execute.

For prog loading, batch the multiple subprog IPIs into one IPI after
every subprog is JITed. For struct_ops, change the per-callback IPI to
a per-page IPI, since a struct_ops map has at most 8 trampoline image
pages. For the free path, the IPI is not needed since the freed image
is not used by anyone before it is reallocated, and the reallocation
path broadcasts its own IPI, so remove this unnecessary IPI on the
free path.

Patch 1 fixes a bug discovered by sashiko: a task can migrate between
the local ISB and the IPI broadcast in flush_icache_range(), leaving
the broadcasting CPU without a context sync.

Patch 2 does the batch IPI.

Patch 3 removes the unnecessary IPI on the free path.

IPI broadcasts before and after this series:

                                before  after
  ----------------------------  ------  ------
  load a prog with N subprogs   N       1
  free it                       N       0
  struct_ops map with M progs   M       1 per image page
  update of a trampoline        1       1

N counts the main function.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  in a loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU      10464    5449
  32 vCPU      15305    5474
  64 vCPU      24725    5657

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU      19552   10040
  32 vCPU      26080   13745
  64 vCPU      35146   14333


- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.


avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        356     158
  32 vCPU        620     236
  64 vCPU       1373     395

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        451     216
  32 vCPU        789     326
  64 vCPU       1593     480

- cbpf filter churn: cpus/2 processes attach a cBPF filter to 256 sockets
  and close them in a loop for 20 sec, while one more process attaches a
  filter every msec. Measure the setsockopt(SO_ATTACH_FILTER) latency of
  this once-per-msec process.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        171     143
  32 vCPU        276     242
  64 vCPU        442     415

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        364     207
  32 vCPU       2586     679
  64 vCPU       5353    1102

v2:

- Fix migration between isb and remote cpu synchronization (sashiko)
- Switch per-struct_ops IPI to per-page IPI for struct_ops (Alexei)
- Append benchmark numbers (Alexei)

v1: https://lore.kernel.org/bpf/cover.1796545068.git.xukuohai@huawei.com/

Xu Kuohai (3):
  arm64: cacheflush: Avoid migration between ISB and sending IPIs
  bpf, arm64: Batch instruction sync IPI for prog and trampoline images
  bpf, arm64: Remove instruction sync when invalidating freed image

 arch/arm64/include/asm/cacheflush.h    | 35 ++++++++++++++++++++------
 arch/arm64/include/asm/text-patching.h |  3 ++-
 arch/arm64/kernel/patching.c           | 32 +++++++++++++++++++----
 arch/arm64/net/bpf_jit_comp.c          | 20 +++++++++++++--
 include/linux/bpf.h                    |  7 ++++++
 kernel/bpf/core.c                      |  8 ++++++
 kernel/bpf/dispatcher.c                |  1 +
 7 files changed, 91 insertions(+), 15 deletions(-)

-- 
2.43.0

