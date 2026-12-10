Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933566;
	b=Ip2CQUpVaQpPy0OCgVakPlyLoSvBm2aQJK/gfLmheZ5TBU7nXwIXk9NJmIGZ3EILKMcq
	 PixYsiOY0RcWmQ+tBWSNFfuCFEWORvLyMb62lqqffU8S0jyJ25xVPvOh9ZCM7WCsWeyiq
	 FH2bN4/j6BU4Jol2x3xq4oHfBj+AM4ZXxOIKMYWzd7siRVNsqYZJ7LZhe+y1iMWMyKYIf
	 xpfL2CeYV6lLy9s8sbaif6guiCEiTx/GQ5Bp5GUBZ9fanTBkpVbSw7JoKAdu9zNuv03U1
	 NSjY1MctIwJKmRiZ5P5fJpRrJ2UUSEu3JpSvOAl9lAEMj57nom1Y8EWxtr/UbjDT5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+efOOdHxo9bk1Va/6w/bW+LwPft3DDh2MdlwZKsfb5o=;
	b=Hqkxik1EV7fGc3auQEaMzrwvPAIH38YilpD5JBtH+0+CJY/rHjwPvBnPlPQzeF+5MUgI
	 Kx3bMy+Hv/O7+zEBN1YmukQ405IByBvWdcmMmOApI38KSHMHuACU3KwVCTmHYLxgDJacq
	 vf9x9ZYJaxMDuk9Q15Q9WKmPRGjf6hm2Hcm3AmqBtUqz6bH9RpAit40O9uC+EsKSzu1Cx
	 p524Cj9JoSn/VjAubJxbzEV+3YqF2hAZcJ9M5zZq+HI1M+FzGF2YBtN7d3ewOcAoTz4CZ
	 1u59mGrQW2yLCuS5n8sKfG3fXQNuqw3kHWL5pTneDZ88EUAljmDOzNGXw61IeVqoZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsOhq+yl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C05D606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C05D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsOhq+yl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1727045e9.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933564; x=1797538364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+efOOdHxo9bk1Va/6w/bW+LwPft3DDh2MdlwZKsfb5o=;
        b=YsOhq+yloNDtJ8VypVywBBOv2d301p1YUzVUHQfMU4yl2wbhnNkZDKFpXIKNm/BVmE
         QGo7Jbeiw+YlXDyM6hADVB9eDZbwrY/TL67xB/qYIvGNj8Y4fHHNpruU1K8eK/6jSUkO
         GAMF7M6z1sqfiFlO30J9t3EeEkKedOSjP4CRqKSs8D+ORmIku1Lrsj4bi2aVutg4WLd5
         KO7xp4qZb1oiFb9l6K5dEg4b7c+2zJhc8vqaPgJft20vG1NRAbbJoA6RNoLeFp0WtRu3
         LtgUn3dHnfa8X5o8rY80keMN6+Umaa6IdasPA3NgF8R1MPp7eO4SHycJS0WbHEZ//p54
         IzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933564; x=1797538364;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+efOOdHxo9bk1Va/6w/bW+LwPft3DDh2MdlwZKsfb5o=;
        b=gTx8ceBUR1di+DQ37FbGrcxTf8EbW0NgmvjlYmzLFkSa9VsqA+DHpKcWRD8i+8qscL
         q9AQktis/SuzDmpQA6E4ZffoJ7So+v7WOZyXrUoseG4mbtjugG6LrR1GwFVSfJQd9JJu
         bgCNsOoLi6FtcxzWWYgWD00qghYK+bLoNPUEkNsShPB36+ughl2WoljzEmvk+EroqCZz
         thOh3YOVnr1MP7lLrLd9yDNE1BAtA41F9XFW4aqHxsJoOWAKedHlECVLVm3YxTy+tDjg
         VOCvEd/gqzuc3nNsUC0hTWs4FXrFIqUk0ucvz8n/ISpgiftfj6xUWQxjsE3HLc598b0h
         A3BA==
