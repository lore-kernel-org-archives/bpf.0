Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144002;
	b=KNxG0UIjKFkugMQ7JML2dggKn0r7II85UNo/ekB8iGIMFHjbebM4bw4ZWvKaxzdCYkiu
	 1tsLbjEf9h13o/4HypdJu2kpgP9wPpVKgfEwx4/kvIxr3Vt9LxP1aGjpoSt9fGLK5MKzH
	 2W5hDtLJ1c6kceVAmVrpG6O5WKysdb/lYz0ry+A7Z24Zwb9uirXhE/h1HaN9aA16ly5bW
	 oI657mb9zF0C127uk8IH9zbWnAW/r61rzEE/hrcZqmKPUJROs1ojWN4ci8ljPFnMM6nvu
	 669HZOkSq+usyRy3n+jeKFvozGxmS3A0FzZNyGZK22WfIk/QgXEIUnymt3Uji2UH3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
	b=WimwSvjs8LUIbwX4ug7DqCWv5Zf28H1MbZgjW45Nq/InQJrkG9NzOvvGJC/BZfZMvNwo
	 IS8iOEOywZmu5VedFq+4jx4TeW/tDMeMojLk5V/zmE2eRYqZ7twFab52n3ZeVG9WSN3V1
	 EmJR8eFmDGsUPILH0uwJHzfkTiQPeWDd74hBAKJgjvg+8Xw8GdLl9Dm5xnlxr7m8CR+m7
	 EdUNxcutsnjkEcIrSq/1QVJ2Hszg1SHIl2JH1L6pmGqIdsKrS32RmwqPCGhn9rKGiQwCf
	 b3Zb7TnPAaskhGVbJs7CTLRyoGq7NSfah/5yWRX2HWFfr5UVL/4xLlFCWlX8V9h9++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MKnfeDgX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C3F606A337
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C3F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MKnfeDgX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10744964f8f.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796144000; x=1796748800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
        b=MKnfeDgXbVNEIHpWYCh3B/rv4XP/3mHsJt3FSmUckUFybONkCHnrmGHy+Abq0HJwlX
         cXzhLV7XTaiuZjtj3VCiBENwQdpZ8UWpOWmWIf/ZSWuiSvMBrp1RfedyfjwAl46YtkLw
         9DcrZqbHmy9ULCUQjsS3q4K5Z4BSyCUa91F39/SApVsLj+5UGxaayuDAfudUI3GJbcCN
         jR8ZlQFfTYNvDEpPbNj/gpmCUoRU/SDmUGQAka2kYvdtE5CiNGc/Nj9czHyFlVA618rd
         OVZpl/iSZ9Z9zL8LGisBDeMds4H3ZDqB1oEjcfK6CFqRaP4yp7XmhN1qWJ3PdE6P6sbd
         0/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3osJUFBtoq9Yt9Y05fatlCE//bwFQMcMjLt/F+1NZ6A=;
        b=k9qj3uJX12NvS/iHFjv2n3mcRMSUm8Q1SYW7GVR/BOwmAwevxRf+Vb9Ua5PG+pIjd/
         TwKVIhbgR9hEWSAy/VJpgXHUZj0z48V3dBTw3Q8ENNTLMjAg8cFCcKj8j406aG8abt2p
         L/D8icViNwRwoBjW21TfBe4rlO6UWoa/AiB3DN7zBytZFCTH5J6RaoGBQyWTdgXOwWNe
         /D1DPplWY5q94Cp0NGd4hI0V5cTghahIqmQzNbcc0Y6mpTVo+evzFObMRIHt9NrwnDUQ
         5Vzz/6w4jGv9ATQ7x1dj9uDUVodBHNXtDm8QZqqdRhGll2M2IQ8njptUNAhvImTkbswb
         izrw==
X-Forwarded-Encrypted: i=1; AL+hErHVaEy43Dt4NcUzFKN2oVnA0tkq2znsi99X70tKYcbwlWD58VhM/LwFA6oHqQhsI/A1CKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pwkfg1hZ3QbCtrr6IVdm679kJK4SrrWpm3KHIkfHJ6eOOzNWo
	IhleL0kDdtPIE+gpZb0Z4Ff1522vuvmGGWpA561hoOnpRQTGSPF+PKg+gV4s6gGjPn+M7I+WsIR
	vAqnUqMI=
X-Gm-Gg: AZFdTZcI4p9vTqgQDO1d+fjlnRqF1IFNZPreUVuFEDRLayHpdaSuiQg1dxgj/OVbfTK
	1pgVJ5gGile3L2TE3SITgR6RLA6dM9fDFzFLrcRDwGwn6IzwAQ+Pxeae9lgxBjb6r1+l8lEau8V
	V9hyXC7JvghsyhDJtoolkxHVL2mHk3vNyAMBXC70dGXf98Viq14Lym5YLZFClO5oNH60dvoXti7
	M8UHfpGEEIRlo5jZJLPxbsWAd6eBDsa0+mk1IL0OLoXJf9fgcjxEAwPfzZmY2Z9wzEok/7DTDcn
	V38wtZX5nO88dnsK1mB+qW+g11nwQ4nDPKOgwNla2ALf+vfg8jvcgd0MLK8c3tLYWowk8yQKiAF
	qbKrRzdd6kF+WYG+lI1jS4H0ORxc5nW/jX2OW63ohJgkx6Zt8Tdjt0fiKoq5hQZsZ5VQFCq42OW
	Q2pTS6Wz1pmvK4/LuYs7oLughjvnBu76ItKDF0hgPK2VqWNJD5pWJ2cc+dPAlTTkox/peNj9MQQ
	TrUYWwH8pTcNlzEMt8VZQ/iopHpe/pOsavFMWpLS55LktKQaehNP6vK7QliOp914+mh/+L78kdf
	sF2g9QnWj3cZaGjYbAUCrtEwlZbvOr1lt8lWvERVOkZ3BRhPnpezXlHDW44NV0xg9/KiZlVznGr
	ThQjx65n9h1LQ1ZJlB5jt
X-Received: by 2002:a5d:5e87:0:b0:4a5:33ad:8724 with SMTP id ffacd0b85a97d-4aba57ea144mr69367864f8f.0.1796143999113;
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:18 -0800 (PST)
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
Subject: [PATCH v2 5/7] powerpc32/bpf: fix MOV folding with in-place operations
Date: Tue,  1 Dec 2026 17:53:11 +0100
Message-ID: <20261201165313.413960-6-lukas@lukasstockner.de>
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

The current 3-operand folding combines a MOV to a register with a
subsequent ALU operation to the same register into 3-op instructions,
which use the source of the MOV and the operand of the ALU op as
the two source operands.

However, if the source of the ALU op is the same register that the
previous MOV was supposed to go to, the resulting instruction will
end up using the previous content of the destination register.
For example, "r2 = r1; r2 += r2" gets folded to "r2 = r1 + r2", while
the correct result would be "r2 = r1 + r1".

Therefore, check for this, and use the MOV source for both operands
in that case.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index c6cc562cf88c..2c3d94c94ed7 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -371,6 +371,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		    insn[i - 1].off == 0) {
 			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
 			src2_reg_h = src2_reg - 1;
+			if (BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i - 1].dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
 			ctx->idx = addrs[i - 1] / 4;
 		}
 
-- 
2.56.0

