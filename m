Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583829;
	b=DzJY+fukgSgKA9DrhtfjVTl2pFkvdIwhoXeht5yVqxNescpuvjFSbkJc9FLFwSJjESEc
	 dtWhudqZRnSfoJvK34tXNlVMDb4bYr7akl38W/60bbjZjWjJSRghQd4syECJrRezW9N9g
	 006LbpuKYj8lkTRhbUxpUued664F890BruC0cwUJYgPKw1FE0pm3vtioOe7nX6CC4Ffhb
	 fRRlTldK2dsgcJ+HRlylVMXT/vWG9RrVDJ241FggneCD60xoZxEXXvFHSveW+oLeg0oEI
	 09OofsvDN6vO7LIvy1/Jmx4xCAmkclA1GKfchD6QiweSjkGK4bFvhXXc6tCXA0dpjsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
	b=J57v1RBux78maPKYJfOBXpYY77ZKGthGKBEj54pqNt4PQl616vNwORm0XABPMtFyd+cj
	 V7PV8a9abB++I3ly0p1vjF7u2SPfveKuFyZ1DMSHuQyvsJt30IHz4ZKcgtAO61erm4fDF
	 CsKJMm1gDPP+beOYPwLZuZma5Ps2YAiqMNIwX3C/L5uCq3oGYEV+QclTbDYCyATxaDWbE
	 WyEFrcC9lbQL0ooC1ML+v7YF8/qyBi2TfT0ntaSfjvZmGVrxPnSvqMMyv14yfipUNCA3x
	 dyim9+IGat2ln1eus0tk57RhTpcJiS1KiGWSjnDonY36pSUzMlnIql1o/0BWHi7AVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgMu3jq9;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB18606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB18606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgMu3jq9
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566eb60272so1038501366b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583827; x=1799188627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
        b=fgMu3jq9ceI7xDBRSWUyg4nak11kV3h5lWJYmDbl74TGpR7kh72ceB68g7uN5mk99U
         6nOwvzePV0FA2Su9dVmKiPDFYZRMo54LwgNYOAMGZLJSg00BZowlAK1YmbbUca+s6pdF
         pH4yZToW57sIUDe4VwI+5An1+f9raBUUskumgSB+R5Ux3qk/xgA/j4SwRlPwGrjCsgnl
         1FLW1bweOWNJKQ2XaLP/R0xZmPLNnvxcl5ZYeISR14Nj1vGtcgHILiEcT5EnHD5GLrH4
         zEcigTm7Q3g4WaO00w/j5ggHzrJXeU/tiid71sfLVgrMTJMvX6RIyubWPOGSuDs6ecbN
         hoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583827; x=1799188627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9M88RQhT14KoVbSV0f7+QtcXArIPNQAcoLMXFzLfBRU=;
        b=fci3z8s2A66QAiHVyqcf+hySa0VYfacxxn6LjodZZnqgGkgN2mB6HYpDNlScK17t0K
         hCDMSOHCKouXMdVlLNemHdO5Of+Y16zYY9mOe1vmSNiuhl5DT9sb1JXz6aqXidryjXY1
         EMBlujrwPijIvdbCO1GPWzJmNNEDg1+mioKOD7Grt7kIXFfDqSUhYa4rddANf+bqd2ZX
         U7To1iKmiJynQN5ld1gBD3ENcwaCNEL0tWjW5GBklzLOzF4Z7tgHMsSa5cBbdFFS+eSv
         rBUk3vONTx9L8TUB+xcqpO1kgB9PXUXr7rPgsimbfBiNBMoUMdf2qWxzYhaPuqXJSM23
         B0FQ==
X-Forwarded-Encrypted: i=1; AL+hErFVetkhEAhRSVYCskm7ZrVKibdycQ9uXGTsPvFypIi4VfGTB3JNWVIn8oYMesumKpuiq9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLe8GUNooIrBrYVD3PRNiOrmBBkHprzk8FGfPSOC0ce936fwCL
	yEjj5r19JzInoTC4lxW3VRJmMKMnrQPOXiaSKSdwajk/YwZraETC+kzL
X-Gm-Gg: AZFdTZfdQn26jiBLkAMUzrnqH90eMMn+LgKTZOG8Z8j+uuaN7ZUUHML+wwMVb9PBes2
	VuB+I7HnY7hTrppuW0mdnKG47M7bgtA87c92FU7fNtyDKGIWqVVxpgwGlAS0hBXwILCAaLeP4Og
	1ki+te61QvYViL2Cvw0wXeV0eOrGvKwKt6j9i/bfKhA8Z0Yl9jSqvVzV2kbRu0Ye9WleDS/wAIC
	V8ZfMVq5Eg8CboKAYEdcjREd36JsMAOuAAEV6aWcPCScFDthY/loOfmGqK2wzHSjK2gxz/4FSzl
	IRXsZtwExUzVC4p2K2qUrsKPljGx6oM7dfsJ7nAdE3oMyweOdxjtQUNjlBbj4zpfEobhdUAR+6q
	5El4KlTNCNMqCdr0zKoX/HM7NCqBgw/tBZQOci1kE78cBZskCHP0jZ997+udRG4kLHZqqcWP1Ah
	5S/9Ff3msVLfC2Gtji+O+Q9OttKbBFyl8uxhftjBXka/NX7cik04dCga1UUIaXUiy0UB7NInTZ+
	Rp/A0gvGsdScyEVxyF6DjKCRW6F9xBi+d/0phLBYuyrWSwWlzb10h+je2hSS007VIuQrQT2UYOZ
	Ftjla97n4kLvHpeRHpIf/B8RVnhDQGzIfYcXuF82tq3S7f7YHj82iIlQAyDvmG0Otc3TQfjN9SR
	9R+0sReVWq3rozL/7xkIB8JAY8UYBe+vZwoMsav7bjTcr3tS5Xr5MnPgbL6/ORLVy494815C+wy
	qWmreUL23aft2jw9bLan6bbqiDOEfmcMHEx1IkLJ0e
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c59ea5e313emr1674085966b.4.1798583827360;
        Tue, 29 Dec 2026 14:37:07 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:06 -0800 (PST)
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
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/2] bpf, sparc64: Fix two JIT miscompilations
Date: Wed, 30 Dec 2026 01:36:54 +0300
Message-Id: <20261229223656.1655556-1-utkuerol71@gmail.com>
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

Two independent fixes for the sparc64 BPF JIT, found by differential testing
of the JIT against the interpreter under QEMU:

 - Patch 1: the immediate of a 64-bit store is zero extended instead of
   sign extended.
 - Patch 2: the tail call index is compared as 64 bits although it is a
   u32, so a valid index with a non-zero high word is not taken. No
   out-of-bounds access is possible.

Patch 2 touches the same function as "sparc64, bpf: Do not count a NULL-slot
tail call in the JIT", which I sent on 2026-12-29. The two apply in either
order.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
