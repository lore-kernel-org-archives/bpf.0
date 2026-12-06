Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550678;
	b=yXwK0EnEhiDMQXP5t2hyJgt+m79xkIEZypIoK5UfJfFH+ddHYif1dlpkMp/fDBcrX2kX
	 nY5L7X6TrxdABAkkyK2ypfEDEl8q8UV7fmQFXPqKbDzYngTP5fCWOCb2F7uUalkV2zQUm
	 GfQb8ex8NypYT0lErGSErOUJTdWVdZLFcxUaR79UIhP3sziZWzUQ4/1FBvoXvuSHQjtKW
	 oxzzAqA6lq3qenus4WT60pRVVEga83yUoZSK6KaAVAkVagt028rOIBjbfvGwC66e2lKb1
	 eL+VSlJAy7lfAjImZyiHk1nGCkcmIeMCrXhAyJoyVSCPqfQDGHDkWZRZDWjjga/xAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550678;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=i/i5KtlDuMGsdW6DLgzjhDRAPvhZKOcKA/PIVfHvkI8=;
	b=zx1juqTFpNlTge6I8X0T3dk7SYs74fgdBq3qOJjxqpkGbdZbE9EbN/Cl9+f5VWIKTPPv
	 YlzpENsORbaBbKCrw8ovWTMVCNvFmd7D22BPYYVRHndYlrx9A9XVNxen+7fuBxG+cRiS3
	 hlic/eAcsYgOAxW1k6E7yg0LUoPAoSAeLiKoqDjXxQ6txzNZfE9wKOWGBNWLmR0CPAR71
	 UaD1BywznGDpzarDpuA2fI5YNAxndFvqy0f0Wzkvrbf1e5fTlTkvZYGapu2QtUJMZdUin
	 FDDnm+nF5t3YWiTdV3dXSmesD9GNijB8prF71anIbRrnAbC58yNsNam8HMuVo5Btqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E0C606A321;
	Sun,  6 Dec 2026 09:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jj0pn5v1Jz1c0Tk;
	Sun,  6 Dec 2026 17:50:41 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 8B1474056E;
	Sun,  6 Dec 2026 17:51:06 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3IJcJMBVrHN8IAA--.22494S4;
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
Subject: [PATCH bpf-next 2/6] bpf: Defer trampoline creation instruction sync
Date: Sun,  6 Dec 2026 09:23:43 +0000
Message-ID: <5a76a96263b44ce58f9abd05943e79a9079504c8.1796545068.git.xukuohai@huawei.com>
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
X-CM-TRANSID:cCh0CgA3IJcJMBVrHN8IAA--.22494S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCr4rury8Aw15AFW7Ar1rtFb_yoW5Ww4xpF
	4DCry3CF40qrs8uFy8Xa18ZF1a9w1kZ34UGFWUG34FkayYqr97XF10gr13Z34YgrsI9F1f
	ZFnY9rZ09a47Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_Wr
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UC
	ZXrUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Like JIT, instruction sync is performed at trampoline creation time.
For struct_ops, which creates multiple trampolines at once, only the
final sync is needed. Defer the instruction sync to the time before
the trampoline is registered or linked, and document the requirement
on arch_prepare_bpf_trampoline().

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 include/linux/bpf.h            | 4 ++++
 kernel/bpf/bpf_struct_ops.c    | 4 ++++
 kernel/bpf/trampoline.c        | 3 +++
 net/bpf/bpf_dummy_struct_ops.c | 3 +++
 4 files changed, 14 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 058630e00dda..7bceb2a34757 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1406,6 +1406,10 @@ struct bpf_tramp_run_ctx;
  *      fexit = a set of program to run after original function
  */
 struct bpf_tramp_image;
+/*
+ * NOTE: The caller must call bpf_arch_text_synchronize() before executing or
+ * publishing the generated trampolines.
+ */
 int arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *image, void *image_end,
 				const struct btf_func_model *m, u32 flags,
 				struct bpf_tramp_nodes *tnodes,
diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index 6ac596c156c2..fee3280b680a 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -1133,6 +1133,10 @@ static long __bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 			goto reset_unlock;
 	}
 
+	/* Synchronize all member trampolines before handing them to the subsystem. */
+	if (st_map->image_pages_cnt)
+		bpf_arch_text_synchronize();
+
 	if (st_map->map.map_flags & BPF_F_LINK) {
 		err = 0;
 		/* Let bpf_link handle registration & unregistration.
diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index 619297eae8c1..17656a548769 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -794,6 +794,9 @@ static int bpf_trampoline_update(struct bpf_trampoline *tr, bool lock_direct_mut
 	if (err)
 		goto out_free;
 
+	/* Synchronize the trampoline image before publishing it. */
+	bpf_arch_text_synchronize();
+
 	if (tr->cur_image)
 		/* progs already running at this address */
 		err = ops->modify_fentry(tr, orig_flags, im, lock_direct_mutex, data);
diff --git a/net/bpf/bpf_dummy_struct_ops.c b/net/bpf/bpf_dummy_struct_ops.c
index c724a6bc7b80..001c42816aa8 100644
--- a/net/bpf/bpf_dummy_struct_ops.c
+++ b/net/bpf/bpf_dummy_struct_ops.c
@@ -186,6 +186,9 @@ int bpf_struct_ops_test_run(struct bpf_prog *prog, const union bpf_attr *kattr,
 	err = arch_protect_bpf_trampoline(image, PAGE_SIZE);
 	if (err)
 		goto out;
+
+	bpf_arch_text_synchronize();
+
 	prog_ret = dummy_ops_call_op(image, args);
 
 	err = dummy_ops_copy_args(args);
-- 
2.47.3

