Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143998;
	b=nSWCE/xAwYukfpFv9Da6rx7mEDXw7uQMeEO206iN93qP94UuZy5ZR5dHbgmNmFbFtQLv
	 //PJXAprm/moWc/6UtxcO8v7K8GkdioopGbtHDHTev7hWrWsrihQikqeAvR9WahiVtlrN
	 ZDkr0f64i5/G+ERpC69VgvL46p6tPI8aFSzZk3uJLNZ7EIy+lH/nnKvKH2XORcpnVNXE2
	 8yLM5eA+ktuJWu2moweCAsoM4CloDsjYvrNBp0J+LO1jAX3WmWvtA2EGbiQwYifyqg30k
	 L23EEp+4pVU5nZvy1giDGE7rINQneTXinMLKnZHp4MgFqcmUHgwR0tK5VGhGt0sd1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
	b=hJtqsJUmxsB5o8LyQSO1AQ7szXyu7OMu9u98CjoEcdTV6a64rRIcIBq70UpxcexdhxAd
	 HPw32QcsuddsaeGmVr270sZShXaS3iaKCkG1BVw28L/mMFk6/+BjpvfihZVRIGGn00PnU
	 WcnMR+qg4JJ/kdwJCwWQDjc8UrAowHl5n+WCG0HGTUvYoqTnWk1MVqql4Vh3+RjlJezlt
	 3JDBIDD0ioZpbHyDUpjgkNAcMHq7dCdqyuCAE37c/zJbmi5RAlQApE0u3oi5fIsawq0yB
	 iyvUGpcdMs5Y2c53x4jI3VwhQWnvCTTTDwk0wA4hx8caaCxHOhXQXnLxyW3V27MG2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E5eWsWDe;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A98606A334
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A98606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E5eWsWDe
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so124047665e9.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143997; x=1796748797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
        b=E5eWsWDea3TozBAZu9x0DmyRX+Jag4VNvtMYyyoYWewpQWyo+pQuGwXJ6Y7iATDeDl
         QhE8ve/ScEByP5VQ82Rs5C+V8xo1mQCanxB0aoqftTNPesgSY7Br8AXVS/ns3UZoTQ6f
         O7aIWwW7zaLP7Wg5TMc5vZk37MneRsWaMZl2wMWQlP3a6zDwQpJ6G8skWtyaCiMVvX31
         OZ4vrUBraf7edihANng5qA6meEu6kxJ7j3d6XUt8VQlDnB0qMYYdRZ9C+FCvw4fBfXdf
         cZ3L8NsqG3PJTtod/TdTBuxq7QL5zYIIQkRpodqqlV3PyERox5SFRGh4l581iAK0QIGT
         HAqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143997; x=1796748797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+WV6WweTrvYpw8ZO0v54L+LwjPDZMRYJnrkI0b2uK4=;
        b=TlFxMXCM9BbqE+AJWqCLtZfzk5obLS2YQePgkKAjOAY/RzPMtc2n20WFjKIt9purC/
         LtYQ3NVdQVzMMnM00g/q4bwkD7zv/6UNBdVL3jTAmUGpt6xTzfjgZJORecXc7+qmWd3r
         Ttai3pWNCstdVO6LmJy53b3ifKDqRpYS7Q2uf2ETvrViA4DzTc8H7FgBYljSGVkUnpFD
         8T2WK9IuycDisPnPkTOQytIZXaSOlshq+Va2AlyTuW6gsAWdM0kOuVG8oHjSfVcJKleI
         QO5N09nfrTyj4N9yNBITeVyoI3eW56vn4DaLFcEedonkJCIZxntlwfoAPWpcACQgAhVG
         V0tQ==
