Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459275;
	b=qmA2Cweic/wGKmlzuyK00ZyOd7kLr/1qF+hiZrR6SaDfiIOVuLTYNJ/5gUMD8Czhlun9
	 oKvuyiyFZ7KicKM/VKRAUQDGGlC7fVIfGnsPrR/CRBJfvw6exjGOfxugfkgRG+08cKYt0
	 It2lqoMmTARwlCEtYJokFh0n6xSSrEp+1vGcoS4/YiPDUSDIGmDpQyPPVSUKuQsIPY8tS
	 PoLxCDt+2mEKZgcrX3mw3EmwuSCBZJ1WpXz/HFGF4bHC5Kzf+2PWUlJq4e5/Nu0WXRd0B
	 20CiF9pEf95df7Mg+dLFzKlqI3PHHbhbVPc1YP+v+6NPEWXLyicybttzcf2zBBjik+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
	b=pj2zvY/vnnsTbUF5a/9bai6n06hTOoDWC7Zrgo9rWMUzQYNJA4b9OF3nC8lRsw/5Pa36
	 DOgR1Srs/aknOokHwaaTjC10FOwCuRJkZzVwyrCaRgZPSi2mNvjMASs63s+PIis0115ws
	 NxORLRkQ0atZI7kCu760UTuAf/tsB5lGCoeN83BVMnPFXaLeegz6McU+QPpO3fXDGJb6v
	 eawyM0bKnCrEqr/mQc9dddIq9ku/BHDJKZse+lbQ3m+YwNnAmiexMTeNoosbgO/yqcbTs
	 yALh1FWI04enZntRMjgW0eegsaHPl9SMre7MTW2HV73pmNgjNHBMyRbE/QIXkEtbkXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWtkNkb0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8AE606A686
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8AE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWtkNkb0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso37133955e9.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459273; x=1799064073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=NWtkNkb0Yl2bn0NLZa2HyV2LHArZJiiU4ShNGmEV1sOBsbXkbx6C9tiF3IM8pkuQ1l
         LIoudHuahS3Pw2yHhg+BvzL8uAsKL/IKnpWqfOtO4DCvmCCAzcbrRF8hjktG4KxeEP7O
         IsUdXKNciswFOmAGXWOTKTxZy1ULlYpeZcPTSmkVdrHvW8asSaV7Sc6Yy3X0gzY49Hyj
         Oq8EVELfqh1aM+z6ftuIN/wVGKlTWiN6vC47Gqh6SY+An3VSBI+FIRBaQJVQc9IDRW1g
         Wwvkxkaww9H8XeM3oYIBpGApCxJwO5R9IyhpHs11epXNE9bbQAYifvDULYHu8NFIWlXS
         wBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459273; x=1799064073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=wyX/P+EwrYVtOaXPhRa96mNFiPO6EfmMmEMwOS7HN7rTyUlBj+y7+or49UnisQQAPN
         KPEGAgp8pNV+xtmEftsXlMvstdLx0SNoDb415h4DmnEIEMD7pLsTH8BvieoeowbcN8Jb
         kBRVTd9jxA6SM/at0umfP/z3nhqyzzdCtfkEaIqpmF8VFa3RCt/mXU9hoKpFlNYSHkEl
         c28kK7KWuLaoJt8HtxYcNaFQl15PNrEpY7xPnzOrON3fMico26wKOBKMF/RcIhghtgs6
         0GlCfw5XF4Vid4USvid0b8WOl15o8Cw6aegi4hh0NWMm5SIDjt7kVPz14mUpXH/HVJJ4
         22TQ==
X-Forwarded-Encrypted: i=1; AL+hErE/aOpWb59mpEhCirQi0H8Wfq3u0JoITMy7h4aW0bf4XiRI0Im/ZCFNZ8TQN6SDITZTmOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdrhdIfBT0f7e/BmtHmxVUZLfmD4ds7WTiEBoJpsAsCHLaZFeX
	PDfdPDBP48OYCBtFLY8z3zcMBsM7SaI2eePOBczT0KbolHK9HoW+yKvD
X-Gm-Gg: AZFdTZeWVUyBeSjlmOCJQ7tNK2GR+5qWmJTEigFetpKo6aMa7P5OBkQvY0C3bM3JJEM
	z+qvrcZ3g58MsBHFHwzJICWPrFR0drFUgFtRC2O4GM/fsaooY027UOS7P9k2PZdO0oxwQhA5J+9
	d8MySXRCkMurGjdkm+MtXhfxRqfa8p01Q86f08kzPy0GTxrhk9nOC8bBDmb4I6m1r6G0LJDHAzT
	PV0pp0d7tJ9NPU1Urwd1hyRSF0vBLNqe7SHSCZc7T6pjidhfh+0yFYIRRRw9hGRC6YvnqfEeI+K
	I+8ToAE3WmSbPLThs/zbKsboyd6WdHPhNr0tmwwl1z9gPvNyfRyn/HhuZWEZTM+oU0KhzMM6k7K
	cyq7lWIJPUWRXrZzuL520uJzZqEI3i1z7k8sJ1EbXF2wWNIZxqVvlaREEKkKUW3Yfd/A5UFSpTg
	anFRXMIjjhm0cK7n8CxyjSDLUoa96P9zDLkeoKj9molyz8g7yNWwpyJddC5lPB3qnyo/3rZ9O67
	GfHsTvWk8p6oNT2otyWxtBV8V3Nd6VjvyhoqLcpf/AeWKU7fryVdLKntOx9MuVi0xJGq3MtJf9p
	yVJ03142TiRWRfPANM+2gw4M5Cz6ehK2/cgY9aUL0qQo1kESq4G6Bd7BBRY4daIHT/aPl1WaPtI
	AGhRqFLBnGManZXw0s200Nq4wdUAMB2pCZcoHuZTg0hAlHHeqHuhxKv3eIp+UKujh+8LZxK9GTT
	tBX0JMq+O0MmJMQLftM30KGUW5ZIOQY7j1TX5dCA53OXqZhNeRcrq7ch70mFQ5FTFFylUm4aNwr
	ds=
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr65416725e9.28.1798459273461;
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] powerpc32/bpf: Always extend the sign in BPF_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:07 +0100
Message-ID: <20261228120110.57898-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

The JIT sets the upper half of the destination register only when the
verifier does not insert zero extensions. But BPF_MEMSX is a 64-bit load,
so the verifier never inserts anything for it and the upper half keeps
an old value.

Always extend the sign.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..8b842642c05d 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1078,8 +1078,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.54.0 (Apple Git-157)

