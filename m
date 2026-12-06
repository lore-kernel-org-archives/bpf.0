Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550677;
	b=iAVl5o0m4QrFeS5tQpgl1bFyi9ZCEog840v31zVtR2f0F1Ra4hUaK+XOSK4cIHkeMbOH
	 I2jmNRbQbe+ikn/bZmbM7reSk7O6lCVP4Hwc4iB8w5mnZNmWB7ffEc2HYck9NWss0h/nC
	 t0wS0AzlKX6PVh2DXGO9LT4O83y//OQkESxig3iGwjAT1vNQkkekM5vuxPZvYCZdWXDvE
	 jTB02B0mmbzluluhWvQTSUklfFBDKL+YzpaLKgtPz6Lc47Z6vwWSxV2sNo+Pz40FKe98s
	 9MtRnIcoaG1vQRUOXA8ljYrDmWfZnT/TwW4DFLjBTlBs30yeC2QWI29JLRjfQNuPf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550677;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=X92MoX7KeboXIsnA07silZq+y4qKse9dUJR03aCvTQU=;
	b=BIY+nPvzZcIZgJ9FHq/2VUxIcqKCV+ktTMBxl0OjvBtMH+xfmGMVOjxG9VKu9o2A+loE
	 8/9GuHdnJRctlg/Lq67pelIQBiCc/SD7ky8uuBz2mdJDyaS3v0JIeiuxRIwzS02oYIFSw
	 EQlcGY/kzosiLhB1NFhHSC3YJ4Sxi+fVjmn87t4Dx09GQ+TGehBpvvGIKDwLWC1v9BNOG
	 +uOm5YWd7Ijk0+mjqg9IZOYQIOvwnfVpR+nHFV99gSm69iLpBTazyPv8BLXPO/yVp23W1
	 H6pVvHSBK51Sx2bMV+j5fvGRSUSnRZphZD61ilZGgFd4/0l3CWJrEFefNH2sX3Iq7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7971E606A32F;
	Sun,  6 Dec 2026 09:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7971E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jj0pq3r6jz1yTw;
	Sun,  6 Dec 2026 17:50:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BADD140576;
	Sun,  6 Dec 2026 17:51:06 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3IJcJMBVrHN8IAA--.22494S6;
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
Subject: [PATCH bpf-next 4/6] bpf, arm64: Defer JIT instruction sync
Date: Sun,  6 Dec 2026 09:23:45 +0000
Message-ID: <190c80959b4e35c8eadaa06dd0ed199c9500ebb4.1796545068.git.xukuohai@huawei.com>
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
X-CM-TRANSID:cCh0CgA3IJcJMBVrHN8IAA--.22494S6
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyxZryktr1DJF1kKF4xtFb_yoW8XF17p3
	Z5uF98Aw4Dur4furyfXa1UZF15Grs2qFy7Wa9xGayYkas0vryxXF93K3WUuFWYyryxCw4F
	vFyDtFW3CF18Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
	Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
	rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
	AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F4
	0Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC
	6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxV
	Aaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07UZTmfUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Override bpf_arch_text_copy_nosync() and bpf_arch_text_synchronize()
on arm64 to enable deferred instruction sync for JIT. Also switch the
JIT error path to the nosync text copy.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/net/bpf_jit_comp.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 3ac287580d22..76d25947ace6 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -3231,8 +3231,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		prog->jited_len = 0;
 	}
 	if (header) {
-		bpf_arch_text_copy(&ro_header->size, &header->size,
-				   sizeof(header->size));
+		bpf_arch_text_copy_nosync(&ro_header->size, &header->size,
+					  sizeof(header->size));
 		bpf_jit_binary_pack_free(ro_header, header);
 		/* The private stack goes with the image, see out_off */
 		ro_header = NULL;
@@ -3288,6 +3288,18 @@ void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return dst;
 }
 
+void *bpf_arch_text_copy_nosync(void *dst, void *src, size_t len)
+{
+	if (!aarch64_insn_copy_nosync(dst, src, len))
+		return ERR_PTR(-EINVAL);
+	return dst;
+}
+
+void bpf_arch_text_synchronize(void)
+{
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
-- 
2.47.3

