Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=131.188.11.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334141;
	b=zVKqds6Bs7RI9kTpxx0FOQjP8JiXtDe8vYTON5cQHe4tkh7PZwHKN1ThwczqnuNqultZ
	 awJfXJaXbKqilmMLokBR0WT9f6q9dTnx3G1xDE31tiCCJoUFBQ9y301Vkq2QQgXmSRp4S
	 1s4aReemBtBr2qX//Yt3mJmVdskSIkGJdrZbdjoPlhZKsONTMwXIZWby3bGTjrwsSUklZ
	 pUM35Y5XaYTMJq4rJREx59s81eDOVx+N9XCyQ11D/ihYnvN1CXFte598unITnVpIHihbP
	 qMVtvP5gC/ZJg2xVxtX0I69fuAzDcT9PJx1pIlhkG2uCeRHI/Bx4sBQ2MCAJ/akexxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334141;
	h=DMARC-Filter:DKIM-Signature:Received:X-Virus-Scanned:X-RRZE-Flag:
	 X-RRZE-Submit-IP:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N1llZjaaHo/LD5MP0qpnptKdNCyVQYchSGmkmnOnzr0=;
	b=wsFxHZiSnkg8cquCC7+rDHGzZXAPLImmbSGaACURxvatXGxVpFF+jk7Q6pb479QRN//E
	 f4apWwi5ENxVVHl+Bg3JrOnlKp1VlY8QeQ9QN2de9dt+jYVDZsXyLXpJI9kfTec5IGFg0
	 AjHROU/HESlhLJvh5AsZKc17Zql2G99S9RX/0ls/NJpygfs5rqkC7HUl1gOSQFvELhZNu
	 s7aabtabHJ90aYFw1wz48JTlbFPuPJHzABVyG7waWET2/U2Lud3y855VLtfCbrWH9lxvI
	 YS6O2bCsHcyExRU14uPxUfU7a8F35tgK+vEQvHhbDs1ae2rJjHN1yJJmX3eUhjGyc6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fau.de;
	spf=pass smtp.mailfrom=fau.de;
	dkim=pass header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b="jg7/Z/oh";
	arc=none smtp.remote-ip=131.188.11.20
Received: from mx-rz-1.rrze.uni-erlangen.de (mx-rz-1.rrze.uni-erlangen.de [131.188.11.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF64606A31D;
	Tue, 15 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fau.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fau.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b=jg7/Z/oh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fau.de; s=fau-2021;
	t=1797334132; bh=N1llZjaaHo/LD5MP0qpnptKdNCyVQYchSGmkmnOnzr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:To:CC:
	 Subject;
	b=jg7/Z/ohob9jadqvIacrAWkO//ASRwHUmX+Uvnt9Fp+87Be60dStbY1MTFeU3OUpT
	 h54hK38amYeK8TtSHoAlvtF+wYLYMngs+b2X7bCeP8CtM9StZYOtNDgWqRhiGSZQYs
	 01JYQ1fYNKSKtWEaM7kVocAGvzBe1ynnh1zJn92NpH/hfcNREJML7TD+dJqJhxyl5e
	 Z8j5Sd5Rg4TFArdOPvLVpaWTKlNEMazzuGFUc4SRrYPWtJVS9yLg5u9MOrwbmQRAWP
	 UFB0YukRGSIrndqoxyslovgm2ArFDywc2LcPkWsj5q4OkOMuKyn83EguIYmF+wYAqA
	 fJ8cV5eEnciJA==
Received: from mx-rz-smart.rrze.uni-erlangen.de (mx-rz-smart.rrze.uni-erlangen.de [IPv6:2001:638:a000:1025::1e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-rz-1.rrze.uni-erlangen.de (Postfix) with ESMTPS id 4jpZYw403cz8vB0;
	Tue, 15 Dec 2026 12:28:52 +0100 (CET)
X-Virus-Scanned: amavisd-new at boeck4.rrze.uni-erlangen.de (RRZE)
X-RRZE-Flag: Not-Spam
X-RRZE-Submit-IP: 2001:620:618:5b8:2:80b3:0:90e
Received: from luis-tp.epfl.ch (unknown [IPv6:2001:620:618:5b8:2:80b3:0:90e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: U2FsdGVkX19HLZ0QFov6f+W5/ZMgz72qt8qICMxaJWc=)
	by smtp-auth.uni-erlangen.de (Postfix) with ESMTPSA id 4jpZYs4KNXz8tFp;
	Tue, 15 Dec 2026 12:28:49 +0100 (CET)
From: Luis Gerhorst <luis.gerhorst@fau.de>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Luis Gerhorst <luis.gerhorst@fau.de>
Subject: [PATCH bpf 2/2] selftests/bpf: Test a pointer as the offset register of BPF_LD_IND
Date: Tue, 15 Dec 2026 12:21:47 +0100
Message-ID: <20261215112147.1966114-3-luis.gerhorst@fau.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215112147.1966114-1-luis.gerhorst@fau.de>
References: <20261215112147.1966114-1-luis.gerhorst@fau.de>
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

Add a test to verifier_ld_ind that uses the frame pointer as the
source register of BPF_LD | BPF_IND. A privileged program still loads
and returns 0. An unprivileged program must be rejected with "R10
leaks addr as packet offset", because it observes whether the load at
(int)(src + imm) succeeds. The existing test "ld_ind: check calling
conv, r7" covers a scalar source register for both.

Without the previous patch, the unprivileged variant fails:

  run_subtest:FAIL:unexpected_load_success unexpected success: 0
  verifier_ld_ind/ld_ind: frame pointer as offset @unpriv:FAIL

With it, all 24 subtests of verifier_ld_ind pass. test_progs skips
the unprivileged variant if kernel.unprivileged_bpf_disabled is not 0
or if the CPU mitigations are off.

Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
---
 .../selftests/bpf/progs/verifier_ld_ind.c     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_ld_ind.c b/tools/testing/selftests/bpf/progs/verifier_ld_ind.c
index 32989f981fb6..cf4c2c512124 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ld_ind.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ld_ind.c
@@ -345,4 +345,26 @@ __naked void ld_ind_void_subprog_reject(void)
 	::: __clobber_all);
 }
 
+/*
+ * The program observes whether the load at (int)(src + imm) succeeds, so
+ * a pointer in the source register of ld_ind reveals address bits. It is
+ * only allowed for programs that may leak pointers.
+ */
+SEC("socket")
+__description("ld_ind: frame pointer as offset")
+__success __failure_unpriv
+__msg_unpriv("R10 leaks addr as packet offset")
+__retval(0)
+__naked void ld_ind_frame_pointer_as_offset(void)
+{
+	asm volatile (
+	"r6 = r1;"
+	".8byte %[ld_ind];"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm_insn(ld_ind, BPF_LD_IND(BPF_W, BPF_REG_10, 0))
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.47.3

