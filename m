Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226070;
	b=2lzxt6Mn3CTEnIkEqlugpaVpRbS7uN9XWVBRcT+bAwkmRrWUkIhjVkDLxElx33+56+mO
	 tScOdeL78zVo/mRoa7GfT6YUs1WTAWIezhxyMAr8lvrL2mQl/lOHR0Hcuiltu46M2dNuu
	 hdN394bzjTavqtAfQGccU84MoNRp3JdHvx4zzAIA4xly+Moioc3FQrbXF+SQWzuU7NVyY
	 mTw33Wd57nT8Nl3knKK8w9K1lIAmlHlyy2Lj0XlzhF0DFKkQChf6AJF0488YREsDe/nWh
	 QUr2lkwUPl6w6vId1fSqsxt5R7/DdetO9emnRMSP908WDEDs43C9YnmOVaKm6QpE7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226070;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WpAHH219q/0ZaDYUxzEpu7NiG3j4Nuqxe0G5YkHZmQE=;
	b=q8JPKij4hOjkZ/gCfS8R21tpS7KYexMnxj3Pc65TNHF183dEk4nvSrdRg2OT15UP/6ds
	 gVIrnYDiptWMf0lp0UkkV4wPVuIfIB4OCZrL+xH3UqmMSqg3LcgJikPztQ8wDNqHFcis/
	 hyH5GWMk8uaW8U/7BZv/j56iZEtB4j/5FPCE6I5GGk15h3BMuMI0twsYF5crBJMvNHxFm
	 Jgjxjhqw1iVojDa0en1q+1s3gQrxdc2q7fnr8rM/h5teK9Yk3meoRD1kQT37i4GwK9OTO
	 b8HoGVgUC4Qx5YFgw0jElDaVYKB2BUBuq/sRs0aDkSgm1bOWdU2lOkOBAEHEgaxjEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482AC606A33B;
	Wed,  2 Dec 2026 15:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482AC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jfhmX6jLXz20TN;
	Wed,  2 Dec 2026 23:40:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 5D01C40AC2;
	Wed,  2 Dec 2026 23:41:01 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgCHwvEMPBBrPGq3Gg--.16731S3;
	Wed, 02 Dec 2026 23:41:01 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 1/3] bpf: Move bpf_arch_text_invalidate() out of pack_mutex
Date: Wed,  2 Dec 2026 15:13:47 +0000
Message-ID: <8eca5da12269d64986653a069f02f07fc15720eb.1796223449.git.xukuohai@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796223449.git.xukuohai@huawei.com>
References: <cover.1796223449.git.xukuohai@huawei.com>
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
X-CM-TRANSID:gCh0CgCHwvEMPBBrPGq3Gg--.16731S3
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyftry5Cw4rCry7ZryxKrg_yoW8CFyfpF
	n8Kw1rt392gFW3WrnrGr4xZFW5Gws3WF1xGay7JF18G3Z0vrnIgFyI9ay3Kr43Kry8Ca1r
	Z3Wa9FsIv34UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	WUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jehFxU
	UUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

bpf_prog_pack_free() holds pack_mutex across bpf_arch_text_invalidate().
On arm64 the invalidation sends an IPI to every CPU, and waits for each
of them to complete. The wait is preemptible. When the freeing task is
preempted there, it keeps the lock, and the waiters, in either the free
or the alloc path, wait until it is scheduled back and releases the
mutex. This can cause a significant lock convoy on busy systems.

Since the bits of the chunk are still set at invalidation time,
nobody can take the chunk, so it is safe to move the invalidation
out of the mutex.

On an arm64 host busy loading seccomp filters for Firecracker
sandboxes, moving the invalidation outside the lock reduced the
p99 startup latency from 2.79 s to 170 ms.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 kernel/bpf/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 32a267656c0e..f43c512d3cc5 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1335,13 +1335,20 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	if (WARN_ONCE(!pack, "bpf_prog_pack bug\n"))
 		goto out;
+	mutex_unlock(&pack_mutex);
 
-	nbits = BPF_PROG_SIZE_TO_NBITS(size);
-	pos = ((unsigned long)ptr - (unsigned long)pack->ptr) >> BPF_PROG_CHUNK_SHIFT;
-
+	/*
+	 * The bits of this chunk are still set, so nobody can take the chunk
+	 * or free the pack, no need to hold the mutex.
+	 */
 	WARN_ONCE(bpf_arch_text_invalidate(ptr, size),
 		  "bpf_prog_pack bug: missing bpf_arch_text_invalidate?\n");
 
+	mutex_lock(&pack_mutex);
+
+	nbits = BPF_PROG_SIZE_TO_NBITS(size);
+	pos = ((unsigned long)ptr - (unsigned long)pack->ptr) >> BPF_PROG_CHUNK_SHIFT;
+
 	bitmap_clear(pack->bitmap, pos, nbits);
 
 	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-- 
2.47.3

