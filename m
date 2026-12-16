Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423760;
	b=VvzSfJxryWcX4DPvNgKN7Q/abYF4pPwAMuSsP6LJu14NEXrR1Wy3yy1RGPp3VCv3zAhu
	 S0Z5UbIYgZIK6EC/N8h74iGkegvPT2LIU9wZe1oVdKrABzNm+OZ68H2gmGZdEc+E3cWV+
	 QyFEjfAnaYbDtcV5KN1eMdQvrOU1gp4SIc2ZNHQcwkwA10EAZnbaA08idYIBxsm9DrcZN
	 O3V0WW/WcOnZnvWozTO/5Q4PHRhy3rtn/bRWmfAxEuJrG7KEMBOZGfctgoFHO3eMWjFYp
	 bLYmBaIkDVRDXevhyKiCDLEQE95EQW163IgeZxAYjBiZzXKGNAcu+txbGfVOY2w5jMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cIuIgqsGjrh3ejq9xZpyE4TNEoptet9/wjcr4LhN5/4=;
	b=OhHbIBVObSFy+ZrxKS36jIwuII2evH3t+NecBNx3snpicKmDiKhgaGIVrPDF4kihw3n8
	 tLIbojNAV9Q/McaI77HQ88LIUilkAgJIIizS3OXzuvza6NDEQPPCtw5RAiRa4CObE59fb
	 NvviuHnzRORqokiQsc/GNS/NzbnlHeJ0sOWgFO6nSkfUAU15NplPRv0pe8If9WLZLiZfI
	 7+kfyakvY/nFLHSio4GwdIPk2NgMBD1Zf4ZZWH8OBgk81Pn7h6FLpdMpIjmJGUAk4jM5H
	 HZJ8DP7/8HQaolf8I1PZJc73Z/pXyBPex4hDlRScdCt9SovkRdcthswVHDR08xKfE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMaykauq;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D127606A32E
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D127606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMaykauq
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9213f004a14so19282476d6.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423759; x=1798028559; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cIuIgqsGjrh3ejq9xZpyE4TNEoptet9/wjcr4LhN5/4=;
        b=AMaykauqf4QBgdnC/fCqFCMuBft1xOoy7wwusqSUASafwejVp1sXjdlcxItNss48LA
         wj5pmBhZ28ocUpt4DfyUEMTfMbMms8G64jg7Wu5sta77wr/K2NKpStjD+6lvGQd0PjTK
         EJ8arqa6OfqjBTCTdkGXU3WYyDU1mqGBOfAgw4NGzux17gjFqpA1OrtoctJwQPNGaBvS
         +hOJ6KLmONhBN16wguwymLWJvEJSXhO2VmDyq5n/eAf+lo4ViBHU7CFbabm0cbpSYfQY
         MCNy4MXfymG7W4sC+nfDUkbGCwgMpegbnI8bYQ/QjaDXJ3XbOYJwKtRJeEoWdoYk5HUw
         mc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423759; x=1798028559;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cIuIgqsGjrh3ejq9xZpyE4TNEoptet9/wjcr4LhN5/4=;
        b=mEhfPnNNHOMwBMjyPC3P2+7AfUJVQAzKrX6Oogovlj31+QF+jJlVPWaMeuUbpiMgLt
         fk3MrxX9J27k5Rwj9XrCDnDCx1oDRU6Pspjo/11WOVi5F+eFZSwhaPuXcxniBB7i3/vp
         zMoI1HNG3IYojpd0D5Ppnu+EVcY5AofJEweH+a8Y7xQXX9sf7LCBaqVQfj8pTwMHKbzX
         Wo9uZHfO/TcE8z/qwRM8UXpzz6s1tYJWZIVXXYH1xbIKWjmvtjhfIalXCsRyYmpiuuvE
         2LGxejM9IlkdRb9T7GPHt8wH/RRyLZ8Dg59Q9M/uXBYYVgA2v3W+uDEXTKXf8ZYy5KVi
         JpWg==
X-Gm-Message-State: AB4q+uEooa9G5fMbWBp4q26Ueu1UAdU5TDM974KUdihMEh7WfLoTn14v
	k+M+Je4te/kT9BeoOl1KBHhxCUmyzLYc6fcK1M5SuRcteB21Xm74NHCm
