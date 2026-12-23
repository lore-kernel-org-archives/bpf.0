Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022320;
	b=MbTcKz+bsEOdZmKtbpq4QiE83RNXh7R0ODemQaMmXKcnGJY4iIHsORLTVj6sX156e77i
	 xXFLUzALvLLKfnaBDded/NXIcVzdkcHz5d/DsNaHd6RH/2EZVDQrz15EeDokbUo9faRs2
	 M4/h4OPlj8oZLjedQoc0C1B/I9H42DodUDWn2syZuQQp0CvJczNt+gf3lk7+hD4Pka9VG
	 IwXrT+AEGGQnuYebPix5bWftx9gfoej/WKMTLV3jPZwNQ3EoyYy/GnO5tn/eGd5svl8pv
	 seNnFc416f6M1yzGzFA7zI8VkHoA+XY30CCD2eeZX7y65IfQW6HwHhZn9GU7eJ54NLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022320;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:Cc:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nTt/Q3Gu9kEQS6SIWVJz+tZrdy4au5hrYPHWvGUXuR8=;
	b=lahl7+e60YhHR+33Et4n5TBA7bU+xKbbxNqrDvUa9kdpC8J99zMtwJ2Mvjx3WlfdFaml
	 HCaa0fsOsa2LCmbhy9EawP+U4rg8lcCelUD2RuYvg5uzIPO7geQ98GVUeY8mD1ZgrC+et
	 k4ldEUsvEHJd0OIWVbM6xztN5DQaD+KTd7Vsfp/btNCnjeSVIb0l7nEN8/t15wr5FNUk1
	 Zoh56ZVuZPHOfPgYCYyJdLnOwl4NW7gBZI4ep2fAWwisFT/LnGfYyQdyy1mICGELPPL2/
	 3HCTpQz/WPBKwqCjehsVs+SIAaW6WcpCTbfmKNQOyt0dxaUPVx1pyiANmnSfg+Wx1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A28606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 10:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A28606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 01442f72febd11f19a56ed5b684f684d-20261223
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3e6bd40d-6937-4072-a161-91d6b8fc0310,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:091135d138326171c72336a025c5105b,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|865|898,TC:nil,Content:0|15|50|99,ED
	M:2|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,
	OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 01442f72febd11f19a56ed5b684f684d-20261223
X-User: lianyangyang@kylinos.cn
Received: from [172.30.80.68] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lianyangyang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 203736626; Wed, 23 Dec 2026 18:38:34 +0800
Message-ID: <c9a0dd08-f0f5-4f51-8e32-19cf00fa8500@kylinos.cn>
Date: Wed, 23 Dec 2026 18:38:32 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH v2] LoongArch: BPF: Advertise JIT support for kfunc
 ret_reg_pair
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 martin.lau@linux.dev, yonghong.song@linux.dev, eddyz87@gmail.com,
 memxor@gmail.com, yangtiezhu@loongson.cn, hengqi.chen@gmail.com,
 chenhuacai@kernel.org
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
Content-Language: en-US
From: Yangyang Lian <lianyangyang@kylinos.cn>
Cc: bpf@vger.kernel.org, loongarch@lists.linux.dev
In-Reply-To: <20261221092112.602204-1-lianyangyang@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Split out the JIT change from the previously posted series, as suggested by
Tiezhu. The corresponding selftest enablement is sent separately as [PATCH RFC]
to the loongarch list only.

The verifier rejects a kfunc returning more than 8 bytes unless the JIT
declares support for the R0:R2 return register pair. LoongArch already
satisfies the ABI requirement: BPF_REG_2 maps to A1, which is the second
integer return register per the LoongArch psABI, so the upper half of a
16-byte return naturally lands in BPF R2 and needs no extra move. The
lower half is covered by the existing a0 -> BPF R0 (a5) move emitted
after every call.

Opt in by overriding bpf_jit_supports_kfunc_ret_reg_pair() to return
true, like arm64 and riscv64 do.

Testing (with the accompanying selftest patch applied):
  On LoongArch64 with SCQ, clang 24 and a clang-built bpf_testmod.ko,
  without the override:
    # ./test_progs -t aggregate_ret -v
    aggregate_ret/aggregate_ret_kfunc_precise:FAIL
      "kfunc bpf_kfunc_call_test_i128 with >8-byte return is not
       supported by JIT" (-EOPNOTSUPP)

  With the override:
    # ./test_progs -t aggregate_ret -v
    Summary: 2/33 PASSED, 0 SKIPPED, 0/0 FAILED

Changes since v1:
  - Split the JIT change out of the previously posted combined patch as
    [PATCH v2], per Tiezhu's suggestion; the corresponding selftest
    enablement is sent separately as [PATCH RFC] to the loongarch list only.
  - Switched the Testing command from -n numbering to -t name matching, since
    the number of enabled selftests grew from one to sixteen. The JIT override
    itself is unchanged.

Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>

---
 arch/loongarch/net/bpf_jit.c | 5 +++++
 1 file changed, 5 insertions(+)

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
-- 
2.25.1