X-Gm-Message-State: APuU4Z8VkfFSOPzSVqpP2JPpYcEMm7gmF5MudH1lFYun/pbsQ3/eBLEI
	4PHXmSUAqVPOc3dzKMZDckXAqE87XBfBDTWGryqFQORSREtW/KJ/oIW+3Er/fzLkZFpf6RQv
X-Gm-Gg: AZFdTZePbU7oBfu7Ux3VncTN/rYr7di/ZqvpqJ/9zhGhfwajOty7Cfflow2vAgsM1Zf
	JfhFbbKAemBBMII2V7TiaG37kOW6si+M4y2EQx6EKBgzgxzOSeOAEaXJ1HCitWxaeQ6/thP5+Em
	TvxdGww7vmlLpZaGi0cF0dimHOUbAHtL78xMevUt+rJ8XlojFKiVRDQZsVMiq/+ZwPtwS+c/HqR
	KZREG32qCCIH2J7mKYRHkbvOaP3kIczRl2w7BCJjWpSQPLSxie9/AhSXPdksp8LszcDvLZ3pXZ5
	eO9vbl5MZJD5BzRJKob/BdHNtgTk74nZta6Jmj+wQ1F5zcrHBiTk3kYZd6hoJR3KVzu2iluAbF4
	lgAq2LHCbrRBjxeTS49FPXHYSIRFvgv9ROPta1v7ecqm+q2ukHKRsOKGLi3uaydRkWyE7wIutdI
	7Cf7q2O/JY/uuSIgGjvva70j1tCFkX+l/e+aST5dUvEldJMAZxOkaAPgOxm6HQcK/TBCpj7MhZh
	XTlo5TEsOs/GwgbPOaT0k6VeYKmz5cN/cKQUG3xZKc3BUtoQRmaAYZHyPIWNf9zW7dCOrwi4dAp
	Sr6VX/UvThzQnjwPkgWq8rNSLZv9HG5ZFJ0tiWU8ezv+Q8YoGXqlg/OvpVL+BMROFjq4/Q==
X-Received: by 2002:a05:600c:8b70:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc27a3fe27mr6586485e9.29.1796933564209;
        Thu, 10 Dec 2026 12:12:44 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28897d8asm2437335e9.10.2026.12.10.12.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:12:43 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf-next] libbpf: Ignore integer names in bpf_core_types_match()
Date: Thu, 10 Dec 2026 23:12:37 +0300
Message-ID: <20261210201239.334816-1-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__bpf_core_types_match() compares the names of the types it is given
after skipping modifiers and typedefs, before the per-kind checks. For
integers that name is the compiler's spelling of the base type, and
clang and GCC spell the same type differently: "unsigned short" vs
"short unsigned int", "unsigned long" vs "long unsigned int", "long
long" vs "long long int".

As a result, bpf_core_type_matches() fails for any type that contains
such an integer when the BPF object is built with clang and the kernel
with GCC, the usual case. For example, an LSM hook prototype with a
umode_t argument never matches, even though size and signedness are the
same. This contradicts the documented rule above the function:
integers match if size and signedness match.

Skip the name check for integers; the BTF_KIND_INT case already compares
size and signedness. Names of all other kinds are still compared.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author: with hand-built BTF
using clang and GCC integer names, bpf_core_types_match() returns 0 for
a func proto with "unsigned short" vs "short unsigned int", for a umode_t
argument and for a struct with "unsigned long" vs "long unsigned int"
before this patch, and 1 after it; integers of different size or
signedness, and structs with different names, still do not match.

Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
Closes: https://github.com/libbpf/libbpf/issues/995
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/relo_core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf..8f32c026d 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1588,8 +1588,13 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	/* While the name check happens after typedefs are skipped, root-level
 	 * typedefs would still be name-matched as that's the contract with
 	 * callers.
+	 *
+	 * Integer names are not compared: compilers spell the same type
+	 * differently (e.g., "unsigned short" vs "short unsigned int"), and
+	 * integers match by size and signedness, as checked below.
 	 */
-	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
+	if (!btf_is_int(local_t) &&
+	    !bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
 		return 0;
 
 	local_k = btf_kind(local_t);

base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

