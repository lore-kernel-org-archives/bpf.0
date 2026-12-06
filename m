Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550678;
	b=RgRcCcMN5x1ME4cH+skHjTn/DlDiYx0AKRC6GyJIcv54JEsqqHeriOgLY7cMtOVrVlI/
	 ovwfj6yzEmzpjKk/cijI86PpWcDw5zgilM7Wzd3yAlf1FkuSHZt+dTj24pgzoQ3fhu4xq
	 88M+aKsfsWRlaXvXwee5lDcLcI7j074QxmU5utIsFuhvJAahpaBr0Y4487w4wwccv9D7V
	 yXMP51LCsmkVDuWsTJ2MLEZtw+wqbSWIyNr7VkvL3FrYpcbCh1ANmknJDGNfbET+bHYtf
	 o/Lx9M8TS4KlmWBc3AghfrEJfbkB4AWWTfP5i5OjnsZFNhuyGVxviYRw0m/6Hwu321w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550678;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=89XYv769Yxtn/5+Wukn5ViB/rTScBnfcJPCLCBXEAOI=;
	b=DoSixlFMh1RHCI/MM9nJUx4Ro9NUZVugQLhpLvdoMMVQdXCMQkjA84F8fi9T/PRjchfE
	 tZyrje7a07HSWot1S1NzL5vmO4hCdimDKIB7P3U7zoQo5xeMOSyd2c7lFQmg9DXNVcUd0
	 nLXk2IfST4dDLg+Sjpl8VOQUHLXNkEGPdtqVfNnIgqavvmwg3d0NsBw3A0+2joiYZdIJG
	 bJVbGkSjfqPq+FJIPtDVZBLUZdxgY4YWrOSerxn0+7tqCFxn10VrTd7QNtMZeFyTb+8sW
	 QCGaUhEXEyPGs4y3R2AUM6rVjv5oZ3mNItvr6eOky1MpeldNb6p3NwEiZMUR5IymQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76544606A322;
	Sun,  6 Dec 2026 09:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76544606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jj0pq3QFvz1rqZZ;
	Sun,  6 Dec 2026 17:50:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 6746940963;
	Sun,  6 Dec 2026 17:51:06 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3IJcJMBVrHN8IAA--.22494S2;
	Sun, 06 Dec 2026 17:51:06 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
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
	Mark Rutland <mark.rutland@arm.com>
Subject: [PATCH bpf-next 0/6] bpf, arm64: Reduce instruction sync IPIs
Date: Sun,  6 Dec 2026 09:23:41 +0000
Message-ID: <cover.1796545068.git.xukuohai@huawei.com>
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
X-CM-TRANSID:cCh0CgA3IJcJMBVrHN8IAA--.22494S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyfAF17ArWxArW7CF47twb_yoW8GrWrpF
	4kA345AFWjgrZ7u343Jw4Iva4fKa1kGr4UGFW7Gw1rK34Yvr9FgF1rKr43ZFZxGrnrCr4I
	qFyj9r15Wa47A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvab4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02
	F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4I
	kC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7Cj
	xVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyT
	uYvjxUF1v3UUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
program with multiple subprograms can trigger this synchronization
once for every subprogram during loading.

So defer instruction sync until all JIT images have been created and
the program is ready to execute. Apply the same approach to trampoline
creation so struct_ops can sync multiple trampolines with one IPI
broadcast.

Also remove the synchronization performed when invalidating freed BPF
image, since the memory is no longer executable and new code is
synchronized before it can run.

Xu Kuohai (6):
  bpf: Defer instruction sync to the end of load time
  bpf: Defer trampoline creation instruction sync
  arm64: patching: Add nosync helpers for instruction copy and set
  bpf, arm64: Defer JIT instruction sync
  bpf, arm64: Defer trampoline creation instruction sync
  bpf, arm64: Remove instruction sync when invalidating freed memory

 arch/arm64/include/asm/text-patching.h |  2 +
 arch/arm64/kernel/patching.c           | 63 +++++++++++++++++++++++---
 arch/arm64/net/bpf_jit_comp.c          | 22 +++++++--
 include/linux/bpf.h                    |  6 +++
 kernel/bpf/bpf_struct_ops.c            |  4 ++
 kernel/bpf/core.c                      | 17 ++++++-
 kernel/bpf/trampoline.c                |  3 ++
 net/bpf/bpf_dummy_struct_ops.c         |  3 ++
 8 files changed, 108 insertions(+), 12 deletions(-)

-- 
2.47.3

