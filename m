Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527251;
	b=0O8fvH2a6ncKNxI1lvpu6bQasn7XfsCmvZ0dE9HF8p59ISobowOo/7XbavMa/rrWEphO
	 0Lh5ZYQ9+T7uPxbzEFkMAJm4yc6YIiFxYVSRbEQuRkC4DQJkSvSozdAqZXxRpaT73j6bt
	 y2KQcBjKA5qqNvODQcbE9XOUu+HCcXHYBTJDXXgVkZGP2xlvOetYSSP3CZRTFJyi/z93J
	 BXMBn+AFL/HeNcTkRyOnAPK20SDHs5dQ2Jtv4LqFbfE0qW5GubFpLWaLFaXU+iwtwiUmi
	 455saBQN+RBtiiW5BkEshIAmH5FeuJpmh7NR9pr1SZoDzAJE8/MT97DZcREmn2Z4AEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tGK3dt+jx8p1z3bjkZNntGar1rvfVQHrsMasKrUS4bM=;
	b=Lrezqz78R6HKPR1Pr3YXfxHm2dZ0sm0o2PjRQxBDKSyJ1OtbJEqE7PF+o7BvkdqftJmA
	 gcOmfsdTBGWc2PijJkqyzFTG4AW6HQG0u+XC/nEJs2L0hYRM/JPW7eD2bye8PwsD/gOHI
	 3xby7CtjRD74kDauX5pvkkw67KanZlmXqSixOlNdL28qMcI6pYagAIsW9nMQFTZafVqQI
	 N6BpWyt46z9IDgNN1yNP2AXimouNCgb3psOtmqJfDFemhVpw3+wfiEWd7/u81IuqNID1/
	 6vanYruN2/9q2NVnGEuWeCLqzEQxO0ylTJjzvw0tre5rGo5xmSHJqPbsxPO+XpSZFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAIPLpAh;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8715606A333
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8715606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAIPLpAh
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94d596d59d9so57298485a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527250; x=1798132050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGK3dt+jx8p1z3bjkZNntGar1rvfVQHrsMasKrUS4bM=;
        b=uAIPLpAh/JULGDh4i0q4+TimqxbWz/LCGASaZSA2mN2SkkrNVPo2g0u0njfay2vviv
         BbHanuDMxf6tzYwuhbJ9I9Sue7koNAR+BIN8vIJ8XiGffy+WKnSvHjwSuKUcgqSgwA3R
         GKpCqwI8bDVnC2uTZdhnxXuc5mlCLEF2gg/ym3fyoWYvElsc6mPkQbac+8SAf/SCvIeo
         alxfmfFZKuiZI9LrSTVD8LjA5tWdaQ8sR+7PoTXkSfpihWVZhOT6WfUrXjEAorlOku1+
         23z02eSMT1/kDDKG5GH1lIOCNI/h5BDI4zoL+MyXSuiru+M/d6th0r5B69mc1ILel2ph
         75pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527250; x=1798132050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGK3dt+jx8p1z3bjkZNntGar1rvfVQHrsMasKrUS4bM=;
        b=zl7HeIr8YSciRMPLyKTCTBCe2amf3d31X3hToDxvNAb8V4Qx5ImewrEK79L3PILtQh
         KphxMb/6/rHOZ71gosHoKkwgtRcUnqgKgmbkEjD3nMFWpceosQ3KJZJ58PZgr1whhe1G
         pucsbF0Z8LGaEh1RjClKqKqEjrX/cT37aK3yGEc57mB3FouX3HI9OVEI6sAuHtPNi1IH
         K0tJ29LhmLbvukYB9TH2AplyWY6GXmUJliA1hl7AhW0pO/fyK0AwzC7QMZ3c0Sbp7HW+
         f/syfakYFGGRazL+vQxoUmvG3w17PCcPL9JEUbNDi+bFMlegVIRI+elfWyc0CY9TogcL
         elUw==
X-Gm-Message-State: AB4q+uGF2P4+1qQqdvvHDGF4qu33N0CMkNX3GYJFhQULdR+cV4xNMl1Z
	RaZsrsIH3BcE3xLagyCAUZZqKpVW1hygsanqEdsvzJid7s3eGxTKfku7TvWDKlPW+iw=