X-Forwarded-Encrypted: i=1; AL+hErHdXf5m0G19hiSEV1V7n1dvw2aK2Ugm5kbB1sJIoFhDnOT9JXjGhIe2LNm8UZE1ALaDJ54=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NnvPVf0DtbqMuwqZ6iwZ46S9QF2dkXqwm4jczI/pXHgmkeBxc
	vmUoJydDstvlcFRZhq+qrvp1LarQRU3LdclINVhYXdT8KKf7kVYPqxs77Rvb0QFgGF8=
X-Gm-Gg: AZFdTZcn8jXtWTdyI3zRbTFRopSWMWJe++0sREjCR7fATgVm93z0roHmTcLJILMSHQT
	kV3w0GuuvK/YO5s7vXfiuYaisX9kI/m6m9s5AmKgO1VvHkCNr6U0OuR/XtUsk9hfBkxbUlgiz1/
	+Ngabc9aGIiV4UkJP6uViV0JqsAnECBfDcfXPjBritqqtPzCLsemt4QHKk1FPFidQKDQeEJQrBu
	T6NoLw2j+QFTrMVk/zCGLhThSRbdAFSjHthGy7Dc4Q6jcXhugcweOwgqjJjZLBmxcSZohTxG9Ed
	aMjikXpoD/YMKWNimMjWCEvDN6UZ1yKHbL787nE53kwzpctE0gwXMcqBAm2jA57kBYuyXVv56wN
	G0jLt6UdhBgQsc/IuZLG8s9NLTxoOVkm6vntbI6uv//O05yRNcmueVCkhvXhD2xdw7x343zAC98
	z9W9s8j6BwbUFY864c7tVqcAYs2UVgRLi4zaHyAScmbmqVSs7Hgi6DbI0xIthTpPzHYlArjxG6D
	3dlUXI/B1f9ggsZlmP0zuU+3gbqSOQKdNkM1MDQjcfxjRylWJ4Y5piw3ftzLmXayPY1NqD+Cjbu
	MGCVLC3M33qgXjT5JeUZj7iZq1YnbMdL2QOKw+SNM6Kh6cJwvHl4rRG31qIXANuFcRAPh78+aEr
	L9Wes4LX/TqW0g/DLXnYU
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr794313195e9.22.1796143996660;
        Tue, 01 Dec 2026 08:53:16 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:16 -0800 (PST)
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
Subject: [PATCH v2 2/7] powerpc32/bpf: fetch fifth argument in BPF subprograms
Date: Tue,  1 Dec 2026 17:53:08 +0100
Message-ID: <20261201165313.413960-3-lukas@lukasstockner.de>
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

Commit 7dd0e2848764 ("powerpc/bpf/32: BPF prog is never called with more
than one arg") removed the BPF_REG_5 load since it's not used for program
arguments, but that is only true for regular programs - subprograms may
get up to five arguments, so the load is required there.

Fixes: 7dd0e2848764 ("powerpc/bpf/32: BPF prog is never called with more than one arg")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 261ac0646b96..9f55dd4bdfd6 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -199,6 +199,13 @@ void bpf_jit_build_prologue(u32 *image, struct codegen_context *ctx)
 		if (bpf_is_seen_register(ctx, i))
 			EMIT(PPC_RAW_STW(i, _R1, bpf_jit_stack_offsetof(ctx, i)));
 
+	/* If this is a subprogram, load fifth argument from the stack */
+	if (ctx->is_subprog && bpf_is_seen_register(ctx, bpf_to_ppc(BPF_REG_5))) {
+		int offset = bpf_has_stack_frame(ctx) ? BPF_PPC_STACKFRAME(ctx) : 0;
+		EMIT(PPC_RAW_LWZ(bpf_to_ppc(BPF_REG_5) - 1, _R1, offset + 8));
+		EMIT(PPC_RAW_LWZ(bpf_to_ppc(BPF_REG_5), _R1, offset + 12));
+	}
+
 	/* Setup frame pointer to point to the bpf stack area */
 	if (bpf_is_seen_register(ctx, bpf_to_ppc(BPF_REG_FP))) {
 		EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_FP) - 1, 0));
-- 
2.56.0

