Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300395;
	b=iEH5/HV3hHl8IJOOwYxAUjbtsUmpVof7N3mz7kUkf2pQebT/ZViG3uLengnL8UO1vxUO
	 +j5mc5rmkVtahP/jIemlcKx11TxhqtuYzfQMXm1TgZVkasQzlitdoe94qk09MiOVB8K7s
	 q4IDlhOVDDOjRVIpFacU6o4MUhWJ7dS3uyaZN0DermNvvYf6xaxd5k31rjVtmEH9+Kh3J
	 goEDtFFJ63i+PV0m8Yg/XqKI6T1IJ6om0ppeMWhaHLeCEQZ5bMQmvksPvwY0ynp9OOdWH
	 4SiBEWrb/055DNoyVa7ibw0YpAp8nILgYj8KUwicaPjhEgTwxPC+gD+BTg3UCjTCkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300395;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=p+Y7mpaEIm/ak6xtmDXpdnz3xwwwPkz7Vb6PWccdKUc=;
	b=BU+bT0EB9At93ul1prZ3fS6GRwPxTzvhNSiC6bc5XXWAgIDr9xOxs47Agti+nPxSmsvw
	 8LDz7BXDH6XhGSp8Dbgq/m22k6n8rc5nYBkpxvs1CiSxcUOu784z0OmV9xuCZllSboc9T
	 8mV998cEd/1ey4m0ErgI1tf5shPBvHwrMxJu8rsdqFh3Wc0nlq4zVEU7gSgsnO9BxYj8w
	 EE7AI2ar6SSsdjJX04ym+bT2RrPfKjQQ1z6/gcbd7YqQ0SLFbP2w9a+k3NKihleVNKKM8
	 JIxjxR13Q1jlkAtBIxUWEp65mZr5ceXq1E80G84ld/bACkIgXQNAZiiF7mMXEVRw8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AF6606A31D;
	Tue, 15 Dec 2026 02:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jpL4G6CGFz1ypj;
	Tue, 15 Dec 2026 10:05:50 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BF6CB40715;
	Tue, 15 Dec 2026 10:06:29 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgDXvpWkoCBrDUd7BA--.2665S2;
	Tue, 15 Dec 2026 10:06:29 +0800 (CST)
From: Pu Lehui <pulehui@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Pu Lehui <pulehui@huawei.com>,
	Pu Lehui <pulehui@huaweicloud.com>
Subject: [PATCH bpf-next] bpf: Drop rcu_work from struct bpf_prog_aux
Date: Tue, 15 Dec 2026 02:11:24 +0000
Message-Id: <20261215021124.3640150-1-pulehui@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:cCh0CgDXvpWkoCBrDUd7BA--.2665S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF1rtFWUCF47WF15Ww45Wrg_yoW5CrW3pF
	Z8J34UAr4UWr4UWr4kJa1jvry3KF42g34rGrWUG34F9ryFqryvg3WkCFsYyF1Y9rWkGr1f
	Z3ZrKrnxJ340v3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Y14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/

From: Pu Lehui <pulehui@huawei.com>

Commit 4eaf4d71b91a ("bpf: Keep the symbols of a program until it has
ended") added `struct rcu_work rwork` to the anonymous union in `struct
bpf_prog_aux`. On 64-bit architectures without lockdep, `struct
rcu_work` is 56 bytes compared to 32 bytes for `struct work_struct`,
growing `struct bpf_prog_aux` by 24 bytes.

In `bpf_prog_free_deferred()`, the program's last reference is already
gone, there is no concurrent requeueing, and nothing ever calls
`flush_rcu_work()` on `aux->rwork`. Drop the unnecessary `rwork` member
to reduce `struct bpf_prog_aux` size, and reuse the existing `aux->rcu`
and `aux->work` fields by calling `call_rcu()` and scheduling
`bpf_prog_free_images()` on `bpf_prog_free_wq` in the RCU callback. This
follows the same union reuse pattern already used by
`__bpf_prog_put_noref()` and `bpf_prog_free()`.

Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 include/linux/bpf.h |  1 -
 kernel/bpf/core.c   | 15 +++++++++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..40335120ba8c 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2073,7 +2073,6 @@ struct bpf_prog_aux {
 	union {
 		struct work_struct work;
 		struct rcu_head	rcu;
-		struct rcu_work rwork;
 	};
 	struct bpf_stream *stream[2];
 	spinlock_t st_ops_assoc_lock; /* protects st_ops_assoc */
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index dc000a6e137f..663808b39ce8 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3645,7 +3645,7 @@ static void bpf_prog_free_images(struct work_struct *work)
 	struct bpf_prog_aux *aux;
 	int i;
 
-	aux = container_of(to_rcu_work(work), struct bpf_prog_aux, rwork);
+	aux = container_of(work, struct bpf_prog_aux, work);
 	for (i = 0; i < aux->func_cnt; i++) {
 		/* We can just unlink the subprog poke descriptor table as
 		 * it was originally linked to the main program and is also
@@ -3666,6 +3666,14 @@ static void bpf_prog_free_images(struct work_struct *work)
 	}
 }
 
+static void bpf_prog_free_images_rcu(struct rcu_head *rcu)
+{
+	struct bpf_prog_aux *aux = container_of(rcu, struct bpf_prog_aux, rcu);
+
+	INIT_WORK(&aux->work, bpf_prog_free_images);
+	queue_work(bpf_prog_free_wq, &aux->work);
+}
+
 /* Nobody calls the function any more. The image goes with the owner */
 static void bpf_prog_kallsyms_del_entry(struct bpf_prog *entry)
 {
@@ -3713,11 +3721,10 @@ static void bpf_prog_free_deferred(struct work_struct *work)
 	if (aux->dst_trampoline)
 		bpf_trampoline_put(aux->dst_trampoline);
 	/* The symbols are looked up under rcu_read_lock() */
-	INIT_RCU_WORK(&aux->rwork, bpf_prog_free_images);
 	if (ksyms)
-		queue_rcu_work(bpf_prog_free_wq, &aux->rwork);
+		call_rcu(&aux->rcu, bpf_prog_free_images_rcu);
 	else
-		bpf_prog_free_images(&aux->rwork.work);
+		bpf_prog_free_images(work);
 }
 
 void bpf_prog_free(struct bpf_prog *fp)
-- 
2.34.1

