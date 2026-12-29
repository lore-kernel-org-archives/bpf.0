Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583841;
	b=dedI9epPY47Htu3SaEepPcDnLiVO7+QX97k0Gt70N36GXd1lS/iU/arXUeQfDTI18GEP
	 Wa+qCXBWu6sQqUeWE74Z1epHCyKry8ODN+3zUuQiXozma2qmgfQepNTF1M+Owtjws4WOL
	 TJuVionTPWKu+LwlZPK+MpgmUiz9oPXkEDVho3Pql3y4lXtZDXkcymfwPFe9J8n7EWwRk
	 ywIXHwyDdNuCp0Q/Us5RywFhxj/cOns6kI0tLRcEL7y9n0zGOZcLdiShg4zkdRMDu9xCB
	 umSwTcg/ECR1ramKcGU6u4seDR8/ec4/04bK5kQMxxwp191f1PosuS6GTYXuRJ8KtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
	b=B7QuvgdIuEPHShMURIZHPHKrRljrZPK/sK5MGL+09L0T6VaIUPM6nmV6xibGICs3JWor
	 eewEdTMlH5olfERM42hE6AOmKSbNZMsDJ17fRikLe6qvBaqzlEE3fcQlKFAahFfnsWhxU
	 U4uaxfYDvWhYKptXTSON0Nhsoj36Aw7Hwzh7yLVwPpv8ijD2ihVwz2lo5CW139gDLeHEZ
	 QYJNnCgjVSU3Uc8fWYG2aoVtfvoKekBeBsvPOtVZwu3+ooKhRSvC2lIdvJWE6j/T0idbT
	 oYpztV408KAY3YsYI8s1eRJMdd7wrfY2Tp6UcNzZoA0EYGMRaM1uNEGFuoK+w8qkeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuynbeOH;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D38606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuynbeOH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso85538066b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583840; x=1799188640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
        b=kuynbeOHDJ8iwk3P/Ssma+gbaCIGQsSZVyeuWVD+cXB3iauBwhdL0dwikZFRhMyNOs
         uB9FMday4l1Q+eNClKBJ9Uq3Kv7xSv8rlmN93I75li8RIykiAinLOE26RSpR8+zQT8kK
         Av3viw5w43xOfwd7gkO64DBeq3yJAS+nsIZaEKalnNeLXR71rQpuO5d1sp1juFMDF9el
         NnI/dY6z3h+2Fk1dLJLfJSnPvrUjut3foeSfjG9bKKfdXfPnBzohGRfsbBoVnQmptNtM
         Si3hFIzDyThpL10hoAp+sCmo//iAmNFisPP7Y/Y6Zv+ASuUtpfisorSJWc1gSAbEIX30
         n4xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583840; x=1799188640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zqe6wN0zI66rg4j+n6YoraaKZoGoV1FTaj99SztrU8=;
        b=kswKTiVbsYdtna+yLg99pgJMUwXKvj5nFJbxIC0dCALjkKLgRoD827OmutS5zEHbHx
         IBlvrYLwep+UThXpGpgRHo/CAWLQEaWnF+uGiOyTAynrUrGEZeHOuB9L2XVpQIpfWcOt
         72LuurEMIxRbjEH7xq7vTK/lwu4Q+BtTDrEg4PCIUAElGYamVr+33acO0mwiIUg0kYWk
         TzyrdGDmQTUhdP9H9TLGRfAp8e10lMn4AnVGBvIQVBeUhg0ih6nx94CzpLurx7yCiIZn
         aVDyL8qAPIofcnhPhJ/mqTe8dr8uJXcZaiOGUKD7sLDl7amkCpTFl1tc+2uUabjQYPmz
         z27w==
X-Forwarded-Encrypted: i=1; AL+hErEedZN2bgyXHzx4H5dZzRQOzytEe4y5ypZ+st/glChgeFwCsykpuWxKUvgaIiRUjUzC/lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGuE9GjZM14boAtx9Wx8YvpBDew31ZJJUFbD2USSf3xt+C6u4I
	B7CAy87YtJQ5GYC/BAYXb1gshTATAO7ePeunsNoADSZcflCE19hb496a
X-Gm-Gg: AZFdTZcRtTpTXC+nmQHAnH5VpobBNgLFuY2uWLkC4ssCeGWP8XmZ8ADv9KoCPOVD9XI
	8t2IlzHH7q4QM+6n0oVsqalWzBZUsLnwDXVioU7ftitceWVikyMbxZrXfeLqJm9Cusxhq8XPUrk
	JExvWMrnoNwh+DjyRRfOjAA0Pc1otq/q3lovx7hKAvet0xV+XWPv0YkdoNx7pJm2QuR/3Q0Zc1J
	fyqgDLmD2rGn2mkkEgVKwtUVdoiRyJI+s5IIgYei1tjoAUgq031dg6vJD4nmuG9psi+vIbd2G4Y
	Ee43il3gmasnI2GYLOd6Tf7PzMvPCfTZTwj8bk/khQA8gkPkB8DA4yNNOF4hojK8xVwo7HoKuQI
	cCVrVsyN3Pd6p+hdtCIL8YGcGtshz6+Wuuy0JKoDsHtJISFB86aRmrMZGSMvd+/mqdCkwXWjWvz
	zMNuMAPKxElN/LvVC4CYZSI4/sGLjurxDtMb7Blg9beweWMdX2v0sRdl+CPhNQJehAvBPxuV1Ld
	1DjhGmb57EnN23JfquKcA5EtwRSFBow7GI5thw+M1pA72tDIRgbFQ5qMTrW3Lq6INRz1XGzvePi
	KIoqhpl0qgbgoUaeKxxFVEmUePi0VspAu1pjPmox6UDkymWf5WUmd4b5Acd2tAf8cvdIhVNQr/u
	1s1v6KOrvWu1pDizdwpTMlN9Om1CeoKd4VK7fz2faFneSAZFx7CEiYg64xHJwoxomxDwdFiUClT
	JhMHKT7BBG+m/a3KN0q4uEdjvzMHu2DZe/4w9AhQk2
X-Received: by 2002:a17:907:2d25:b0:c55:7e1e:c956 with SMTP id a640c23a62f3a-c59ea81981cmr1431530266b.23.1798583839521;
        Tue, 29 Dec 2026 14:37:19 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:18 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, mips: Fix two JIT miscompilations
Date: Wed, 30 Dec 2026 01:37:12 +0300
Message-Id: <20261229223714.1655609-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two independent fixes for the MIPS BPF JITs, found by differential testing
of the JIT against the interpreter under QEMU:

 - Patch 1 (MIPS32): 64-bit shifts by register overwrite the shift count
   when dst and src are the same register.
 - Patch 2 (MIPS64): the tail call index is compared as 64 bits although it
   is a u32, so a valid index with a non-zero high word is not taken. No
   out-of-bounds access is possible.

Patch 2 touches the same function as "mips, bpf: Do not count untaken tail
calls in the MIPS64 JIT", which I sent on 2026-12-29. The two apply in
either order.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
