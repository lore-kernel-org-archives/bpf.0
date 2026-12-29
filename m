Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583836;
	b=MX/uubOLUD8dSwg9GGoMf7FyBs7QjACfopMqGIWU9dF5gFmZgSEmHJFzcmCmI4Z79hDq
	 P2VwmGVE/yIDKWsLJATuqFpEaB8iotpgsYraeie91fSpqE4hZl/BL/UrmRuYDr1zaO1p7
	 lT0u86ZvWWi9IrvJdVvSf6isYM68CGEMA8XBCnq4hMGRLh9vH68qukULPm9XjyChZ4Ws8
	 RI6RAi1L9FzQyAyKoqSTMTfSA2r3U4N3BpYAFSbjjN0/40uMTelcQdGR4kqfVWs6I8TSj
	 Xtu7njxD0aW0W07tydAuYQjpmYecKjh2RMPAGfzlrdWiRJ0NvXw3yvQRaDdNOcILhrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
	b=FBlJ48TRUvE69ufzE1vEtZMcbqY1BInbNq2+bMQiiteuMoC+t6osDIY4nlPd9n/bSsVP
	 7Q9NDdfrzK/iwbWVnu560+VNaK3BybvDsF/ToPR4LOMPSpsrvEiCA+SlNCIJdcFbq3OMi
	 JTyXcySF0KgB+sCK62CxdcS0upLJ4L93TZRk3E6+V/DjTjGZNxpfHwpl9bW+SYWivK6RY
	 yELMvXF70GkbjpijZ/8hlD45qhVtsjsOhvn3rwjQjJsasdlASz1Ww9qk0E3/g0+vQ2Id0
	 PGp0GrE8+etA/w4IZc0viFocYjuuRyDWpvkoLEFpGtGJOLgdM7Rgd7CA6I8eiDfwlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vbc/GcbW";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEB6606A684
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEB6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vbc/GcbW
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59f95a796eso802865666b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583834; x=1799188634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=Vbc/GcbWX3jwIXjijZoOtchoIVbk5T2jRLwyLtPfKiF8WNFI6oGo4GBiJ+bUwH4vLA
         OicMAq4c2UiECSp0WgGsLXMxu1htAZjqHXnBCNJkKawCWm58sTfs/Z+P6AenGdDeNOQR
         IvDBPkfPM5PoJHn4YmLPDjOx4Vtu+5uDsSYm3jungj6pVvHOc/CYT36fk/XYzs8KtH2A
         HvGl/KpHQrQf0WXNM6MOxKFSBSCyQdb1Ijrk8lc1AYwQWFp1GjlUyMhk9jHAax4HbIz/
         0qYgRyaQEi82pz9eCx9O+lgWsmkGcwB8FhYsMWOiv3RtaGXj2lPsK3NP5kRbAC31cuV9
         XEnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583834; x=1799188634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=CfpyzMIGJoiCwaPok5MWWxFvJ1eByn2Mkk46Rzg55wTLjapuaY/to4tUZfFWOyKtq4
         Bm72/tNBYRNkDlJHx1nw5U824aeCUzGpiCZeZQqTGPI52NfHdheqrb+CdDzgsd2379Js
         ppdFJz3lTLyfzfO0Sn6NJNaEJ6gAFt1dSBLC5c0VyrsQU/qjEjQHVfz014Yj7/g0/7mc
         8oW3k60BjfhjtH7qKZSDknsUOlPi2jRxcfY7kWzXR10JHnnpcVDTMqfWBikqQE4bBGji
         vVPWxIGgVWC38thfldDRVra1GvWnit6V1mqdKbOsyGRvHPHmoGtXPiCvK8byUPcwJ2Oe
         AMWA==
X-Forwarded-Encrypted: i=1; AL+hErFXzEowGOAiYRGWeTng5XRUEscEyvrqCv6jyK+pai3HS/h9ML7HQ8GgLyxhhVkTzTIwxhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkX4npfr1btyuA7jo5f02YS72y/anf3xOsHIY/kEsDG4fTuVua
	xhxJYV4c6D8af6EKTwpj/Fl4y6XaTU2cT1su8/8o4Qt6n/jxonvYrxHA
X-Gm-Gg: AZFdTZeVoWVGBXdvOlH37x/2mkcAouQUF/dwEvIeL4jrBTBf3zHyoSMxyP8D9A5GnnJ
	SdM2KxqiLSp6++GrrIT7RLeGB0TKmqYZeOSeY6F/23gtiZIoWrMeyMIrItp2rBpLFYcTbB8WTIt
	xKLPKX1t6dYOobdUkAUXfQM7lFGVXVh+jXakID2gJYAb25ICyzxmlUfHprOXK/MK1G26TpZTici
	gLPztb3vzjaFs5ehhFBMDktzUKdt5Gn3qP/oidG+DvNwSvnKzm+92n0cM4sMZYKyF9OEDgL1UJG
	VYR7dRM6rI/gr4R3QnNSVw3GwTZt8tbVAeQGMazAKDEfJ+xtDvzmm1wMspBXb+Rhtea456GMFGO
	EHVz2v6xc+KtcxXoOFLX508zd2EfsE1FEq4vvulrZCot3tqm02XB71mDPsts4k6teEdXEL3ZL5v
	QMeyWl9ItfKzGFcGHSr4Qim7emL4hpmihPR3grAS8DKy0957sgPNR6uKkZ5bTXKUzd/TIrx35R/
	uH+ANZ803mZjALZu/wUuMRwo6SP3WEz/Y4OcN4LomQXq1U3TKl/bctPpAPWW7CfqlK9cIFsk0hz
	ACRH2Lki+kvVhMCpkxhEIiNS4eHperDzsvRodAxWwtt/ZW+TQnceX6OLXGquy8MTJzFPU2tPxpJ
	uOURNFORbCggFzLhx626z1L8cR4tseM/heee1RDWlwFrj/+G1NixxvAaWoQnNhM888xMdvxbknp
	QLLng5DLcKumfqit43wgyJKCXaRUPBT77Sv8ouJNHZ/w==
X-Received: by 2002:a17:907:dac:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c59ea5fd90bmr1391379366b.2.1798583833624;
        Tue, 29 Dec 2026 14:37:13 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:12 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	davem@davemloft.net,
	andreas@gaisler.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/2] bpf, sparc64: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:36:56 +0300
Message-Id: <20261229223656.1655556-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223656.1655556-1-utkuerol71@gmail.com>
References: <20261229223656.1655556-1-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The sparc64 JIT compares the whole register
with max_entries, so a tail call with a valid index and a non-zero high
word falls through instead of reaching the target. An out-of-bounds access
is not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index c8760ab98fcc..359578f83cd3 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -856,6 +856,9 @@ static void emit_tail_call(struct jit_ctx *ctx)
 
 	ctx->saw_tail_call = true;
 
+	/* The index is a u32 */
+	emit_alu3_K(SRL, bpf_index, 0, bpf_index, ctx);
+
 	off = offsetof(struct bpf_array, map.max_entries);
 	emit(LD32 | IMMED | RS1(bpf_array) | S13(off) | RD(tmp), ctx);
 	emit_cmp(bpf_index, tmp, ctx);
-- 
2.34.1