X-Gm-Gg: AZFdTZd9vpyA+wqORHL49v9XVJg3TEgUIUcfJoEHfugGCWBIMZpi7mhHjKj7tFEZqn9
	P9pV2zdZzaAyQyZ2RFNnzffW01jgWZJNJTiySfkn0/7CS4zCwxFG6HjeyAtbsOzaaPCYSdg+DUY
	0+MsG6OdIoe7KVDLQ/xzjBFLHqBhOr7G4W2N4Q0V9yGp+yaKaMP3F7bfH+FCehk6kE1WF+YZGbb
	8IvnCA00+c6vtoTxew7ad4fjv89WKLFdHd1k9knvTuLPzJ2PEJHoMBckkRLtt0k8pW8L/o9tRk6
	GhsbAl0vHtn4N29WHue9pao8sXH6jo4CvqoT+cnQJpGmblGX+rL/bXHmh0kp5nTbeu0rVIiK7Y2
	8eQEdr06AfDjv66tnxM6h0w2OPv557s2MQmcZnAo4Eojbuku2ks6x4iRfMk+3KN16MRMtZr3bCR
	alJ39zM3msewhdEx1ciWHmOkgEuIWp7/DvaeDv1MlYZ/ncBNXkoBm6UIyJMXiW07PCIsPPKklWb
	QpubtTPtkJ0gffwZeH50COWk2fkeIb5tMmKGzbZRTobQZT76An3QXXrJb+u6Bmnh/H0i2pCQ4Vh
	eomhDf5jRQsFV2/O1wD7gh5G5ta+lPqkXpTqOis9LA==
X-Received: by 2002:a05:6214:451f:b0:921:1e23:3e9c with SMTP id 6a1803df08f44-924366b291fmr37805386d6.18.1797423759095;
        Wed, 16 Dec 2026 04:22:39 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:47::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm17608736d6.2.2026.12.16.04.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:22:38 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Wed, 16 Dec 2026 04:22:25 -0800
Subject: [PATCH bpf-next v2] libbpf: Fix double munmap() of vmlinux BTF on
 a parse error
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-btf_mmap_munmap-v2-1-4a30efa4127e@meta.com>
X-B4-Tracking: v=1; b=H4sIAICCImsC/3XNQQqDMBRF0a2ENzbFfKpFR91HEYnxp2aQGJJUL
 OLeC847vnDugczJcUYvDiTeXHZrQC+oEjCLDm+WbkYvQDW1ilQjp2JH73Uc/Sd4HWVjDDU8tfe
 6I1QCMbF1+yW+MEUrA+8FQyWwuFzW9L1Wm7r6X3VTUkldG2sec0edbp+ei76Z1WM4z/MHhhSEw
 rcAAAA=
X-Change-ID: 20261215-btf_mmap_munmap-5cc25eb64092
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com, 
 almagui@kernel.org
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423757; l=1359;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=/s6nKU9h+yeRBDW+kp97HsxNPxl0sl6JaZGBdDeq5Pc=;
 b=PdAGbKVZHjT/JXITee0ULTRKxv+hIJUmWoTOkW/D4Hkl+wXnULr4Z8hCY9CabU3T82Q5LGs3P
 iNso7NpLD1oDD8BwpNy30itmnZmR3an3yVyYCOd8vqgoupIlvzJOIC1
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

If btf_new() fails to parse mmap()-ed vmlinux BTF, btf__free() unmaps
the data, and then btf_parse_raw_mmap() unmaps the same range again.
In a process with threads, another thread can map memory at this
address between the two calls. The second munmap() then removes the
new mapping, and the other thread gets SIGSEGV when it uses it.

On failure, let only the caller unmap the data, as on a calloc()
failure in btf_new().

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
Changes in v2:
- Remove the Fixes tag (Sashiko review).
- Link to v1: https://patch.msgid.link/20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com
---
 tools/lib/bpf/btf.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db3b1..bd0c69eb0a500 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
 
 done:
 	if (err) {
+		/* the caller unmaps mmap()-ed data on error */
+		if (is_mmap) {
+			btf->raw_data = NULL;
+			btf->raw_data_is_mmap = false;
+		}
 		btf__free(btf);
 		return ERR_PTR(err);
 	}

---
base-commit: 28807e62a3406e8711b2ca7e5d89b2824bb463e5
change-id: 20261215-btf_mmap_munmap-5cc25eb64092

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

