Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144000;
	b=wEWa+/J8nP5O4+u2ftZhnuD+4OiafBCZ4RZVBliu0wz6Ad3jdbJWK/sr6KeCeAisZAR5
	 PtTpV0S+wLeAaxLCqfQl/gLUqLf/ou6j2Ah2tHQwz86hpMXLMewdjHmYBDeWymx0V2T7Y
	 tbvqHMKcvnEgvCJNdglf5T4K1oX1rcpug6oMo1IAQbzWtKGYJc6jm0IcQDp2Zf+gtDHa6
	 N4opXBAN0jjvVDgWNMvN50sqdMnlEoShVl6CET/hiA4dPO1shfaV8gL2h/uLIIAFYamUE
	 yX+UTOTEXnxizMQVEiD7tC86CeoHx4OPxYRISCProiRbqJYnjxQ5d4mbUwBWjOa2/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
	b=ohMLeaIAuE9XG7q1YNGzZynHcVY7DA/OUCawuNqYrZ/9Omo/k/qRC4Sfm7T9J9IjjqnL
	 /Pz6ST20QQWpgzCDvs4WmPp1zWWyAZYqBqFeWhP4aSpIRNQlBpgQJ0B4p8BwNZNzmp2hm
	 l8of4VUMRqmXrFJ+VzHAfOHR87KluEcJBHPZkUy89XoMbjn43XTD1ZKhwKXgDEPDvRpK/
	 vKrbPM+6sns+gF6/YSlX0qxLoQ+wQSgaLrw5VHVUAmmBkoK8uMcu8VrnHS+wez1HimwFg
	 Y5XyLef9V5u06l+Hx5dQ4lSv6rKjxhQZoDtcDPYzP279O6ioOCh0v/NCncaS8QoBveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fofI4zFb;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA1B606A33D
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA1B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fofI4zFb
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1879810f8f.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143998; x=1796748798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
        b=fofI4zFbXUzdi+wuoKFUj6E2z7M6zM9iMzljJLx/hLXX3AwB3h7awh74fP4WawhOjk
         DO+IktvaXaSLwGRDNG+eDlJn0vLwj11ETwL0RR6PIv3AxZSS/21U3hGnhusY3x6BiZ4U
         GjtzqbdPOnd5kIIMopdn4BV0fsRB2MyvIVw7cjibMx8Luv2WSRWTKwv7816+WBu51d0r
         7Q7M9B70ay14WEx0DEyrYr74Qj5q1ktIOiKJTJlmQcMAVnfZYvG7IXS1vkvonMg5rqAs
         R9xL5OFCCGWWfCoZF9kZiiIXG0kZ1Fm5NnsBD6iF8k49jpLeTDXyccrYfOa+ia+EuDTJ
         IfHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143998; x=1796748798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fZ8FUIRmJO1IwUzmvMU1kMkyNrd6/7bJugdU6DYsoA=;
        b=PREZnyEWudDkiu/rUU1bEI4jfa7QCAB8SY5WISV5rIRIkXic9GiuKfzvTR3mAnWPYQ
         bXa3QzefVILwyoiHGhLjLWTravoGqkBhEEqYdF0JVUOTqJqg3/YdV96zdxaptP51K4K/
         zYNly72+TeMGF3QNc9I7jaKCulT16/2RmkM+ZYDslyyfqixvfFXSEKxi/KZFE0FlKlm7
         Tg7v6+cGnyhZgZNHGw20fbJg7kcfqUHm08c1+Pf9BA1JhGxdSTx0ujmqwMi3b6/ec4gC
         YKP7uUo5wP7ZV8nHMw3IhSY1evDekoKTe4kLSa3oZZoIUUz8l3VTQYgDApWfiolflW6q
         OW8Q==
X-Forwarded-Encrypted: i=1; AL+hErGPZK0daL05PGrTJ7yusTUAMdUYjnrWlr8WrasJNxTeUeRgnXpIicpTaaRtDxwJV/t0q2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jYkEk0ym2S2017yqOGb5SJAJZeVfFdLorg0wBKry3VGTihQY1
	0fJady06slB/7PzjvB/Hb26qkY2jGRrETf5645cXrd2m+5MYIKSs7fMvzG24QElQw58=
X-Gm-Gg: AZFdTZf4pMbagyBiA0qKPk65nE6DPnqI5p/Wmodj3tOzNUrRg7/qLz8s3WIdCawOhI3
	XeDFn6KUSdmh0tAM0EEBJ6MZ1g6jDtZiTz+13CJaIf9H/OnnMQtSfOaHCEttiZsmK8WAPZ5sEzO
	ggtLNU/kKUIa10ph8aA59HTeos1g3rhoiKS9OTbjUTs8Le640UgRDxJWlSyKpWf9fgXFjx5eUUG
	fiqQmYokCUY0a1bhvoig9ElRWX+Uiam6nJfbf86PR2YnzfHDcCKC+KaSvCCFl0w6FPRNb8/vfya
	UtiF1IFuVITP6bUCQEtLSAIbG8ac700Iu3fay218D5b6QTP0M77qzz8JmAShA7NJIgjlyNtSQIT
	r5CaDcWJNKaaYhFD8yJTZENaluj4T0uMYBnJF2blLdxTAX5FfWCl9j5xfx26JjS0QAQUBxxggtM
	A0EqtiKxeD0l6VHhqVaC91L3MRzwp1uGA7tGHANbMy6bcjM1+Tbsn5arfdry8ilNtz+h40YkJly
	IqIvXhNv1YlOUdQ+ZPdNmxJkTkqROd1m/9cyhuekTvYfYRNI5JX9shzDUa91SJWGvZ5MtEnLEKd
	5q7GJ7QR2gMg9bAnjiCnsNzg25efvK8UFn+SFsP2NDOS2zbEng+iSWVFNEemXiVJmdwLlRw8dXU
	yt5gErTm0xiX/tsmt9TpIug==
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr686983605e9.0.1796143998285;
        Tue, 01 Dec 2026 08:53:18 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:17 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 4/7] powerpc32/bpf: don't fold MOVSX into following instruction
Date: Tue,  1 Dec 2026 17:53:10 +0100
Message-ID: <20261201165313.413960-5-lukas@lukasstockner.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201165313.413960-1-lukas@lukasstockner.de>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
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

The PPC32 eBPF JIT folds MOVs followed by an ALU operation to the same
destination into 3-operand PPC instructions, but currently it doesn't
check whether the MOV is supposed to perform sign-extension, so MOVSX
effectively gets transformed into a plain MOV.

To fix this, just skip 3-op folding for MOVSX.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 7414e350d2d4..c6cc562cf88c 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -367,7 +367,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
 		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
 		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
+		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
+		    insn[i - 1].off == 0) {
 			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
 			src2_reg_h = src2_reg - 1;
 			ctx->idx = addrs[i - 1] / 4;
-- 
2.56.0

