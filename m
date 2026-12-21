Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844905;
	b=JuPyRIW57JAyAcCQ8i6eAwbTtBXug3ZbAA8nFH1YHTiPwvc4KeH9pV8xB+DHwEJrBdm7
	 3k7xlBPGxORTKfWsi1EQymWJ1DtuYjNtnNMCHGyTzPdLrKq3XnQKl10tWIZA8XMJhnFbu
	 ngpznnKCdWfGWyaMmlQUmCLZg76I6gfEWm8TDbvea9sX/ctez6n5es2B6owCQqkRrJ1FJ
	 mUnstq6QUX8XJyxoOUgiazahGb4Y8ytwKc3wxVSTzA9XWgi4JL4Dfkz9Tr0tJevS5cpGx
	 0kVxUrhMHQVlzH8NQVUYIe2LDMBSLQtZiW/O8LnMczDrLUnpY/xAfRiguma7ekECOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844905;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ucxVh2WpQfFgNm9fNpPhXL6QOjtQedqcfaFjkii0UOo=;
	b=fjZ1xzC4rxuH2i+oSNNUsf0eNlOJnZBxGGlBlwLktppQ0/1wEZoI7Tx+iIZpOQ372uyc
	 y2K1jXkJJmTzlTdjA1jHMSDrUgmMad/Zt7R/9vckL8CRNCPqnSQteg58fSEGbs2+s8dYx
	 KW+9LdK/X6hmYNim/C7UdlGmimYIv0FLp1aXVieoYQz2TTsuA3jlZPyiLSglyZlJGuGAG
	 tXu30U3kCUqt2DpKCc4z7Nm3tbM4hpYfrRR+3cp33IrKK7ZeNcgbZh4KcTRzHTsFwe+kM
	 N1a1pahXx19t7Xonv8REYk6fHnG6uriHTMKhla+UBiU0Kv37RuQv2z54TiPiHzsnsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22827606A332;
	Mon, 21 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22827606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ebb088defd1f11f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:26b5b0e2-ca5f-49d0-a87d-5375d83141b4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:5a1f48b46403b77c289ee33194c17bbe,BulkI
	D:nil,BulkQuantity:0,SF:102|136|850|865|898,TC:nil,Content:0|15|50|99,EDM:
	-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ebb088defd1f11f19a56ed5b684f684d-20261221
X-User: lianyangyang@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lianyangyang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 125538766; Mon, 21 Dec 2026 17:21:36 +0800
From: Yangyang Lian <lianyangyang@kylinos.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	Yangyang Lian <lianyangyang@kylinos.cn>
Subject: [PATCH] LoongArch: BPF: Advertise JIT support for kfunc ret_reg_pair
Date: Mon, 21 Dec 2026 17:21:12 +0800
Message-Id: <20261221092112.602204-1-lianyangyang@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

The verifier rejects a kfunc returning more than 8 bytes unless the JIT
declares support for the R0:R2 return register pair. LoongArch already
satisfies the ABI requirement: BPF_REG_2 maps to A1, which is the second
integer return register per the LoongArch psABI, so the upper half of a
16-byte return naturally lands in BPF R2 and needs no extra move. The
lower half is covered by the existing a0 -> BPF R0 (a5) move emitted
after every call.

Opt in by overriding bpf_jit_supports_kfunc_ret_reg_pair() to return
true, like arm64 and riscv64 do. Enable the aggregate_ret_kfunc_precise
selftest on LoongArch and allow the i128 kfunc in bpf_testmod there so
the new capability is covered.

Testing:
  On LoongArch64, with the selftest enabled but without the override:
    # ./test_progs -n 2/12
    aggregate_ret/aggregate_ret_kfunc_precise:FAIL
      "kfunc bpf_kfunc_call_test_i128 with >8-byte return is not
       supported by JIT" (-EOPNOTSUPP)

  With the override:
    # ./test_progs -n 2/12
    aggregate_ret/aggregate_ret_kfunc_precise:OK
    Summary: 1/1 PASSED, 1 SKIPPED, 0/0 FAILED

Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>
---
 arch/loongarch/net/bpf_jit.c                            | 5 +++++
 tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c | 2 +-
 tools/testing/selftests/bpf/test_kmods/bpf_testmod.c    | 4 ++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 15af1abb5cb6..4779613cc477 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -265,6 +265,11 @@ bool bpf_jit_supports_kfunc_call(void)
 	return true;
 }
 
+bool bpf_jit_supports_kfunc_ret_reg_pair(void)
+{
+	return true;
+}
+
 bool bpf_jit_supports_far_kfunc_call(void)
 {
 	return true;
diff --git a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
index 0361a7b42c9b..c4d27fd8578e 100644
--- a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
@@ -28,7 +28,7 @@ void __kfunc_btf_root(void)
 }
 
 SEC("tc")
-__arch_x86_64 __arch_arm64
+__arch_x86_64 __arch_arm64 __arch_loongarch
 __load_if_JITed()
 __success __retval(0)
 __log_level(2)
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 7c5255ac49a3..ce2d12fa76d4 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -1162,7 +1162,7 @@ __bpf_kfunc int bpf_kfunc_call_test5(u8 a, u16 b, u32 c)
 	return 0;
 }
 
-#if defined(__x86_64__) || defined(__aarch64__)
+#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__)
 __bpf_kfunc __int128 bpf_kfunc_call_test_i128(u64 a, u64 b)
 {
 	return (__int128)(((unsigned __int128)(a + b) << 64) | (a - b));
@@ -1921,7 +1921,7 @@ BTF_ID_FLAGS(func, bpf_kfunc_call_test2)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test3)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test4)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test5)
-#if defined(__x86_64__) || defined(__aarch64__)
+#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_i128)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_pair)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_fastcall, KF_FASTCALL)
-- 
2.25.1

