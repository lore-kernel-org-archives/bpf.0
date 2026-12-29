Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583832;
	b=UmFWduvYYfkIIK8SHDV3L8PKs3Xut+/zmjrv82njeceA8dFNDzm1KExywAeiplgxVLqx
	 776O6U0o5sf/bYVHfp3GYrRQ4zgRL5PkSDj3XpJo9dzJiYuolBDoT3sgUdDyN0CskMDs/
	 j6xb3xWNeK4igkGaycBW415FQD9UzS0AR3y3AtCZR12zqLXzVy/eHlmvc9xVUDyDRsM7+
	 dg7jEE26kRCY3ZiUglwSdtg90uAO1Z3WgUY7CiY7kdiws+BPWQDuianUIR8OtMo3ltqId
	 TUkNLESXLV67/TWJp1Z545tyB9geQE6pM6MuMI6ewSVK9mF9m6W/9Z2HZw1E05H8JCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
	b=H6eOTBo49feq7bEV3UNOow45b1K+iicqbJ/xo7ribBza7tb912QK1YLvmWjLy1RS5MPq
	 kZlz6UsYa8RIhTIU0VdTMXNZwcd1jOreC8TQ2TAQjeIOwhXVINn0BlVrftcnCYy0oODpk
	 Ld4FxQNeq69b7xR/4ILQM7bXg8IRZdnzNCY7WyjYdwyAbvE7U8jWu/W7wVn1smcjjLeNJ
	 kQS54HZhvJbo59CVRVT+gMtPC7WuNifCxaoy+kOoOQNiR8AttxJ6GDXkeNxiT3Vc2OJtV
	 aQT1aFWaitkZ4gCD7fyzRgJTjONTGvUobXQ9PErZXLwb8+uitAmKTwBpwdIOEaawpug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241C6606A686
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241C6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a81651150so99184466b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583830; x=1799188630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=ISps4Ify8LCiOzpQO8735+UDJpbUHnZpXnACLEjMZ7oUQDX1DtuyApd2qNbiWzByE8
         teJ756VZMn4qJ5zEydNy2FeZYEODLf0yPbQ4MTUNev6wtCBDFnocEhab8rdLAXy9/JVs
         q8DRShyW3M4qmVe9Nn0wUHaMr0ne4l7iRYd0kUEWcytHbMu7wtn1lW17QRkZsUnWGuwE
         lA+DDA+OmF4qyOmFnHNxgGxpZTIL1GzxbWiKyihGdAqvwE7N5/2ow/bpP9oViTAhk9jp
         1NimjOxMpbpGQnI/GjtyzC7FB0QcdOCIQixCoqpogZaCtK6xiN21nYT6CHpu57XO69NT
         vOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583830; x=1799188630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=cenGmRG/Wse7Bbcw1ednWQGxGmwHDJCGqTtAYpVOma+MyDNibvz6f82fdZ9R8ghbxc
         FwGrR2uzKMLTyM0wBwNCl6zfJ+pwJj4vStC3Ex5FWTtk5gVzTz3fKj6OGwW/1W0CLmGu
         7Zhs6nNI6JGGENkFFqfNa/6D4CYUX4/AhczMWQ4bse9sJ0iZjkpvZhEO+LOKbsFFVT2s
         hLO1/5GCtN9bcBxeGnYUf90RTosZd8y7mRgHKPqw0HElyLFIWHMBv+ijdp02spk+cZ9U
         JdY3bVk25GefUPxoyQb2qo3TDIe/GW/iD6mv80JFcSHWWQmOpJb76NJlL0d19e4dZ5op
         C3dw==
X-Forwarded-Encrypted: i=1; AL+hErHKWO57OjoFH8tynsiZh/ZuJBVUGk0+ORGAf0rEOp1E/5LkFDEqUmVa9518G3sSNwDl36Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzzVk53WfpIAECieWZ564hYnTT6sogRgZwyXHBFijRmm6BtL6v
	lvxZMo101VZgPApeBu0ijU4T2b0OErRt9q44Heh/mnZzTXXBZI2R05tx
X-Gm-Gg: AZFdTZfi3wKAg1ethtaEpOvtgqnTk9/ewxpLH/52iNTAyFzCvelNKFCtdCxTkQNPDoW
	dFJLfpkDu9vJN/9UhA8xP2Q/ynq+ygUD+75hPSr9aFIIaqrhMFa/PNRkxLLacTtvmlPgymzZhns
	jOIaVgI62v1l54g6Njq8eWHWiDzMytNs9BHDihYJDRFvf7k95qN6iXUDcy97UGzxviQm8OV960h
	RaJQ1k0rQtPMoMOMcsnmoyKwmB0NyYZeykJOyO5uuFycbEBw+4rADZVH6zr2HiojbGaVE3/ch1+
	AwTAqbbo6Q5vaEySjv4NfH+73lIdkh28WAUPFXoQLCtMpTP5EoCFhsqwGkmCIZBpLf5Tr1yeDCz
	tfDViu5nn/Ojv2MnlNEHq3ta8JTp0Lrq1D8rtJQMfwnyZO76J8CwaZE/fOoKsGk5cZmgtum4OQm
	HVjPrPxXh+8B7sn3XePPlW1F8bfJd7x6PhOdwQXU0+HLBe/+t6EvT7U2NBclGAM7C/8djCMGcS5
	74q92gbPMX/bZZa+se2sCQNqfTMcpvox7s+sMBNvbQ6vqfIX0V46ea7/7oxPXLN8gT/0zcDZ1Vp
	uX8VWrmaRvMWp7mPYTu1i2zkKbYz9lX60RPFKi+txe+mwGA6JZsLGqg7sneybezpaD+cK3Q+ax1
	IRvpMTWF3bSt4QOq6sgKAq1uVAGlPOrQkURvY3EoJxHMsJdnCRXGhR91uXYmcrJSzi+ANHJ1d0T
	FtaVCof0erxBlBsrS7MaiAyW1RbtvtAr84XEfeuEs4
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr1386913266b.9.1798583830480;
        Tue, 29 Dec 2026 14:37:10 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:09 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, sparc64: Sign extend the immediate of a 64-bit store
Date: Wed, 30 Dec 2026 01:36:55 +0300
Message-Id: <20261229223656.1655556-2-utkuerol71@gmail.com>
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

BPF_ST | BPF_MEM | BPF_DW stores its immediate sign extended to 64 bits.
The JIT loads it with emit_loadimm(), which zero extends any constant that
does not fit into 13 bits. Storing 0x80000001 writes 0x0000000080000001
instead of 0xffffffff80000001.

Use emit_loadimm_sext(). The narrower stores ignore the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: 90 test cases gave a different result
than the interpreter before, and none after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index a2172100dba1..c8760ab98fcc 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -1308,7 +1308,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 			ctx->saw_frame_pointer = true;
 
 		ctx->tmp_2_used = true;
-		emit_loadimm(imm, tmp2, ctx);
+		emit_loadimm_sext(imm, tmp2, ctx);
 
 		switch (BPF_SIZE(code)) {
 		case BPF_W:
-- 
2.34.1

