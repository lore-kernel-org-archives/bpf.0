Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921847;
	b=dYBeO3+J+EN4qfsm++FdZkmBZ1HKSQxfxAaQ0O82Mno3wPMABZDy4GrLRcTgVlXcsHdB
	 A/sshx44gOwXMggQQo45tiX1N5Q2fwPTnE4AJWjJ4vq+8T1Q2u80D8VpHIR+8zHlb+8Ks
	 mwcISiaLh9OT/RM11yzuAy5xjvUI3E+J/Jx2yDgg7injbt8p6LRRqadZjdlB0HpRnFM4I
	 GAb/UzozLq2Ts1Fl+lF2LLGtRTEq75CAExuBX3g+zMJLR7eMC1lW3EbhtGZYq5gNMIfPA
	 /lZF/0FnaIk8hqZpwGcWRjWEF1uE08f8VOd5jrccOSzWAGxyIpAPcFMUI9dyHeNwUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921847;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oT2CvWqCYzYIFqJrbjuFTCfDSk5pyw8lO2zMoPa+xmI=;
	b=b2LhYgtHJj0tiyuyKQnRZFuf0Ls9+0r/Z2MCZXNwzfbrFgjvcBmCed8aKwf10C0N+ziX
	 hwsG6sRCEctnhlOO7ymYozO+5hOUQtVcIoK9evWqXqSnxSBOHVgOLUdNkgllr1dgdA5e4
	 Wo7Pwr2wqxSolN/NW752w/5bo1fkmax6fbJYWEk+hKF46qXVpeBM+0u/EIIKtdaK++N8j
	 Jcs+Vpa9fJNJywZ2a3ANEpaZIULcSsEiwA2hShqmuA/YqIc3LKNHPGGedCM/57rgkgZj7
	 Kc3oU3JJZCrYFGNUNEtv50OJhSJN76X5Pg+e2acuD0nOCSXgqmcjDfYtK7VVGmSafpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E12606A31A;
	Thu, 10 Dec 2026 16:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jlf4c001Yz1yRt;
	Fri, 11 Dec 2026 00:56:47 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id F14B140561;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S3;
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
Subject: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration between ISB and sending IPIs
Date: Thu, 10 Dec 2026 16:29:57 +0000
Message-ID: <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgD3LZXt2RprosU8Ag--.18013S3
X-Coremail-Antispam: 1UD129KBjvJXoWxZF4xJr1DXFyUJw4xWr1Dtrb_yoW5AF47pF
	Z3uws8tr4kWFyIk343JF42qryrZ34kJayfta43t34avw1YvFyjgrn3Kw1xXr1rZrZ5WF45
	ZanFvr98uFyDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
	0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUn89
	N3UUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

flush_icache_range() ends its cache maintenance with a local ISB in
caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
other CPU refetches the text. The task can migrate between the ISB
and the IPI broadcast. In this case, the CPU that broadcasts the
IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
sender. It can execute stale instructions it fetched before.

However, migration between the writing of instructions and calling
flush_icache_range() is safe. D-cache coherency carries the dirty
line to the point of unification, and the I-cache invalidation makes
the new instructions visible to every CPU, so it does not matter if
the CPU that performs the maintenance differs from the CPU that wrote
the text.

Disable migration across the ISB and the IPI broadcast.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/bpf/sashiko-outbox-252337@kernel.org/
Fixes: 3b8c9f1cdfc5 ("arm64: IPI each CPU after invalidating the I-cache for kernel mappings")
Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/cacheflush.h | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/cacheflush.h b/arch/arm64/include/asm/cacheflush.h
index 382b4ac3734d..bacbda9e4afc 100644
--- a/arch/arm64/include/asm/cacheflush.h
+++ b/arch/arm64/include/asm/cacheflush.h
@@ -10,6 +10,7 @@
 
 #include <linux/kgdb.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 
 /*
  * This flag is used to indicate that the page pointed to by a pte is clean
@@ -83,6 +84,17 @@ extern void sync_icache_aliases(unsigned long start, unsigned long end);
 
 static inline void flush_icache_range(unsigned long start, unsigned long end)
 {
+	/*
+	 * Disable migration so the CPU sending the IPIs is the one that
+	 * executes the local ISB. Migration between writing instructions and
+	 * calling flush_icache_range() is safe: D-cache coherency ensures
+	 * the dirty line is cleaned to the PoU, and the I-cache invalidation
+	 * makes the new instructions visible to all CPUs, so it does not
+	 * matter if the CPU that performs the maintenance differs from the
+	 * CPU that wrote the text.
+	 */
+	migrate_disable();
+
 	caches_clean_inval_pou(start, end);
 
 	/*
@@ -97,12 +109,12 @@ static inline void flush_icache_range(unsigned long start, unsigned long end)
 	 * just means that KGDB will elide the maintenance altogether! As it
 	 * turns out, KGDB uses IPIs to round-up the secondary CPUs during
 	 * the patching operation, so we don't need extra IPIs here anyway.
-	 * In which case, add a KGDB-specific bodge and return early.
+	 * In which case, skip the extra IPIs.
 	 */
-	if (in_dbg_master())
-		return;
+	if (!in_dbg_master())
+		kick_all_cpus_sync();
 
-	kick_all_cpus_sync();
+	migrate_enable();
 }
 #define flush_icache_range flush_icache_range
 
-- 
2.43.0

