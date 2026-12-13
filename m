Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201102;
	b=X6XbGhZNoj8G8k+W8DyWO4ZU3SOFKSl97MnPUZ4L2a8F8vrga72TR65Xm+go2dHr/srU
	 rElLPeiSaI8aJ+6a5/kHLQkcWe/1TDuiEsbzGNCLczJAw/iy6eny2xghDGxX0jP4uf9Qi
	 TKmFPuHr45vjM/BxAxZAZpfz5C0C3a5G7INJYuQVIUgJFqL1HvIyHTW7AKTBvCwXJJ+Y4
	 8loWo/rR2DTQK9W0fj/v/YqOwv2nL2C9YVcfHlnybkA8g+zQBvAfqsv8R1O88xtY9O443
	 h7FwJHKaQTUKuAcju57/yLN20Vn50/EpB8E+bSwOGdsFK21GDSYGUzsVXlGpeYpNeqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qbXKy4HmD0vaQdzT2L3v/5tF6ja9OGE2pd93OoLFaxU=;
	b=TiiHHUOpVGrHt8ciBUOX0OuqqpNKx2qJwHdqWILV0GBj0tA/C37x2CdXUaYUmLbSIwHH
	 sfQIf/oEo12t6DkXikuDDqjxzOSKdummotQN1Utho7UoznN21PcL3z0OkqngAazu57wCJ
	 3FsXr0CsO+oYMdYE43PTUyrS64PEA+HLvWQUPWsRP0y3QK3rhTFhppm5bzwmHlMSHpokc
	 W0Q0VSKCH5OfDA+kz1YfEDQp1hcGT36HuvZxjCZDqFbCd8PeaFDm8uZ2jPnN0+53+DpoB
	 qSvbwX8qVr9/KP7KGGsWu3Drp+WV0usR34NIcsxD4sSFDFfrmb4mjiGMzoQKk9rvubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey4t+mMd;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EA4606A32C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey4t+mMd
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1221423b3a.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201101; x=1797805901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbXKy4HmD0vaQdzT2L3v/5tF6ja9OGE2pd93OoLFaxU=;
        b=Ey4t+mMd8ujrPfamdlkdzO4Ua3BUVqpOR2cL1UhMODXae3zHh4f8jENp80aAGSGm7b
         X3gckUVlCZjU4Vk75AIpa/Kh3Mt/5Z/JlqnKuA7ppnESOYdhtXLd2ic5zLPkH2uXmEtw
         6kD8QXejC0kdVWdu6LhOm1OmnuEJji5Q8SzrHw66sagUcMLP5veOZbNl03ZicrByZg3k
         3FpfdvZdrM+xL/DXKC/7dZpOckZSCiCKji3WUsnneXKHWfeHPSuH/zocniTvVd2A5Q9y
         qOwamSIbkhxM0Jp8RHe6yncKNPd5q1uF8t84ovKJ+M8pb67Lm5UGi7s3ak2AvGZ8kS9b
         R0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201101; x=1797805901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbXKy4HmD0vaQdzT2L3v/5tF6ja9OGE2pd93OoLFaxU=;
        b=DHNNSXSHZz+C+eoIv/qx1y6VThvOav/s+pBAUF2mPjxGL7PNsA+iyBvHFin8J7g1rk
         /jyG7r5vRU30EhARDfUP6X5k7hmSPfPwxTWJKYZPw2y2hSuTHJgit7dUG7sDmG8Z5TGO
         8SC9LlwDhTET7M26L3iF11x9//qMMBmr0wDaUzK3rdaBW/V0Nt0oVhBTVHvzMvg03sBz
         +LXAb/fP7nHBBlSh6nEIV7hVL565IlmoSb0LhNNG6TDTUwU21yV6HQnQwRofaST+eToJ
         JeHKsyEzdU0bsNdaTEHfn0ZjPtYOQSkQTwzp1FhqcExfjkRBag4gnx9Yy/+3qtrPfm1V
         WV3A==
