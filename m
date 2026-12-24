Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136118;
	b=JXNWtcWATMJAedhe958EdGHHK+TXvqcKnPgg+qALu4ur91hUi8nEATCAQF6rHXl36RDr
	 ahffvYY+VTXNMGutGiP+RSuDypNPgLW4A/+9kmNJt9fbmBGOrieRs/j+gHCLP5LqfiN3O
	 Cgt830zzWqyVSBBqBClWRHIBuTm8DaufVSwxer299oLamAsxZPeU9gdxaSnqW/4ZIgGL2
	 cEVIbju989627DwNxwZXZdTk709VN624jhI/0rlorG34oA5F65dJzIwkK/dl1ICGRsSol
	 re1nvMuDaC2BfT6FeRpKn/R2VxUrjl+nK+/4cteiZs6nGYIUHI1LF8YLF6HGTO3XpDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xi/YjuYECPObovDTwFSYvpSoPLNXk4jpZQOvb8h8hsU=;
	b=zFKXKZhrrt7wAO5jiTc2GErrv1LDTfH2Bf8F8/iz5GtS2Oa9ul7xXTR1YLg0JfQmDnKL
	 3qO3KPotz1Us+BAUbmwcyE+16ZMqgz058zGpcsNIf116Y3A8idLIocirMuzuAHjzWnQJ8
	 7nabZMJqUSA88G9kB8wmN94PvEFmPV8qyLS8a0Ckxjg64NO3YereZiNSjSbMVoP7mxBZ3
	 Sv7IsQkc6DwQRvJAn6IplNFouxxGikGjV4PxFCwLWu01OCcwZUvyDaDsqBdO65VzO7oWV
	 p2MAsoivs3ykCHkSBGUJnLggOOQbeopwWa7eYmNJVWwig0IWyOiROGaBY++57DjoJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkNiTggE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB45606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkNiTggE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f157907a7dso10232f8f.2
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798136116; x=1798740916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xi/YjuYECPObovDTwFSYvpSoPLNXk4jpZQOvb8h8hsU=;
        b=UkNiTggEHcJOmfM8pZtT0S5j5TAtsphrOl/MHjC2hqfwgNSB+Z7gq590SgFucC3L0G
         EuzNTZlCgEmVhNWVwH6tUkeyDrBbTN5ozbvqvoxp9FIw1qgw83AyqSp3MCVFltvlAb+t
         31UX2jPezaDR2+IydYInha8DOLLF6oxZjavBvAACENpTz7PaJG2f7QUH0My9N4EPPstL
         xlfBVKRa9pt1c8QyYPrB9+009STjEytIBHnVkFj5Es2bZdT20Ke/26dOS/LAaxNI56qU
         qR9Ns/MSg/vcp9U7UUvB+ng2ONzdT4GanmKNr1BIB8rMWiHxYySmXDEtIpknEgx/SXEj
         jMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136116; x=1798740916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xi/YjuYECPObovDTwFSYvpSoPLNXk4jpZQOvb8h8hsU=;
        b=wOmp/sE/+nDbEjCMSwLj0dJXMGKbmqKONMSeyqPgTBJ16YmG7SV2+314aKfpCoYpMM
         8m/IBpYI+tRiiOVUlPGw+FSylyhYlSCaj6MlyzL1ch7LMiWylliH5DtS6Sk2Z1BOOrsm
         OtbHQe4b3TrlvUlRpRrwvSJVfk2N8AqG03qwsfQti/wohjgYnRkKuQRlxp1z26vUXifn
         Jh+fB0UzvgwW/Y3GgRTclzDuprPeyGzkdcl7TdJ2k1hmWEz9S8OAKmaTPk1dLBTvXv9v
         V+U2uEfMnyShXpYufDJoZcalEhd+NWiH3A4zighQOyU3x1wGu3xkUmoiPBGuUQ9LVxbc
         3nCg==
X-Forwarded-Encrypted: i=1; AL+hErFpxsSfLHECnBFkCTVugutOIB6UAAncEkCsRyxlQjyLmw43FGkfTbkDmstGUzUiXkSJhd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4egF08t98bjz0xh0SNfYBeM/7Pl/ccR5S4wZlPGWyOnhNO59g
	H4mN13sSDRfe7gdTfSO59ednjt1eXZajVRp5wjBwk/uveFHHlWE3Gqll
X-Gm-Gg: AZFdTZc0TjY1MdDaXO+8bu028EmfRiuWvMqgrlbLpTr/hSVeMh95M5OG+M/LQ93ZE5r
	ug/sboL0ZTbczBMcUZipzDBFh0qUdRC5CQvUW+LB90gHra7RwTnRSzuEhtl1IhtQrVMBT8hYwUg
	jee09LOg+dwgscV5jxUnHIdAfluFUswTGCp8e1/j70q7dY1meV7xwKLALyxQRl2Wv+sb5wI7mQD
	IkhDLkNzuZuxs4M5ZNSbSHwWXAYFbCHbAUPROHBAKxOqT+1k6ubxu34N8Kk6g7DVTH1Q9awwPxA
	wu0s7uOSO2qaBTMZl6lUsube16vITJktcdjmP9BKLElwiJXhnaqOk14HVZwhB9cH0VroXdebwmT
	CFviUr2tfRh1n9wKNKfYGC8vuI3SeGaCGSQtcFKgfNTiqmURHh/6xHD0n1QtCGP41AdVxS946md
	b8BeMdKYsEYNShWVD84PbxTrBzvs2m/TV7hx8KwGwPqvpk771qoiYbjOxIfvSfwngaBjsUZYtUH
	4GxLzoo6xS8Q/fo/jgmATypQt7t/wirAoeYwQ85Iih2RJu7kNWtlhVT6wGN1HrHhjn/f6sdggY9
	djGu3s+6ZPaI5XU7LLoRJrskZwxrDFEOX0qK16+7b5N8OMClQA==
X-Received: by 2002:adf:e005:0:10b0:4f1:37a7:7d54 with SMTP id ffacd0b85a97d-4f137a77e04mr11167688f8f.5.1798136115975;
        Thu, 24 Dec 2026 10:15:15 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm35341346f8f.12.2026.12.24.10.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:15:15 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Andrey Ignatov <rdna@fb.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com,
	Martin KaFai Lau <kafai@fb.com>,
	bpf@vger.kernel.org
Subject: [PATCH bpf] bpf: Initialize btf_id in check_ptr_to_map_access()
Date: Thu, 24 Dec 2026 21:13:54 +0300
Message-ID: <20261224181410.1823124-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

btf_struct_access() only sets btf_id when the field is a pointer to a
struct. For other fields check_ptr_to_map_access() passes it uninitialized
to mark_btf_ld_reg(). The value is not used in that case, but KMSAN
complains.

Initialize it, as check_ptr_to_btf_access() does.

Fixes: 41c48f3a9823 ("bpf: Support access to bpf map fields")
Reported-by: syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b91a44b39eb17d062f5c
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 187d9ce4b0c1..c6f9350b54ea 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7407,7 +7407,7 @@ static int check_ptr_to_map_access(struct bpf_verifier_env *env,
 	enum bpf_type_flag flag = 0;
 	const struct btf_type *t;
 	const char *tname;
-	u32 btf_id;
+	u32 btf_id = 0;
 	int ret;
 
 	if (!btf_vmlinux) {
-- 
2.56.1

