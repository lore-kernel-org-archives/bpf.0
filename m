Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550678;
	b=Wc+yx6xunIqNysUNaBiwes/qeQA19oIvPqF6xcyoHLb3k+OhlHBIkVsy6BSf8ktUpGNE
	 CYi3DMCMilEsmNfWNRw7DYhKQQHXkBpW8/swmFQsnEJ3gyUDadW3KXI5YxqjqCpA4Z9tA
	 /qBbGTJYETieyuvXzDJ8/8ocohN+7YhLju180nCJf7injhM3wF5BPH6TZfTwIZNSGxfyA
	 N6lXS53pv9C4U54yfNe1GeCLLxhsjCgfCF7cTxr8Ppv0gsneHKCsAY/ZNWsENP8wIW+q9
	 eDbPo14N/I4KhqsnYa0r1ALekC4eG+ZF37owVwcO9TSDM+TF4t9jcCm+9glXgDou9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550678;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=R4G2M0joxB5KNtewScTtaALVEg2ZDNSEdiaZ24O33JA=;
	b=ROGgVN/xiN18is6QXX8VKqN5l7ZZDXZ+t5SbF7eNE5UnQV5/M8PnRvk8O+5vM6nMYeOZ
	 Lqoz1rjMr79iTbSWtzS8dnPAxgVKcrSx4nzCQwtZiZA64+GB7GikWRqD7xhSKxbo+9uLc
	 KEcXkAXZnfMgNGyx+2PDttJmvFE4xWwuo203Qj1D9I73kPg8MfQv4j8XP/9gLih7Nl6gG
	 FpxYV5A5dZUenJDhMmDxm2hdX0qkevSrrdeHFzk6gNpVr/0MKmoeiX+euYomcb74XbrT/
	 dUPnZMJBhMYPd1b7ZJ0zICsBANnjG5sGbPQeGcPbDAwTCGRLG4FbFAg2pzY85HsS7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77146606A324;
	Sun,  6 Dec 2026 09:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77146606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jj0pq3sb5z1rqrT;
	Sun,  6 Dec 2026 17:50:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 75D2640960;
	Sun,  6 Dec 2026 17:51:06 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3IJcJMBVrHN8IAA--.22494S3;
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
Subject: [PATCH bpf-next 1/6] bpf: Defer instruction sync to the end of load time
Date: Sun,  6 Dec 2026 09:23:42 +0000
Message-ID: <6a70b4a4ee0923fb8e580d2ada7f56848d3f84e2.1796545068.git.xukuohai@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796545068.git.xukuohai@huawei.com>
References: <cover.1796545068.git.xukuohai@huawei.com>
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
X-CM-TRANSID:cCh0CgA3IJcJMBVrHN8IAA--.22494S3
X-Coremail-Antispam: 1UD129KBjvJXoWxur17WFWxCw48GF4UuFyrCrg_yoW5Xr1kpF
	1DCa45AF4kur45u3s7JF48Zr13Grs7XFyxGa9xGa47A34Yvrn7ta1kWF4jqF90qr17Cw1F
	vryqgF9xuw1UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_Wr
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jn
	pnQUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Instruction sync is currently performed at JIT time. For a program
with multiple subprogs, this means one sync per subprog JIT, while
only the last one is needed. Instruction sync is a heavy operation on
some architectures, like arm64, which broadcasts IPIs to all online
CPUs to flush the pipeline.

So defer instruction sync to the end of load time. Two weak functions
are introduced for architectures to override:

- bpf_arch_text_copy_nosync(): Copy JITed text without instruction sync.
- bpf_arch_text_synchronize(): Perform the deferred sync.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 include/linux/bpf.h |  2 ++
 kernel/bpf/core.c   | 17 ++++++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f8d419fd824..058630e00dda 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4505,6 +4505,8 @@ void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void *bpf_arch_text_copy_nosync(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 4249abbf6ae4..e3b7879992c7 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
 
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Synchronize instructions for all online CPUs */
+	if (prog->jited)
+		bpf_arch_text_synchronize();
 }
 
 /* The jit engine is responsible to provide an array
@@ -1559,7 +1563,8 @@ int bpf_jit_binary_pack_finalize(struct bpf_binary_header *ro_header,
 {
 	void *ptr;
 
-	ptr = bpf_arch_text_copy(ro_header, rw_header, rw_header->size);
+	/* Synchronization is deferred to bpf_prog_jit_attempt_done() */
+	ptr = bpf_arch_text_copy_nosync(ro_header, rw_header, rw_header->size);
 
 	kvfree(rw_header);
 
@@ -4072,6 +4077,16 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return ERR_PTR(-ENOTSUPP);
 }
 
+void * __weak bpf_arch_text_copy_nosync(void *dst, void *src, size_t len)
+{
+	/* Fall back to sync copy if the arch does not override this hook */
+	return bpf_arch_text_copy(dst, src, len);
+}
+
+void __weak bpf_arch_text_synchronize(void)
+{
+}
+
 int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 {
 	return -ENOTSUPP;
-- 
2.47.3