X-Gm-Message-State: AB4q+uFDpYa8QoFTc6UorLm09oMX/FF4X0hL2/9PPjabje/FbpUT+rTv
	wI2AtmfrK7KKeMm9Hx3F4XC++1nf8CFVkrKnZRV0neceGYpQeN0q8CsJcWeBGg==
X-Gm-Gg: AZFdTZe+x74lLTmw//yO0++FsAmeaohyEHo4db9SM0UQissOegQOol/H/HEBd8w0i6l
	bTivvBd5AVuVu1McvB6i00cuZvcHbdaUweFBUM0Wn0yy/g79zGVB2pVdbTRjhZNFltgU9sEBNNi
	RMat+hbkJK3wtcl7vYmOoAr92TZTjYJXXAWOcnvfuXqH6pHnml6LYoiul9pKg8saOuWKGdhMVd0
	sl5HjAoHqMg1xg+VXoL3lzlBOD6W3m2Hc3NIxkfOo8I2uo/r4Fis80wXL/vO2Z0311ZEfRABQfO
	TUb6WavS/3M7v41Mnp/3d/uTtWojZrKwr8FxX4HRBfXZ4OFvik8t/MHFFLaVLXrm8Q5eYEJrlA2
	AHuRLmwRAhC0juhVjjoCNW0iew54dTKXGYoHx0W2eUHA7B+ZGFWE7gsIy1wfMdGo1kiJaLMUkja
	mhAUsg30L6UQjmwoFPDOz2cLcvZvVMcXDS0cCHgnCPX6XklzartRliELN8WKfmA9GKm4RkSbFdt
	RKfynJnQHtk6nAGIneyM5y0qJpwUFVJ4FlVS/N3K4xfog4bONpr8wt9Pwuf2WTnk0rAphN4SVet
	f1v0loEnp468eSnh9DJJXfYMub37Es+rf9JCgOCTOhCTplzdlpBhZxhVE6n1gSF4FDuwCmW2+us
	cbx8nzej9TZcmA6QvC7EQK/GhuRFxTTEoIWdZoY+FO2z1ZAEtIUR5HjM+7Pr+fqdJfduXFXYAU8
	k=
X-Received: by 2002:a05:6a00:4091:b0:8a3:df84:4c14 with SMTP id d2e1a72fcca58-8e986141ad1mr3522987b3a.57.1797201101014;
        Sun, 13 Dec 2026 14:31:41 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm1929471b3a.4.2026.12.13.14.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:31:40 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 01/22] resolve_btfids: Ignore padding symbols
Date: Sun, 13 Dec 2026 22:31:05 +0000
Message-ID: <20261213223126.3689016-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

On x86 each function has a second symbol for the padding before it:

  __pfx_foo:  nop; nop; ...   <- padding (__cfi_foo with CFI)
  foo:        ...             <- the function

resolve_btfids treats both symbols as functions. This doubles the arrays
that it sorts and searches. The next patches decode all functions, so
they would decode the padding too.

Ignore the padding symbols. The fmod_ret tags do not change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/image.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/bpf/resolve_btfids/image.c b/tools/bpf/resolve_btfids/image.c
index 7a97a49e5364..a0752714be5f 100644
--- a/tools/bpf/resolve_btfids/image.c
+++ b/tools/bpf/resolve_btfids/image.c
@@ -141,6 +141,9 @@ static int read_funcs(struct image *img)
 		f->name = elf_strptr(img->elf, img->strndx, sym.st_name);
 		if (!f->name)
 			return -EINVAL;
+		/* The padding before a function */
+		if (!strncmp(f->name, "__pfx_", 6) || !strncmp(f->name, "__cfi_", 6))
+			continue;
 		f->section = img->sections[sym.st_shndx].name ?: "";
 		f->addr = symbol_address(img, i, &sym);
 		f->size = sym.st_size;
-- 
2.55.0