X-Gm-Gg: AZFdTZdmUoimpCi1LSDSNppDyRwJfvZ9VfsA6XwU9z6EX3JbwtQ3K99TW+vcjp+AwXl
	FQXkcUPHihty9/NbOIQyonHf9pNh012faAoJfVkmRau9Jr4Js14+bCaiQcty8ccHkRWu7ROBKvf
	rkoM+NnVYJ8PCqhbebSx/OUuHQXBXVxNAfxOW62IdRPx5R1ktCtolqbpqC/JZKM1LA3JHYZ9muL
	lpYJJrxxHQieDx2Q3eYF2kfSxqtZpUc67iAxcWV4sfRzuCPJwePSOHvSS2rnfhb+ywVkXp6sXu+
	phoHiTWRoA3Pz0gJKrwmXQMqqYrDXqemz/V/LC3yJgrfOD7J9WaMf+7fkJt8h+Op6eZXdZCKOPp
	8oy958KvRNf25T8TtObXHtmK9OChueVUl/DiFqDkBNnzm/A7ZfW4iHA5friHPwUX0fHzuJPb+gN
	2oSdirVo+lKJ2pROuDOVwQLDIVCCzmJCylRG7TA1z4QeVy6w9/wEnXrVg4jf7PqRKzYvdxP4oOf
	ep1Ypq4fdc44DoWegyymvCZdoERmSovvh1XPv6MjrhrMZeiHsjfyNvkF4XItlN/sIrwE24XXsyv
	Oph4dvDyiBoP6iMF0ZcD8vscg7MtoM2UHSNKnxOobStOg1l54L9bs9cA6WSfrQj7ZRbHgMO6YCA
	zcSzUWZeD+M2sDlMxdKdPESTjSpQtCtCaGJ6FhXf0eL5R+q78kvLE5Oyixg==
X-Received: by 2002:a05:620a:a813:b0:949:70ec:7e9d with SMTP id af79cd13be357-94f11d050a9mr360752685a.14.1797527249923;
        Thu, 17 Dec 2026 09:07:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:57::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm463422185a.20.2026.12.17.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:29 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 27/36] bpf: Leave a 64-bit immediate load into AX alone in constant blinding
Date: Thu, 17 Dec 2026 18:06:29 +0100
Message-ID: <fe8fecedf29cf0adbfd6fc8a03e592f49283f2b2.1797527076.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1428; h=from:subject:message-id; bh=HaCSS0N6iWfgsUaqPHeEY3mqAWygt6VgmFNVrmnF8j4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTN2ywmmN1MfLXk73eHzdhNJdz5T8i5m7OWPDrQOLxZPl zZ92lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCLZ/xkZrhWrLJfu7+299udVugtrV8 v6eRy+JxuvPV6hvcTrh2alGSPDF22n6IzjocqXNmwM7XynIZG9dLrJ8/dTFukvm8J32nUaKwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

bpf_jit_blind_insn() leaves an instruction that uses AX alone, since AX
is the register that it blinds constants with. A 64-bit immediate load,
BPF_LD | BPF_IMM | BPF_DW, takes two instructions, and only the first
names the destination register. So the first half of a load into AX is
left alone, but the second half is still blinded, which replaces it
with three instructions and breaks the pair.

Leave the second half alone too when the first half loads into AX. The
lowering of the arena_type_cast instruction loads the base of a typed
arena into AX this way.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 482fc6a61e9c..146c5128d7dc 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1814,6 +1814,12 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 		*to++ = BPF_ALU64_REG(BPF_MOV, aux[0].dst_reg, BPF_REG_AX);
 		break;
 	case 0: /* Part 2 of BPF_LD | BPF_IMM | BPF_DW. */
+		/*
+		 * The first half of a load into AX was left alone, see above. Leave the
+		 * second half alone too, so that the pair stays whole.
+		 */
+		if (aux[0].dst_reg == BPF_REG_AX)
+			break;
 		*to++ = BPF_ALU32_IMM(BPF_MOV, BPF_REG_AX, imm_rnd ^ aux[0].imm);
 		*to++ = BPF_ALU32_IMM(BPF_XOR, BPF_REG_AX, imm_rnd);
 		if (emit_zext)
-- 
2.53.1-Meta

